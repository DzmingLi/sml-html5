(* The syntax tree can be inspected even when typed conversion will fail. *)
val () =
  let
    open HTMLParser
    fun read s =
      let val input = TextIO.openString s
          val result = parseStream input
          val () = if TextIO.endOfStream input then () else raise Fail "unread input"
      in TextIO.closeIn input; result end
    val source =
      "<!doctype html>\r\n<HTML lang=en>\n <HEAD id='top'>\n  <!-- note -->\n" ^
      " <TITLE>  A &amp; B  </title> \n<meta charset=UTF-8 />\n" ^
      " <style>a > b { color: red }</style>\n <script>if (a < b && c) f()</SCRIPT>\n" ^
      " </head>\n <body class=\"page\">  <P> A <b>B</b> C </p>\n</body></HTML>\n"
    val tree =
      case read source of
        SOME (t as Element ("html", [("lang","en")],
              [Element ("head", [("id","top")], _), Element ("body", [("class","page")], _)])) => t
      | _ => raise Fail "document syntax"
    val () =
      case read "<form><div><form></form></div></form>" of
        SOME nested =>
          (case fromParseTree nested of
             NONE => () | SOME _ => raise Fail "converted nested forms")
      | NONE => raise Fail "lost syntax tree for nested forms"
    val () =
      case fromParseTree tree of
        SOME (HTML (_, HEAD (_, [TITLE (_, "  A & B  "), META _, STYLE (_, "a > b { color: red }"),
                                 INLINE_SCRIPT (_, "if (a < b && c) f()")]),
                    BODY (_, [TEXT "  ", P (_, [TEXT " A ", B (_, [TEXT "B"]), TEXT " C "]), TEXT "\n"]))) => ()
      | _ => raise Fail "head indentation or body text"
    val () =
      case read ("\239\187\191<!DoCtYpE HTML><P ID = 'a&gt;b' CLASS=\"x>y\" title=z>" ^
                 "1 < 2 &amp; \228\184\173\230\150\135</p \n>") of
        SOME (Element ("html", [], [_, Element ("body", [], [
          Element ("p", [("id","a>b"), ("class","x>y"), ("title","z")],
                   [Text "1 < 2 & \228\184\173\230\150\135"])])])) => ()
      | _ => raise Fail "UTF-8 text or quoted tag delimiters"
    val () =
      case read ("<title>A < B &amp; C</TITLE >" ^
                 "<style>a::before { content: '<&amp;' }</sTyLe>" ^
                 "<script>if (a < b) f('</scriptish>&amp;')</ScRiPt\n>" ^
                 "<script></script><body></body>") of
        SOME (Element ("html", _, [Element ("head", _, [
          Element ("title", _, [Text "A < B & C"]),
          Element ("style", _, [Text "a::before { content: '<&amp;' }"]),
          Element ("script", _, [Text "if (a < b) f('</scriptish>&amp;')"]),
          Element ("script", _, [Text ""])]), _])) => ()
      | _ => raise Fail "raw text or matching end tag"
    val () =
      case read "<img src=x>" of
        SOME t => if isSome (fromParseTree t) then raise Fail "missing alt" else ()
      | NONE => raise Fail "attribute checks belong to typed conversion"
    fun parse s =
      case fromString s of SOME page => page | NONE => raise Fail ("rejected " ^ s)
    fun roundTrip s =
      let val first = HTMLPrint.toString (parse s)
      in if HTMLPrint.toString (parse first) = first then ()
         else raise Fail ("unstable serialization of " ^ s) end
    val () =
      case parse "<p>&#x1F600; &NotEqualTilde; &#169; &#128; &amp; &unknown; &lt;</p>" of
        HTML (_, HEAD (_, []), BODY (_, [P (_, [TEXT "\240\159\152\128 \226\137\130\204\184 \194\169 \194\128 & &unknown; <"])])) => ()
      | _ => raise Fail "character references"
    val () =
      case parse "<p>&copy; &copy &nbsp &#169; &#169 &amp; &lt; &unknown;</p>" of
        HTML (_, HEAD (_, []), BODY (_, [P (_, [TEXT "\194\169 &copy &nbsp \194\169 &#169 & < &unknown;"])])) => ()
      | _ => raise Fail "unterminated character references"
    val () =
      case parse "<a href='?a=1&notit=2&amp;b=3'><h2>Title</h2></a>" of
        HTML (_, _, BODY (_, [link as A (_, [H2 _])])) =>
          if attributes link = [("href","?a=1&notit=2&b=3")] then ()
          else raise Fail "ambiguous ampersand in attribute"
      | _ => raise Fail "transparent link"
    val () =
      case parse "<p class=note>One</p>" of
        HTML (_, _, BODY (_, [P args])) =>
          if HTMLPrint.render (H2 args) = "<h2 class=\"note\">One</h2>" then ()
          else raise Fail "transformation of a parsed paragraph"
      | _ => raise Fail "implied document elements"
    (* Omitted paragraph ends must produce the same siblings as explicit ones. *)
    fun sameParagraphs (short, full) =
      if read short = read full andalso HTMLPrint.toString (parse short) = HTMLPrint.toString (parse full)
      then () else raise Fail ("paragraph boundaries in " ^ short)
    val () = List.app sameParagraphs
      [("<p>One<p>Two</p>", "<p>One</p><p>Two</p>"),
       ("<a><p>One</a>", "<a><p>One</p></a>"),
       ("<P id=a>One <b>A</b>\n<!-- gap --><p class=b>Two",
        "<p id=a>One <b>A</b>\n</p><p class=b>Two</p>"),
       ("<a href='/'><p>One<p>Two</p></a>", "<a href='/'><p>One</p><p>Two</p></a>")]
    val () = List.app (fn s =>
      case read s of NONE => () | SOME _ => raise Fail ("unexpected paragraph end in " ^ s))
      ["</p>", "<p>One</p></p>", "<p>One<div>Two</div></p>"]
    val () =
      case parse ("<PRE>\r\n  a\r\n\tb\r</PRE><pre>&#10;\nX</pre><pre>\n</pre>" ^
                  "<pre><code>\n  &lt;tag&gt; &amp; &#13;</code></pre><pre><!--x-->\nY</pre>") of
        HTML (_, _, BODY (_, [PRE (_, [TEXT "  a\n\tb\n"]), PRE (_, [TEXT "\nX"]), PRE (_, []),
                              PRE (_, [CODE (_, [TEXT "\n  <tag> & \r"])]), PRE (_, [TEXT "\nY"])])) => ()
      | _ => raise Fail "only the first newline directly after PRE is ignored"
    val () = List.app roundTrip
      [source, "<!doctype html>", "<html></html>",
       "<template><tr><td>One</tr><tr><td>Two</template>",
       "<body><script defer src=app.js></script><input autofocus></body>",
       "<button><svg viewBox='0 0 1 1'><path d='M0 0'/></svg></button>"]
    fun reject s =
      case fromString s of NONE => () | SOME _ => raise Fail ("accepted " ^ s)
  in
    List.app reject
      ["", "</p>", "<p id=>X</p>", "<p>x</p><!-- unfinished", "<p>\255</p>",
       "<head>text</head><body></body>", "<a><span><a></a></span></a>",
       "<dl><dd>Only</dd></dl>", "<img src=x>",
       "<button><svg onload='bad()'><path/></svg></button>"]
  end

val () =
  let
    fun body s =
      case HTMLParser.fromString s of
        SOME (HTML (_, _, BODY (_, xs))) => String.concat (map HTMLPrint.render xs)
      | NONE => raise Fail ("rejected " ^ s)
    fun expect (input, output) =
      let val actual = body input
      in if actual = output then () else raise Fail ("unexpected output " ^ actual) end
    val () = List.app expect
      [("<p><EM>one<!-- ignored --> <STRONG>two</STRONG></EM><br/><wbr /></p>",
        "<p><em>one <strong>two</strong></em><br><wbr></p>"),
       ("<bdo dir=RTL>x</bdo>", "<bdo dir=\"RTL\">x</bdo>"),
       ("<ruby>A<rp>(<rt>1<rp>)</ruby>", "<ruby>A<rp>(</rp><rt>1</rt><rp>)</rp></ruby>"),
       ("<ruby>A<rt>1</rt>B<rt>2</ruby>", "<ruby>A<rt>1</rt>B<rt>2</rt></ruby>")]
    fun reject s =
      case HTMLParser.fromString s of NONE => () | SOME _ => raise Fail ("accepted " ^ s)
  in List.app reject
    ["<em><p>block</p></em>", "<br></br>", "<wbr>abc</wbr>",
     "<p><ins><div>block</div></ins></p>", "<a><strong><a>X</a></strong></a>",
     "<time><em>2026</em></time>", "<rt>reading</rt>", "<rp>(</rp>",
     "<ruby>A<rp><em>(</em></rp><rt>X<rp>)</ruby>", "<ruby>A<rt><p>X</p></rt></ruby>"]
  end

val () =
  let
    fun expect (source, expected) =
      case HTMLParser.fromString source of
        SOME (HTML (_, _, BODY (_, xs))) =>
          let val actual = String.concat (map HTMLPrint.render xs)
          in if actual = expected then () else raise Fail (source ^ " produced " ^ actual) end
      | NONE => raise Fail ("rejected " ^ source)
    fun reject source =
      case HTMLParser.fromString source of NONE => () | SOME _ => raise Fail ("accepted " ^ source)
    (* Reading HTML preserves attribute strings even outside Calendar's range. *)
    val () = List.app (fn input => expect (input, input))
      ["<input type=\"date\" min=\"0000-01-01\" max=\"10000-01-01\" value=\"2025-02-29\">",
       "<input type=\"month\" min=\"\">", "<input type=\"time\" max=\"24:00\" value=\"23:59:60\">",
       "<input type=\"datetime-local\" min=\"2025-03-01T12:00:01.1\" max=\"2025-03-01 12:00:01.100\">"]
    val () = List.app reject
      ["<tr><td>orphan</td></tr>", "<template><tr><td><form><form></form></form></tr></template>",
       "<picture><script></script></picture>", "<label><label></label></label>",
       "<figcaption>X</figcaption>", "<hgroup><h1>A</h1><h2>B</h2></hgroup>",
       "<table><caption>A</caption><caption>B</caption></table>"]
    val () = List.app expect
      [("<body><template id=row>\n <tr><td>A<td>B<tr><th>C</template>",
        "<template id=\"row\"><tr><td>A</td><td>B</td></tr><tr><th>C</th></tr></template>"),
       ("<input type=unknown size=0 checked=no>", "<input type=\"unknown\" size=\"0\" checked=\"no\">"),
       ("<table><tr><td headers='b  a'>X<th id=a headers=b>A<th id=b>B</table>",
        "<table><tbody><tr><td headers=\"b  a\">X</td><th id=\"a\" headers=\"b\">A</th>" ^
        "<th id=\"b\">B</th></tr></tbody></table>"),
       ("<TEXTAREA>\r\n<em>A &amp; B</em>\rC</tEXtArea>",
        "<textarea>&lt;em&gt;A &amp; B&lt;/em&gt;\nC</textarea>")]
  in List.app reject
    ["<body><base href=a></body>", "<ol>bad</ol>", "<label><p>Block</p></label>",
     "<input type=image src=x>", "<select><div><p>oops</p></div></select>",
     "<table><td>alone</td></table>", "<form><form></form></form>",
     "<textarea>bad", "<select><optgroup><option>A</select>", "<details></details>",
     "<iframe>text</iframe>", "<object type=text/html></object>"]
  end

val () =
  let
    fun parse source =
      case HTMLParser.fromString source of
        SOME (HTML (_, _, BODY (_, children))) => children
      | NONE => raise Fail ("rejected list " ^ source)
    fun expect (source, expected) =
      let val actual = String.concat (map HTMLPrint.render (parse source))
      in if actual = expected then () else raise Fail (source ^ " became " ^ actual) end
    fun reject source =
      case HTMLParser.fromString source of NONE => () | SOME _ => raise Fail ("accepted " ^ source)
    val () = List.app expect
      [("<ol start=-5><li value=0>A<li value=-2>B</ol>",
        "<ol start=\"-5\"><li value=\"0\">A</li><li value=\"-2\">B</li></ol>"),
       ("<ul>\n<template><p>Item</p></template>\n<li>One</li><script></script><li>Two</ul>",
        "<ul><template><p>Item</p></template><li>One</li><script></script><li>Two</li></ul>"),
       ("<dl>\n<DIV class=names>\n<dt>A<dt>B<dd>C<dd>D</DIV>\n<div><dt><p>E<dd>F</div></dl>",
        "<dl><div class=\"names\"><dt>A</dt><dt>B</dt><dd>C</dd><dd>D</dd></div>" ^
        "<div><dt><p>E</p></dt><dd>F</dd></div></dl>"),
       ("<dl><dt><dl><dt>T<dd>D</dl><dd>Outer</dl>",
        "<dl><dt><dl><dt>T</dt><dd>D</dd></dl></dt><dd>Outer</dd></dl>")]
    val () =
      case parse "<dl><div id=g><dt><p>Name<dd>Value</div></dl>" of
        [DL_WITH_DIVS (_, [(a, {terms=(DT_FLOW (_, [P (_, [TEXT "Name"])]), []),
                                descriptions=(DD (_, [TEXT "Value"]), [])})])] =>
          if HTMLAttrs.toList a = [("id","g")] then () else raise Fail "lost DIV attributes"
      | _ => raise Fail "unexpected description group structure"
    val () = List.app reject
      ["<dl><div></div></dl>",
       "<dl><div><dt>Name</div></dl>", "<dl><div><dd>Value</div></dl>",
       "<dl><div><dt>A<dd>B<dt>C<dd>D</div></dl>", "<dl><span><dt>A<dd>B</span></dl>",
       "<a><dl><div><dt><p><input></p><dd>Text</div></dl></a>"]
    (* Hand-built trees bypass grammar checks. *)
    open HTMLParser
    fun invalidList (tag, children) =
      case fromParseTree (Element ("html", [], [Element ("head", [], []),
            Element ("body", [], [Element (tag, [], children)])])) of
        NONE => () | SOME _ => raise Fail "accepted malformed list tree"
    val group = [Element ("dt", [], []), Element ("dd", [], [])]
    val wrapped = Element ("div", [], group)
  in
    List.app invalidList [("dl", wrapped :: group), ("dl", group @ [wrapped]),
      ("dl", [Element ("div", [], group @ group)])]
  end

(* A successful round trip preserves the tree even for nonconforming values. *)
val () =
  let
    fun accept source =
      case HTMLParser.fromString source of
        NONE => raise Fail ("Rejected " ^ source)
      | SOME doc =>
          let val rendered = HTMLPrint.toString doc
          in case HTMLParser.fromString rendered of
               SOME doc' => if HTMLPrint.toString doc' = rendered then ()
                            else raise Fail ("Unstable input " ^ source)
             | NONE => raise Fail ("Rejected rendered input " ^ source)
          end
    val () = List.app accept
      ["<p/>", "<bdi dir=invalid>X</bdi>",
       "<ruby>A<rp>(<rt>X</ruby>", "<table><tr><td>A<td>B<tr><td>C</table>",
       "<input type=unknown>", "<input type=text checked>",
       "<select><button><selectedcontent></selectedcontent></button></select>",
       "<ol><li value=+2>A</ol>", "<dl><dt><dl><dt>T<dd>D</dl><dd>Outer</dl>"]
    val first = "<input type=RADIO name=x checked>"
    val second = "<input type=radio name=x>"
    val linked = "<input type=radio name=x form=survey>"
    val () = List.app accept
      ["<input type=TIME min=23:00 max=01:00>", "<input type=color value='&#35;abc'>",
       linked ^ "<form id=survey>" ^ first ^ "</form>",
       "<input type=radio name='a&amp;b' checked><input type=radio name='a&#38;b' disabled>"]
    val () = List.app accept
      ["<input type=week min=2021-W53>", "<input type=color alpha=false>",
       first ^ first, "<input type=radio><input type=radio>", linked ^ linked]
    val () = List.app accept
      ["<label for=q>Query</label><div><input id=q></div><label for=q>Again</label>",
       "<input list=names><datalist id=names><option value=A></datalist>",
       "<select required multiple size=1><option>X</select>", "<select required size=2></select>"]
    val () = List.app accept
      ["<label for=missing>Query</label>", "<label for=q></label><input type=HIDDEN id=q>",
       "<button form=f></button><div id=f></div>",
       "<select required><option>&nbsp;<option>Other</select>"]
    open HTMLParser
    fun acceptTree body =
      case fromParseTree (Element ("html", [], [Element ("head", [], []), Element ("body", [], body)])) of
        SOME tree => ignore (HTMLPrint.toString tree) | NONE => raise Fail "Rejected representable tree"
  in
    List.app acceptTree
      [[Element ("input", [("type","date"), ("value","2026-02-29")], [])],
       [Element ("label", [("for","missing")], [])],
       [Element ("select", [("required","")], [Element ("option", [], [Text "Pick"])])]]
  end

(* The public tree converter must also reject unordered table sections. *)
val () =
  let
    open HTMLParser
    fun part name = Element (name, [], [])
    fun reject parts =
      case fromParseTree (Element ("html", [], [part "head",
             Element ("body", [], [Element ("table", [], map part parts)])])) of
        NONE => ()
      | SOME _ => raise Fail "unordered table accepted by fromParseTree"
  in List.app reject [["tfoot","tbody"], ["caption","caption"], ["thead","thead"],
                      ["tbody","col"], ["tbody","thead"], ["tfoot","tfoot"]] end

(* Constructing a tree by hand cannot bypass the image position check. *)
val () =
  let
    open HTMLParser
    val img = Element ("img", [("src","x"), ("alt","")], [])
    fun reject children =
      case fromParseTree (Element ("html", [], [Element ("head", [], []),
            Element ("body", [], [Element ("picture", [], children)])])) of
        NONE => ()
      | SOME _ => raise Fail "invalid picture accepted by fromParseTree"
  in List.app reject [[img, img], [img, Element ("source", [("srcset","y")], [])], []] end

(* Keep valid syntax inspectable even when it is not a valid typed document. *)
val () =
  let
    open HTMLParser
    fun reject source =
      let
        val input = TextIO.openString source
        val tree = parseStream input
        val () = TextIO.closeIn input
      in
        case tree of
          NONE => raise Fail ("lost syntax tree for " ^ source)
        | SOME parsed =>
            (case (fromParseTree parsed, fromString source) of
               (NONE, NONE) => ()
             | _ => raise Fail ("accepted forbidden descendant in " ^ source))
      end
  in
    List.app reject
      ["<header><header></header></header>", "<header><div><footer></footer></div></header>",
       "<dfn><span><dfn>x</dfn></span></dfn>", "<progress><progress></progress></progress>",
       "<audio><video></video></audio>", "<video><audio></audio></video>",
       "<dfn><progress><video><dfn></dfn></video></progress></dfn>",
       "<template><header><footer></footer></header></template>"]
  end

(* An explicit end tag moves the next script to the surrounding list,
   table or select. An omitted end tag leaves it in the open child. *)
val () =
  let
    fun expect (source, expected) =
      let
        val input = "<body>" ^ source ^ "</body>"
        val output = "<!DOCTYPE html>\n<html><head></head><body>" ^ expected ^ "</body></html>\n"
        fun check html =
          case HTMLParser.fromString html of
            NONE => raise Fail ("rejected " ^ html)
          | SOME doc =>
              let val actual = HTMLPrint.toString doc
              in if actual = output then () else raise Fail (html ^ " became " ^ actual) end
      in check input; check output end
    fun same s = expect (s, s)
    fun reject source =
      case HTMLParser.fromString source of
        NONE => () | SOME _ => raise Fail ("accepted " ^ source)
    val () = List.app same
      ["<template><li>A</li></template>", "<dl><dt>A</dt><script></script><dd>B</dd></dl>",
       "<select><option>A</option><script></script></select>"]
    val () = List.app expect
      [("<template>\n<li>A<li>B</template>", "<template><li>A</li><li>B</li></template>"),
       ("<select><option>A<script></script><option>B</select>",
        "<select><option>A<script></script></option><option>B</option></select>")]
  in
    List.app reject
      ["<li>A</li>", "<template><li>A</li><option>B</option></template>",
       "<select><option>A</option><input></select>", "<button><input></button>",
       "<table><tfoot></tfoot><script></script><tbody></tbody></table>"]
  end

(* Exercise typed conversion without relying on the grammar to enforce
   the table order, the column model or a complete description group. *)
val () =
  let
    open HTMLParser
    fun node tag children = Element (tag, [], children)
    val script = node "script" [Text ""]
    val template = node "template" []
    fun reject child =
      case fromParseTree (node "html" [node "head" [], node "body" [child]]) of
        NONE => ()
      | SOME _ => raise Fail "script-supporting siblings changed the content model"
  in List.app reject
       [node "table" [node "tfoot" [], script, node "tbody" []],
        node "table" [node "colgroup" [script]],
        node "table" [Element ("colgroup", [("span", "2")], [template])],
        node "dl" [node "dt" [], template], node "dl" [script, node "dd" []],
        node "dl" [node "div" [script]], node "button" [node "input" []]]
  end

(* Parsing source text and converting hand-built syntax trees must agree. *)
val () =
  let
    open HTMLParser
    fun reject source =
      let val input = TextIO.openString source
          val tree = parseStream input
          val () = TextIO.closeIn input
      in case tree of
           NONE => raise Fail ("syntax tree lost for " ^ source)
         | SOME parsed =>
             (case (fromParseTree parsed, fromString source) of
                (NONE, NONE) => ()
              | _ => raise Fail ("invalid content accepted in " ^ source))
      end
    val () = List.app reject
      ["<button><input type=\"hidden\"></button>",
       "<details><summary><div>A</div></summary></details>",
       "<audio src=a><source src=b></audio>", "<a><input type=hidden></a>"]
    fun accept source =
      case fromString source of SOME doc => ignore (HTMLPrint.toString doc)
                              | NONE => raise Fail ("unexpected rejection of " ^ source)
  in
    List.app accept
      ["<label for=x><input type=HIDDEN><input id=x></label>",
       "<label><input><template><input></template></label>",
       "<details><summary><h1>Intro</h1> text <h6>End</h6></summary></details>"]
  end

(* Representative attribute parsing and round trips across element kinds. *)
val () =
  let
    fun accept source =
      case HTMLParser.fromString source of
        NONE => raise Fail ("Rejected " ^ source)
      | SOME doc =>
          let val rendered = HTMLPrint.toString doc
          in case HTMLParser.fromString rendered of
               SOME doc' =>
                 if HTMLPrint.toString doc' = rendered then ()
                 else raise Fail ("Unstable attributes in " ^ source)
             | NONE => raise Fail ("Rejected rendered input " ^ source)
          end
  in
    List.app accept
      ["<body><a href=x target=_blank download=x ping=/p rel=next hreflang=en type=text/html " ^
       "referrerpolicy=no-referrer>x</a></body>",
       "<body><button command=show-modal commandfor=d form=f type=submit>Go</button>" ^
       "<dialog id=d open closedby=any></dialog></body>",
       "<body><div id=x class=a hidden dir=ltr inert inputmode=decimal data-key=1 " ^
       "aria-describedby=y role=group onclick=f() onwheel=g()></div></body>",
       "<body><img src=x alt=A srcset='x 2x' sizes=100vw crossorigin=anonymous usemap=#m ismap " ^
       "width=10 height=20 loading=lazy fetchpriority=high></body>",
       "<body><input type=text list=l name=n pattern=p placeholder=h required size=2 value=v>" ^
       "<input type=checkbox checked><input type=file accept=a multiple required>" ^
       "<input type=image alt=A src=s><input type=number min=1 max=3 step=1>" ^
       "<input type=radio name=n value=v checked></body>",
       "<head><link href=x rel=preload as=image imagesrcset='x 200w' imagesizes=100vw " ^
       "integrity=sha256-x></head><body></body>",
       "<head><meta charset=utf-8><meta http-equiv=refresh content=5 media=screen>" ^
       "<meta itemprop=color content=blue></head><body></body>",
       "<head><script src=x type=module async crossorigin=anonymous integrity=x " ^
       "referrerpolicy=no-referrer fetchpriority=high></script></head><body></body>",
       "<body><select multiple name=s size=2><option label=L value=v selected>X</option></select></body>",
       "<body><picture><source srcset='y 2x' type=text/plain media=screen sizes=10vw width=1 height=2>" ^
       "<img src=x alt=''></picture></body>",
       "<body><textarea name=t rows=2 cols=3 maxlength=5 minlength=1 placeholder=p wrap=hard></textarea></body>",
       "<body><video src=x poster=p preload=metadata autoplay playsinline loop muted controls " ^
       "width=1 height=2></video></body>"]
  end

(* Test omitted tags, context selection, and stable printing without wrappers. *)
val () =
  let
    fun expect (input, output) =
      let
        fun wrap content = "<body><template>" ^ content ^ "</template></body>"
        fun check source =
          case HTMLParser.fromString (wrap source) of
            SOME doc => if String.isSubstring (wrap output) (HTMLPrint.toString doc)
                        then () else raise Fail ("Changed template " ^ source)
          | NONE => raise Fail ("Rejected template " ^ source)
      in check input; check output end
  in
    List.app expect
      [("<dt>A<dt>B<dd>C", "<dt>A</dt><dt>B</dt><dd>C</dd>"),
       ("X<rt>x<rp>)", "X<rt>x</rt><rp>)</rp>"),
       ("<optgroup label=A><option>One<hr><option>Two",
        "<optgroup label=\"A\"><option>One</option></optgroup><hr><option>Two</option>"),
       ("<div><p>X</div>", "<div><p>X</p></div>"),
       ("<template><dd>A</template><dt>B", "<template><dd>A</dd></template><dt>B</dt>")]
  end
val () = List.app
  (fn s => case HTMLParser.fromString s of
             NONE => () | SOME _ => raise Fail ("Unexpected attribute or content accepted in " ^ s))
  ["<body><template><track src=x><source src=y></template>",
   "<body><template><source srcset=x><track src=y></template>",
   "<body><template><summary><p>X</p></summary></template>"]

