(* MathML Core expressions. Only HTML.MATH crosses the HTML content boundary.
   https://www.w3.org/TR/mathml-core/ *)
signature MATHML_CONTENT =
sig
  type attribute
  structure Attr : sig
    val toList : attribute list -> (string * string) list
    val class : string -> attribute
    val id : string -> attribute
    val style : string -> attribute
    val nonce : string -> attribute
    val autofocus : attribute
    val tabIndex : int -> attribute
    val role : string -> attribute
    val aria : string -> string -> attribute
    val data : string -> string -> attribute
    val intent : string -> attribute
    val arg : string -> attribute
    val dir : string -> attribute
    val displayStyle : bool -> attribute
    val scriptLevel : string -> attribute
    val mathColor : string -> attribute
    val mathBackground : string -> attribute
    val mathSize : string -> attribute
    val mathVariant : string -> attribute
    val form : string -> attribute
    val fence : bool -> attribute
    val separator : bool -> attribute
    val lspace : string -> attribute
    val rspace : string -> attribute
    val stretchy : bool -> attribute
    val symmetric : bool -> attribute
    val maxSize : string -> attribute
    val minSize : string -> attribute
    val largeOp : bool -> attribute
    val movableLimits : bool -> attribute
    val width : string -> attribute
    val height : string -> attribute
    val depth : string -> attribute
    val voffset : string -> attribute
    val lineThickness : string -> attribute
    val accent : bool -> attribute
    val accentUnder : bool -> attribute
    val columnSpan : int -> attribute
    val rowSpan : int -> attribute
    val actionType : string -> attribute
    val selection : int -> attribute
    val encoding : string -> attribute
  end

  (* Fixed arities are products. Variable-length children use lists.
     A row, a cell, a prescript separator or an annotation cannot occur
     as a standalone expression. *)
  datatype ('flow, 'phrasing) expression_in =
      MI of string
    | MN of string
    | MO of string
    | MS of string
    | MTEXT of string
    | MI_WITH_CONTENT of 'phrasing list
    | MN_WITH_CONTENT of 'phrasing list
    | MO_WITH_CONTENT of 'phrasing list
    | MS_WITH_CONTENT of 'phrasing list
    | MTEXT_WITH_CONTENT of 'phrasing list
    | NESTED_MATH of HTMLAttrs.math_attrs * ('flow, 'phrasing) expression_in list
    | MSPACE of attribute list
    | MROW of ('flow, 'phrasing) expression_in list
    | MFRAC of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MSQRT of ('flow, 'phrasing) expression_in list
    | MROOT of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MSTYLE of ('flow, 'phrasing) expression_in list
    | MERROR of ('flow, 'phrasing) expression_in list
    | MPADDED of ('flow, 'phrasing) expression_in list
    | MPHANTOM of ('flow, 'phrasing) expression_in list
    | MSUB of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MSUP of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MSUBSUP of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MUNDER of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MOVER of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MUNDEROVER of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MMULTISCRIPTS of ('flow, 'phrasing) expression_in *
                        (('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in) list *
                        ('flow, 'phrasing) prescripts_in option
    | MTABLE of ('flow, 'phrasing) row_in list
    | MACTION of ('flow, 'phrasing) expression_in list
    | SEMANTICS of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) annotation_in list
    | WITH_ATTRS of attribute list * ('flow, 'phrasing) expression_in
  and ('flow, 'phrasing) prescripts_in = MPRESCRIPTS of attribute list * (('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in) list
  and ('flow, 'phrasing) row_in = MTR of attribute list * ('flow, 'phrasing) cell_in list
  and ('flow, 'phrasing) cell_in = MTD of attribute list * ('flow, 'phrasing) expression_in list
  and ('flow, 'phrasing) annotation_in =
      ANNOTATION of attribute list * string
    | ANNOTATION_XML of attribute list * ('flow, 'phrasing) expression_in list
    | ANNOTATION_HTML of attribute list * 'flow list
end

(* The private reader consumes the HTML parser's tree. The private writer
   uses the HTML printer's escaping rules for both text and attributes. *)
structure MathMLInternal :> sig
  include MATHML_CONTENT
  val read : {flow : HTMLSyntax.parsetree -> 'flow, phrasing : HTMLSyntax.parsetree -> 'phrasing}
             -> HTMLSyntax.parsetree list -> ('flow, 'phrasing) expression_in list
  val render : {element : string -> HTMLSyntax.fields -> string -> string, escape : string -> string,
                flow : 'flow list -> string, phrasing : 'phrasing list -> string}
               -> ('flow, 'phrasing) expression_in list -> string
end =
struct
  type attribute = string * string
  structure Attr =
  struct
    fun toList attrs = attrs
    fun attr name value : attribute = (name, value)
    fun flag name value = (name, Bool.toString value)
    fun number name value =
      (name, String.translate (fn #"~" => "-" | c => str c) (Int.toString value))

    val class = attr "class"
    val id = attr "id"
    val style = attr "style"
    fun custom prefix name =
      if HTMLCheck.customName name then attr (prefix ^ name)
      else raise HTMLCheck.InvalidHTML ("Invalid " ^ prefix ^ " attribute")
    val nonce = attr "nonce"
    val autofocus = attr "autofocus" ""
    val tabIndex = number "tabindex"
    val role = attr "role"
    val aria = custom "aria-"
    val data = custom "data-"
    val intent = attr "intent"
    val arg = attr "arg"
    val dir = attr "dir"
    val displayStyle = flag "displaystyle"
    val scriptLevel = attr "scriptlevel"
    val mathColor = attr "mathcolor"
    val mathBackground = attr "mathbackground"
    val mathSize = attr "mathsize"
    val mathVariant = attr "mathvariant"
    val form = attr "form"
    val fence = flag "fence"
    val separator = flag "separator"
    val lspace = attr "lspace"
    val rspace = attr "rspace"
    val stretchy = flag "stretchy"
    val symmetric = flag "symmetric"
    val maxSize = attr "maxsize"
    val minSize = attr "minsize"
    val largeOp = flag "largeop"
    val movableLimits = flag "movablelimits"
    val width = attr "width"
    val height = attr "height"
    val depth = attr "depth"
    val voffset = attr "voffset"
    val lineThickness = attr "linethickness"
    val accent = flag "accent"
    val accentUnder = flag "accentunder"
    val columnSpan = number "columnspan"
    val rowSpan = number "rowspan"
    val actionType = attr "actiontype"
    val selection = number "selection"
    val encoding = attr "encoding"
  end

  datatype ('flow, 'phrasing) expression_in =
      MI of string
    | MN of string
    | MO of string
    | MS of string
    | MTEXT of string
    | MI_WITH_CONTENT of 'phrasing list
    | MN_WITH_CONTENT of 'phrasing list
    | MO_WITH_CONTENT of 'phrasing list
    | MS_WITH_CONTENT of 'phrasing list
    | MTEXT_WITH_CONTENT of 'phrasing list
    | NESTED_MATH of HTMLAttrs.math_attrs * ('flow, 'phrasing) expression_in list
    | MSPACE of attribute list
    | MROW of ('flow, 'phrasing) expression_in list
    | MFRAC of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MSQRT of ('flow, 'phrasing) expression_in list
    | MROOT of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MSTYLE of ('flow, 'phrasing) expression_in list
    | MERROR of ('flow, 'phrasing) expression_in list
    | MPADDED of ('flow, 'phrasing) expression_in list
    | MPHANTOM of ('flow, 'phrasing) expression_in list
    | MSUB of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MSUP of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MSUBSUP of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MUNDER of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MOVER of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MUNDEROVER of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in
    | MMULTISCRIPTS of ('flow, 'phrasing) expression_in *
                        (('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in) list *
                        ('flow, 'phrasing) prescripts_in option
    | MTABLE of ('flow, 'phrasing) row_in list
    | MACTION of ('flow, 'phrasing) expression_in list
    | SEMANTICS of ('flow, 'phrasing) expression_in * ('flow, 'phrasing) annotation_in list
    | WITH_ATTRS of attribute list * ('flow, 'phrasing) expression_in
  and ('flow, 'phrasing) prescripts_in = MPRESCRIPTS of attribute list * (('flow, 'phrasing) expression_in * ('flow, 'phrasing) expression_in) list
  and ('flow, 'phrasing) row_in = MTR of attribute list * ('flow, 'phrasing) cell_in list
  and ('flow, 'phrasing) cell_in = MTD of attribute list * ('flow, 'phrasing) expression_in list
  and ('flow, 'phrasing) annotation_in =
      ANNOTATION of attribute list * string
    | ANNOTATION_XML of attribute list * ('flow, 'phrasing) expression_in list
    | ANNOTATION_HTML of attribute list * 'flow list

  open HTMLSyntax
  fun invalid message = raise HTMLCheck.InvalidHTML message

  val globals = ["id","class","style","dir","displaystyle","scriptlevel","mathcolor",
                 "mathbackground","mathsize","nonce","autofocus","tabindex","role",
                 "intent","arg"]
  fun localNames "mi" = ["mathvariant"]
    | localNames "mo" = ["form","fence","separator","lspace","rspace","stretchy",
                         "symmetric","maxsize","minsize","largeop","movablelimits"]
    | localNames "mspace" = ["width","height","depth"]
    | localNames "mfrac" = ["linethickness"]
    | localNames "mpadded" = ["width","height","depth","lspace","voffset"]
    | localNames "munder" = ["accentunder"]
    | localNames "mover" = ["accent"]
    | localNames "munderover" = ["accentunder","accent"]
    | localNames "mtd" = ["columnspan","rowspan"]
    | localNames "maction" = ["actiontype","selection"]
    | localNames "annotation" = ["encoding"]
    | localNames "annotation-xml" = ["encoding"]
    | localNames _ = []

  (* Check the placement of optional attributes in both directions. *)
  fun checked tag attrs =
    let fun check (name, _) =
          HTMLCheck.require
            (HTMLCheck.customAttribute name orelse List.exists (fn key => key = name) globals orelse
             List.exists (fn key => key = name) (localNames tag))
            ("Unexpected " ^ name ^ " on " ^ tag)
    in List.app check attrs; attrs end

  (* Ignore indentation between expressions, but retain every character
     in tokens and text annotations, including whitespace and entities. *)
  fun elements nodes =
    let fun keep (Text s) =
              if CharVector.all (Char.contains " \t\n\r\f") s then false
              else invalid "Expected a MathML expression"
          | keep _ = true
    in List.filter keep nodes end

  fun text nodes =
    String.concat (map (fn Text s => s | _ => invalid "Expected MathML token text") nodes)

  fun fields tag attrs = checked tag attrs

  (* Reuse the enclosing HTML readers so that link, form and label
     restrictions also apply across a formula boundary. *)
  fun read {flow, phrasing} =
    let
      fun read nodes = map expression (elements nodes)
      and expression (Element ("math", a, xs)) = NESTED_MATH (HTMLAttrsInternal.Read.math a, read xs)
        | expression (Text _) = invalid "Expected a MathML element"
        | expression (Element (name, attrs, children)) =
            let
              val attrs = fields name attrs
              fun token plain mixed =
                if List.all (fn Text _ => true | _ => false) children then plain (text children)
                else mixed (map phrasing children)
              fun pair make =
                case read children of
                  [a, b] => make (a, b)
                | _ => invalid (name ^ " needs two expressions")
              fun triple make =
                case read children of
                  [a, b, c] => make (a, b, c)
                | _ => invalid (name ^ " needs three expressions")
              fun node () =
                case name of
                  "mi" => token MI MI_WITH_CONTENT
                | "mn" => token MN MN_WITH_CONTENT
                | "mo" => token MO MO_WITH_CONTENT
                | "ms" => token MS MS_WITH_CONTENT
                | "mtext" => token MTEXT MTEXT_WITH_CONTENT
                | "mrow" => MROW (read children)
                | "mfrac" => pair MFRAC
                | "msqrt" => MSQRT (read children)
                | "mroot" => pair MROOT
                | "mstyle" => MSTYLE (read children)
                | "merror" => MERROR (read children)
                | "mpadded" => MPADDED (read children)
                | "mphantom" => MPHANTOM (read children)
                | "msub" => pair MSUB
                | "msup" => pair MSUP
                | "msubsup" => triple MSUBSUP
                | "munder" => pair MUNDER
                | "mover" => pair MOVER
                | "munderover" => triple MUNDEROVER
                | "mmultiscripts" => scripts (elements children)
                | "mtable" => MTABLE (map row (elements children))
                | "maction" => MACTION (read children)
                | "semantics" =>
                    (case elements children of
                       base :: rest => SEMANTICS (expression base, map annotation rest)
                     | [] => invalid "Expected an expression in semantics")
                | _ => invalid ("Unexpected MathML element " ^ name)
            in
              if name = "mspace" then
                if null (elements children) then MSPACE attrs else invalid "Expected empty mspace"
              else if null attrs then node () else WITH_ATTRS (attrs, node ())
            end
      and row (Element ("mtr", a, xs)) = MTR (fields "mtr" a, map cell (elements xs))
        | row _ = invalid "Expected mtr in mtable"
      and cell (Element ("mtd", a, xs)) = MTD (fields "mtd" a, read xs)
        | cell _ = invalid "Expected mtd in mtr"
      and annotation (Element ("annotation", a, xs)) =
            ANNOTATION (fields "annotation" a, text xs)
        | annotation (Element ("annotation-xml", a, xs)) =
            let val a = fields "annotation-xml" a
            in if mathIntegration ("annotation-xml", a) then ANNOTATION_HTML (a, map flow xs)
               else ANNOTATION_XML (a, read xs)
            end
        | annotation _ = invalid "Expected a MathML annotation"
      and scripts [] = invalid "Expected a base in mmultiscripts"
        | scripts (base :: children) =
            let
              fun pairs [] = []
                | pairs (sub :: sup :: rest) = (expression sub, expression sup) :: pairs rest
                | pairs _ = invalid "Expected a subscript and superscript pair"
              fun split [] acc = (pairs (rev acc), NONE)
                | split (Element ("mprescripts", a, xs) :: rest) acc =
                    if null (elements xs) then
                      (pairs (rev acc), SOME (MPRESCRIPTS (fields "mprescripts" a, pairs rest)))
                    else invalid "Expected empty mprescripts"
                | split (x :: xs) acc = split xs (x :: acc)
              val (post, pre) = split children []
            in MMULTISCRIPTS (expression base, post, pre) end
    in read end

  fun render {element, escape, flow, phrasing} =
    let
      fun tag name attrs body =
        element name (checked name attrs) body
      fun many xs = String.concat (map (one []) xs)
      and one attrs expr =
        let
          fun token name s = tag name attrs (escape s)
          fun group name xs = tag name attrs (many xs)
          fun pair name (a, b) = group name [a, b]
          fun triple name (a, b, c) = group name [a, b, c]
        in
          case expr of
            MI s => token "mi" s
          | MN s => token "mn" s
          | MO s => token "mo" s
          | MS s => token "ms" s
          | MTEXT s => token "mtext" s
          | MI_WITH_CONTENT xs => tag "mi" attrs (phrasing xs)
          | MN_WITH_CONTENT xs => tag "mn" attrs (phrasing xs)
          | MO_WITH_CONTENT xs => tag "mo" attrs (phrasing xs)
          | MS_WITH_CONTENT xs => tag "ms" attrs (phrasing xs)
          | MTEXT_WITH_CONTENT xs => tag "mtext" attrs (phrasing xs)
          | NESTED_MATH (a, xs) =>
              let val fields = checked "math" attrs @ HTMLAttrs.toList a
              in element "math" fields (many xs)
              end
          | MSPACE a => tag "mspace" (attrs @ a) ""
          | MROW xs => group "mrow" xs
          | MFRAC args => pair "mfrac" args
          | MSQRT xs => group "msqrt" xs
          | MROOT args => pair "mroot" args
          | MSTYLE xs => group "mstyle" xs
          | MERROR xs => group "merror" xs
          | MPADDED xs => group "mpadded" xs
          | MPHANTOM xs => group "mphantom" xs
          | MSUB args => pair "msub" args
          | MSUP args => pair "msup" args
          | MSUBSUP args => triple "msubsup" args
          | MUNDER args => pair "munder" args
          | MOVER args => pair "mover" args
          | MUNDEROVER args => triple "munderover" args
          | MMULTISCRIPTS (base, post, pre) =>
              tag "mmultiscripts" attrs (one [] base ^ pairs post ^ prescripts pre)
          | MTABLE rows => tag "mtable" attrs (String.concat (map row rows))
          | MACTION xs => group "maction" xs
          | SEMANTICS (base, notes) =>
              tag "semantics" attrs (one [] base ^ String.concat (map annotation notes))
          | WITH_ATTRS (a, child) => one (attrs @ a) child
        end
      and pairs xs = String.concat (map (fn (sub, sup) => many [sub, sup]) xs)
      and prescripts NONE = ""
        | prescripts (SOME (MPRESCRIPTS (a, xs))) = tag "mprescripts" a "" ^ pairs xs
      and row (MTR (a, cells)) = tag "mtr" a (String.concat (map cell cells))
      and cell (MTD (a, xs)) = tag "mtd" a (many xs)
      and annotation (ANNOTATION (a, s)) = tag "annotation" a (escape s)
        | annotation (ANNOTATION_XML (a, xs)) =
            if mathIntegration ("annotation-xml", a) then invalid "Expected HTML annotation content"
            else tag "annotation-xml" a (many xs)
        | annotation (ANNOTATION_HTML (a, xs)) =
            let val a = if HTMLCheck.has a "encoding" then a else Attr.encoding "text/html" :: a
            in if mathIntegration ("annotation-xml", a) then tag "annotation-xml" a (flow xs)
               else invalid "Expected an HTML annotation encoding"
            end
    in many end
end
