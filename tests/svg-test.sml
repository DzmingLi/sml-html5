(* The HTML boundary uses the SVG types exported by both build files. *)
local
  structure S = SVG
  structure V = SVG.Attr
  open HTML HTMLAttrs HTMLPrint
  infix 6 %
  fun body source =
    case HTMLParser.fromString source of
      SOME (HTML (_, _, BODY (_, xs))) => xs
    | NONE => raise Fail ("SVG parse failed for " ^ source)
  fun canonical (source, expected) =
    let val result = render (FRAGMENT (body source))
    in if result = expected andalso render (FRAGMENT (body result)) = expected then ()
       else raise Fail ("Unstable SVG: " ^ result)
    end
  fun reject source =
    if isSome (HTMLParser.fromString source) then raise Fail ("Accepted " ^ source) else ()
  fun drawing xs = render (SVG ([], xs))
  val linkedText : S.text = S.TEXT_A (S.link [V.href "#more"], [S.STRING "more"])
  val linkedGraphic : S.element =
    S.A (S.link [V.href "/chart", V.target "_blank", V.rel "noopener"],
         [S.G ([], [S.CIRCLE [V.r "8"]])])
  fun lens () =
    SVG ([V.viewBox "0 0 24 24", V.fill "none", V.stroke "currentColor",
          V.ariaHidden true, V.data "slot" "icon"],
         [S.CIRCLE [V.cx "10", V.cy "10", V.r "6"], S.PATH [V.d "M14 14l6 6"]])
  val lensHtml =
    "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" aria-hidden=\"true\"" ^
    " data-slot=\"icon\"><circle cx=\"10\" cy=\"10\" r=\"6\"></circle><path d=\"M14 14l6 6\"></path></svg>"
in
  val () = check ("SVG in HTML contexts", [],
    [lens (), P (noAttrs, [TEXT "Search ", lens ()]), A (href "/", [lens ()]),
     BUTTON (noAttrs, [lens ()]), TEMPLATE (noAttrs, FLOW [lens ()])],
    "", lensHtml ^ "<p>Search " ^ lensHtml ^ "</p><a href=\"/\">" ^ lensHtml ^
        "</a><button>" ^ lensHtml ^ "</button><template>" ^ lensHtml ^ "</template>")

  val () =
    case body "<svg viewbox='0 0 4 4' width='1em'><g id='x'><circle r='1'/></g></svg>" of
      [node as SVG (attrs, [S.G (_, [S.CIRCLE a])])] =>
        if attributes node = [("viewBox","0 0 4 4"),("width","1em")] andalso
           V.toList attrs = attributes node andalso V.toList a = [("r","1")] andalso
           render (SVG (attrs, [S.CIRCLE (V.fill "red" :: a)])) =
             "<svg viewBox=\"0 0 4 4\" width=\"1em\"><circle fill=\"red\" r=\"1\"></circle></svg>"
        then () else raise Fail "SVG attributes or reconstruction"
    | _ => raise Fail "pattern matching SVG"

  val () = check ("SVG text and attribute escaping", [],
    [SVG ([V.xmlns, V.role "img", V.ariaLabel "A & \"B\""],
       [S.TITLE ([], "A < B"), S.DESC ([], "  C & D  "),
        S.TEXT ([V.x "50%", V.textAnchor "middle"],
          [S.STRING " A ", S.TSPAN ([V.dy "2"], [S.STRING "B & C"]),
           S.TEXT_PATH ([V.href "#curve", V.startOffset "40%"], [S.STRING "<end>"])])])],
    "", "<svg xmlns=\"http://www.w3.org/2000/svg\" role=\"img\" aria-label=\"A &amp; &quot;B&quot;\">" ^
        "<title>A &lt; B</title><desc>  C &amp; D  </desc><text x=\"50%\" text-anchor=\"middle\"> A " ^
        "<tspan dy=\"2\">B &amp; C</tspan><textPath href=\"#curve\" startOffset=\"40%\">" ^
        "&lt;end&gt;</textPath></text></svg>")

  val () = roundTrip ("SVG resources in text and linked text", fn () =>
    drawing [S.DEFS ([], [S.LINEAR_GRADIENT ([V.id "ink"], [S.STOP []]),
                          S.RADIAL_GRADIENT ([V.id "glow"], [S.STOP []])]),
      S.TEXT ([V.fill "url(#ink)"], [
      S.STRING "left ",
      S.TEXT_CHILD (S.CLIP_PATH ([], [S.WITH_CHILDREN (S.PATH [], [S.TITLE ([], "Line")])])),
      S.TEXT_CHILD (S.MARKER ([], [S.CIRCLE []])),
      S.TSPAN ([V.fill "url(#glow)"], [S.TEXT_CHILD (S.PATTERN ([], [S.A (S.link [], [S.RECT []])])),
                    S.TEXT_A (S.link [], [S.STRING "middle"])]),
      S.TEXT_PATH ([V.href "#arc"], [
        S.TEXT_CHILD (S.MASK ([], [S.FOREIGN_OBJECT ([], [P (noAttrs, [TEXT "A"])])])),
        S.TEXT_A (S.link [V.href "/"], [S.TEXT_CHILD (S.CLIP_PATH ([], [S.USE []])),
                                        S.TEXT_CHILD (S.MARKER ([], [])), S.STRING "right"])])])])

  val () = roundTrip ("SVG switch and clipPath have different children", fn () =>
    drawing [S.SWITCH ([], [S.WITH_CHILDREN (S.IMAGE [], [S.DESC ([], "Alt")]),
      S.SWITCH ([], [S.A (S.link [], [S.TITLE ([], "Fallback"), S.DEFS ([], [])])]),
      S.G ([], [S.STYLE ([], ".a {}")]), S.FOREIGN_OBJECT ([], [P (noAttrs, [])])]),
      S.CLIP_PATH ([], [S.TITLE ([], "Crop"), S.WITH_CHILDREN (S.USE [], [S.ANIMATE []]),
        S.ANIMATE_MOTION_WITH_PATH ([], [S.DESC ([], "Move")], S.MPATH [], []),
        S.TEXT ([], [S.STRING "Cutout"]), S.SCRIPT ([], "")])])

  val () = roundTrip ("Mixed SVG descriptions inherit the surrounding HTML context", fn () =>
    drawing [S.TITLE_WITH_CONTENT ([], [TEXT "A ", EM (noAttrs, [TEXT "small"]), BR noAttrs, TEXT " map"]),
      S.DESC_WITH_CONTENT ([], [P (noAttrs, [TEXT "See ", A (href "/", [TEXT "data"])]),
        SVG ([], [S.CIRCLE []]), P (noAttrs, [MATH (noAttrs, [MathML.MI "x"])])]),
      S.FILTER ([], [S.FE_MERGE ([], [S.MERGE_CHILD
        (S.DESC_WITH_CONTENT ([], [P (noAttrs, [TEXT "Layer"])]))])]),
      S.ANIMATE_MOTION ([], SOME (S.MPATH_WITH_CHILDREN ([],
        [S.TITLE_WITH_CONTENT ([], [STRONG (noAttrs, [TEXT "Route"])])]))),
      S.A (S.link [], [S.LINEAR_GRADIENT ([], [S.GRADIENT_CHILD
        (S.DESC_WITH_CONTENT ([], [P (noAttrs, [TEXT "Hue"])]))])])])

  val () = check ("Structured SVG metadata", [],
    [SVG ([], [S.METADATA_WITH_CONTENT ([], [S.METADATA_TEXT "A & ",
      S.METADATA_ELEMENT ("rdf:rdf", [("xmlns:rdf", "urn:a&b")],
        [S.METADATA_ELEMENT ("dc:title", [], [S.METADATA_TEXT "x < y"])]),
      S.METADATA_TEXT " B"])])], "",
    "<svg><metadata>A &amp; <rdf:rdf xmlns:rdf=\"urn:a&amp;b\"><dc:title>x &lt; y</dc:title>" ^
    "</rdf:rdf> B</metadata></svg>")

  val () = List.app canonical
    [("<svg><title><![CDATA[x < y]]> <em>ok</em><br><svg><title>nested</title></svg>" ^
      "</title><desc><p>One<p>Two</desc><image/></svg><br>",
      "<svg><title>x &lt; y <em>ok</em><br><svg><title>nested</title></svg></title>" ^
      "<desc><p>One</p><p>Two</p></desc><image></image></svg><br>"),
     ("<svg><desc><script>if (x < y) run()</script><![CDATA[<&]]></desc>" ^
      "<text><a><textPath><mask/></textPath></a></text></svg>",
      "<svg><desc><script>if (x < y) run()</script>&lt;&amp;</desc>" ^
      "<text><a><textPath><mask></mask></textPath></a></text></svg>"),
     ("<svg><metadata> <rdf:RDF about='a&amp;b'><dc:title>Example</dc:title></rdf:RDF> </metadata></svg>",
      "<svg><metadata> <rdf:rdf about=\"a&amp;b\"><dc:title>Example</dc:title></rdf:rdf> </metadata></svg>")]

  val () =
    case body "<svg><title>Hi</title><desc>A <em>test</em></desc><text><tspan><pattern/></tspan></text></svg>" of
      [SVG (_, [S.TITLE (_, "Hi"), S.DESC_WITH_CONTENT (_, [TEXT "A ", EM (_, [TEXT "test"])]),
                S.TEXT (_, [S.TSPAN (_, [S.TEXT_CHILD (S.PATTERN _)])])])] => ()
    | _ => raise Fail "Expected typed SVG text and descriptions"

  val () = List.app reject
    ["<svg><title><p>Block</p></title></svg>",
     "<svg><desc><em><![CDATA[in HTML]]></em></desc></svg>",
     "<svg><desc><p><![CDATA[in HTML]]></p></desc></svg>",
     "<svg><metadata><div>HTML</div></metadata></svg>",
     "<svg><metadata><rdf:rdf onload='bad()'/></metadata></svg>",
     "<svg><metadata><script><path/></script></metadata></svg>",
     "<svg><metadata><a><dc:item><a/></dc:item></a></metadata></svg>",
     "<svg><a><metadata><dc:item><a/></dc:item></metadata></a></svg>",
     "<button><svg><metadata><a/></metadata></svg></button>",
     "<svg><a><title><button>Click</button></title></a></svg>",
     "<svg><text><a><pattern><a/></pattern></a></text></svg>",
     "<svg><text><tspan><a><clipPath/></a></tspan></text></svg>",
     "<svg><text><a><linearGradient/></a></text></svg>",
     "<svg><text><textPath><a><radialGradient/></a></textPath></text></svg>",
     "<svg><text><textPath><a><animateTransform/></a></textPath></text></svg>",
     "<svg><text><textPath><tspan><mask/></tspan></textPath></text></svg>",
     "<svg><switch><view><title>Invalid</title></view></switch></svg>",
     "<svg><clipPath><image><desc>Invalid</desc></image></clipPath></svg>",
     "<form><svg><filter><desc><form></form></desc></filter></svg></form>"]
  val () = List.app (fn f => invalid "invalid SVG child" f)
    [fn () => drawing [S.SWITCH ([], [S.DEFS ([], [])])],
     fn () => drawing [S.SWITCH ([], [S.TITLE_WITH_CONTENT ([], [TEXT "No"])])],
     fn () => drawing [S.CLIP_PATH ([], [S.G ([], [])])],
     fn () => drawing [S.CLIP_PATH ([], [S.WITH_CHILDREN (S.IMAGE [], [S.SET []])])],
     fn () => drawing [S.TEXT ([], [S.TSPAN ([], [S.TEXT_CHILD (S.MASK ([], []))])])],
     fn () => drawing [S.TEXT ([], [S.TEXT_CHILD (S.LINEAR_GRADIENT ([], []))])],
     fn () => drawing [S.TEXT ([], [S.TSPAN ([], [S.TEXT_CHILD (S.RADIAL_GRADIENT ([], []))])])],
     fn () => drawing [S.TEXT ([], [S.TEXT_PATH ([], [S.TEXT_A (S.link [],
        [S.TEXT_CHILD (S.LINEAR_GRADIENT ([], []))])])])],
     fn () => drawing [S.TEXT ([], [S.TEXT_PATH ([], [S.TEXT_CHILD (S.ANIMATE_TRANSFORM [])])])],
     fn () => drawing [S.TEXT ([], [S.TSPAN ([], [S.TEXT_A (S.link [], [S.TEXT_CHILD (S.MARKER ([], []))])])])],
     fn () => drawing [S.METADATA_WITH_CONTENT ([], [S.METADATA_ELEMENT ("x><p", [], [])])],
     fn () => drawing [S.METADATA_WITH_CONTENT ([], [S.METADATA_ELEMENT ("rdf:rdf", [("x y", "")], [])])],
     fn () => drawing [S.A (S.link [], [S.METADATA_WITH_CONTENT ([], [S.METADATA_ELEMENT ("a", [], [])])])],
     fn () => render (BUTTON (noAttrs, [SVG ([], [S.METADATA_WITH_CONTENT ([],
        [S.METADATA_ELEMENT ("a", [], [])])])]))]

  (* Exercise each pair of names in the SVG 2 element index. Give elements
     such as stop and feFuncR a valid ancestor and supply required lights.
     At the three HTML integration points names are interpreted as HTML. *)
  local
    fun has items name = List.exists (fn item : string => item = name) items
    val animations = ["animate", "animateMotion", "animateTransform", "set"]
    val descriptions = ["desc", "title", "metadata"]
    val paint = ["linearGradient", "radialGradient", "pattern"]
    val resources = ["clipPath", "marker", "mask"]
    val shapes = ["circle", "ellipse", "line", "path", "polygon", "polyline", "rect"]
    val containers = ["svg", "g", "defs", "symbol", "marker", "pattern", "mask"]
    val drawings = animations @ descriptions @ paint @ shapes @ resources @
      ["svg", "g", "defs", "symbol", "use", "a", "filter", "foreignObject",
       "image", "script", "style", "switch", "text", "view"]
    val lighting = ["feDiffuseLighting", "feSpecularLighting"]
    val lights = ["feDistantLight", "fePointLight", "feSpotLight"]
    val channels = ["feFuncA", "feFuncB", "feFuncG", "feFuncR"]
    val primitives = lighting @
      ["feBlend", "feColorMatrix", "feComponentTransfer", "feComposite", "feConvolveMatrix",
       "feDisplacementMap", "feDropShadow", "feFlood", "feGaussianBlur", "feImage", "feMerge",
       "feMorphology", "feOffset", "feTile", "feTurbulence"]
    val names = drawings @ primitives @ lights @ channels @
      ["feMergeNode", "mpath", "stop", "textPath", "tspan"]
    val described = "script" :: descriptions
    val animated = "animate" :: "set" :: described
    val graphics = "style" :: animations @ described
    val runs = ["a", "style", "tspan", "pattern"] @ animated
    fun permitted parent =
      case parent of
        "a" => List.filter (fn tag => tag <> "a") drawings
      | "view" => graphics
      | "switch" => animations @ shapes @ ["a", "foreignObject", "g", "image", "svg", "switch", "text", "use"]
      | "clipPath" => animations @ shapes @ described @ ["text", "use"]
      | "use" => "clipPath" :: "mask" :: graphics
      | "image" => "clipPath" :: "mask" :: graphics
      | "text" => ["textPath", "animateMotion", "animateTransform"] @ resources @ runs
      | "textPath" => resources @ runs
      | "tspan" => runs
      | "linearGradient" => ["animateTransform", "stop", "style"] @ animated
      | "radialGradient" => ["animateTransform", "stop", "style"] @ animated
      | "stop" => ["animate", "script", "set", "style"]
      | "animateMotion" => "mpath" :: described
      | "filter" => primitives @ animated
      | "feMerge" => "feMergeNode" :: described
      | "feComponentTransfer" => channels @ described
      | "feImage" => "animateTransform" :: animated
      | "metadata" => names
      | "script" => []
      | "style" => []
      | _ => if has containers parent then drawings
             else if has shapes parent then graphics @ resources @ paint
             else if has lighting parent then lights @ described
             else if has ("mpath" :: animations) parent then described
             else if has ["title", "desc", "foreignObject"] parent then ["a", "script", "svg"]
             else animated
    fun unique [] = true
      | unique (name :: rest) = not (has rest name) andalso unique rest
    fun wrap tag body = "<" ^ tag ^ ">" ^ body ^ "</" ^ tag ^ ">"
    fun embed parent item =
      if has channels parent then wrap "filter" (wrap "feComponentTransfer" item)
      else if has lights parent then wrap "filter" (wrap "feDiffuseLighting" item)
      else if has primitives parent then wrap "filter" item
      else case parent of
        "feMergeNode" => wrap "filter" (wrap "feMerge" item)
      | "mpath" => wrap "animateMotion" item
      | "stop" => wrap "linearGradient" item
      | "tspan" => wrap "text" item
      | "textPath" => wrap "text" item
      | _ => item
    fun pair parent child =
      let
        val light = wrap "fePointLight" ""
        val item = wrap child (if has lighting child then light else "")
        val sibling = if has lighting parent andalso not (has lights child) then light else ""
        val source = wrap "svg" (embed parent (wrap parent (sibling ^ item)))
        val expected = has (permitted parent) child
      in
        case HTMLParser.fromString source of
          NONE => if expected then raise Fail ("Rejected " ^ source) else ()
        | SOME doc =>
            if expected then
              let val html = toString doc
              in if Option.map toString (HTMLParser.fromString html) = SOME html then ()
                 else raise Fail ("Unstable pair " ^ source)
              end
            else raise Fail ("Unexpected pair " ^ source)
      end
  in
    val () = if length names = 63 andalso unique names
             then List.app (fn p => List.app (pair p) names) names
             else raise Fail "Incomplete SVG element index"
  end

  val () = check ("SVG paint server", [],
    [SVG ([V.viewBox "0 0 30 10"],
      [S.DEFS ([], [S.LINEAR_GRADIENT ([V.id "tone", V.gradientUnits "userSpaceOnUse"],
          [S.STOP [V.offset "0", V.stopColor "red"], S.STOP [V.offset "1", V.stopColor "blue"]])]),
       S.RECT [V.width "100%", V.height "10", V.fill "url(#tone)"]])],
    "", "<svg viewBox=\"0 0 30 10\"><defs><linearGradient id=\"tone\" gradientUnits=\"userSpaceOnUse\">" ^
        "<stop offset=\"0\" stop-color=\"red\"></stop><stop offset=\"1\" stop-color=\"blue\"></stop>" ^
        "</linearGradient></defs><rect width=\"100%\" height=\"10\" fill=\"url(#tone)\"></rect></svg>")

  val () = check ("SVG gradient content in source order", [],
    [SVG ([], [S.LINEAR_GRADIENT ([V.id "fade"],
      [S.GRADIENT_CHILD (S.TITLE ([], "Fade & glow")),
       S.STOP_WITH_CHILDREN ([V.offset "0", V.stopColor "red"],
         [S.WITH_CHILDREN (S.ANIMATE [V.attributeName "stop-opacity", V.to "0", V.dur "3s"],
            [S.DESC ([], "Fade <out>")])]),
       S.GRADIENT_CHILD (S.ANIMATE_TRANSFORM [V.attributeName "gradientTransform", V.kind "rotate"]),
       S.STOP [V.offset "1", V.stopColor "blue"]])])], "",
    "<svg><linearGradient id=\"fade\"><title>Fade &amp; glow</title>" ^
    "<stop offset=\"0\" stop-color=\"red\"><animate attributeName=\"stop-opacity\" to=\"0\" dur=\"3s\">" ^
    "<desc>Fade &lt;out&gt;</desc></animate></stop>" ^
    "<animateTransform attributeName=\"gradientTransform\" type=\"rotate\"></animateTransform>" ^
    "<stop offset=\"1\" stop-color=\"blue\"></stop></linearGradient></svg>")

  val () = roundTrip ("SVG descriptions and styles on shapes and gradients", fn () =>
    drawing [S.WITH_CHILDREN (S.RECT [V.fill "url(#wash)"],
      [S.STYLE ([V.title "Ink", V.media "screen"], "rect { stroke: gray }"),
       S.RADIAL_GRADIENT ([V.id "wash"],
         [S.GRADIENT_CHILD (S.DESC ([], "Wash")),
          S.GRADIENT_CHILD (S.METADATA ([], "palette")),
          S.GRADIENT_CHILD (S.STYLE ([], "stop { stop-color: red }")),
          S.GRADIENT_CHILD (S.SCRIPT ([], "")),
          S.GRADIENT_CHILD (S.SET [V.attributeName "fx", V.to "40%"]),
          S.STOP_WITH_CHILDREN ([V.offset "0"],
            [S.STYLE ([], "stop { stop-opacity: 1 }"), S.SCRIPT ([], ""),
             S.WITH_CHILDREN (S.SET [V.attributeName "stop-color", V.to "navy"],
               [S.TITLE ([], "Blue"), S.METADATA ([], "RGB"), S.SCRIPT ([], "")])])]),
       S.MARKER ([], []), S.PATTERN ([], [])]),
     S.WITH_CHILDREN (S.IMAGE [V.href "pic.png"], [S.CLIP_PATH ([], [S.RECT []])]),
     S.WITH_CHILDREN (S.USE [V.href "#pic"], [S.MASK ([], [S.CIRCLE []])]),
     S.WITH_CHILDREN (S.VIEW [V.viewBox "0 0 40 40"], [S.TITLE ([], "Close-up"), S.STYLE ([], "")])])

  val () = check ("Preserve both sides of mpath", [],
    [SVG ([], [S.ANIMATE_MOTION_WITH_PATH ([V.dur "4s", V.origin "default"],
      [S.TITLE ([], "Move"), S.SCRIPT ([], "a < b")],
      S.MPATH_WITH_CHILDREN ([V.href "#road"], [S.DESC ([], "Road")]),
      [S.METADATA ([], "Track 1"), S.DESC ([], "First journey")])])], "",
    "<svg><animateMotion dur=\"4s\" origin=\"default\"><title>Move</title><script>a &lt; b</script>" ^
    "<mpath href=\"#road\"><desc>Road</desc></mpath>" ^
    "<metadata>Track 1</metadata><desc>First journey</desc></animateMotion></svg>")

  val () = roundTrip ("SVG text with mixed animation and description", fn () =>
    drawing [S.TEXT ([], [S.STRING " x ", S.TEXT_CHILD (S.TITLE ([], "Note")),
       S.TEXT_CHILD (S.WITH_CHILDREN (S.ANIMATE_MOTION ([V.path "M0 0H8"], NONE), [S.DESC ([], "Left")])),
       S.TEXT_CHILD (S.WITH_CHILDREN (S.ANIMATE_TRANSFORM [V.kind "scale"], [S.TITLE ([], "Zoom")])),
       S.TSPAN ([], [S.STRING " y", S.TEXT_CHILD (S.SET [V.attributeName "x", V.to "20"])]),
       S.TEXT_A (S.link [V.href "#p"], [S.TEXT_PATH ([V.href "#road"],
         [S.TEXT_CHILD (S.ANIMATE [V.attributeName "startOffset"]), S.STRING " z "])])])])

  val () = roundTrip ("SVG core, presentation and reference attributes", fn () =>
    drawing [S.NESTED_SVG ([V.version "1.1", V.baseProfile "full", V.playbackOrder "all",
                            V.timelineBegin "onLoad", V.xmlnsXlink, V.tabIndex "0", V.autofocus],
      [S.A (S.link [V.href "#dot", V.xlinkTitle "More & more", V.pointerEvents "visiblePainted",
                    V.cursor "pointer"], [S.IMAGE [V.href "dot.png", V.imageRendering "pixelated"]]),
       S.TEXT ([V.fontSizeAdjust "0.5", V.fontStretch "condensed", V.fontVariant "small-caps",
                V.textOverflow "ellipsis", V.whiteSpace "pre", V.unicodeBidi "isolate",
                V.glyphOrientationVertical "auto", V.colorRendering "auto"], [S.STRING "  Dot  "])])])

  val () = roundTrip ("SVG resources, shapes and nested viewports", fn () =>
    render (SVG ([V.xmlnsXlink, V.id "two words"],
      [S.METADATA ([], "Research & notes"), S.STYLE ([], "g > path { fill: red }"),
       S.DEFS ([],
         [S.SYMBOL ([V.id "dot", V.viewBox "0 0 1 1"], [S.CIRCLE [V.r "0.4"]]),
          S.RADIAL_GRADIENT ([V.id "rad", V.fx "25%", V.fr "10%"],
            [S.STOP [V.offset "0", V.stopOpacity "0.5"]]),
          S.PATTERN ([V.patternContentUnits "objectBoundingBox"], [S.RECT []]),
          S.CLIP_PATH ([V.id "crop", V.clipPathUnits "userSpaceOnUse"], [S.ELLIPSE []]),
          S.MASK ([V.maskUnits "objectBoundingBox"], [S.POLYGON [V.points "0,0 1,1 2,0"]]),
          S.MARKER ([V.refX "2", V.refY "1", V.markerWidth "2"], [S.PATH []])]),
       S.VIEW [V.viewBox "0 0 4 4"], S.USE [V.xlinkHref "#dot"],
       S.G ([V.clipPath "url(#crop)"], [S.LINE [V.x1 "1", V.y2 "5"],
                                       S.POLYLINE [V.points "1,2 3,4"]]),
       S.SWITCH ([], [S.IMAGE [V.systemLanguage "zh", V.href "img.png",
                               V.preserveAspectRatio "xMidYMid meet"]]),
       S.NESTED_SVG ([V.x "20%"], [S.TITLE ([], "Nested")])])))

  val () = roundTrip ("SVG filter primitives", fn () =>
    drawing [S.FILTER ([V.filterUnits "userSpaceOnUse"],
      [S.FE_BLEND [V.mode "screen", V.input2 "blur"],
       S.FE_COLOR_MATRIX [V.kind "saturate", V.values "0.5"],
       S.FE_COMPONENT_TRANSFER ([], [S.FE_FUNC_R [V.kind "linear", V.slope "2"],
         S.FE_FUNC_G [], S.FE_FUNC_B [], S.FE_FUNC_A []]),
       S.FE_COMPOSITE [V.operator "in"], S.FE_CONVOLVE_MATRIX [V.kernelMatrix "1"],
       S.FE_DIFFUSE_LIGHTING ([V.surfaceScale "5"], S.FE_DISTANT_LIGHT [V.elevation "40"]),
       S.FE_DISPLACEMENT_MAP [V.xChannelSelector "B"], S.FE_DROP_SHADOW [V.dx "2"],
       S.FE_FLOOD [V.floodColor "green"],
       S.FE_GAUSSIAN_BLUR [V.input "SourceGraphic", V.stdDeviation "2", V.result "blur"],
       S.FE_IMAGE [V.href "#icon"], S.FE_MERGE ([], [S.FE_MERGE_NODE [V.input "blur"]]),
       S.FE_MORPHOLOGY [V.radius "1"], S.FE_OFFSET [V.dy "-2"],
       S.FE_SPECULAR_LIGHTING ([V.specularConstant "1"], S.FE_POINT_LIGHT [V.z "10"]),
       S.FE_SPECULAR_LIGHTING ([], S.FE_SPOT_LIGHT [V.pointsAtX "2"]),
       S.FE_TILE [], S.FE_TURBULENCE [V.baseFrequency "1", V.numOctaves "2"]])])

  val () = check ("Animating filters and their primitives", [],
    [SVG ([], [S.FILTER ([V.id "soft"],
      [S.FILTER_CHILD (S.TITLE ([], "Soft focus")),
       S.FE_WITH_CHILDREN (S.FE_GAUSSIAN_BLUR [V.stdDeviation "0"],
         [S.ANIMATE [V.attributeName "stdDeviation", V.to "4", V.dur "1s"]]),
       S.FILTER_CHILD (S.SET [V.attributeName "x", V.to "-5%"])])])], "",
    "<svg><filter id=\"soft\"><title>Soft focus</title><feGaussianBlur stdDeviation=\"0\">" ^
    "<animate attributeName=\"stdDeviation\" to=\"4\" dur=\"1s\"></animate></feGaussianBlur>" ^
    "<set attributeName=\"x\" to=\"-5%\"></set></filter></svg>")

  val () = roundTrip ("Mixed SVG filter children", fn () =>
    drawing [S.FILTER ([],
      [S.FE_COMPONENT_TRANSFER ([],
         [S.TRANSFER_CHILD (S.DESC ([], "Channels")),
          S.TRANSFER_WITH_CHILDREN (S.FE_FUNC_R [V.kind "linear"],
            [S.SET [V.attributeName "slope", V.to "2"]]),
          S.TRANSFER_CHILD (S.SCRIPT ([], "")), S.FE_FUNC_G []]),
       S.FE_SPECULAR_LIGHTING ([], S.LIGHT_WITH_SIBLINGS
         ([S.TITLE ([], "Light")],
          S.LIGHT_WITH_CHILDREN (S.FE_POINT_LIGHT [V.z "5"],
            [S.ANIMATE [V.attributeName "z", V.to "10"]]),
          [S.DESC ([], "Rising")])),
       S.FE_WITH_CHILDREN (S.FE_IMAGE [V.href "#logo"],
         [S.ANIMATE_TRANSFORM [V.attributeName "transform", V.kind "scale"]]),
       S.FE_MERGE ([], [S.MERGE_CHILD (S.DESC ([], "Blend")),
         S.FE_MERGE_NODE_WITH_CHILDREN ([V.input "a"], [S.TITLE ([], "Source")]),
         S.MERGE_CHILD (S.SCRIPT ([], "")), S.FE_MERGE_NODE [V.input "b"]])])])

  val () = check ("SVG links in graphics and text", [],
    [SVG ([], [linkedGraphic, S.TEXT ([], [S.STRING "Read ", linkedText])])], "",
    "<svg><a href=\"/chart\" target=\"_blank\" rel=\"noopener\"><g><circle r=\"8\"></circle></g></a>" ^
    "<text>Read <a href=\"#more\">more</a></text></svg>")

  val () = check ("SVG animation on geometry", [],
    [SVG ([], [
       S.PATH [V.id "route", V.d "M0 10H80"],
       S.WITH_CHILDREN (S.CIRCLE [V.r "3"],
         [S.TITLE ([], "A moving dot"),
          S.ANIMATE [V.attributeName "r", V.values "3;6;3", V.dur "2s", V.repeatCount "indefinite"],
          S.ANIMATE_MOTION ([V.dur "2s", V.rotate "auto"], SOME (S.MPATH [V.href "#route"])),
          S.SET [V.attributeName "fill", V.to "red", V.begin "1s"]]),
       S.ANIMATE_TRANSFORM [V.href "#route", V.attributeName "transform", V.kind "translate",
                            V.from "0 0", V.to "10 0", V.dur "1s"]])], "",
    "<svg><path id=\"route\" d=\"M0 10H80\"></path><circle r=\"3\"><title>A moving dot</title>" ^
    "<animate attributeName=\"r\" values=\"3;6;3\" dur=\"2s\" repeatCount=\"indefinite\"></animate>" ^
    "<animateMotion dur=\"2s\" rotate=\"auto\"><mpath href=\"#route\"></mpath></animateMotion>" ^
    "<set attributeName=\"fill\" to=\"red\" begin=\"1s\"></set></circle>" ^
    "<animateTransform href=\"#route\" attributeName=\"transform\" type=\"translate\"" ^
    " from=\"0 0\" to=\"10 0\" dur=\"1s\"></animateTransform></svg>")

  val () = roundTrip ("SVG timing, interpolation and motion path data", fn () =>
    drawing [S.G ([], [
      S.ANIMATE [V.attributeName "x", V.attributeType "XML", V.from "0", V.by "2", V.begin "0s",
                 V.endTime "5s", V.dur "2s", V.min "1s", V.max "5s", V.repeatDur "4s",
                 V.restart "always", V.fill "freeze", V.additive "sum", V.accumulate "sum"],
      S.ANIMATE_MOTION ([V.path "M0,0 H100", V.calcMode "spline", V.keyTimes "0;1",
                         V.keyPoints "0;1", V.keySplines "0.1 0.8 0.8 1", V.dur "3s"], NONE)])])

  val () = check ("SVG scripts contain character data", [],
    [SVG ([], [S.SCRIPT ([V.kind "application/ecmascript"], "if (a < b && c) show('</script>')"),
               S.SCRIPT ([V.href "/chart.js", V.crossOrigin "anonymous"], "")])], "",
    "<svg><script type=\"application/ecmascript\">if (a &lt; b &amp;&amp; c) show('&lt;/script&gt;')</script>" ^
    "<script href=\"/chart.js\" crossorigin=\"anonymous\"></script></svg>")

  val () = check ("HTML flow inside SVG inside phrasing", [],
    [P (noAttrs, [SVG ([], [S.FOREIGN_OBJECT ([V.width "160", V.height "50"],
      [DIV (class "note", [P (noAttrs, [TEXT "A & B", BR noAttrs, STRONG (noAttrs, [TEXT "C"])]),
                           A (href "/next", [TEXT "Next"])])])])])], "",
    "<p><svg><foreignObject width=\"160\" height=\"50\"><div class=\"note\">" ^
    "<p>A &amp; B<br><strong>C</strong></p><a href=\"/next\">Next</a></div></foreignObject></svg></p>")

  val () =
    case body "<svg><a href='/next'><foreignObject><p>Text</p></foreignObject></a></svg>" of
      [SVG (_, [S.A (fields, [S.FOREIGN_OBJECT (_, [P (_, [TEXT "Text"])])])])] =>
        if V.toList (S.linkAttrs fields) = [("href","/next")] then ()
        else raise Fail "SVG link attributes"
    | _ => raise Fail "HTML nodes in an SVG link"

  (* An outer HTML title is raw text. An SVG title is a child of the
     drawing. A nested or empty SVG must not affect the next HTML token. *)
  val () = List.app canonical
    [("<title>A &amp; B</title><body><svg><title>X &amp; Y</title></svg><br>",
      "<svg><title>X &amp; Y</title></svg><br>"),
     ("<SVG preserveaspectratio='none'><defs>\n<lineargradient gradientunits='objectBoundingBox'>" ^
      "<stop offset='0'/></lineargradient></defs><clippath><path pathlength='1'/></clippath></SVG>",
      "<svg preserveAspectRatio=\"none\"><defs><linearGradient gradientUnits=\"objectBoundingBox\">" ^
      "<stop offset=\"0\"></stop></linearGradient></defs><clipPath><path pathLength=\"1\"></path></clipPath></svg>"),
     ("<svg><svg/><svg><title/><desc/></svg><image href='a'/></svg><img src='b' alt=''>",
      "<svg><svg></svg><svg><title></title><desc></desc></svg><image href=\"a\"></image></svg>" ^
      "<img src=\"b\" alt=\"\">"),
     ("<svg/><span/>text</span><math><mi>x</mi></math>",
      "<svg></svg><span>text</span><math><mi>x</mi></math>"),
     ("<p><svg><text>  &#x3c0; <tspan>A</tspan>  B</text></svg><p>end",
      "<p><svg><text>  \207\128 <tspan>A</tspan>  B</text></svg></p><p>end</p>"),
     ("<svg><style><![CDATA[g > path { fill: red }]]></style>" ^
      "<text><![CDATA[A < B &amp; ] data]]> &amp; C</text></svg>",
      "<svg><style>g &gt; path { fill: red }</style><text>A &lt; B &amp;amp; ] data &amp; C</text></svg>"),
     ("<svg><g systemlanguage='en' requiredextensions='urn:x'/></svg>",
      "<svg><g systemLanguage=\"en\" requiredExtensions=\"urn:x\"></g></svg>"),
     ("<svg><circle r='1' R='2'/></svg>", "<svg><circle r=\"1\" r=\"2\"></circle></svg>"),
     ("<svg><script><![CDATA[if (a < b && c) go()]]></script></svg>",
      "<svg><script>if (a &lt; b &amp;&amp; c) go()</script></svg>"),
     ("<svg><animatemotion keypoints='0;1' keytimes='0;1'><mpath xlink:href='#p'/></animatemotion></svg>",
      "<svg><animateMotion keyPoints=\"0;1\" keyTimes=\"0;1\"><mpath xlink:href=\"#p\"></mpath></animateMotion></svg>"),
     ("<svg><foreignobject/><g><foreignobject><p>One<br><svg><title>Nested</title></svg>" ^
      "<p>Two</foreignobject><image href='a'/></g></svg><br>",
      "<svg><foreignObject></foreignObject><g><foreignObject><p>One<br><svg><title>Nested</title></svg></p>" ^
      "<p>Two</p></foreignObject><image href=\"a\"></image></g></svg><br>"),
     ("<svg><foreignObject><table><tr><td>A</table><math><mi>x</mi></math>" ^
      "<script>if (a < b) go()</script></foreignObject><script>if (a &lt; b) go()</script></svg>",
      "<svg><foreignObject><table><tbody><tr><td>A</td></tr></tbody></table><math><mi>x</mi></math>" ^
      "<script>if (a < b) go()</script></foreignObject><script>if (a &lt; b) go()</script></svg>"),
     ("<button><svg><foreignObject><p>Press</p></foreignObject></svg></button>",
      "<button><svg><foreignObject><p>Press</p></foreignObject></svg></button>"),
     ("<svg><foreignObject><div xmlns='http://www.w3.org/1999/xhtml' style='color: red'>Hi</div></foreignObject></svg>",
      "<svg><foreignObject><div xmlns=\"http://www.w3.org/1999/xhtml\" style=\"color: red\">Hi</div></foreignObject></svg>")]

  val () = List.app canonical
    [("<svg><linearGradient><stop><set attributeName='stop-color' to='red'/></stop>" ^
      "<desc>B</desc><stop/></linearGradient></svg>",
      "<svg><linearGradient><stop><set attributeName=\"stop-color\" to=\"red\"></set></stop>" ^
      "<desc>B</desc><stop></stop></linearGradient></svg>"),
     ("<svg><animateMotion><mpath href='#p'/><title>A</title></animateMotion></svg>",
      "<svg><animateMotion><mpath href=\"#p\"></mpath><title>A</title></animateMotion></svg>"),
     ("<svg><animateMotion><title>B</title><mpath href='#p'/></animateMotion></svg>",
      "<svg><animateMotion><title>B</title><mpath href=\"#p\"></mpath></animateMotion></svg>"),
     ("<svg tabindex='-1' autofocus><text white-space='pre'> X <desc>A</desc> Y </text></svg>",
      "<svg tabindex=\"-1\" autofocus=\"\"><text white-space=\"pre\"> X <desc>A</desc> Y </text></svg>")]

  val () = List.app reject
    ["<![CDATA[x]]>", "<svg><text><![CDATA[unfinished</text></svg>",
     "<svg/><![CDATA[not SVG]]>", "<circle/>", "<svg><path></svg>", "<svg onload='bad()'/>",
     "<svg><g onclick='bad()'/></svg>", "<svg><script><path/></script></svg>",
     "<svg><script src='wrong.js'/></svg>", "<svg><animate href='#x' onbegin='bad()'/></svg>",
     "<svg><mpath href='#p'/></svg>", "<svg><animate><mpath/></animate></svg>",
     "<svg><animateMotion><mpath/><mpath/></animateMotion></svg>",
     "<svg><animateMotion><path/></animateMotion></svg>", "<svg><set keyTimes='1'/></svg>",
     "<svg><a><g><a/></g></a></svg>", "<svg><a><text><a>link</a></text></a></svg>",
     "<svg><text><a><tspan><a>link</a></tspan></a></text></svg>",
     "<button><svg><a href='/'>link</a></svg></button>",
     "<a href='/'><svg><text><a>link</a></text></svg></a>",
     "<svg><a><foreignObject><button>Go</button></foreignObject></a></svg>",
     "<svg><a><foreignObject><svg><a/></svg></foreignObject></a></svg>",
     "<button><svg><foreignObject><input></foreignObject></svg></button>",
     "<form><svg><foreignObject><form></form></foreignObject></svg></form>",
     "<header><svg><foreignObject><footer></footer></foreignObject></svg></header>",
     "<svg><foreignObject><circle/></foreignObject></svg>",
     "<svg><foreignObject><img src='no-alt'></foreignObject></svg>",
     "<svg><g><span>HTML</span></g></svg>", "<svg><unknown/></svg>",
     "<svg><circle d='M1 2'/></svg>", "<svg><g viewBox='0 0 1 1'/></svg>",
     "<svg><rect><circle/></rect></svg>", "<svg><text><path/></text></svg>",
     "<svg><tspan/></svg>", "<svg><stop/></svg>", "<svg><feBlend/></svg>",
     "<svg><linearGradient><rect/></linearGradient></svg>",
     "<svg><linearGradient><animateMotion/></linearGradient></svg>",
     "<svg><radialGradient><stop><title>Invalid</title></stop></radialGradient></svg>",
     "<svg><radialGradient><stop><animateTransform/></stop></radialGradient></svg>",
     "<svg><linearGradient><stop><animate><set/></animate></stop></linearGradient></svg>",
     "<svg><animateMotion><mpath/><desc/> <mpath/></animateMotion></svg>",
     "<svg><animateMotion><mpath><animate/></mpath></animateMotion></svg>",
     "<svg><animateTransform><style/></animateTransform></svg>",
     "<svg><set>raw</set></svg>", "<svg><view><circle/></view></svg>",
     "<svg><image><linearGradient/></image></svg>", "<svg><use><marker/></use></svg>",
     "<svg><text><tspan><animateMotion/></tspan></text></svg>",
     "<svg><text><textPath><a><textPath/></a></textPath></text></svg>",
     "<svg><circle xlink:title='Wrong'/></svg>", "<svg><path origin='default'/></svg>",
     "<svg><filter><feMerge><feOffset/></feMerge></filter></svg>",
     "<svg><filter><feDiffuseLighting/></filter></svg>",
     "<svg><filter><feDiffuseLighting><title>Missing light</title></feDiffuseLighting></filter></svg>",
     "<svg><filter><feSpecularLighting><fePointLight/><desc/><feSpotLight/></feSpecularLighting></filter></svg>",
     "<svg><filter><feGaussianBlur><animateTransform/></feGaussianBlur></filter></svg>",
     "<svg><filter><feMerge><animate/></feMerge></filter></svg>",
     "<svg><filter><feComponentTransfer><set/></feComponentTransfer></filter></svg>",
     "<svg><filter><feImage><animateMotion/></feImage></filter></svg>",
     "<svg><filter><style/></filter></svg>",
     "<a href='/'><svg><a href='#x'><circle/></a></svg></a>"]
  val () = List.app (fn f => invalid "invalid SVG content" f)
    [fn () => drawing [S.FILTER ([], [S.FILTER_CHILD (S.ANIMATE_MOTION ([], NONE))])],
     fn () => drawing [S.FILTER ([], [S.FE_WITH_CHILDREN (S.FE_GAUSSIAN_BLUR [], [S.ANIMATE_TRANSFORM []])])],
     fn () => drawing [S.FILTER ([], [S.FE_MERGE ([], [S.MERGE_CHILD (S.SET [])])])],
     fn () => drawing [S.FILTER ([], [S.FE_COMPONENT_TRANSFER ([], [S.TRANSFER_CHILD (S.ANIMATE [])])])],
     fn () => drawing [S.FILTER ([], [S.FE_WITH_CHILDREN (S.FE_MERGE ([], []), [])])],
     fn () => drawing [S.LINEAR_GRADIENT ([], [S.GRADIENT_CHILD (S.CIRCLE [])])],
     fn () => drawing [S.LINEAR_GRADIENT ([], [S.GRADIENT_CHILD (S.ANIMATE_MOTION ([], NONE))])],
     fn () => drawing [S.RADIAL_GRADIENT ([], [S.STOP_WITH_CHILDREN ([], [S.TITLE ([], "Bad")])])],
     fn () => drawing [S.RADIAL_GRADIENT ([], [S.STOP_WITH_CHILDREN ([], [S.ANIMATE_TRANSFORM []])])],
     fn () => drawing [S.WITH_CHILDREN (S.ANIMATE [], [S.STYLE ([], "")])],
     fn () => drawing [S.ANIMATE_MOTION ([], SOME (S.MPATH_WITH_CHILDREN ([], [S.RECT []])))],
     fn () => drawing [S.ANIMATE_MOTION_WITH_PATH ([], [], S.MPATH [], [S.ANIMATE []])],
     fn () => drawing [S.TEXT ([], [S.TSPAN ([], [S.TEXT_CHILD (S.ANIMATE_TRANSFORM [])])])],
     fn () => drawing [S.TEXT ([], [S.TSPAN ([], [S.TEXT_A (S.link [], [S.TEXT_PATH ([], [])])])])],
     fn () => drawing [S.WITH_CHILDREN (S.IMAGE [], [S.LINEAR_GRADIENT ([], [])])]]
  val () = List.app (fn f => invalid "invalid SVG attribute" f)
    [fn () => drawing [S.WITH_CHILDREN (S.CIRCLE [], [S.RECT []])],
     fn () => drawing [S.WITH_CHILDREN (S.G ([], []), [S.TITLE ([], "wrong")])],
     fn () => drawing [S.ANIMATE [V.keyPoints "1"]],
     fn () => drawing [S.SCRIPT ([V.dur "3s"], "")],
     fn () => drawing [S.CIRCLE [V.d "M1 2"]],
     fn () => drawing [S.G ([V.viewBox "0 0 1 1"], [])],
     fn () => drawing [S.PATH [V.data "x onload" "bad"]]]
end
