(* The HTML boundary is typed on both sides. The helpers check and
   roundTrip in html-test.sml also run the parser on printed documents. *)
val () =
  let
    open HTML HTMLAttrs MathML
    infix 6 %
    val x = MI "x"
    val one = MN "1"
    val two = MN "2"
    val square = MSUP (x, two)
    val denominator = MROW [square, MO "+", one]
    val fraction = MFRAC (one, denominator)
    val equation : default_flow =
      MATH (id "eq one" % display Block % mathNamespace % altText "1/(x^2 + 1)" % displayStyle true,
            [fraction])

    val () = check ("inline MathML", [],
      [P (noAttrs, [TEXT "Consider ", MATH (noAttrs, [x, MO "+", one]), TEXT "."])],
      "", "<p>Consider <math><mi>x</mi><mo>+</mo><mn>1</mn></math>.</p>")
    val () = check ("display MathML and operand order", [], [equation], "",
      "<math id=\"eq one\" display=\"block\" xmlns=\"http://www.w3.org/1998/Math/MathML\"" ^
      " alttext=\"1/(x^2 + 1)\" displaystyle=\"true\"><mfrac><mn>1</mn><mrow>" ^
      "<msup><mi>x</mi><mn>2</mn></msup><mo>+</mo><mn>1</mn></mrow></mfrac></math>")
    val () =
      case HTMLParser.fromString (HTMLPrint.render equation) of
        SOME (HTML (_, _, BODY (_, [n as MATH (a,
          [MFRAC (MN "1", MROW [MSUP (MI "x", MN "2"), MO "+", MN "1"])])]))) =>
            if attributes n = attributes equation andalso attributes n = HTMLAttrs.toList a
            then () else raise Fail "math attributes changed"
      | _ => raise Fail "MathML pattern match"

    val () = check ("MathML text, attribute and annotation escaping", [],
      [MATH (display Inline % class "formula",
         [SEMANTICS (MROW [WITH_ATTRS ([Attr.mathVariant "normal"], x), MO "<", MS "a&b",
                           MSPACE [Attr.width "1em"], MTEXT "  text  "],
                     [ANNOTATION ([Attr.encoding "application/x-tex"], "</annotation>&"),
                      ANNOTATION_XML ([Attr.encoding "application/mathml-presentation+xml"],
                        [WITH_ATTRS ([Attr.id "a\"&b"], x)])])])],
      "", "<math display=\"inline\" class=\"formula\"><semantics><mrow>" ^
          "<mi mathvariant=\"normal\">x</mi><mo>&lt;</mo><ms>a&amp;b</ms>" ^
          "<mspace width=\"1em\"></mspace><mtext>  text  </mtext></mrow>" ^
          "<annotation encoding=\"application/x-tex\">&lt;/annotation&gt;&amp;</annotation>" ^
          "<annotation-xml encoding=\"application/mathml-presentation+xml\">" ^
          "<mi id=\"a&quot;&amp;b\">x</mi></annotation-xml></semantics></math>")

    val () = check ("MathML matrix", [],
      [MATH (noAttrs, [MTABLE
         [MTR ([], [MTD ([], [one]), MTD ([], [two])]),
          MTR ([Attr.class "last"], [MTD ([Attr.columnSpan 2], [x])])]])],
      "", "<math><mtable><mtr><mtd><mn>1</mn></mtd><mtd><mn>2</mn></mtd></mtr>" ^
          "<mtr class=\"last\"><mtd columnspan=\"2\"><mi>x</mi></mtd></mtr></mtable></math>")

    val () = check ("MathML postscripts, prescripts and empty positions", [],
      [MATH (noAttrs, [MMULTISCRIPTS (x, [(one, two), (MROW [], x)],
                       SOME (MPRESCRIPTS ([], [(two, one)])))])],
      "", "<math><mmultiscripts><mi>x</mi><mn>1</mn><mn>2</mn><mrow></mrow><mi>x</mi>" ^
          "<mprescripts></mprescripts><mn>2</mn><mn>1</mn></mmultiscripts></math>")

    val () = roundTrip ("remaining MathML Core elements", fn () =>
      HTMLPrint.render (MATH (noAttrs,
        [MSQRT [x, MO "+", one], MROOT (x, two), MSUB (x, one), MSUBSUP (x, one, two),
         MUNDER (MO "lim", x), WITH_ATTRS ([Attr.accent true], MOVER (x, MO "^")),
         MUNDEROVER (MO "sum", one, x), MMULTISCRIPTS (x, [], NONE),
         WITH_ATTRS ([Attr.lineThickness "0"], fraction),
         WITH_ATTRS ([Attr.stretchy false, Attr.form "prefix"], MO "("),
         MSTYLE [MERROR [MTEXT "?"], MPADDED [MPHANTOM [x]]],
         WITH_ATTRS ([Attr.selection 1], MACTION [one, two])])))
    val () = roundTrip ("MathML in nested HTML contexts", fn () =>
      HTMLPrint.render (DIV (noAttrs,
        [A (href "#x", [MATH (noAttrs, [square])]),
         BUTTON (noAttrs, [MATH (noAttrs, [one])]),
         TEMPLATE (noAttrs, FLOW [equation]),
         DETAILS (noAttrs, SUMMARY (noAttrs, [MATH (noAttrs, [x])]), [])])))

    fun parse s = case HTMLParser.fromString s of
        SOME (HTML (_, _, BODY (_, xs))) => xs
      | _ => raise Fail ("MathML not parsed: " ^ s)
    val () =
      case parse "<p><MATH>\n  <mi>x</mi> <mo>&lt;</mo><mn>2</mn><mspace width='1em'/>\n<mrow/> \
                 \<mtext> &amp; </mtext></MATH>tail<p>next" of
        [P (_, [MATH (_, [MI "x", MO "<", MN "2", MSPACE a, MROW [], MTEXT " & "]), TEXT "tail"]),
         P (_, [TEXT "next"])] =>
           if Attr.toList a = [("width","1em")] then () else raise Fail "mspace attributes"
      | _ => raise Fail "MathML whitespace, entities or closing tags"
    val () =
      case parse "<math/><math><mmultiscripts><mi>X</mi><mprescripts/><mn>1</mn><mrow/></mmultiscripts></math>" of
        [MATH (_, []), MATH (_, [MMULTISCRIPTS (MI "X", [], SOME (MPRESCRIPTS (_, [(MN "1", MROW [])])))])] => ()
      | _ => raise Fail "self-closing MathML"
    val () =
      case parse "<math><mi>&pi;</mi><mo>&#x2212;</mo><mn>1</mn></math>" of
        [MATH (_, [MI "\207\128", MO "\226\136\146", MN "1"])] => ()
      | _ => raise Fail "MathML Unicode tokens"

    val () = roundTrip ("HTML phrasing in all five token kinds", fn () =>
      HTMLPrint.render (MATH (noAttrs,
        [MI_WITH_CONTENT [EM (noAttrs, [TEXT "x"])], MN_WITH_CONTENT [B (noAttrs, [TEXT "2"])],
         MO_WITH_CONTENT [SPAN (noAttrs, [TEXT "<"])], MS_WITH_CONTENT [CODE (noAttrs, [TEXT "&&"])],
         MTEXT_WITH_CONTENT [TEXT "  a ", BR noAttrs, SVG ([], [SVG.CIRCLE []]),
                             MATH (noAttrs, [MI "b"]), TEXT "  "]])))
    val () = check ("HTML and MathML annotations", [],
      [MATH (noAttrs, [SEMANTICS (x,
        [ANNOTATION_HTML ([], [P (noAttrs, [TEXT "A & B"])]),
         ANNOTATION_HTML ([Attr.encoding "Application/XHTML+XML"], [MATH (noAttrs, [one])]),
         ANNOTATION_XML ([Attr.encoding "application/mathml+xml"], [NESTED_MATH (noAttrs, [x])])])])],
      "", "<math><semantics><mi>x</mi><annotation-xml encoding=\"text/html\"><p>A &amp; B</p></annotation-xml>" ^
          "<annotation-xml encoding=\"Application/XHTML+XML\"><math><mn>1</mn></math></annotation-xml>" ^
          "<annotation-xml encoding=\"application/mathml+xml\"><math><mi>x</mi></math></annotation-xml>" ^
          "</semantics></math>")
    val () = roundTrip ("MathML common attributes", fn () =>
      HTMLPrint.render (MATH (noAttrs, [WITH_ATTRS
        ([Attr.intent "point", Attr.arg "x", Attr.data "index" "2", Attr.role "math",
          Attr.aria "describedby" "help", Attr.nonce "abc", Attr.autofocus, Attr.tabIndex ~1], x)])))
    val () =
      case parse ("<math><mi><![CDATA[<]]> <b>x</b><br> &amp;</mi><mi>z</mi>" ^
                  "<semantics><mi>y</mi><annotation-xml encoding='TEXT/HTML'><p>a<p>b" ^
                  "</annotation-xml></semantics></math><br>") of
        [MATH (_, [MI_WITH_CONTENT [TEXT "<", TEXT " ", B (_, [TEXT "x"]), BR _, TEXT " &"],
                   MI "z", SEMANTICS (_, [ANNOTATION_HTML (_, [P _, P _])])]), BR _] => ()
      | _ => raise Fail "HTML integration in MathML"

    (* A slash on a non-void HTML element still leaves it open. *)
    val () =
      case parse "<span/>text</span>" of
        [SPAN (_, [TEXT "text"])] => ()
      | _ => raise Fail "self-closing rule leaked into HTML"

    fun reject source =
      case HTMLParser.fromString source of
        NONE => ()
      | SOME _ => raise Fail ("Invalid MathML accepted: " ^ source)
    val () = List.app reject
      ["<mi>x</mi>", "<math><span>x</span></math>",
       "<math><mi><p>block</p></mi></math>", "<math><unknown></unknown></math>",
       "<math><mi><mn>1</mn></mi></math>", "<math><mi onclick='x'>x</mi></math>",
       "<math><mi data-='x'>x</mi></math>",
       "<a><math><mi><a href='/'>link</a></mi></math></a>",
       "<form><math><semantics><mi/><annotation-xml encoding='text/html'><form></form></annotation-xml></semantics></math></form>",
       "<math><semantics><mi/><annotation-xml><p>not MathML</p></annotation-xml></semantics></math>",
       "<math>x</math>", "<math><mspace>content</mspace></math>",
       "<math><mfrac><mi>x</mi></mfrac></math>",
       "<math><msub><mi/><mi/><mi/></msub></math>",
       "<math><munderover><mo/><mi/></munderover></math>",
       "<math><mtr/></math>", "<math><mtable><mtd/></mtable></math>",
       "<math><mtable><mtr><mn>1</mn></mtr></mtable></math>",
       "<math><mprescripts/></math>", "<math><mmultiscripts/></math>",
       "<math><mmultiscripts><mi/><mn/></mmultiscripts></math>",
       "<math><mmultiscripts><mi/><mprescripts/><mn/></mmultiscripts></math>",
       "<math><mmultiscripts><mi/><mprescripts/><mprescripts/></mmultiscripts></math>",
       "<math><semantics/></math>", "<math><semantics><mi/><mi/></semantics></math>",
       "<math><semantics><mi/><annotation-xml encoding='TEXT/HTML'><mi/></annotation-xml></semantics></math>",
       "<math><annotation>x</annotation></math>", "<math><mi width='2'>x</mi></math>"]
    val () = List.app (fn expr =>
      invalid "MathML attribute placement" (fn () => HTMLPrint.render (MATH (noAttrs, [expr]))))
        [SEMANTICS (x, [ANNOTATION_XML ([Attr.encoding "application/xhtml+xml"], [x])]),
         SEMANTICS (x, [ANNOTATION_HTML ([Attr.encoding "text/plain"], [])]),
         WITH_ATTRS ([Attr.width "1em"], x)]
    val () = invalid "MathML data name" (fn () => Attr.data "x onload" "bad")
  in () end
