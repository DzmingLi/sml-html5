(* Seal the node constructors and the operations crossing the type
   boundary together. Internally, the four independent exclusions share
   a representation so traversals need no copies for combinations of flags. *)
structure HTMLChecked :> sig
  include HTML
  val render : (interactive_allowed, 'form_context) flow_node -> string
  val toString : html -> string
  val fromParseTree : HTMLSyntax.parsetree -> html option
end = struct
  open HTMLInternal
  val render = HTMLPrintInternal.render
  val toString = HTMLPrintInternal.toString
  val fromParseTree = HTMLParserInternal.fromParseTree
end

structure HTML : HTML = HTMLChecked

(* A plain formula can be reused in any context. A formula that embeds
   HTML carries the content types of the surrounding element. *)
signature MATHML =
sig
  include MATHML_CONTENT
  type expression = (HTML.default_flow, HTML.default_phrasing) expression_in
  type row = (HTML.default_flow, HTML.default_phrasing) row_in
  type cell = (HTML.default_flow, HTML.default_phrasing) cell_in
  type prescripts = (HTML.default_flow, HTML.default_phrasing) prescripts_in
  type annotation = (HTML.default_flow, HTML.default_phrasing) annotation_in
end

structure MathML : MATHML =
struct
  open MathMLInternal
  type expression = (HTML.default_flow, HTML.default_phrasing) expression_in
  type row = (HTML.default_flow, HTML.default_phrasing) row_in
  type cell = (HTML.default_flow, HTML.default_phrasing) cell_in
  type prescripts = (HTML.default_flow, HTML.default_phrasing) prescripts_in
  type annotation = (HTML.default_flow, HTML.default_phrasing) annotation_in
end

(* Tie the default SVG types to the public flow and phrasing types
   after sealing HTML. *)
signature SVG =
sig
  include SVG_CONTENT
  type supporting = (HTML.default_flow, HTML.default_phrasing) supporting_in
  type light = (HTML.default_flow, HTML.default_phrasing) light_in
  type transfer = (HTML.default_flow, HTML.default_phrasing) transfer_in
  type merge_node = (HTML.default_flow, HTML.default_phrasing) merge_node_in
  type primitive = (HTML.default_flow, HTML.default_phrasing) primitive_in
  type mpath = (HTML.default_flow, HTML.default_phrasing) mpath_in
  type gradient_child = (HTML.default_flow, HTML.default_phrasing) gradient_child_in
  type stop = gradient_child
  type text = (HTML.interactive_allowed, HTML.default_flow, HTML.default_phrasing,
               (HTML.interactive_forbidden, HTML.outside_form) HTML.flow_node,
               HTML.noninteractive_phrasing) text_in
  type element = (HTML.interactive_allowed, HTML.default_flow, HTML.default_phrasing,
                  (HTML.interactive_forbidden, HTML.outside_form) HTML.flow_node,
                  HTML.noninteractive_phrasing) element_in
end

structure SVG : SVG =
struct
  open SVGInternal
  type supporting = (HTML.default_flow, HTML.default_phrasing) supporting_in
  type light = (HTML.default_flow, HTML.default_phrasing) light_in
  type transfer = (HTML.default_flow, HTML.default_phrasing) transfer_in
  type merge_node = (HTML.default_flow, HTML.default_phrasing) merge_node_in
  type primitive = (HTML.default_flow, HTML.default_phrasing) primitive_in
  type mpath = (HTML.default_flow, HTML.default_phrasing) mpath_in
  type gradient_child = (HTML.default_flow, HTML.default_phrasing) gradient_child_in
  type stop = gradient_child
  type text = (HTML.interactive_allowed, HTML.default_flow, HTML.default_phrasing,
               (HTML.interactive_forbidden, HTML.outside_form) HTML.flow_node,
               HTML.noninteractive_phrasing) text_in
  type element = (HTML.interactive_allowed, HTML.default_flow, HTML.default_phrasing,
                  (HTML.interactive_forbidden, HTML.outside_form) HTML.flow_node,
                  HTML.noninteractive_phrasing) element_in
end

signature HTML_PRINT =
sig
  val render : (HTML.interactive_allowed, 'form_context) HTML.flow_node -> string
  val toString : HTML.html -> string
  val document : string -> HTML.head_content list -> HTML.default_flow list -> string
end

structure HTMLPrint : HTML_PRINT =
struct
  val render = HTMLChecked.render
  val toString = HTMLChecked.toString
  fun document lang head body =
    toString (HTML.HTML (HTMLAttrs.lang lang, HTML.HEAD (HTMLAttrs.noAttrs, head),
                         HTML.BODY (HTMLAttrs.noAttrs, body)))
end

signature HTML_PARSER =
sig
  datatype parsetree =
      Element of string * (string * string) list * parsetree list
    | Text of string
  (* parseStream reads to EOF and leaves the stream open. Conversion can
     fail independently when attributes or element placement are invalid. *)
  val parseStream : TextIO.instream -> parsetree option

  val fromParseTree : parsetree -> HTML.html option
  val fromString : string -> HTML.html option
end

structure HTMLParser :> HTML_PARSER =
struct
  datatype parsetree = datatype HTMLSyntax.parsetree
  val parseStream = HTMLParserInternal.parseStream
  val fromParseTree = HTMLChecked.fromParseTree
  fun fromString source = Option.mapPartial fromParseTree (parseStream (TextIO.openString source))
end
