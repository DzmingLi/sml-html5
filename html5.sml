signature HTML5 =
sig
  type attribute = string * string
  type attributes = attribute list

  (* 两个幻影参数分别表示父元素允许的内容、能否放入链接和按钮。 *)
  type ('scope, 'mode) content
  type flow_scope
  type phrasing
  type allow_interactive
  type no_interactive

  type 'mode flow_content = (flow_scope, 'mode) content
  type 'mode phrasing_content = (phrasing, 'mode) content
  type flow = allow_interactive flow_content
  type inline = allow_interactive phrasing_content
  type passive = no_interactive phrasing_content

  (* SCRIPT 只支持在 head 中加载外部文件。 *)
  type head_content
  val TITLE : attributes -> string -> head_content
  val META : attributes -> head_content
  val LINK : attributes -> head_content
  val SCRIPT : attributes -> head_content
  val document : string -> head_content list -> flow list -> string

  (* 普通文字和图片可以直接放在段落里，也可以与段落并列。 *)
  val PCDATA : string -> ('scope, 'mode) content
  val IMG : attributes -> ('scope, 'mode) content
  val mkSPAN : attributes -> string -> ('scope, 'mode) content
  val TIME : attributes -> string -> ('scope, 'mode) content
  val nothing : ('scope, 'mode) content
  val fragment : ('scope, 'mode) content list -> ('scope, 'mode) content

  (* 子节点沿用外层对交互元素的限制，不能隔着 span 再嵌套链接。 *)
  val SPAN : attributes -> 'mode phrasing_content list -> ('scope, 'mode) content
  val B : attributes -> 'mode phrasing_content list -> ('scope, 'mode) content
  val I : attributes -> 'mode phrasing_content list -> ('scope, 'mode) content

  (* A 的子节点与 A 自身共享 'scope，但内部禁止交互元素。 *)
  val mkA : attributes -> string -> ('scope, allow_interactive) content
  val A : attributes -> ('scope, no_interactive) content list -> ('scope, allow_interactive) content
  val mkBUTTON : attributes -> string -> ('scope, allow_interactive) content
  val BUTTON : attributes -> passive list -> ('scope, allow_interactive) content
  val LABEL : attributes -> string -> ('scope, allow_interactive) content
  val INPUT : attributes -> ('scope, allow_interactive) content

  val H1 : attributes -> 'mode phrasing_content list -> 'mode flow_content
  val H2 : attributes -> 'mode phrasing_content list -> 'mode flow_content
  val H3 : attributes -> 'mode phrasing_content list -> 'mode flow_content
  val P : attributes -> 'mode phrasing_content list -> 'mode flow_content
  val mkH1 : attributes -> string -> 'mode flow_content
  val mkH2 : attributes -> string -> 'mode flow_content
  val mkH3 : attributes -> string -> 'mode flow_content
  val mkP : attributes -> string -> 'mode flow_content

  (* 列表也要传递 'mode，避免在链接中的列表项里再次放入链接。 *)
  type 'mode li
  type list_item = allow_interactive li
  val mkLI : attributes -> string -> 'mode li
  val LI : attributes -> 'mode flow_content list -> 'mode li
  val UL : attributes -> 'mode li list -> 'mode flow_content

  type term
  type 'mode dd
  type definition = allow_interactive dd
  val DT : attributes -> string -> term
  val DD : attributes -> 'mode flow_content list -> 'mode dd
  val DL : attributes -> (term * 'mode dd) list -> 'mode flow_content

  val HEADER : attributes -> 'mode flow_content list -> 'mode flow_content
  val NAV : attributes -> 'mode flow_content list -> 'mode flow_content
  val MAIN : attributes -> 'mode flow_content list -> 'mode flow_content
  val SECTION : attributes -> 'mode flow_content list -> 'mode flow_content
  val ASIDE : attributes -> 'mode flow_content list -> 'mode flow_content
  val ARTICLE : attributes -> 'mode flow_content list -> 'mode flow_content
  val FOOTER : attributes -> 'mode flow_content list -> 'mode flow_content
  val DIV : attributes -> 'mode flow_content list -> 'mode flow_content
  val mkDIV : attributes -> string -> 'mode flow_content
  val DIALOG : attributes -> 'mode flow_content list -> 'mode flow_content
  val FIGURE : attributes -> 'mode flow_content list -> 'mode flow_content
  val BLOCKQUOTE : attributes -> 'mode flow_content list -> 'mode flow_content

  (* 现成片段只约束放置位置，内部的标签不经过 SML 类型检查。 *)
  val toHtmlNode : string -> flow
  val svgIcon : string -> ('scope, no_interactive) content
end

structure HTML5 :> HTML5 =
struct
  type attribute = string * string
  type attributes = attribute list
  datatype tree =
      TEXT of string
    | TAG of string * attributes * tree list
    | VOID of string * attributes
    | FRAGMENT of tree list
    | RAW of string

  (* :> 让调用者区分这些类型。运行时只保存一棵树。 *)
  type flow_scope = unit
  type phrasing = unit
  type allow_interactive = unit
  type no_interactive = unit
  type ('scope, 'mode) content = tree
  type 'mode flow_content = tree
  type 'mode phrasing_content = tree
  type flow = tree
  type inline = tree
  type passive = tree
  type head_content = tree
  type 'mode li = tree
  type list_item = tree
  type term = tree
  type 'mode dd = tree
  type definition = tree

  val PCDATA = TEXT
  val toHtmlNode = RAW
  val svgIcon = RAW
  val nothing = FRAGMENT []
  val fragment = FRAGMENT
  fun tag name attrs children = TAG (name, attrs, children)
  fun void name attrs = VOID (name, attrs)

  (* mkP 等简写接受字符串，P 等构造函数接受子节点列表。 *)
  fun plain element attrs content = element attrs [TEXT content]

  val H1 = tag "h1"
  val H2 = tag "h2"
  val H3 = tag "h3"
  val A = tag "a"
  val P = tag "p"
  val SPAN = tag "span"
  val B = tag "b"
  val I = tag "i"
  val BUTTON = tag "button"
  val LI = tag "li"

  val mkH1 = plain H1
  val mkH2 = plain H2
  val mkH3 = plain H3
  val mkP = plain P
  val mkA = plain A
  val mkSPAN = plain SPAN
  val TIME = plain (tag "time")

  val UL = tag "ul"
  val mkLI = plain LI
  fun DL attrs pairs =
    tag "dl" attrs (List.concat (map (fn (name, value) => [name, value]) pairs))
  val DT = plain (tag "dt")
  val DD = tag "dd"

  val HEADER = tag "header"
  val NAV = tag "nav"
  val MAIN = tag "main"
  val SECTION = tag "section"
  val ASIDE = tag "aside"
  val ARTICLE = tag "article"
  val FOOTER = tag "footer"
  val DIV = tag "div"
  val mkDIV = plain DIV

  val TITLE = plain (tag "title")
  fun SCRIPT attrs = tag "script" attrs []
  val DIALOG = tag "dialog"
  val FIGURE = tag "figure"
  val BLOCKQUOTE = tag "blockquote"
  val LABEL = plain (tag "label")
  val mkBUTTON = plain BUTTON

  val META = void "meta"
  val LINK = void "link"
  val IMG = void "img"
  val INPUT = void "input"

  val escape = String.translate
    (fn #"&" => "&amp;" | #"<" => "&lt;" | #">" => "&gt;"
      | #"\"" => "&quot;" | c => str c)

  fun attribute (key, value) = " " ^ key ^ "=\"" ^ escape value ^ "\""
  fun start name attrs = "<" ^ name ^ String.concat (map attribute attrs) ^ ">"

  fun render (TEXT s) = escape s
    | render (RAW html) = html
    | render (VOID (name, attrs)) = start name attrs
    | render (FRAGMENT nodes) = String.concat (map render nodes)
    | render (TAG (name, attrs, children)) =
        String.concat [start name attrs, render (FRAGMENT children), "</", name, ">"]

  fun document lang head body =
    let val root = tag "html" [("lang",lang)] [tag "head" [] head, tag "body" [] body]
    in "<!DOCTYPE html>\n" ^ render root ^ "\n" end
end
