(* The grammar produces ordinary lists of attributes. Only the conversion
   to HTML.html assigns a checked attribute type to each element. *)
structure HTMLSyntax =
struct
  type fields = (string * string) list
  datatype parsetree =
      Element of string * fields * parsetree list
    | Text of string

  fun dropLF s = if String.isPrefix "\n" s then String.extract (s, 1, NONE) else s
  fun normalizeNewlines s =
    case String.fields (fn c => c = #"\r") s of
      first :: rest => String.concatWith "\n" (first :: map dropLF rest)
    | [] => ""

  datatype flow_item = Child of parsetree | ForeignText of string

  (* At an SVG integration point, tags open HTML children but CDATA still
     belongs to the SVG parent. An intervening HTML element changes that. *)
  fun svgIntegration tag = tag = "foreignobject" orelse tag = "title" orelse tag = "desc"

  (* https://html.spec.whatwg.org/multipage/parsing.html#mathml-text-integration-point *)
  fun mathIntegration (tag, attrs) =
    if tag = "annotation-xml" then
      (case Option.map (String.map Char.toLower) (HTMLCheck.find attrs "encoding") of
         SOME "text/html" => true
       | SOME "application/xhtml+xml" => true
       | _ => false)
    else List.exists (fn name => name = tag) ["mi", "mn", "mo", "ms", "mtext"]

  (* These start tags end an open paragraph before a new block begins. *)
  fun closesParagraph name =
        List.exists (fn tag => name = tag)
          ["address", "article", "aside", "blockquote", "details", "dialog",
           "div", "dl", "fieldset", "figcaption", "figure", "footer", "form",
           "h1", "h2", "h3", "h4", "h5", "h6", "header", "hgroup", "hr",
           "main", "menu", "nav", "ol", "pre", "search", "section", "table", "ul"]

  fun flowChildren (parent, attrs, items) =
    let fun child (Child node) = node
          | child (ForeignText s) =
              if svgIntegration parent orelse mathIntegration (parent, attrs)
              then Text s else raise HTMLCheck.InvalidHTML "CDATA inside HTML"
    in map child items end

  fun flowElement (name, attrs, items) =
    Element (name, attrs, flowChildren (name, attrs, items))

end
