(* The interfaces must agree without opening any of the structures. *)
val () =
  let
    val paragraph : HTML.default_flow =
      HTML.P (HTMLAttrs.class "note", [HTML.TEXT "A & B"])
    val expected = "<p class=\"note\">A &amp; B</p>"
  in
    case paragraph of
      HTML.P (attrs, _) =>
        if HTMLAttrs.toList attrs = [("class", "note")] andalso
           HTMLPrint.render paragraph = expected
        then () else raise Fail "attribute and node type sharing"
    | _ => raise Fail "paragraph constructor"
  end

open HTML HTMLAttrs HTMLPrint
infix 6 %

(* Compare the entire document to catch ordering errors, incorrect escaping,
   and unexpected attributes in both head and body. *)
fun check (label, head, body, expectedHead, expectedBody) =
  let val expected = "<!DOCTYPE html>\n<html lang=\"en\"><head>" ^ expectedHead ^
                     "</head><body>" ^ expectedBody ^ "</body></html>\n"
      val actual = document "en" head body
  in
    if actual <> expected then raise Fail (label ^ "\nExpected " ^ expected ^ "Got " ^ actual)
    else case HTMLParser.fromString actual of
           SOME parsed => if HTMLPrint.toString parsed = expected then ()
                          else raise Fail ("Round trip changed " ^ label)
         | NONE => raise Fail ("Could not parse " ^ label)
  end

fun date () = TIME (noAttrs, "2025-03-24")
val line : default_flow = P (noAttrs, [date (), TEXT " & ", A (href "/", [TEXT "ML"])])
val box = DIV (noAttrs, [date (), line, UL (noAttrs, [LI (noAttrs, [TEXT "A"]), LI (noAttrs, [line])])])
val review : default_flow = A (noAttrs, [SPAN (noAttrs, [date (), IMG (src "photo.jpg" % alt "Jingmen")])])
val contact = DL (noAttrs, [descriptionPair (DT (noAttrs, [TEXT "Email"]), DD (noAttrs, [review]))])
val quote : default_flow = BLOCKQUOTE (noAttrs, [P (noAttrs, [I (noAttrs, [TEXT "A"]), B (noAttrs, [TEXT "B"])])])
val page = document "en" [TITLE (noAttrs, "Test")] [MAIN (noAttrs, [box, contact, FIGURE (noAttrs, NoCaption, [quote])])]
val detail : default_flow = A (noAttrs,
  [DIV (noAttrs, [H2 (noAttrs, [TEXT "More"]), P (noAttrs, [TEXT "Text"])]),
   UL (noAttrs, [LI (noAttrs, [date ()])]),
   DL (noAttrs, [descriptionPair (DT (noAttrs, [TEXT "When"]), DD (noAttrs, [date ()]))])])
(* A link preserves the content category and forbids interactive descendants. *)
val stamp : (phrasing_content, interactive_forbidden, outside_form) content = date ()
val caption : noninteractive_phrasing = SPAN (noAttrs, [stamp])
val linkedDate : default_phrasing = A (noAttrs, [caption])
val byline : (flow_content, interactive_allowed, outside_form) content = P (noAttrs, [linkedDate])

val () = List.app check
  [("linked date in a paragraph", [], [byline],
    "", "<p><a><span><time>2025-03-24</time></span></a></p>"),
   ("transparent link", [],
    [A (href "/post/", [H2 (noAttrs, [TEXT "Notes"]), P (noAttrs, [TEXT "A & B"])])],
    "", "<a href=\"/post/\"><h2>Notes</h2><p>A &amp; B</p></a>"),
   ("order and escaping", [],
    [A (class "nav" % href "/?a=1&b=2" % title "\"<&>", [TEXT "A&B"]),
     A (href "/" % class "nav", [TEXT "Home"])],
    "", "<a class=\"nav\" href=\"/?a=1&amp;b=2\" title=\"&quot;&lt;&amp;&gt;\">A&amp;B</a>" ^
        "<a href=\"/\" class=\"nav\">Home</a>"),
   ("metadata",
    [META utf8, META (content "A&B" % name "description"),
     LINK (hreflang "en" % rel "alternate" % href "/" % mimeType "text/html"),
     SCRIPT (defer % src "main.js")], [],
    "<meta charset=\"utf-8\"><meta content=\"A&amp;B\" name=\"description\">" ^
    "<link hreflang=\"en\" rel=\"alternate\" href=\"/\" type=\"text/html\">" ^
    "<script defer=\"\" src=\"main.js\"></script>", ""),
   ("common attributes", [],
    [TIME (id "day" % class "date" % lang "en" % datetime "2025-03-24" % hidden, "March 24")],
    "", "<time id=\"day\" class=\"date\" lang=\"en\" datetime=\"2025-03-24\" hidden=\"\">March 24</time>")]

(* Signed integers use HTML's minus sign, even on attributes with a fallback. *)
val () = check ("negative dimensions", [], [IMG (src "a" % alt "" % width ~1 % height ~2)],
  "", "<img src=\"a\" alt=\"\" width=\"-1\" height=\"-2\">")

(* The tree keeps the original text. Only the renderer escapes it. *)
val () =
  case TEXT "A & B" of
    TEXT s =>
      if s = "A & B" andalso render (P (noAttrs, [TEXT s])) = "<p>A &amp; B</p>"
      then () else raise Fail "text escaping"
  | _ => raise Fail "text node"

(* Rebuild a block without losing the interactive policy of its children. *)
fun promote (P args) = H2 args
  | promote node = node

fun promoteInsideLink (A (attrs, children)) = A (attrs, map promote children)
  | promoteInsideLink node = node

fun bold (I args) = B args
  | bold node = node

val paragraph : default_flow = P (class "note" % id "first",
  [TEXT "Read ", A (href "/", [TEXT "A & B"])])
val card : default_flow = A (href "/post/" % class "card",
  [P (lang "en", [TEXT "Notes"]), DIV (noAttrs, [P (noAttrs, [TEXT "Text"])])])
val rows : default_flow list = map (fn children => P (class "row", children))
  [[TEXT "One"], [A (noAttrs, [TEXT "Two"])]]

val () = List.app check
  [("paragraph to heading", [], [promote paragraph],
    "", "<h2 class=\"note\" id=\"first\">Read <a href=\"/\">A &amp; B</a></h2>"),
   ("replace a child of a transparent link", [], [promoteInsideLink card],
    "", "<a href=\"/post/\" class=\"card\"><h2 lang=\"en\">Notes</h2><div><p>Text</p></div></a>")]

val () =
  if attributes paragraph = [("class", "note"), ("id", "first")] andalso
     attributes card = [("href", "/post/"), ("class", "card")] andalso
     attributes (PRE (id "example", [])) = [("id","example")] andalso
     attributes (CODE (class "language-sml", [])) = [("class","language-sml")] andalso
     attributes (IMG (alt "" % src "x")) = [("alt", ""), ("src", "x")] andalso
     headAttributes (META utf8) = [("charset", "utf-8")]
  then () else raise Fail "attribute inspection"

val greeting = P (noAttrs, [TEXT "Hello"])
val () = check ("direct constructor and pattern", [],
  [promote greeting, A (noAttrs, [promote greeting])],
  "", "<h2>Hello</h2><a><h2>Hello</h2></a>")

(* Changing the grouping must preserve both checks and output order. *)
val () = check ("attribute groups", [],
  [IMG ((class "cover" % alt "A") % (src "a.jpg" % width 320)),
   P (noAttrs % title "Hello" % noAttrs, [])],
  "", "<img class=\"cover\" alt=\"A\" src=\"a.jpg\" width=\"320\"><p title=\"Hello\"></p>")

(* Transform list items while preserving attributes and script-supporting children. *)
fun renameTitle (TITLE (attrs, _)) = TITLE (attrs, "A & B")
  | renameTitle node = node
fun promoteItem (LI (attrs, children)) =
  LI (attrs, map promote children)
  | promoteItem other = other
fun promoteDefinition (DD (attrs, children)) = DD (attrs, map promote children)

val () = check ("head and lists",
  [renameTitle (TITLE (lang "en", "Old"))],
  [UL (noAttrs, [promoteItem (LI (id "item", [P (noAttrs, [TEXT "One"])]))]),
   DL (noAttrs, [descriptionPair (DT (noAttrs, [TEXT "A&B"]), promoteDefinition (DD (noAttrs, [P (noAttrs, [TEXT "Two"])])))])],
  "<title lang=\"en\">A &amp; B</title>",
  "<ul><li id=\"item\"><h2>One</h2></li></ul><dl><dt>A&amp;B</dt><dd><h2>Two</h2></dd></dl>")

val () =
  case (toHtmlNode "<p>x</p>", svgIcon "<svg/>", nothing, fragment [TEXT "&"]) of
    (RAW raw, RAW_SVG svg, FRAGMENT [], FRAGMENT [child]) =>
      if rawString raw = "<p>x</p>" andalso svgString svg = "<svg/>" andalso
         render child = "&amp;" andalso
         render (fragment [toHtmlNode "<p>x</p>", nothing, BUTTON (noAttrs, [svgIcon "<svg/>"])]) =
           "<p>x</p><button><svg/></button>"
      then () else raise Fail "fragment rendering"
  | _ => raise Fail "fragment pattern"

(* Image sources, descriptors, fallback order and the interaction policy. *)
val () = List.app check
  [("source alternatives", [],
    [IMG (alt "" % srcset "one.jpg 1x, two.jpg 2x"),
     IMG (srcset "a.jpg 480w, b.jpg 1080w" % sizes "80vw" % src "a.jpg" % alt "A & B"),
     IMG (src "one.jpg" % alt "" % srcset "two.jpg 2x")],
    "", "<img alt=\"\" srcset=\"one.jpg 1x, two.jpg 2x\">" ^
        "<img srcset=\"a.jpg 480w, b.jpg 1080w\" sizes=\"80vw\" src=\"a.jpg\" alt=\"A &amp; B\">" ^
        "<img src=\"one.jpg\" alt=\"\" srcset=\"two.jpg 2x\">"),
   ("maps and coordinates", [],
    [A (href "map", [SPAN (noAttrs, [IMG (src "a" % alt "Map" % isMap)])]),
     IMG (useMap "#park" % src "park.svg" % alt "Park"),
     MAP (name "park" % id "park",
       [AREA (href "a" % target "_self", "A & B", Rect (~5, 1, 20, 30)),
        AREA (href "b" % rel "next", "B", Circle (20, 20, 10)),
        INERT_AREA (noAttrs, Polygon [(0, 0), (1, 0), (1, 1)]),
        AREA (href "/", "Home", Default)])],
    "", "<a href=\"map\"><span><img src=\"a\" alt=\"Map\" ismap=\"\"></span></a>" ^
        "<img usemap=\"#park\" src=\"park.svg\" alt=\"Park\"><map name=\"park\" id=\"park\">" ^
        "<area href=\"a\" target=\"_self\" alt=\"A &amp; B\" shape=\"rect\" coords=\"-5,1,20,30\">" ^
        "<area href=\"b\" rel=\"next\" alt=\"B\" shape=\"circle\" coords=\"20,20,10\">" ^
        "<area shape=\"poly\" coords=\"0,0,1,0,1,1\"><area href=\"/\" alt=\"Home\" shape=\"default\"></map>")]


val () =
  if headAttributes (MODULE_SCRIPT (src "module.js")) = [("type","module"), ("src","module.js")]
     andalso attributes (BODY_SCRIPT (IMPORT_MAP (noAttrs, "{}"))) = [("type","importmap")]
     andalso attributes (PICTURE (id "cover", [], src "cover" % alt "")) = [("id","cover")]
  then () else raise Fail "media attribute inspection"

fun invalid label f =
  (ignore (f ()); raise Fail ("Expected InvalidHTML for " ^ label))
  handle InvalidHTML _ => ()

(* Keep attribute values intact, including values a browser can ignore. *)
fun roundTrip (label, write) =
  let val actual = write ()
      val full = String.isPrefix "<!DOCTYPE" actual
      val source = if full then actual else "<body>" ^ actual ^ "</body>"
  in case HTMLParser.fromString source of
       NONE => raise Fail ("Rejected " ^ label ^ ": " ^ actual)
     | SOME (doc as HTML (_, _, BODY (_, nodes))) =>
         if (if full then toString doc else render (FRAGMENT nodes)) = actual
         then () else raise Fail ("Changed " ^ label ^ ": " ^ actual)
  end

val () = List.app (fn text => roundTrip (text, fn () => render (IMG (srcset text % alt ""))))
  ["", "a 2px", "a 1x, b 1.0x", "a 2x 3x", "a 1x,", ", a"]
val () = ignore (render (IMG (srcset "data:image/png;base64,abc 1x, two .5x, three 1e1x" % alt "")))
val () = ignore (render (BODY_SCRIPT (INLINE_SCRIPT (noAttrs, "<!-- ok --> x < y;"))))

val () = List.app roundTrip
  [("blank src", fn () => render (IMG (src "  " % alt ""))),
   ("missing sizes", fn () => render (IMG (srcset "a 100w" % alt ""))),
   ("ambiguous source", fn () => render (PICTURE (noAttrs, [SOURCE (srcset "a")], srcset "b" % alt ""))),
   ("script in fallback", fn () => render (NOSCRIPT (noAttrs, [BODY_SCRIPT (SCRIPT (src "a.js"))])))]

val () = List.app (fn (label, f) => invalid label f)
  [("nested fallback", fn () => render (NOSCRIPT (noAttrs, [NOSCRIPT (noAttrs, [])]))),
   ("bad MIME", fn () => document "en" [DATA_BLOCK (noAttrs, "module", "")] []),
   ("script end tag", fn () => document "en" [INLINE_SCRIPT (noAttrs, "let s = '</ScRiPt >'")] []),
   ("style end tag", fn () => document "en" [STYLE (noAttrs, "</style>")] [])]

(* Every document goes through both the printer and the typed parser. *)
val () = List.app check
  [("emphasis and annotation", [],
    [P (noAttrs, [EM (class "stress", [TEXT "A ", STRONG (noAttrs, [TEXT "B & C"])]),
                  SMALL (noAttrs, [S (noAttrs, [TEXT "old"])]),
                  U (noAttrs, [MARK (noAttrs, [TEXT "word"])]),
                  TEXT "x", SUB (noAttrs, [TEXT "i"]), SUP (noAttrs, [TEXT "2"])])],
    "", "<p><em class=\"stress\">A <strong>B &amp; C</strong></em><small><s>old</s></small>" ^
        "<u><mark>word</mark></u>x<sub>i</sub><sup>2</sup></p>"),
   ("citations and terms", [],
    [DFN (id "ml", [ABBR (title "Standard ML", [TEXT "SML"])]),
     Q (cite "/source?a=1&b=2", [EM (noAttrs, [TEXT "words"])]), CITE (noAttrs, [TEXT "Source"]),
     DATA (class "price" % value "5" % title "USD", [TEXT "$5"]),
     TIME_WITH_CONTENT (datetime "2025-03-24", [STRONG (noAttrs, [TEXT "March 24"])])],
    "", "<dfn id=\"ml\"><abbr title=\"Standard ML\">SML</abbr></dfn>" ^
        "<q cite=\"/source?a=1&amp;b=2\"><em>words</em></q><cite>Source</cite>" ^
        "<data class=\"price\" value=\"5\" title=\"USD\">$5</data>" ^
        "<time datetime=\"2025-03-24\"><strong>March 24</strong></time>"),
   ("edits inherit the surrounding category", [],
    [INS (cite "/r1" % datetime "2026-01-02", [P (noAttrs, [TEXT "Added"])]),
     P (noAttrs, [DEL (datetime "2026-01-02" % cite "/r2", [EM (noAttrs, [TEXT "old"])]),
                  INS (noAttrs, [A (href "/", [TEXT "new"])])])],
    "", "<ins cite=\"/r1\" datetime=\"2026-01-02\"><p>Added</p></ins>" ^
        "<p><del datetime=\"2026-01-02\" cite=\"/r2\"><em>old</em></del>" ^
        "<ins><a href=\"/\">new</a></ins></p>"),
   ("ruby readings and fallback", [],
    [A (href "/", [RUBY (lang "zh", [
       TEXT "A", RT (noAttrs, [EM (noAttrs, [TEXT "one"])]),
       fragment [TEXT "B", RP (noAttrs, "<"), RT (noAttrs, [TEXT "two"]), RP (noAttrs, ">")]])])],
    "", "<a href=\"/\"><ruby lang=\"zh\">A<rt><em>one</em></rt>" ^
        "B<rp>&lt;</rp><rt>two</rt><rp>&gt;</rp></ruby></a>")]

val () =
  let
    val source : default_flow = STRONG (id "name", [EM (noAttrs, [TEXT "A"])])
    fun soften (STRONG args) = EM args | soften node = node
  in if attributes source = [("id","name")] andalso
        attributes (DATA (value "1", [])) = [("value","1")] andalso
        render (soften source) = "<em id=\"name\"><em>A</em></em>"
     then () else raise Fail "text-level transformation"
  end

val () = List.app roundTrip
  [("automatic override", fn () => render (BDO (dir AutoDirection, []))),
   ("empty ruby", fn () => render (RUBY (noAttrs, [])))]

(* Keep the HTML4 table_data, tr, th_or_td and optgroup_or_option shapes.
   Check complete output, including the results of parsing it again. *)
val () = List.app check
  [("regions, headings and lists",
    [Head_BASE (href "/assets/" % target "_self")],
    [HGROUP (noAttrs, [GROUP_P (noAttrs, [TEXT "Before"])], HEADING (Level4, noAttrs, [TEXT "Heading"]), []),
     H5 (noAttrs, [TEXT "Five"]), H6 (noAttrs, [TEXT "Six"]), HR noAttrs,
     ADDRESS (noAttrs, [TEXT "Home"]), SEARCH (noAttrs, [INPUT (inputType Search)]),
     OL (start ~2 % reversed % listType UpperRoman, [LI (noAttrs, [TEXT "Entry"])]),
     MENU (noAttrs, [LI (noAttrs, [BUTTON (noAttrs, [TEXT "Select"])])])],
    "<base href=\"/assets/\" target=\"_self\">",
    "<hgroup><p>Before</p><h4>Heading</h4></hgroup><h5>Five</h5><h6>Six</h6><hr>" ^
    "<address>Home</address><search><input type=\"search\"></search>" ^
    "<ol start=\"-2\" reversed=\"\" type=\"I\"><li>Entry</li></ol>" ^
    "<menu><li><button>Select</button></li></menu>"),
   ("table", [],
    [TABLE (noAttrs,
       {caption=SOME (CAPTION (noAttrs, [TEXT "Data"])), columns=[COLGROUP (noAttrs, [span 2])],
        head=SOME (THEAD (noAttrs, [TR (noAttrs, [TH (scope Col % colSpan 2, [TEXT "Heading"])])])),
        bodies=[TBODY (noAttrs, [TR (noAttrs, [TD (rowSpan 0, [TEXT "1"]), TD (noAttrs, [P (noAttrs, [TEXT "2"])])])])],
        foot=SOME (TFOOT (noAttrs, [TR (noAttrs, [TD (colSpan 2, [TEXT "3"])])]))}),
     TABLE (noAttrs,
       {caption=NONE, columns=[COL (span 1)], head=NONE,
        bodies=[TBODY (noAttrs, [TR (noAttrs, [TD (noAttrs, [])])])], foot=NONE})],
    "", "<table><caption>Data</caption><colgroup><col span=\"2\"></colgroup>" ^
        "<thead><tr><th scope=\"col\" colspan=\"2\">Heading</th></tr></thead>" ^
        "<tbody><tr><td rowspan=\"0\">1</td><td><p>2</p></td></tr></tbody>" ^
        "<tfoot><tr><td colspan=\"2\">3</td></tr></tfoot></table>" ^
        "<table><col span=\"1\"><tbody><tr><td></td></tr></tbody></table>"),
   ("select and datalist", [],
    [SELECT_WITH_BUTTON (name "language",
       SELECT_BUTTON (noAttrs, [SELECTEDCONTENT noAttrs]),
       [OPTION (value "ml" % selected, [TEXT "ML"]), SELECT_HR noAttrs,
        OPTGROUP (label "Other" % disabled, [OPTION (value "js", [TEXT "JS"])])]),
     INPUT (listId "languages"),
     DATALIST (id "languages", [OPTION (value "ML", [])]),
     DATALIST_WITH_CONTENT (noAttrs, [EM (noAttrs, [TEXT "Fallback"])])],
    "", "<select name=\"language\"><button><selectedcontent></selectedcontent></button>" ^
        "<option value=\"ml\" selected=\"\">ML</option><hr>" ^
        "<optgroup label=\"Other\" disabled=\"\"><option value=\"js\">JS</option></optgroup></select>" ^
        "<input list=\"languages\"><datalist id=\"languages\"><option value=\"ML\"></option></datalist>" ^
        "<datalist><em>Fallback</em></datalist>")]

val () = List.app roundTrip
  [("empty base", fn () => document "en" [Head_BASE noAttrs] []),
   ("duplicate base", fn () => document "en" [Head_BASE (href "/"), Head_BASE (href ".")] []),
   ("bad colspan", fn () => render (TABLE (noAttrs,
      {caption=NONE, columns=[], head=NONE, bodies=[TBODY (noAttrs, [TR (noAttrs, [TD (colSpan 0, [])])])], foot=NONE}))),
   ("missing srclang", fn () => render (VIDEO (noAttrs, [TRACK (src "en")], [])))]

val () =
  let fun term node = render (DL (noAttrs, [descriptionPair
            (DT_FLOW (noAttrs, [DIV (noAttrs, [node])]), DD (noAttrs, []))]))
  in
    List.app (fn node => roundTrip ("term descendant", fn () => term node))
      [H1 (noAttrs, []), H6 (noAttrs, []), HGROUP (noAttrs, [], HEADING (Level4, noAttrs, []), []),
       ARTICLE (noAttrs, []), ASIDE (noAttrs, []), NAV (noAttrs, []), SECTION (noAttrs, []),
       HEADER (noAttrs, []), FOOTER (noAttrs, []), A (href "/", [H2 (noAttrs, [])]),
       UL (noAttrs, [LI (noAttrs, [HEADER (noAttrs, [])])])]
  end

val () = List.app check
  [("labels and different control types", [],
    [LABEL (labelFor "keep",
       [STRONG (noAttrs, [TEXT "Keep"]), TEXT " ",
        SPAN (noAttrs, [INPUT (id "keep" % inputType Checkbox % checked % inputValue (Input.text "yes"))])]),
     LABEL (noAttrs, [INPUT (inputType Hidden % inputValue (Input.text "a")), INPUT (inputType Radio % name "r")]),
     INPUT (inputType Radio % name "r"),
     INPUT (inputType File % accept "image/*" % multiple % required),
     INPUT (inputType Email % multiple % pattern ".+@example.org" % inputSize 25),
     INPUT (inputType Number % min (Input.integer ~1) % max (Input.integer 5) %
            step "0.5" % inputValue (Input.integer 1)),
     INPUT (inputType DateTimeLocal % step "any"),
     IMAGE_INPUT (src "go.png" % alt "Go" % inputName "go" % width 32)],
    "", "<label for=\"keep\"><strong>Keep</strong> <span>" ^
        "<input id=\"keep\" type=\"checkbox\" checked=\"\" value=\"yes\"></span></label>" ^
        "<label><input type=\"hidden\" value=\"a\"><input type=\"radio\" name=\"r\"></label>" ^
        "<input type=\"radio\" name=\"r\">" ^
        "<input type=\"file\" accept=\"image/*\" multiple=\"\" required=\"\">" ^
        "<input type=\"email\" multiple=\"\" pattern=\".+@example.org\" size=\"25\">" ^
        "<input type=\"number\" min=\"-1\" max=\"5\" step=\"0.5\" value=\"1\">" ^
        "<input type=\"datetime-local\" step=\"any\">" ^
        "<input type=\"image\" src=\"go.png\" alt=\"Go\" name=\"go\" width=\"32\">")]

val () = List.app (fn (kind, keyword) =>
  check (keyword, [], [INPUT (inputType kind)], "", "<input type=\"" ^ keyword ^ "\">"))
  [(Hidden,"hidden"), (Text,"text"), (Search,"search"), (Tel,"tel"), (Url,"url"), (Email,"email"),
   (Password,"password"), (Date,"date"), (Month,"month"), (Week,"week"), (Time,"time"),
   (DateTimeLocal,"datetime-local"), (Number,"number"), (Range,"range"), (Color,"color"),
   (Checkbox,"checkbox"), (Radio,"radio"), (ButtonInput,"button"), (File,"file"), (SubmitInput,"submit"), (ResetInput,"reset")]
val () = check ("button input", [], [INPUT (inputType ButtonInput % inputValue (Input.text "Go"))],
                "", "<input type=\"button\" value=\"Go\">")

local
  open Calendar.Month
  fun day (year, month, day) = Calendar.Date.date {year=year, month=month, day=day}
  fun month (year, month) = Calendar.Date.fromYearMonth {year=year, month=month}
  fun clock (hour, minute, second) =
    Calendar.TimeOfDay.time {hour=hour, minute=minute, second=second}
  val leapDay = day (2024, Feb, 29)
  val {min = first, max = last} = Calendar.Date.bounds (Calendar.Date.fromYear 2024)
  val noon = clock (12, 0, 0)
in
(* The format check spans both sides of inputType, including grouped % expressions.
   Both week bounds fall in a different calendar year from their ISO week year. *)
val () = check ("input types and field order", [],
  [INPUT (inputValue (Input.text "<q>")),
   BUTTON (inputValue (Input.text "ok"), []),
   INPUT (inputValue (Input.date leapDay) % name "birthday" %
          (min (Input.date first) % inputType Date) % max (Input.date last)),
   INPUT (min (Input.month (month (2001, Jan))) % max (Input.month (month (2001, Jun))) %
          inputValue (Input.month (month (2001, Apr))) % inputType Month),
   INPUT (inputType Week % (min (Input.week (day (2019, Dec, 30))) %
          max (Input.week (day (2021, Jan, 1)))) % inputValue (Input.week (day (2020, Jan, 30)))),
   INPUT (inputType Time % inputValue (Input.time (clock (11, 15, 0)))),
   INPUT (inputValue (Input.dateTimeLocal {date=first, time=noon}) % inputType DateTimeLocal),
   INPUT (min (Input.integer ~1) % inputType Range % inputValue (Input.number 0.5) %
          max (Input.integer 2)),
   INPUT (inputType Number % inputValue (Input.number ~1.25)),
   INPUT (inputValue (Input.rgb (0wx0F, 0wxAB, 0w0)) % colorSpace LimitedSRGB % inputType Color)], "",
  "<input value=\"&lt;q&gt;\"><button value=\"ok\"></button>" ^
  "<input value=\"2024-02-29\" name=\"birthday\" min=\"2024-01-01\" type=\"date\" max=\"2024-12-31\">" ^
  "<input min=\"2001-01\" max=\"2001-06\" value=\"2001-04\" type=\"month\">" ^
  "<input type=\"week\" min=\"2020-W01\" max=\"2020-W53\" value=\"2020-W05\">" ^
  "<input type=\"time\" value=\"11:15\"><input value=\"2024-01-01T12:00\" type=\"datetime-local\">" ^
  "<input min=\"-1\" type=\"range\" value=\"0.5\" max=\"2\"><input type=\"number\" value=\"-1.25\">" ^
  "<input value=\"#0FAB00\" colorspace=\"limited-srgb\" type=\"color\">")


val () = invalid "year zero" (fn () => Input.date (day (0, Jan, 1)))
val () = invalid "leap second" (fn () => Input.time (clock (23, 59, 60)))
val () = invalid "local date in year zero"
  (fn () => Input.dateTimeLocal {date=day (0, Jan, 1), time=noon})

end

val () = List.app (fn (label, node) => roundTrip (label, fn () => render node))
  [("bad step", INPUT (inputType Number % step "0")),
   ("orphan selection", BUTTON (noAttrs, [SELECTEDCONTENT noAttrs])),
   ("two defaults in groups", SELECT (noAttrs, [OPTION (selected, []),
       SELECT_DIV (noAttrs, [OPTGROUP (label "More", [OPTION (selected, [])])])])),
   ("overlap", TABLE (noAttrs,
      {caption=NONE, columns=[], head=NONE,
       bodies=[TBODY (noAttrs,
         [TR (noAttrs, [TD (noAttrs, []), TD (rowSpan 2, [])]),
          TR (noAttrs, [TD (colSpan 2, [])])])],
       foot=NONE}))]

(* The browser still handles color values and reversed numeric ranges. *)
val () = check ("input strings survive browser fallback", [],
  [INPUT (inputType Color % inputValue (Input.cssColor "#12")),
   INPUT (inputType Number % min (Input.integer 5) % max (Input.integer 2) % step "0")], "",
  "<input type=\"color\" value=\"#12\"><input type=\"number\" min=\"5\" max=\"2\" step=\"0\">")

val () = check ("control attributes on either side of type", [],
  [INPUT (checked % name "on" % inputType Checkbox),
   INPUT (multiple % (name "files" % inputType File) % accept "image/*"),
   INPUT (multiple % inputType Email % required % pattern ".+"),
   INPUT (step "60" % inputType Time % readOnly),
   INPUT (colorSpace DisplayP3 % inputType Color % alpha),
   INPUT (pattern "a" % inputSize 3 % maxLength 4 % required),
   SELECT (multiple, [])],
  "", "<input checked=\"\" name=\"on\" type=\"checkbox\">" ^
      "<input multiple=\"\" name=\"files\" type=\"file\" accept=\"image/*\">" ^
      "<input multiple=\"\" type=\"email\" required=\"\" pattern=\".+\">" ^
      "<input step=\"60\" type=\"time\" readonly=\"\">" ^
      "<input colorspace=\"display-p3\" type=\"color\" alpha=\"\">" ^
      "<input pattern=\"a\" size=\"3\" maxlength=\"4\" required=\"\"><select multiple=\"\"></select>")

(* A control can be shared across form boundaries. A template starts a
   separate tree even inside a form, a list or a link. *)
val () =
  let
    val field : (interactive_allowed, 'form_context) flow_node = INPUT noAttrs
    val controls : (interactive_allowed, inside_form) flow_node list =
      [DIV (noAttrs, [field, A (href "/", [TEXT "Help"])]),
       BUTTON (noAttrs, [TEXT "Save"])]
    val () = case FORM (noAttrs, [field]) of
        FORM (_, [control]) =>
          if render control = "<input>" then () else raise Fail "render form child"
      | _ => raise Fail "extract form child"
    fun rebuild (FORM (attrs, children)) = FORM (attrs, map promote children)
      | rebuild node = node
  in
    check ("form contexts", [],
      [field, rebuild (FORM (id "first", P (noAttrs, [TEXT "Title"]) :: controls)),
       FORM (noAttrs, [TEMPLATE (noAttrs, FLOW [FORM (noAttrs, [field])]),
                       UL (noAttrs, [LIST_TEMPLATE (noAttrs, FLOW [FORM (noAttrs, [])])])]),
       A (href "/", [FORM (noAttrs, [DIV (noAttrs, [TEXT "Details"])])])], "",
      "<input><form id=\"first\"><h2>Title</h2><div><input><a href=\"/\">Help</a></div>" ^
      "<button>Save</button></form><form><template><form><input></form></template>" ^
      "<ul><template><form></form></template></ul></form>" ^
      "<a href=\"/\"><form><div>Details</div></form></a>")
  end

val () = List.app (fn (label, node) => roundTrip (label, fn () => render node))
  [("missing label target", LABEL (labelFor "q", [])),
   ("hidden target", FRAGMENT [LABEL (labelFor "q", []), INPUT (id "q" % inputType Hidden)]),
   ("cross-tree reference", FRAGMENT [TEMPLATE (noAttrs, FLOW [INPUT (id "q")]), LABEL (labelFor "q", [])]),
   ("no placeholder", SELECT (required, []))]

(* Record order cannot change the order of the rendered sections. *)
val () = check ("table sections in document order", [],
  [TABLE (id "ordered",
     {foot=SOME (TFOOT (noAttrs, [])), bodies=[TBODY (noAttrs, []), TBODY (id "more", [])],
      head=SOME (THEAD (noAttrs, [])), columns=[], caption=SOME (CAPTION (noAttrs, [TEXT "A"]))}),
   TABLE (noAttrs, {caption=NONE, columns=[], head=NONE, bodies=[], foot=NONE})],
  "", "<table id=\"ordered\"><caption>A</caption><thead></thead><tbody></tbody>" ^
      "<tbody id=\"more\"></tbody><tfoot></tfoot></table><table></table>")

val () = check ("typed table fragments in templates",
  [Head_TEMPLATE (id "row", ROWS [TR (noAttrs, [TD (noAttrs, [TEXT "A & B"])])])],
  [TABLE (noAttrs,
     {caption=NONE, columns=[], head=NONE,
      bodies=[TBODY (noAttrs,
        [ROW_TEMPLATE (noAttrs, ROWS [TR (noAttrs, [TH (scope Row, [])])]),
         TR (noAttrs, [CELL_TEMPLATE (noAttrs, CELLS [TD (colSpan 2, [])]),
                       CELL_SCRIPT (INLINE_SCRIPT (noAttrs, "cell()"))]),
         ROW_SCRIPT (SCRIPT (src "table.js"))])],
      foot=NONE}),
   TEMPLATE (noAttrs, TABLE_PARTS
     {caption=NONE, columns=[COLGROUP_SPAN (span 2)], head=NONE,
      bodies=[TBODY (noAttrs, [])], foot=SOME (TFOOT (noAttrs, []))})],
  "<template id=\"row\"><tr><td>A &amp; B</td></tr></template>",
  "<table><tbody><template><tr><th scope=\"row\"></th></tr></template>" ^
  "<tr><template><td colspan=\"2\"></td></template><script>cell()</script></tr>" ^
  "<script src=\"table.js\"></script></tbody></table>" ^
  "<template><colgroup span=\"2\"></colgroup><tbody></tbody><tfoot></tfoot></template>")

(* Each group is independent. Siblings and template contents get their own context. *)
val () = check ("independent descendant exclusions", [],
  [HEADER (id "heading",
     [DIV (noAttrs, [DFN (class "term", [PROGRESS (max (Input.integer 5),
       [AUDIO (controls, [], [TEXT "Audio"])])])])]),
   FOOTER (class "notes",
     [VIDEO (src "v", [], [PROGRESS (noAttrs, [DFN (noAttrs, [TEXT "Wait"])])])]),
   DFN (noAttrs, [TEXT "Next"]), PROGRESS (noAttrs, []), AUDIO (noAttrs, [], [])],
  "", "<header id=\"heading\"><div><dfn class=\"term\"><progress max=\"5\">" ^
      "<audio controls=\"\">Audio</audio></progress></dfn></div></header>" ^
      "<footer class=\"notes\"><video src=\"v\"><progress><dfn>Wait</dfn></progress>" ^
      "</video></footer><dfn>Next</dfn><progress></progress><audio></audio>")

val () = check ("one exclusion passes through another", [],
  [FORM (noAttrs, [HEADER (noAttrs, [A (href "/", [VIDEO (src "x", [],
     [DFN (noAttrs, [fragment [TEXT "X", PROGRESS (noAttrs, [])]])])])])]),
   LABEL (noAttrs, [PROGRESS (noAttrs, [DFN (noAttrs, [TEXT "Y"])])])],
  "", "<form><header><a href=\"/\"><video src=\"x\"><dfn>X<progress></progress></dfn>" ^
      "</video></a></header></form><label><progress><dfn>Y</dfn></progress></label>")

val () = check ("template list items and options",
  [Head_TEMPLATE (noAttrs, ITEMS [LI (noAttrs, [TEXT "A"])])],
  [TEMPLATE (noAttrs, OPTIONS [OPTION (noAttrs, [TEXT "A"])]),
   TEMPLATE (noAttrs, ITEMS [LIST_SCRIPT (INLINE_SCRIPT (noAttrs, "init()")),
     LI (itemValue 3, [TEXT "Third"]), LIST_TEMPLATE (noAttrs, OPTIONS [OPTION (noAttrs, [])])]),
   SELECT (noAttrs, [OPTION (noAttrs, [TEXT "A"]), SELECT_SCRIPT (INLINE_SCRIPT (noAttrs, "")),
     SELECT_TEMPLATE (noAttrs, OPTIONS [OPTION (value "b", [TEXT "B"])])])],
  "<template><li>A</li></template>",
  "<template><option>A</option></template>" ^
  "<template><script>init()</script><li value=\"3\">Third</li>" ^
  "<template><option></option></template></template>" ^
  "<select><option>A</option><script></script><template><option value=\"b\">B</option></template></select>")


val () = check ("local label targets and unmodified IDs", [],
  [P (id "hello world", [TEXT "X"]),
   LABEL (labelFor "two words",
     [INPUT (inputType Hidden), SPAN (noAttrs, [INPUT (id "two words")]),
      TEMPLATE (noAttrs, FLOW [INPUT noAttrs, INPUT noAttrs])]),
   LABEL (noAttrs, [INPUT noAttrs]), LABEL (labelFor "elsewhere", [])],
  "", "<p id=\"hello world\">X</p><label for=\"two words\"><input type=\"hidden\">" ^
      "<span><input id=\"two words\"></span><template><input><input></template></label>" ^
      "<label><input></label><label for=\"elsewhere\"></label>")

val () = check ("keyboard access and dynamic attributes", [],
  [DIV (id "note one" % tabIndex ~1 % aria "keyshortcuts" "a&b" % ariaExpanded true %
        dataAttr "page" "1" % on "click" "show(\"a&b\")", [TEXT "X"])], "",
  "<div id=\"note one\" tabindex=\"-1\" aria-keyshortcuts=\"a&amp;b\" aria-expanded=\"true\"" ^
  " data-page=\"1\" onclick=\"show(&quot;a&amp;b&quot;)\">X</div>")
val () = roundTrip ("global attributes", fn () =>
  toString (HTML (lang "en", HEAD (noAttrs, []), BODY (bodyEvent "afterprint" "reset()", [
    DIV (accessKey "x" % autoCapitalize "words" % autoCorrect false % contentEditable "plaintext-only" %
         customElementRegistry % draggable false % enterKeyHint "go", []),
    DIV (headingOffset 2 % headingReset %
         inert % inputMode "decimal" % is "fancy-block" % itemId "item" % itemProp "summary" %
         itemRef "ref" % itemScope % itemType "urn:note", []),
    DIV (popover "auto" % style "width: 50%" % spellCheck false %
         translate true % writingSuggestions false % ariaHidden true, []),
    DIALOG (isOpen % closedBy "any", [TEXT "Hello"])]))))
val () = roundTrip ("MathML root attributes", fn () =>
  render (MATH (scriptLevel "+1" % mathColor "navy" % mathSize "1em" % mathBackground "white" %
                intent "amount" % arg "cash" % dataAttr "id" "3" % tabIndex 0, [MathML.MN "2"])))
val () = List.app (fn write => invalid "invalid extra attribute" write)
  [fn () => render (P (dataAttr "x onload" "bad", [])),
   fn () => render (P (on "afterprint" "bad", [])),
   fn () => render (P (inert % inert, []))]

(* Fragments retain the children that will be inserted, with no synthetic parent. *)
val () = roundTrip ("template insertion contexts", fn () =>
  document "en"
    [Head_TEMPLATE (noAttrs, HEAD_PARTS
       [TITLE (noAttrs, "A & B"), META (name "description" % content "sample"),
        LINK (href "theme.css" % rel "stylesheet"), STYLE (noAttrs, "p { color: navy }")])]
    [TEMPLATE (noAttrs, SELECT_PARTS
       [OPTGROUP (label "A", [OPTION (value "x", [TEXT "X"])]), SELECT_HR noAttrs,
        SELECT_DIV (noAttrs, [OPTION (noAttrs, [TEXT "Y"])])]),
     TEMPLATE (noAttrs, DESCRIPTION_PARTS
       [TERM (DT (noAttrs, [TEXT "Term"])), TERM (DT_FLOW (noAttrs, [P (noAttrs, [TEXT "Alias"])])),
        DESCRIPTION_SUPPORT (SUPPORT_SCRIPT (INLINE_SCRIPT (noAttrs, "f()"))),
        DESCRIPTION (DD (noAttrs, [TEXT "Explanation"]))]),
     TEMPLATE (noAttrs, DESCRIPTION_PARTS [DESCRIPTION (DD (noAttrs, [TEXT "One side"]))]),
     TEMPLATE (noAttrs, RUBY_PARTS [TEXT "\229\173\151", RP (noAttrs, "("), RT (noAttrs, [TEXT "zi"]), RP (noAttrs, ")")]),
     TEMPLATE (noAttrs, PICTURE_SOURCES
       [SOURCE (srcset "art.webp" % media "screen"), PICTURE_TEMPLATE (noAttrs, FLOW [])]),
     TEMPLATE (noAttrs, MEDIA_PARTS ([MEDIA_SOURCE (src "movie.mp4")], [TRACK (src "captions.vtt")])),
     TEMPLATE (noAttrs, SUMMARY_PART (SUMMARY (noAttrs, [H2 (noAttrs, [TEXT "Open"])]))),
     TEMPLATE (noAttrs, LEGEND_PART (LEGEND (noAttrs, [STRONG (noAttrs, [TEXT "Contact"])]))),
     TEMPLATE (noAttrs, FIGCAPTION_PART (class "caption", [TEXT "Caption"]))])


(* Representative coverage for typed descriptions, scripts and media. *)
val () = check ("description groups", [],
  [DL (class "terms",
     [{terms=(DT (noAttrs, [TEXT "HTML"]), [DT (noAttrs, [TEXT "HyperText Markup Language"])]),
       descriptions=(DD (noAttrs, [TEXT "A markup language."]), [DD (lang "fr", [TEXT "Un langage de balisage."])])},
      descriptionPair (DT (id "name", [CODE (noAttrs, [TEXT "name"])]), DD (noAttrs, [P (noAttrs, [TEXT "A & B"])]))]),
   DL (noAttrs, [])],
  "", "<dl class=\"terms\"><dt>HTML</dt><dt>HyperText Markup Language</dt>" ^
      "<dd>A markup language.</dd><dd lang=\"fr\">Un langage de balisage.</dd>" ^
      "<dt id=\"name\"><code>name</code></dt><dd><p>A &amp; B</p></dd></dl><dl></dl>")

val () = List.app check
  [("image loading, picture and captions", [],
    [FIGURE (noAttrs, FIGCAPTION (Last, noAttrs, [TEXT "A & B"]),
       [A (href "/", [PICTURE (class "cover",
         [SOURCE (mimeType "image/avif" % srcset "a.avif 1x, b.avif 2x"),
          SOURCE (media "(width < 600px)" % width 300 % height 200 % srcset "small.png")],
         src "a.png" % alt "A")])]),
     IMG ((loading Lazy % src "a") % (alt "" % sizes "auto") % decoding Async %
          crossOrigin Anonymous % fetchPriority High % referrerPolicy NoReferrer)],
    "", "<figure><a href=\"/\"><picture class=\"cover\">" ^
        "<source type=\"image/avif\" srcset=\"a.avif 1x, b.avif 2x\">" ^
        "<source media=\"(width &lt; 600px)\" width=\"300\" height=\"200\" srcset=\"small.png\">" ^
        "<img src=\"a.png\" alt=\"A\"></picture></a><figcaption>A &amp; B</figcaption></figure>" ^
        "<img loading=\"lazy\" src=\"a\" alt=\"\" sizes=\"auto\" decoding=\"async\"" ^
        " crossorigin=\"anonymous\" fetchpriority=\"high\" referrerpolicy=\"no-referrer\">"),

   ("inline data and script-supporting positions",
    [IMPORT_MAP (noAttrs, "{\"imports\":{}}"), SPECULATION_RULES (noAttrs, "{}"),
     HEAD_NOSCRIPT (noAttrs, [META (name "description" % content "Fallback"),
                               LINK (href "fallback.css" % rel "stylesheet")])],
    [BODY_SCRIPT (DATA_BLOCK (id "post", "application/json", "{\"title\":\"A & B\"}")),
     UL (noAttrs, [LIST_SCRIPT (INLINE_SCRIPT (noAttrs, "init()"))]),
     PICTURE (noAttrs, [PICTURE_SCRIPT (MODULE_SCRIPT (src "image.js"))], src "x" % alt ""),
     NOSCRIPT (noAttrs, [P (noAttrs, [TEXT "Enable JS & reload"])])],
    "<script type=\"importmap\">{\"imports\":{}}</script>" ^
    "<script type=\"speculationrules\">{}</script>" ^
    "<noscript><meta name=\"description\" content=\"Fallback\">" ^
    "<link href=\"fallback.css\" rel=\"stylesheet\"></noscript>",
    "<script type=\"application/json\" id=\"post\">{\"title\":\"A & B\"}</script>" ^
    "<ul><script>init()</script></ul><picture><script type=\"module\" src=\"image.js\"></script>" ^
    "<img src=\"x\" alt=\"\"></picture><noscript><p>Enable JS &amp; reload</p></noscript>")]

val () = check ("control references", [TITLE (id "heading", "Form")],
  [LABEL (labelFor "q", [TEXT "Query"]),
   OUTPUT (outputFor "heading q limit", [TEXT "1"]),
   INPUT (id "q" % listId "queries" % formId "search"),
   DATALIST_WITH_CONTENT (id "queries", [TEXT "Search terms"]),
   FORM (id "search", [UL (noAttrs, [LI (id "limit", [TEXT "10"])])]),
   TEMPLATE (noAttrs, FLOW [INPUT (id "q"), LABEL (labelFor "q", [])])],
  "<title id=\"heading\">Form</title>",
  "<label for=\"q\">Query</label><output for=\"heading q limit\">1</output>" ^
  "<input id=\"q\" list=\"queries\" form=\"search\">" ^
  "<datalist id=\"queries\">Search terms</datalist>" ^
  "<form id=\"search\"><ul><li id=\"limit\">10</li></ul></form>" ^
  "<template><input id=\"q\"><label for=\"q\"></label></template>")

val () = check ("placeholder and fallback options", [],
  [SELECT_WITH_BUTTON (required % name "lang",
     SELECT_BUTTON (noAttrs, [SELECTEDCONTENT noAttrs]),
     [SELECT_HR noAttrs,
      SELECT_DIV (noAttrs, [OPTION (value "", [TEXT "Choose"])]),
      SELECT_NOSCRIPT (id "local", [OPTION (selected, [TEXT "ML"])]),
      OPTGROUP (label "More", [SELECT_NOSCRIPT (noAttrs, [OPTION (noAttrs, [TEXT "C"])])])]),
   SELECT (required, [OPTION (noAttrs, [SPAN (noAttrs, [TEXT " \t"]), IMG (src "x" % alt "Hint")])]),
   SELECT (required % multiple % selectSize 1, []),
   SELECT (required % selectSize 2, [OPTION (noAttrs, [TEXT "ML"])])], "",
  "<select required=\"\" name=\"lang\"><button><selectedcontent></selectedcontent></button><hr>" ^
  "<div><option value=\"\">Choose</option></div>" ^
  "<noscript id=\"local\"><option selected=\"\">ML</option></noscript>" ^
  "<optgroup label=\"More\"><noscript><option>C</option></noscript></optgroup></select>" ^
  "<select required=\"\"><option><span> \t</span><img src=\"x\" alt=\"Hint\"></option></select>" ^
  "<select required=\"\" multiple=\"\" size=\"1\"></select>" ^
  "<select required=\"\" size=\"2\"><option>ML</option></select>")

val () = check ("hidden controls in a form", [],
  [FORM (noAttrs, [INPUT (name "key" % inputType Hidden % inputValue (Input.text "A")),
     INPUT (inputValue (Input.text "B") % inputType Hidden), BUTTON (noAttrs, [TEXT "Save"])])],
  "", "<form><input name=\"key\" type=\"hidden\" value=\"A\">" ^
      "<input value=\"B\" type=\"hidden\"><button>Save</button></form>")

(* Typed tables, select wrappers and summary content. *)
val () = check ("row groups and forward header references", [],
  [TABLE (noAttrs, {caption=NONE, columns=[COLGROUP_SPAN (span 3)],
      head=SOME (THEAD (noAttrs, [TR (noAttrs, [TH (id "n" % rowSpan 2, [TEXT "Name"]),
                                    TH (id "s" % scope ColGroup % colSpan 2, [TEXT "Scores"])]),
                      TR (noAttrs, [TH (headers "s" % id "x", [TEXT "X"]), TH (id "y", [TEXT "Y"])])])),
      bodies=[TBODY (noAttrs, [TR (noAttrs, [TD (headers "n r" % rowSpan 0, [TEXT "A"]),
                                    TD (headers "x y" % colSpan 2, [TEXT "1"])]),
                      TR (noAttrs, [TH (id "r", []), TD (noAttrs, [])])]),
               TBODY (noAttrs, [TR (noAttrs, [TD (colSpan 3, [])])])],
      foot=NONE})],
  "", "<table><colgroup span=\"3\"></colgroup><thead><tr><th id=\"n\" rowspan=\"2\">Name</th>" ^
      "<th id=\"s\" scope=\"colgroup\" colspan=\"2\">Scores</th></tr>" ^
      "<tr><th headers=\"s\" id=\"x\">X</th><th id=\"y\">Y</th></tr></thead>" ^
      "<tbody><tr><td headers=\"n r\" rowspan=\"0\">A</td>" ^
      "<td headers=\"x y\" colspan=\"2\">1</td></tr><tr><th id=\"r\"></th><td></td></tr></tbody>" ^
      "<tbody><tr><td colspan=\"3\"></td></tr></tbody></table>")

val () = check ("customizable select", [],
  [SELECT_WITH_BUTTON (name "lang",
     SELECT_BUTTON (noAttrs,
        [SPAN (noAttrs, [SELECTEDCONTENT (class "current")]), TEXT " v"]),
     [SELECT_DIV (class "languages",
        [OPTGROUP_WITH_LEGEND (disabled, LEGEND (noAttrs, [EM (noAttrs, [TEXT "ML"])]),
           [SELECT_DIV (noAttrs,
             [OPTION (value "sml" % selected, [DIV (noAttrs, [STRONG (noAttrs, [TEXT "SML"])])])])]),
         SELECT_HR noAttrs, OPTION (label "Other" % value "other", [])])])],
  "", "<select name=\"lang\"><button><span><selectedcontent class=\"current\"></selectedcontent>" ^
      "</span> v</button><div class=\"languages\"><optgroup disabled=\"\"><legend><em>ML</em></legend>" ^
      "<div><option value=\"sml\" selected=\"\"><div><strong>SML</strong></div></option></div></optgroup>" ^
      "<hr><option label=\"Other\" value=\"other\"></option></div></select>")

val () = check ("phrasing and headings in summaries", [],
  [DETAILS (noAttrs,
    SUMMARY (noAttrs, [TEXT "See ", EM (noAttrs, [TEXT "also"]),
      H2 (id "part", [TEXT "Part"]), A (href "/", [H3 (noAttrs, [TEXT "Link"])]),
      HGROUP (noAttrs, [GROUP_P (noAttrs, [TEXT "Intro"])],
        HEADING (Level4, noAttrs, [TEXT "Notes"]), [])]),
    [P (noAttrs, [TEXT "More"])])],
  "", "<details><summary>See <em>also</em><h2 id=\"part\">Part</h2>" ^
      "<a href=\"/\"><h3>Link</h3></a><hgroup><p>Intro</p><h4>Notes</h4></hgroup>" ^
      "</summary><p>More</p></details>")

val () = check ("single leading select button and two media source modes", [],
  [SELECT_WITH_BUTTON (multiple % selectSize 1, SELECT_BUTTON (noAttrs, []), [OPTION (noAttrs, [])]),
   VIDEO (src "v", [TRACK (src "cc" % kind Captions)], []),
   AUDIO_WITH_SOURCES (controls, [MEDIA_SOURCE (src "a"), MEDIA_SOURCE (src "b")],
                       [TRACK (src "cc" % kind Captions)], [TEXT "Listen"])],
  "", "<select multiple=\"\" size=\"1\"><button></button><option></option></select>" ^
      "<video src=\"v\"><track src=\"cc\" kind=\"captions\"></video>" ^
      "<audio controls=\"\"><source src=\"a\"><source src=\"b\"><track src=\"cc\" kind=\"captions\">" ^
      "Listen</audio>")

(* Attribute combinations and template context coverage. *)
val () = check ("image preloads with and without fallback URLs",
  [LINK (rel "preload" % asResource "image" % imageSrcset "a.jpg 400w, b.jpg 800w" %
         imageSizes "50vw" % media "(width > 20em)" % fetchPriority High),
   LINK (imageSrcset "retina.jpg 2x" % href "normal.jpg" % rel "PRELOAD" % asResource "IMAGE"),
   LINK (rel "icon" % href "icon.png" % linkSizes "32x32" % linkColor "red")], [],
  "<link rel=\"preload\" as=\"image\" imagesrcset=\"a.jpg 400w, b.jpg 800w\" imagesizes=\"50vw\"" ^
  " media=\"(width &gt; 20em)\" fetchpriority=\"high\">" ^
  "<link imagesrcset=\"retina.jpg 2x\" href=\"normal.jpg\" rel=\"PRELOAD\" as=\"IMAGE\">" ^
  "<link rel=\"icon\" href=\"icon.png\" sizes=\"32x32\" color=\"red\">", "")

val () = roundTrip ("metadata, resource hints and item properties", fn () =>
  document "en"
    [META (httpEquiv "refresh" % content "5"), META (metaItemProp "color" % content "blue"),
     META (name "theme-color" % content "red" % media "screen"),
     LINK (linkItemProp "image" % href "/img"),
     LINK (href "s.css" % rel "stylesheet" % linkDisabled % blockingRender % crossOrigin Anonymous %
           referrerPolicy NoReferrer % integrity "sha384-example"),
     LINK (rel "preload" % asResource "image" % imageSrcset "data:image/png;base64,AAA 1x, b.png 2x")] [])

val () = roundTrip ("global attributes", fn () =>
  toString (HTML (lang "en", HEAD (noAttrs, []), BODY (bodyEvent "afterprint" "reset()", [
    DIV (accessKey "x" % autoCapitalize "words" % autoCorrect false % contentEditable "plaintext-only" %
         customElementRegistry % draggable false % enterKeyHint "go", []),
    DIV (headingOffset 2 % headingReset %
         inert % inputMode "decimal" % is "fancy-block" % itemId "item" % itemProp "summary" %
         itemRef "ref" % itemScope % itemType "urn:note", []),
    DIV (popover "auto" % style "width: 50%" % spellCheck false %
         translate true % writingSuggestions false % ariaHidden true, []),
    DIALOG (isOpen % closedBy "any", [TEXT "Hello"])]))))

val () = roundTrip ("form overrides and declarative shadow roots", fn () =>
  render (FORM (formRel "nofollow" % acceptCharset "UTF-8", [
    BUTTON (buttonType Submit % formAction "/save" % formMethod Post % formNoValidate %
            formEncType "text/plain" % formTarget "_self" % formId "f", [TEXT "Save"]),
    BUTTON (buttonType Button % command "show-modal" % commandFor "dialog", []),
    INPUT (inputType Checkbox % switch % name "mode" % checked),
    INPUT (switch % checked % inputType Checkbox),
    INPUT (inputType Text % dirName "lang.dir"),
    INPUT (inputType SubmitInput % formAction "/preview"),
    IMAGE_INPUT (src "ok.png" % alt "OK" % formMethod Get),
    TEXTAREA (dirName "msg.dir", ""),
    BUTTON (popoverTarget "tip" % popoverTargetAction "show", []),
    TEMPLATE (shadowRootMode OpenShadow % shadowRootClonable % shadowRootSerializable %
              shadowRootDelegatesFocus % shadowRootSlotAssignment "manual" %
              shadowRootCustomElementRegistry % templateFor "host", FLOW [])])))

val () = roundTrip ("metadata in flow and shadow trees", fn () =>
  render (ARTICLE (itemScope, [
    P (noAttrs, [BODY_META (metaItemProp "language" % content "en"),
                 BODY_LINK (linkItemProp "url" % href "/entry")]),
    BODY_LINK (rel "PRELOAD" % asResource "image" % imageSrcset "cover 2x"),
    TEMPLATE (shadowRootMode OpenShadow, MIXED_PARTS [
      PART_METADATA (STYLE (noAttrs, "p { color: green }")),
      PART_FLOW (SLOT (name "body", [])),
      PART_METADATA (LINK (href "/links" % rel "stylesheet"))])])))

