(* Inline SVG. HTML.SVG owns the outer element, and SVG owns its contents.
   https://www.w3.org/TR/SVG2/eltindex.html *)
signature SVG_CONTENT =
sig
  type attribute
  type attrs = attribute list
  structure Attr : sig
    val toList : attrs -> (string * string) list
    val xmlns : attribute
    val xmlnsXlink : attribute
    val ariaHidden : bool -> attribute
    val data : string -> string -> attribute
    val aria : string -> string -> attribute

    (* Identity, language and accessibility. *)
    val id : string -> attribute
    val class : string -> attribute
    val style : string -> attribute
    val lang : string -> attribute
    val role : string -> attribute
    val focusable : string -> attribute
    val tabIndex : string -> attribute
    val autofocus : attribute
    val ariaLabel : string -> attribute
    val ariaLabelledBy : string -> attribute
    val ariaDescribedBy : string -> attribute
    val xmlSpace : string -> attribute
    val xmlLang : string -> attribute

    (* Viewport and geometry. *)
    val viewBox : string -> attribute
    val preserveAspectRatio : string -> attribute
    val version : string -> attribute
    val baseProfile : string -> attribute
    val playbackOrder : string -> attribute
    val timelineBegin : string -> attribute
    val x : string -> attribute
    val y : string -> attribute
    val width : string -> attribute
    val height : string -> attribute
    val cx : string -> attribute
    val cy : string -> attribute
    val r : string -> attribute
    val rx : string -> attribute
    val ry : string -> attribute
    val x1 : string -> attribute
    val y1 : string -> attribute
    val x2 : string -> attribute
    val y2 : string -> attribute
    val d : string -> attribute
    val points : string -> attribute
    val pathLength : string -> attribute
    val transform : string -> attribute
    val transformOrigin : string -> attribute

    (* Paint and compositing. *)
    val color : string -> attribute
    val fill : string -> attribute
    val fillRule : string -> attribute
    val fillOpacity : string -> attribute
    val stroke : string -> attribute
    val strokeWidth : string -> attribute
    val strokeLinecap : string -> attribute
    val strokeLinejoin : string -> attribute
    val strokeMiterlimit : string -> attribute
    val strokeDasharray : string -> attribute
    val strokeDashoffset : string -> attribute
    val strokeOpacity : string -> attribute
    val opacity : string -> attribute
    val vectorEffect : string -> attribute
    val paintOrder : string -> attribute
    val shapeRendering : string -> attribute
    val colorInterpolation : string -> attribute
    val colorInterpolationFilters : string -> attribute
    val colorRendering : string -> attribute
    val imageRendering : string -> attribute
    val cursor : string -> attribute
    val pointerEvents : string -> attribute
    val display : string -> attribute
    val visibility : string -> attribute
    val overflow : string -> attribute
    val clipPath : string -> attribute
    val clipRule : string -> attribute
    val mask : string -> attribute
    val maskType : string -> attribute
    val filter : string -> attribute
    val markerStart : string -> attribute
    val markerMid : string -> attribute
    val markerEnd : string -> attribute

    (* References and definitions. *)
    val href : string -> attribute
    val xlinkHref : string -> attribute
    val xlinkTitle : string -> attribute
    val gradientUnits : string -> attribute
    val gradientTransform : string -> attribute
    val spreadMethod : string -> attribute
    val fx : string -> attribute
    val fy : string -> attribute
    val fr : string -> attribute
    val offset : string -> attribute
    val stopColor : string -> attribute
    val stopOpacity : string -> attribute
    val clipPathUnits : string -> attribute
    val maskUnits : string -> attribute
    val maskContentUnits : string -> attribute
    val patternUnits : string -> attribute
    val patternContentUnits : string -> attribute
    val patternTransform : string -> attribute
    val markerWidth : string -> attribute
    val markerHeight : string -> attribute
    val markerUnits : string -> attribute
    val orient : string -> attribute
    val refX : string -> attribute
    val refY : string -> attribute
    val systemLanguage : string -> attribute

    (* Links and scripts. *)
    val target : string -> attribute
    val download : string -> attribute
    val ping : string -> attribute
    val rel : string -> attribute
    val hreflang : string -> attribute
    val referrerPolicy : string -> attribute
    val crossOrigin : string -> attribute
    val nonce : string -> attribute
    val media : string -> attribute
    val title : string -> attribute
    val requiredExtensions : string -> attribute

    (* Animation targets, timing and interpolation. *)
    val attributeName : string -> attribute
    val attributeType : string -> attribute
    val begin : string -> attribute
    val endTime : string -> attribute
    val dur : string -> attribute
    val min : string -> attribute
    val max : string -> attribute
    val restart : string -> attribute
    val repeatCount : string -> attribute
    val repeatDur : string -> attribute
    val calcMode : string -> attribute
    val keyTimes : string -> attribute
    val keySplines : string -> attribute
    val from : string -> attribute
    val to : string -> attribute
    val by : string -> attribute
    val additive : string -> attribute
    val accumulate : string -> attribute
    val path : string -> attribute
    val origin : string -> attribute
    val keyPoints : string -> attribute

    (* Text. *)
    val dx : string -> attribute
    val dy : string -> attribute
    val rotate : string -> attribute
    val fontFamily : string -> attribute
    val fontSize : string -> attribute
    val fontSizeAdjust : string -> attribute
    val fontStretch : string -> attribute
    val fontVariant : string -> attribute
    val fontStyle : string -> attribute
    val fontWeight : string -> attribute
    val textAnchor : string -> attribute
    val textDecoration : string -> attribute
    val textRendering : string -> attribute
    val textOverflow : string -> attribute
    val whiteSpace : string -> attribute
    val dominantBaseline : string -> attribute
    val alignmentBaseline : string -> attribute
    val baselineShift : string -> attribute
    val letterSpacing : string -> attribute
    val wordSpacing : string -> attribute
    val writingMode : string -> attribute
    val direction : string -> attribute
    val unicodeBidi : string -> attribute
    val glyphOrientationVertical : string -> attribute
    val textLength : string -> attribute
    val lengthAdjust : string -> attribute
    val startOffset : string -> attribute
    val method : string -> attribute
    val spacing : string -> attribute
    val side : string -> attribute

    (* Filters and light sources. *)
    val filterUnits : string -> attribute
    val primitiveUnits : string -> attribute
    val input : string -> attribute
    val input2 : string -> attribute
    val result : string -> attribute
    val stdDeviation : string -> attribute
    val edgeMode : string -> attribute
    val mode : string -> attribute
    val kind : string -> attribute
    val values : string -> attribute
    val operator : string -> attribute
    val k1 : string -> attribute
    val k2 : string -> attribute
    val k3 : string -> attribute
    val k4 : string -> attribute
    val radius : string -> attribute
    val floodColor : string -> attribute
    val floodOpacity : string -> attribute
    val scale : string -> attribute
    val xChannelSelector : string -> attribute
    val yChannelSelector : string -> attribute
    val baseFrequency : string -> attribute
    val numOctaves : string -> attribute
    val seed : string -> attribute
    val stitchTiles : string -> attribute
    val order : string -> attribute
    val kernelMatrix : string -> attribute
    val divisor : string -> attribute
    val bias : string -> attribute
    val targetX : string -> attribute
    val targetY : string -> attribute
    val kernelUnitLength : string -> attribute
    val preserveAlpha : string -> attribute
    val lightingColor : string -> attribute
    val surfaceScale : string -> attribute
    val diffuseConstant : string -> attribute
    val specularConstant : string -> attribute
    val specularExponent : string -> attribute
    val azimuth : string -> attribute
    val elevation : string -> attribute
    val z : string -> attribute
    val pointsAtX : string -> attribute
    val pointsAtY : string -> attribute
    val pointsAtZ : string -> attribute
    val limitingConeAngle : string -> attribute
    val tableValues : string -> attribute
    val slope : string -> attribute
    val intercept : string -> attribute
    val amplitude : string -> attribute
    val exponent : string -> attribute
  end

  (* As in HTML, only a link outside another link or button can acquire
     its attributes. An SVG link can wrap a drawing or a run of text. *)
  type interactive_forbidden
  type 'policy link_attrs
  val link : attrs -> HTMLAttrs.interactive_allowed link_attrs
  val linkAttrs : 'policy link_attrs -> attrs

  datatype metadata_item =
      METADATA_TEXT of string
    | METADATA_ELEMENT of string * (string * string) list * metadata_item list

  (* These child lists share the same support elements, including descriptions
     whose HTML context comes from the enclosing drawing. *)
  datatype ('flow, 'phrasing) light_in =
      FE_DISTANT_LIGHT of attrs | FE_POINT_LIGHT of attrs | FE_SPOT_LIGHT of attrs
    | LIGHT_WITH_CHILDREN of ('flow, 'phrasing) light_in *
                             (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list
    | LIGHT_WITH_SIBLINGS of (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list *
                             ('flow, 'phrasing) light_in *
                             (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list
  and ('flow, 'phrasing) transfer_in =
      FE_FUNC_R of attrs | FE_FUNC_G of attrs | FE_FUNC_B of attrs | FE_FUNC_A of attrs
    | TRANSFER_WITH_CHILDREN of ('flow, 'phrasing) transfer_in *
                                (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list
    | TRANSFER_CHILD of (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node
  and ('flow, 'phrasing) merge_node_in =
      FE_MERGE_NODE of attrs
    | FE_MERGE_NODE_WITH_CHILDREN of attrs * (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list
    | MERGE_CHILD of (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node
  and ('flow, 'phrasing) primitive_in =
      FE_BLEND of attrs
    | FE_COLOR_MATRIX of attrs
    | FE_COMPONENT_TRANSFER of attrs * ('flow, 'phrasing) transfer_in list
    | FE_COMPOSITE of attrs
    | FE_CONVOLVE_MATRIX of attrs
    | FE_DIFFUSE_LIGHTING of attrs * ('flow, 'phrasing) light_in
    | FE_DISPLACEMENT_MAP of attrs
    | FE_DROP_SHADOW of attrs
    | FE_FLOOD of attrs
    | FE_GAUSSIAN_BLUR of attrs
    | FE_IMAGE of attrs
    | FE_MERGE of attrs * ('flow, 'phrasing) merge_node_in list
    | FE_MORPHOLOGY of attrs
    | FE_OFFSET of attrs
    | FE_SPECULAR_LIGHTING of attrs * ('flow, 'phrasing) light_in
    | FE_TILE of attrs
    | FE_TURBULENCE of attrs
    | FE_WITH_CHILDREN of ('flow, 'phrasing) primitive_in *
                          (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list
    | FILTER_CHILD of (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node

  and ('flow, 'phrasing) mpath_in =
      MPATH of attrs
    | MPATH_WITH_CHILDREN of attrs * (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list

  and ('flow, 'phrasing) gradient_child_in =
      STOP of attrs
    | STOP_WITH_CHILDREN of attrs * (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list
    | GRADIENT_CHILD of (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node

  (* A title takes HTML phrasing content, a description takes flow.
     Only a drawing also admits foreignObject. Under a link, all three
     positions use the enclosing noninteractive HTML types. TEXT_CHILD
     excludes a direct A (use TEXT_A) but resources inside it can contain
     links whenever the surrounding text allows them. *)
  and ('directLink, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node =
      G of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | DEFS of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | SYMBOL of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | NESTED_SVG of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | SWITCH of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | A of 'directLink link_attrs *
           (interactive_forbidden, interactive_forbidden, 'linkedFlow, 'linkedFlow, 'linkedPhrasing,
            'linkedFlow, 'linkedPhrasing) node list
    | FOREIGN_OBJECT of attrs * 'foreign list
    | SCRIPT of attrs * string
    | ANIMATE of attrs
    | ANIMATE_TRANSFORM of attrs
    | ANIMATE_MOTION of attrs * ('flow, 'phrasing) mpath_in option
    | ANIMATE_MOTION_WITH_PATH of attrs *
                                  (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list *
                                  ('flow, 'phrasing) mpath_in *
                                  (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node list
    | SET of attrs
    | WITH_CHILDREN of ('directLink, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node *
                       ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | USE of attrs
    | VIEW of attrs
    | IMAGE of attrs
    | PATH of attrs
    | RECT of attrs
    | CIRCLE of attrs
    | ELLIPSE of attrs
    | LINE of attrs
    | POLYLINE of attrs
    | POLYGON of attrs
    | TITLE of attrs * string
    | DESC of attrs * string
    | METADATA of attrs * string
    | TITLE_WITH_CONTENT of attrs * 'phrasing list
    | DESC_WITH_CONTENT of attrs * 'flow list
    | METADATA_WITH_CONTENT of attrs * metadata_item list
    | STYLE of attrs * string
    | TEXT of attrs * ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) text_in list
    | LINEAR_GRADIENT of attrs * ('flow, 'phrasing) gradient_child_in list
    | RADIAL_GRADIENT of attrs * ('flow, 'phrasing) gradient_child_in list
    | PATTERN of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | CLIP_PATH of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | MASK of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | MARKER of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | FILTER of attrs * ('flow, 'phrasing) primitive_in list

  and ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) text_in =
      STRING of string
    | TSPAN of attrs * ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) text_in list
    | TEXT_PATH of attrs * ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) text_in list
    | TEXT_A of 'policy link_attrs *
                (interactive_forbidden, 'linkedFlow, 'linkedPhrasing, 'linkedFlow, 'linkedPhrasing) text_in list
    | TEXT_CHILD of (interactive_forbidden, 'policy, 'flow, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node

  type ('flow, 'phrasing) supporting_in =
    (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node
  type ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) element_in =
    ('policy, 'policy, 'flow, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node
end

structure SVGInternal :> sig
  include SVG_CONTENT
  val read : {link : attrs -> 'policy link_attrs,
              flow : HTMLSyntax.parsetree -> 'flow, phrasing : HTMLSyntax.parsetree -> 'phrasing,
              linkedFlow : HTMLSyntax.parsetree -> 'linkedFlow,
              linkedPhrasing : HTMLSyntax.parsetree -> 'linkedPhrasing}
             -> HTMLSyntax.fields * HTMLSyntax.parsetree list
             -> attrs * ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) element_in list
  val render : {element : string -> HTMLSyntax.fields -> string -> string,
                escape : string -> string, linksAllowed : bool,
                flow : 'flow list -> string, phrasing : 'phrasing list -> string,
                linkedFlow : 'linkedFlow list -> string, linkedPhrasing : 'linkedPhrasing list -> string}
               -> attrs * ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) element_in list -> string
end =
struct
  type attribute = string * string
  type attrs = attribute list
  fun invalid message = raise HTMLCheck.InvalidHTML message
  val lower = String.map Char.toLower

  (* Dynamic names are restricted to a single lowercase attribute. *)
  val suffix = HTMLCheck.customName
  structure Attr =
  struct
    fun toList attrs = attrs
    fun attr name value : attribute = (name, value)
    val xmlns = attr "xmlns" "http://www.w3.org/2000/svg"
    val xmlnsXlink = attr "xmlns:xlink" "http://www.w3.org/1999/xlink"
    fun ariaHidden b = attr "aria-hidden" (Bool.toString b)
    fun custom prefix name =
      if suffix name then attr (prefix ^ name) else invalid ("Invalid " ^ prefix ^ " attribute")
    val data = custom "data-"
    val aria = custom "aria-"

    val id = attr "id"
    val class = attr "class"
    val style = attr "style"
    val lang = attr "lang"
    val role = attr "role"
    val focusable = attr "focusable"
    val tabIndex = attr "tabindex"
    val autofocus = attr "autofocus" ""
    val ariaLabel = attr "aria-label"
    val ariaLabelledBy = attr "aria-labelledby"
    val ariaDescribedBy = attr "aria-describedby"
    val xmlSpace = attr "xml:space"
    val xmlLang = attr "xml:lang"

    val viewBox = attr "viewBox"
    val preserveAspectRatio = attr "preserveAspectRatio"
    val version = attr "version"
    val baseProfile = attr "baseProfile"
    val playbackOrder = attr "playbackorder"
    val timelineBegin = attr "timelinebegin"
    val x = attr "x"
    val y = attr "y"
    val width = attr "width"
    val height = attr "height"
    val cx = attr "cx"
    val cy = attr "cy"
    val r = attr "r"
    val rx = attr "rx"
    val ry = attr "ry"
    val x1 = attr "x1"
    val y1 = attr "y1"
    val x2 = attr "x2"
    val y2 = attr "y2"
    val d = attr "d"
    val points = attr "points"
    val pathLength = attr "pathLength"
    val transform = attr "transform"
    val transformOrigin = attr "transform-origin"

    val color = attr "color"
    val fill = attr "fill"
    val fillRule = attr "fill-rule"
    val fillOpacity = attr "fill-opacity"
    val stroke = attr "stroke"
    val strokeWidth = attr "stroke-width"
    val strokeLinecap = attr "stroke-linecap"
    val strokeLinejoin = attr "stroke-linejoin"
    val strokeMiterlimit = attr "stroke-miterlimit"
    val strokeDasharray = attr "stroke-dasharray"
    val strokeDashoffset = attr "stroke-dashoffset"
    val strokeOpacity = attr "stroke-opacity"
    val opacity = attr "opacity"
    val vectorEffect = attr "vector-effect"
    val paintOrder = attr "paint-order"
    val shapeRendering = attr "shape-rendering"
    val colorInterpolation = attr "color-interpolation"
    val colorInterpolationFilters = attr "color-interpolation-filters"
    val colorRendering = attr "color-rendering"
    val imageRendering = attr "image-rendering"
    val cursor = attr "cursor"
    val pointerEvents = attr "pointer-events"
    val display = attr "display"
    val visibility = attr "visibility"
    val overflow = attr "overflow"
    val clipPath = attr "clip-path"
    val clipRule = attr "clip-rule"
    val mask = attr "mask"
    val maskType = attr "mask-type"
    val filter = attr "filter"
    val markerStart = attr "marker-start"
    val markerMid = attr "marker-mid"
    val markerEnd = attr "marker-end"

    val href = attr "href"
    val xlinkHref = attr "xlink:href"
    val xlinkTitle = attr "xlink:title"
    val gradientUnits = attr "gradientUnits"
    val gradientTransform = attr "gradientTransform"
    val spreadMethod = attr "spreadMethod"
    val fx = attr "fx"
    val fy = attr "fy"
    val fr = attr "fr"
    val offset = attr "offset"
    val stopColor = attr "stop-color"
    val stopOpacity = attr "stop-opacity"
    val clipPathUnits = attr "clipPathUnits"
    val maskUnits = attr "maskUnits"
    val maskContentUnits = attr "maskContentUnits"
    val patternUnits = attr "patternUnits"
    val patternContentUnits = attr "patternContentUnits"
    val patternTransform = attr "patternTransform"
    val markerWidth = attr "markerWidth"
    val markerHeight = attr "markerHeight"
    val markerUnits = attr "markerUnits"
    val orient = attr "orient"
    val refX = attr "refX"
    val refY = attr "refY"
    val systemLanguage = attr "systemLanguage"

    val target = attr "target"
    val download = attr "download"
    val ping = attr "ping"
    val rel = attr "rel"
    val hreflang = attr "hreflang"
    val referrerPolicy = attr "referrerpolicy"
    val crossOrigin = attr "crossorigin"
    val nonce = attr "nonce"
    val media = attr "media"
    val title = attr "title"
    val requiredExtensions = attr "requiredExtensions"

    val attributeName = attr "attributeName"
    val attributeType = attr "attributeType"
    val begin = attr "begin"
    val endTime = attr "end"
    val dur = attr "dur"
    val min = attr "min"
    val max = attr "max"
    val restart = attr "restart"
    val repeatCount = attr "repeatCount"
    val repeatDur = attr "repeatDur"
    val calcMode = attr "calcMode"
    val keyTimes = attr "keyTimes"
    val keySplines = attr "keySplines"
    val from = attr "from"
    val to = attr "to"
    val by = attr "by"
    val additive = attr "additive"
    val accumulate = attr "accumulate"
    val path = attr "path"
    val origin = attr "origin"
    val keyPoints = attr "keyPoints"

    val dx = attr "dx"
    val dy = attr "dy"
    val rotate = attr "rotate"
    val fontFamily = attr "font-family"
    val fontSize = attr "font-size"
    val fontSizeAdjust = attr "font-size-adjust"
    val fontStretch = attr "font-stretch"
    val fontVariant = attr "font-variant"
    val fontStyle = attr "font-style"
    val fontWeight = attr "font-weight"
    val textAnchor = attr "text-anchor"
    val textDecoration = attr "text-decoration"
    val textRendering = attr "text-rendering"
    val textOverflow = attr "text-overflow"
    val whiteSpace = attr "white-space"
    val dominantBaseline = attr "dominant-baseline"
    val alignmentBaseline = attr "alignment-baseline"
    val baselineShift = attr "baseline-shift"
    val letterSpacing = attr "letter-spacing"
    val wordSpacing = attr "word-spacing"
    val writingMode = attr "writing-mode"
    val direction = attr "direction"
    val unicodeBidi = attr "unicode-bidi"
    val glyphOrientationVertical = attr "glyph-orientation-vertical"
    val textLength = attr "textLength"
    val lengthAdjust = attr "lengthAdjust"
    val startOffset = attr "startOffset"
    val method = attr "method"
    val spacing = attr "spacing"
    val side = attr "side"

    val filterUnits = attr "filterUnits"
    val primitiveUnits = attr "primitiveUnits"
    val input = attr "in"
    val input2 = attr "in2"
    val result = attr "result"
    val stdDeviation = attr "stdDeviation"
    val edgeMode = attr "edgeMode"
    val mode = attr "mode"
    val kind = attr "type"
    val values = attr "values"
    val operator = attr "operator"
    val k1 = attr "k1"
    val k2 = attr "k2"
    val k3 = attr "k3"
    val k4 = attr "k4"
    val radius = attr "radius"
    val floodColor = attr "flood-color"
    val floodOpacity = attr "flood-opacity"
    val scale = attr "scale"
    val xChannelSelector = attr "xChannelSelector"
    val yChannelSelector = attr "yChannelSelector"
    val baseFrequency = attr "baseFrequency"
    val numOctaves = attr "numOctaves"
    val seed = attr "seed"
    val stitchTiles = attr "stitchTiles"
    val order = attr "order"
    val kernelMatrix = attr "kernelMatrix"
    val divisor = attr "divisor"
    val bias = attr "bias"
    val targetX = attr "targetX"
    val targetY = attr "targetY"
    val kernelUnitLength = attr "kernelUnitLength"
    val preserveAlpha = attr "preserveAlpha"
    val lightingColor = attr "lighting-color"
    val surfaceScale = attr "surfaceScale"
    val diffuseConstant = attr "diffuseConstant"
    val specularConstant = attr "specularConstant"
    val specularExponent = attr "specularExponent"
    val azimuth = attr "azimuth"
    val elevation = attr "elevation"
    val z = attr "z"
    val pointsAtX = attr "pointsAtX"
    val pointsAtY = attr "pointsAtY"
    val pointsAtZ = attr "pointsAtZ"
    val limitingConeAngle = attr "limitingConeAngle"
    val tableValues = attr "tableValues"
    val slope = attr "slope"
    val intercept = attr "intercept"
    val amplitude = attr "amplitude"
    val exponent = attr "exponent"
  end

  type interactive_forbidden = unit
  type 'policy link_attrs = attrs
  fun link a = a
  fun linkAttrs a = a

  datatype metadata_item =
      METADATA_TEXT of string
    | METADATA_ELEMENT of string * (string * string) list * metadata_item list

  (* These child lists share the same support elements, including descriptions
     whose HTML context comes from the enclosing drawing. *)
  datatype ('flow, 'phrasing) light_in =
      FE_DISTANT_LIGHT of attrs | FE_POINT_LIGHT of attrs | FE_SPOT_LIGHT of attrs
    | LIGHT_WITH_CHILDREN of ('flow, 'phrasing) light_in * ('flow, 'phrasing) supporting_in list
    | LIGHT_WITH_SIBLINGS of ('flow, 'phrasing) supporting_in list * ('flow, 'phrasing) light_in * ('flow, 'phrasing) supporting_in list
  and ('flow, 'phrasing) transfer_in =
      FE_FUNC_R of attrs | FE_FUNC_G of attrs | FE_FUNC_B of attrs | FE_FUNC_A of attrs
    | TRANSFER_WITH_CHILDREN of ('flow, 'phrasing) transfer_in * ('flow, 'phrasing) supporting_in list
    | TRANSFER_CHILD of ('flow, 'phrasing) supporting_in
  and ('flow, 'phrasing) merge_node_in =
      FE_MERGE_NODE of attrs
    | FE_MERGE_NODE_WITH_CHILDREN of attrs * ('flow, 'phrasing) supporting_in list
    | MERGE_CHILD of ('flow, 'phrasing) supporting_in
  and ('flow, 'phrasing) primitive_in =
      FE_BLEND of attrs
    | FE_COLOR_MATRIX of attrs
    | FE_COMPONENT_TRANSFER of attrs * ('flow, 'phrasing) transfer_in list
    | FE_COMPOSITE of attrs
    | FE_CONVOLVE_MATRIX of attrs
    | FE_DIFFUSE_LIGHTING of attrs * ('flow, 'phrasing) light_in
    | FE_DISPLACEMENT_MAP of attrs
    | FE_DROP_SHADOW of attrs
    | FE_FLOOD of attrs
    | FE_GAUSSIAN_BLUR of attrs
    | FE_IMAGE of attrs
    | FE_MERGE of attrs * ('flow, 'phrasing) merge_node_in list
    | FE_MORPHOLOGY of attrs
    | FE_OFFSET of attrs
    | FE_SPECULAR_LIGHTING of attrs * ('flow, 'phrasing) light_in
    | FE_TILE of attrs
    | FE_TURBULENCE of attrs
    | FE_WITH_CHILDREN of ('flow, 'phrasing) primitive_in * ('flow, 'phrasing) supporting_in list
    | FILTER_CHILD of ('flow, 'phrasing) supporting_in

  and ('flow, 'phrasing) mpath_in =
      MPATH of attrs
    | MPATH_WITH_CHILDREN of attrs * ('flow, 'phrasing) supporting_in list

  and ('flow, 'phrasing) gradient_child_in =
      STOP of attrs
    | STOP_WITH_CHILDREN of attrs * ('flow, 'phrasing) supporting_in list
    | GRADIENT_CHILD of ('flow, 'phrasing) supporting_in

  (* A title takes HTML phrasing content, a description takes flow.
     Only a drawing also admits foreignObject. Under a link, all three
     positions use the enclosing noninteractive HTML types. TEXT_CHILD
     excludes a direct A (use TEXT_A) but resources inside it can contain
     links whenever the surrounding text allows them. *)
  and ('directLink, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node =
      G of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | DEFS of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | SYMBOL of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | NESTED_SVG of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | SWITCH of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | A of 'directLink link_attrs *
           (interactive_forbidden, interactive_forbidden, 'linkedFlow, 'linkedFlow, 'linkedPhrasing,
            'linkedFlow, 'linkedPhrasing) node list
    | FOREIGN_OBJECT of attrs * 'foreign list
    | SCRIPT of attrs * string
    | ANIMATE of attrs
    | ANIMATE_TRANSFORM of attrs
    | ANIMATE_MOTION of attrs * ('flow, 'phrasing) mpath_in option
    | ANIMATE_MOTION_WITH_PATH of attrs * ('flow, 'phrasing) supporting_in list *
                                  ('flow, 'phrasing) mpath_in *
                                  ('flow, 'phrasing) supporting_in list
    | SET of attrs
    | WITH_CHILDREN of ('directLink, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node *
                       ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | USE of attrs
    | VIEW of attrs
    | IMAGE of attrs
    | PATH of attrs
    | RECT of attrs
    | CIRCLE of attrs
    | ELLIPSE of attrs
    | LINE of attrs
    | POLYLINE of attrs
    | POLYGON of attrs
    | TITLE of attrs * string
    | DESC of attrs * string
    | METADATA of attrs * string
    | TITLE_WITH_CONTENT of attrs * 'phrasing list
    | DESC_WITH_CONTENT of attrs * 'flow list
    | METADATA_WITH_CONTENT of attrs * metadata_item list
    | STYLE of attrs * string
    | TEXT of attrs * ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) text_in list
    | LINEAR_GRADIENT of attrs * ('flow, 'phrasing) gradient_child_in list
    | RADIAL_GRADIENT of attrs * ('flow, 'phrasing) gradient_child_in list
    | PATTERN of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | CLIP_PATH of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | MASK of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | MARKER of attrs * ('policy, 'policy, 'foreign, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node list
    | FILTER of attrs * ('flow, 'phrasing) primitive_in list

  and ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) text_in =
      STRING of string
    | TSPAN of attrs * ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) text_in list
    | TEXT_PATH of attrs * ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) text_in list
    | TEXT_A of 'policy link_attrs *
                (interactive_forbidden, 'linkedFlow, 'linkedPhrasing, 'linkedFlow, 'linkedPhrasing) text_in list
    | TEXT_CHILD of (interactive_forbidden, 'policy, 'flow, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node
  withtype ('flow, 'phrasing) supporting_in =
    (interactive_forbidden, interactive_forbidden, unit, 'flow, 'phrasing, unit, unit) node
  type ('policy, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) element_in =
    ('policy, 'policy, 'flow, 'flow, 'phrasing, 'linkedFlow, 'linkedPhrasing) node

  (* SVG-specific attributes keep their spelling in the tree. The HTML
     lexer folds names to lowercase, so recover the spelling at this boundary.
     https://html.spec.whatwg.org/multipage/parsing.html#adjust-svg-attributes *)
  fun nameTable names = map (fn name => (lower name, name)) names
  val globals = nameTable
    ["id","class","style","lang","role","focusable","tabindex","autofocus","xml:space","xml:lang",
     "systemLanguage","requiredExtensions","transform","transform-origin",
     "color","fill","fill-rule","fill-opacity","stroke","stroke-width","stroke-linecap",
     "stroke-linejoin","stroke-miterlimit","stroke-dasharray","stroke-dashoffset",
     "stroke-opacity","opacity","vector-effect","paint-order","shape-rendering",
     "color-interpolation","color-interpolation-filters","display","visibility","overflow",
     "clip-path","clip-rule","mask","mask-type","filter","marker-start","marker-mid",
     "marker-end","stop-color","stop-opacity","flood-color","flood-opacity","lighting-color",
     "font-family","font-size","font-size-adjust","font-stretch","font-variant",
     "glyph-orientation-vertical","text-overflow","white-space","font-style","font-weight","text-anchor","text-decoration",
     "text-rendering","dominant-baseline","alignment-baseline","baseline-shift",
     "letter-spacing","word-spacing","writing-mode","direction","pointer-events",
     "image-rendering","color-rendering","cursor","unicode-bidi"]

  val box = ["x","y","width","height"]
  val view = ["viewBox","preserveAspectRatio"]
  val reference = ["href","xlink:href"]
  val titledReference = "xlink:title" :: reference
  val timing = ["begin","end","dur","min","max","restart","repeatCount","repeatDur"] @ reference
  val animation = ["from","to","by","values","calcMode","keyTimes","keySplines",
                   "additive","accumulate"] @ timing
  val gradient = ["gradientUnits","gradientTransform","spreadMethod"] @ titledReference
  val textPosition = ["x","y","dx","dy","rotate","textLength","lengthAdjust"]
  val output = "result" :: box
  val input = "in" :: output
  val lighting = ["surfaceScale","kernelUnitLength"] @ input
  val transferFields = ["type","tableValues","slope","intercept","amplitude","exponent","offset"]
  fun localNames "svg" = ["xmlns","xmlns:xlink","version","baseProfile","playbackorder","timelinebegin"] @ view @ box
    | localNames "a" = ["target","download","ping","rel","hreflang","type","referrerpolicy"] @ titledReference
    | localNames "foreignobject" = box
    | localNames "script" = ["type","crossorigin","nonce"] @ titledReference
    | localNames "animate" = ["attributeName","attributeType"] @ animation
    | localNames "animatetransform" = ["attributeName","attributeType","type"] @ animation
    | localNames "animatemotion" = ["path","keyPoints","rotate","origin"] @ animation
    | localNames "mpath" = reference
    | localNames "set" = ["attributeName","attributeType","to"] @ timing
    | localNames "view" = view
    | localNames "image" = ["preserveAspectRatio","crossorigin"] @ titledReference @ box
    | localNames "use" = titledReference @ box
    | localNames "symbol" = ["refX","refY"] @ view @ box
    | localNames "rect" = ["rx","ry","pathLength"] @ box
    | localNames "circle" = ["cx","cy","r","pathLength"]
    | localNames "ellipse" = ["cx","cy","rx","ry","pathLength"]
    | localNames "path" = ["d","pathLength"]
    | localNames "line" = ["x1","y1","x2","y2","pathLength"]
    | localNames "polyline" = ["points","pathLength"]
    | localNames "polygon" = ["points","pathLength"]
    | localNames "style" = ["type","media","title"]
    | localNames "text" = textPosition
    | localNames "tspan" = textPosition
    | localNames "textpath" =
        ["startOffset","method","spacing","side","path","textLength","lengthAdjust"] @ titledReference
    | localNames "lineargradient" = ["x1","y1","x2","y2"] @ gradient
    | localNames "radialgradient" = ["cx","cy","r","fx","fy","fr"] @ gradient
    | localNames "stop" = ["offset"]
    | localNames "pattern" =
        ["patternUnits","patternContentUnits","patternTransform"] @ view @ box @ titledReference
    | localNames "clippath" = ["clipPathUnits"]
    | localNames "mask" = ["maskUnits","maskContentUnits"] @ box
    | localNames "marker" = ["markerUnits","markerWidth","markerHeight","refX","refY","orient"] @ view
    | localNames "filter" = ["filterUnits","primitiveUnits"] @ box @ reference
    | localNames "feblend" = ["mode","in2"] @ input
    | localNames "fecolormatrix" = ["type","values"] @ input
    | localNames "fecomponenttransfer" = input
    | localNames "fecomposite" = ["in2","operator","k1","k2","k3","k4"] @ input
    | localNames "feconvolvematrix" =
        ["order","kernelMatrix","divisor","bias","targetX","targetY","edgeMode",
         "kernelUnitLength","preserveAlpha"] @ input
    | localNames "fediffuselighting" = "diffuseConstant" :: lighting
    | localNames "fedisplacementmap" = ["in2","scale","xChannelSelector","yChannelSelector"] @ input
    | localNames "fedistantlight" = ["azimuth","elevation"]
    | localNames "fedropshadow" = ["dx","dy","stdDeviation"] @ input
    | localNames "feflood" = output
    | localNames "fefuncr" = transferFields
    | localNames "fefuncg" = transferFields
    | localNames "fefuncb" = transferFields
    | localNames "fefunca" = transferFields
    | localNames "fegaussianblur" = ["stdDeviation","edgeMode"] @ input
    | localNames "feimage" = ["preserveAspectRatio","crossorigin"] @ reference @ output
    | localNames "femerge" = output
    | localNames "femergenode" = ["in"]
    | localNames "femorphology" = ["operator","radius"] @ input
    | localNames "feoffset" = ["dx","dy"] @ input
    | localNames "fepointlight" = ["x","y","z"]
    | localNames "fespecularlighting" = ["specularConstant","specularExponent"] @ lighting
    | localNames "fespotlight" = ["x","y","z","pointsAtX","pointsAtY","pointsAtZ",
                                 "specularExponent","limitingConeAngle"]
    | localNames "fetile" = input
    | localNames "feturbulence" = ["baseFrequency","numOctaves","seed","stitchTiles","type"] @ output
    | localNames _ = []

  fun checked tag [] = []
    | checked tag attrs =
        let
          val allowed = nameTable (localNames (lower tag)) @ globals
          fun field (name, value) =
            let val key = lower name
                fun canonical () =
                  if HTMLCheck.customAttribute key then key
                  else case HTMLCheck.find allowed key of
                         SOME s => s
                       | NONE => invalid ("Unexpected " ^ name ^ " on SVG " ^ tag)
            in (canonical (), value) end
        in map field attrs end

  open HTMLSyntax
  fun fields tag attrs = checked tag attrs
  fun children nodes =
    let fun keep (Text s) =
              if CharVector.all (Char.contains " \t\n\r\f") s then false
              else invalid "Unexpected text outside an SVG text element"
          | keep _ = true
    in List.filter keep nodes end
  fun textOnly xs = String.concat (map (fn Text s => s | _ => invalid "Expected SVG text") xs)
  fun nestedLink _ = invalid "Nested SVG link"

  (* Use the same rules when a child comes from markup or a constructor.
     A stop accepts fewer animations than its enclosing gradient.
     https://www.w3.org/TR/SVG2/pservers.html#Gradients *)
  datatype parent = Drawing | Shape | ImageOrUse | Gradient | Stop | TextRoot | TextSpan | TextPath
                  | Filter | FilterImage | ClipPath | Switch
  fun animationElement (ANIMATE _) = true
    | animationElement (ANIMATE_TRANSFORM _) = true
    | animationElement (ANIMATE_MOTION _) = true
    | animationElement (SET _) = true
    | animationElement _ = false

  (* The two restricted containers share shapes, animations, text and use.
     A decorated shape still has to fit the enclosing container.
     https://www.w3.org/TR/SVG2/struct.html#SwitchElement
     https://www.w3.org/TR/css-masking-1/#ClipPathElement *)
  fun shapeElement (PATH _) = true
    | shapeElement (RECT _) = true
    | shapeElement (CIRCLE _) = true
    | shapeElement (ELLIPSE _) = true
    | shapeElement (LINE _) = true
    | shapeElement (POLYLINE _) = true
    | shapeElement (POLYGON _) = true
    | shapeElement _ = false

  fun checkChild parent node =
    let
      val container = parent = ClipPath orelse parent = Switch
      val pattern = parent = Shape orelse parent = TextRoot orelse parent = TextSpan orelse parent = TextPath
      val clipping = parent = Shape orelse parent = ImageOrUse orelse parent = TextRoot orelse parent = TextPath
      val descriptive = parent <> Stop andalso parent <> Switch
      val motion = container orelse parent = Drawing orelse parent = Shape orelse
                   parent = ImageOrUse orelse parent = TextRoot
      fun allowed (TITLE _) = descriptive
        | allowed (TITLE_WITH_CONTENT _) = descriptive
        | allowed (DESC _) = descriptive
        | allowed (DESC_WITH_CONTENT _) = descriptive
        | allowed (METADATA _) = descriptive
        | allowed (METADATA_WITH_CONTENT _) = descriptive
        | allowed (SCRIPT _) = parent <> Switch
        | allowed (STYLE _) = not container andalso parent <> Filter andalso parent <> FilterImage
        | allowed (CLIP_PATH _) = clipping
        | allowed (MASK _) = clipping
        | allowed (MARKER _) = parent = Shape orelse parent = TextRoot orelse parent = TextPath
        | allowed (PATTERN _) = pattern
        (* Keep gradient definitions outside text runs. See AGENTS.md. *)
        | allowed (LINEAR_GRADIENT _) = parent = Shape
        | allowed (RADIAL_GRADIENT _) = parent = Shape
        | allowed (ANIMATE _) = true
        | allowed (SET _) = true
        | allowed (ANIMATE_TRANSFORM _) =
            parent <> Stop andalso parent <> TextSpan andalso parent <> TextPath andalso parent <> Filter
        | allowed (ANIMATE_MOTION _) = motion
        | allowed (ANIMATE_MOTION_WITH_PATH _) = motion
        | allowed (TEXT _) = container
        | allowed (USE _) = container
        | allowed (A _) = parent = Switch
        | allowed (G _) = parent = Switch
        | allowed (IMAGE _) = parent = Switch
        | allowed (SWITCH _) = parent = Switch
        | allowed (FOREIGN_OBJECT _) = parent = Switch
        | allowed (NESTED_SVG _) = parent = Switch
        | allowed child = container andalso shapeElement child
      val fits =
        case node of
          WITH_CHILDREN (base, _) => (animationElement base orelse container) andalso allowed base
        | _ => allowed node
    in if fits then node else invalid "Unexpected SVG child in this context" end

  (* Metadata may mix text and vocabulary-specific elements. Keep names
     separate from escaped values and reject tags that leave foreign content. *)
  fun metadataName name =
    let val key = lower name
    in if suffix key andalso Char.isLower (String.sub (key, 0)) then key
       else invalid "Invalid metadata name"
    end

  fun metadataFields checkLink (name, attrs, textOnly) =
    let
      val name = metadataName name
      fun field (key, value) =
        let val key = metadataName key
        in if String.isPrefix "on" key then invalid "Event handler in SVG metadata"
           else (key, value)
        end
      val a = map field attrs
      (* https://html.spec.whatwg.org/multipage/parsing.html#parsing-main-inforeign *)
      val breakout = ["b","big","blockquote","body","br","center","code","dd","div","dl","dt",
                      "em","embed","h1","h2","h3","h4","h5","h6","head","hr","i","img","li",
                      "listing","menu","meta","nobr","ol","p","pre","ruby","s","small","span",
                      "strong","strike","sub","sup","table","tt","u","ul","var"]
      val () = HTMLCheck.require
        (not (List.exists (fn tag => tag = name) breakout) andalso
         not (name = "font" andalso List.exists (HTMLCheck.has a) ["color","face","size"]))
        "HTML element in SVG metadata"
      val () = if name = "a" then checkLink () else ()
      val () = HTMLCheck.require
        (textOnly orelse not (HTMLSyntax.svgIntegration name orelse name = "script" orelse name = "style"))
        "Expected character data in this metadata element"
    in (name, a, if name = "a" then nestedLink else checkLink) end

  fun onlyText xs = List.all (fn Text _ => true | _ => false) xs
  fun readMetadata _ (Text s) = METADATA_TEXT s
    | readMetadata checkLink (Element (name, a, xs)) =
        let val (name, attrs, next) =
              metadataFields checkLink (name, a, onlyText xs)
        in METADATA_ELEMENT (name, attrs, map (readMetadata next) xs) end

  fun readDrawing {flow, phrasing, link} {drawing=linked, run=linkedRun} =
    let
      fun description (Element (name, a, xs)) =
            let val a = fields name a
                fun mixed plain rich read =
                  if onlyText xs then plain (a, textOnly xs)
                  else rich (a, map read xs)
            in case name of
                 "title" => mixed TITLE TITLE_WITH_CONTENT phrasing
               | "desc" => mixed DESC DESC_WITH_CONTENT flow
               | "metadata" => mixed METADATA METADATA_WITH_CONTENT (readMetadata (fn () => ignore (link [])))
               | "script" => SCRIPT (a, textOnly xs)
               | _ => invalid "Expected title, desc, metadata or script"
            end
        | description _ = invalid "Expected SVG descriptive content"

      fun withDescriptions base [] = base
        | withDescriptions base xs = WITH_CHILDREN (base, map description xs)

      (* Keep descriptions on either side of the one optional motion path.
         A second mpath cannot pass the description reader. *)
      fun readMotion attrs xs =
        let
          fun path a [] = MPATH a
            | path a ys = MPATH_WITH_CHILDREN (a, map description ys)
          fun split prefix [] = withDescriptions (ANIMATE_MOTION (attrs, NONE)) (rev prefix)
            | split prefix (Element ("mpath", a, ys) :: suffix) =
                let val p = path (fields "mpath" a) (children ys)
                in if null prefix andalso null suffix then ANIMATE_MOTION (attrs, SOME p)
                   else ANIMATE_MOTION_WITH_PATH (attrs, map description (rev prefix), p, map description suffix)
                end
            | split prefix (x :: rest) = split (x :: prefix) rest
        in split [] xs end

      fun support parent (node as Element (name, a, xs)) =
            let
              fun animation make = withDescriptions (make (fields name a)) (children xs)
            in checkChild parent
                 (case name of
                    "animate" => animation ANIMATE
                  | "animatetransform" => animation ANIMATE_TRANSFORM
                  | "animatemotion" => readMotion (fields name a) (children xs)
                  | "set" => animation SET
                  | "style" => STYLE (fields name a, textOnly xs)
                  | _ => description node)
            end
        | support _ _ = invalid "Expected SVG animation or descriptive content"

      fun gradientChild (Element ("stop", a, xs)) =
            let val a = fields "stop" a
            in case children xs of
                 [] => STOP a
               | ys => STOP_WITH_CHILDREN (a, map (support Stop) ys)
            end
        | gradientChild node = GRADIENT_CHILD (support Gradient node)

      (* Filter primitives share a child model except for the containers
         with channel functions, merge nodes or a single light source.
         https://www.w3.org/TR/filter-effects-1/#FilterPrimitivesOverview *)
      fun filterLeaf parent make wrap (Element (name, a, xs)) =
            let val base = make (fields name a)
            in case children xs of
                 [] => base
               | ys => wrap (base, map (support parent) ys)
            end
        | filterLeaf _ _ _ _ = invalid "Expected a filter element"

      fun merge (Element ("femergenode", a, xs)) =
            let val a = fields "femergenode" a
            in case children xs of
                 [] => FE_MERGE_NODE a
               | ys => FE_MERGE_NODE_WITH_CHILDREN (a, map (support Filter) ys)
            end
        | merge node = MERGE_CHILD (description node)

      fun transfer node =
        let fun channel make = filterLeaf Filter make TRANSFER_WITH_CHILDREN node
        in case node of
             Element ("fefuncr", _, _) => channel FE_FUNC_R
           | Element ("fefuncg", _, _) => channel FE_FUNC_G
           | Element ("fefuncb", _, _) => channel FE_FUNC_B
           | Element ("fefunca", _, _) => channel FE_FUNC_A
           | _ => TRANSFER_CHILD (description node)
        end

      fun light nodes =
        let
          fun find _ [] = invalid "Missing SVG light source"
            | find prefix (node :: suffix) =
                let fun source make =
                      let val one = filterLeaf Filter make LIGHT_WITH_CHILDREN node
                      in if null prefix andalso null suffix then one
                         else LIGHT_WITH_SIBLINGS (rev prefix, one, map description suffix)
                      end
                in case node of
                     Element ("fedistantlight", _, _) => source FE_DISTANT_LIGHT
                   | Element ("fepointlight", _, _) => source FE_POINT_LIGHT
                   | Element ("fespotlight", _, _) => source FE_SPOT_LIGHT
                   | _ => find (description node :: prefix) suffix
                end
        in find [] nodes end

      fun primitive (node as Element (name, a, xs)) =
            let
              fun simple make = filterLeaf Filter make FE_WITH_CHILDREN node
              fun container make read = make (fields name a, read (children xs))
            in case name of
                 "feblend" => simple FE_BLEND
               | "fecolormatrix" => simple FE_COLOR_MATRIX
               | "fecomponenttransfer" => container FE_COMPONENT_TRANSFER (map transfer)
               | "fecomposite" => simple FE_COMPOSITE
               | "feconvolvematrix" => simple FE_CONVOLVE_MATRIX
               | "fediffuselighting" => container FE_DIFFUSE_LIGHTING light
               | "fedisplacementmap" => simple FE_DISPLACEMENT_MAP
               | "fedropshadow" => simple FE_DROP_SHADOW
               | "feflood" => simple FE_FLOOD
               | "fegaussianblur" => simple FE_GAUSSIAN_BLUR
               | "feimage" => filterLeaf FilterImage FE_IMAGE FE_WITH_CHILDREN node
               | "femerge" => container FE_MERGE (map merge)
               | "femorphology" => simple FE_MORPHOLOGY
               | "feoffset" => simple FE_OFFSET
               | "fespecularlighting" => container FE_SPECULAR_LIGHTING light
               | "fetile" => simple FE_TILE
               | "feturbulence" => simple FE_TURBULENCE
               | _ => FILTER_CHILD (support Filter node)
            end
        | primitive _ = invalid "Expected a filter child"

      fun content drawing run (node as Element (name, a, xs)) =
        let
          val a = fields name a
          fun group make = make (a, map drawing (children xs))
          fun restricted parent make = make (a, map (checkChild parent o drawing) (children xs))
          fun decorated parent make =
            case children xs of
              [] => make a
            | ys => WITH_CHILDREN (make a, map (checkChild parent o drawing) ys)
          fun shape make = decorated Shape make
          fun gradient make = make (a, map gradientChild (children xs))
        in
          case name of
            "svg" => group NESTED_SVG
          | "g" => group G
          | "defs" => group DEFS
          | "symbol" => group SYMBOL
          | "switch" => restricted Switch SWITCH
          | "foreignobject" => FOREIGN_OBJECT (a, map flow xs)
          | "use" => decorated ImageOrUse USE
          | "view" => decorated Drawing VIEW
          | "image" => decorated ImageOrUse IMAGE
          | "path" => shape PATH
          | "rect" => shape RECT
          | "circle" => shape CIRCLE
          | "ellipse" => shape ELLIPSE
          | "line" => shape LINE
          | "polyline" => shape POLYLINE
          | "polygon" => shape POLYGON
          | "text" => TEXT (a, map (run TextRoot) xs)
          | "lineargradient" => gradient LINEAR_GRADIENT
          | "radialgradient" => gradient RADIAL_GRADIENT
          | "pattern" => group PATTERN
          | "clippath" => restricted ClipPath CLIP_PATH
          | "mask" => group MASK
          | "marker" => group MARKER
          | "filter" => FILTER (a, map primitive (children xs))
          | _ => support Drawing node
        end
        | content _ _ _ = invalid "Expected an SVG element"

      fun drawing (Element ("a", a, xs)) = A (link (fields "a" a), map linked (children xs))
        | drawing node = content drawing run node
      (* An anchor preserves its parent's rules for both text and resources.
         https://www.w3.org/TR/SVG2/text.html#TextElement *)
      and run _ (Text s) = STRING s
        | run _ (Element ("tspan", a, xs)) = TSPAN (fields "tspan" a, map (run TextSpan) xs)
        | run TextRoot (Element ("textpath", a, xs)) =
            TEXT_PATH (fields "textpath" a, map (run TextPath) xs)
        | run parent (Element ("a", a, xs)) = TEXT_A (link (fields "a" a), map (linkedRun parent) xs)
        | run parent node = TEXT_CHILD (checkChild parent (content drawing run node))
    in {drawing=drawing, run=run} end

  fun read {link, flow, phrasing, linkedFlow, linkedPhrasing} (a, xs) =
    let val linked = readDrawing {flow=linkedFlow, phrasing=linkedPhrasing, link=nestedLink}
                                 {drawing=nestedLink, run=nestedLink}
        val {drawing, ...} = readDrawing {flow=flow, phrasing=phrasing, link=link} linked
    in (fields "svg" a, map drawing (children xs)) end

  (* Use the same escaping and explicit end tags as HTML and MathML. *)
  fun render {element, escape, linksAllowed, flow, phrasing, linkedFlow, linkedPhrasing} (attrs, nodes) =
    let
      fun tag name attrs body =
        let val a = checked name attrs
              in element name a body end
      fun leaf name a = tag name a ""
      fun many f xs = String.concat (map f xs)
      fun metadata _ (METADATA_TEXT s) = escape s
        | metadata checkLink (METADATA_ELEMENT (name, a, xs)) =
            let val textOnly = List.all (fn METADATA_TEXT _ => true | _ => false) xs
                val (name, attrs, next) = metadataFields checkLink (name, a, textOnly)
            in element name attrs (many (metadata next) xs) end
      fun writeDrawing html inline checkLink {draw=linked, run=linkedRun} =
        let
          fun description (TITLE (a, s)) = tag "title" a (escape s)
            | description (DESC (a, s)) = tag "desc" a (escape s)
            | description (METADATA (a, s)) = tag "metadata" a (escape s)
            | description (TITLE_WITH_CONTENT (a, xs)) = tag "title" a (inline xs)
            | description (DESC_WITH_CONTENT (a, xs)) = tag "desc" a (html xs)
            | description (METADATA_WITH_CONTENT (a, xs)) = tag "metadata" a (many (metadata checkLink) xs)
            | description (SCRIPT (a, s)) = tag "script" a (escape s)
            | description _ = invalid "Expected title, desc, metadata or script"
          fun path (MPATH a) = leaf "mpath" a
            | path (MPATH_WITH_CHILDREN (a, xs)) = tag "mpath" a (many description xs)
          fun animation (ANIMATE a) body = tag "animate" a body
            | animation (ANIMATE_TRANSFORM a) body = tag "animateTransform" a body
            | animation (SET a) body = tag "set" a body
            | animation (ANIMATE_MOTION (a, NONE)) body = tag "animateMotion" a body
            | animation (ANIMATE_MOTION (a, SOME p)) body = tag "animateMotion" a (path p ^ body)
            | animation _ _ = invalid "Expected an animation element"
          fun support parent node =
            case checkChild parent node of
              STYLE (a, s) => tag "style" a (escape s)
            | ANIMATE_MOTION_WITH_PATH (a, prefix, p, suffix) =>
                tag "animateMotion" a (many description prefix ^ path p ^ many description suffix)
            | WITH_CHILDREN (base, xs) => animation base (many description xs)
            | child => if animationElement child then animation child "" else description child
          fun gradientChild (STOP a) = leaf "stop" a
            | gradientChild (STOP_WITH_CHILDREN (a, xs)) = tag "stop" a (many (support Stop) xs)
            | gradientChild (GRADIENT_CHILD child) = support Gradient child
          fun merge (FE_MERGE_NODE a) = leaf "feMergeNode" a
            | merge (FE_MERGE_NODE_WITH_CHILDREN (a, xs)) = tag "feMergeNode" a (many (support Filter) xs)
            | merge (MERGE_CHILD node) = description node
          fun channel base xs =
            let fun write name a = tag name a (many (support Filter) xs)
            in case base of
                 FE_FUNC_R a => write "feFuncR" a
               | FE_FUNC_G a => write "feFuncG" a
               | FE_FUNC_B a => write "feFuncB" a
               | FE_FUNC_A a => write "feFuncA" a
               | _ => invalid "Expected a channel function"
            end
          fun transfer (TRANSFER_CHILD node) = description node
            | transfer (TRANSFER_WITH_CHILDREN (f, xs)) = channel f xs
            | transfer f = channel f []
          fun source node =
            let val (base, xs) = case node of LIGHT_WITH_CHILDREN args => args | _ => (node, [])
                val body = many (support Filter) xs
            in case base of
                 FE_DISTANT_LIGHT a => tag "feDistantLight" a body
               | FE_POINT_LIGHT a => tag "fePointLight" a body
               | FE_SPOT_LIGHT a => tag "feSpotLight" a body
               | _ => invalid "Expected a single light source"
            end
          fun light (LIGHT_WITH_SIBLINGS (prefix, src, suffix)) =
                many description prefix ^ source src ^ many description suffix
            | light src = source src
          fun simple base xs =
            let fun write name a = tag name a (many (support Filter) xs)
            in case base of
                 FE_BLEND a => write "feBlend" a
               | FE_COLOR_MATRIX a => write "feColorMatrix" a
               | FE_COMPOSITE a => write "feComposite" a
               | FE_CONVOLVE_MATRIX a => write "feConvolveMatrix" a
               | FE_DISPLACEMENT_MAP a => write "feDisplacementMap" a
               | FE_DROP_SHADOW a => write "feDropShadow" a
               | FE_FLOOD a => write "feFlood" a
               | FE_GAUSSIAN_BLUR a => write "feGaussianBlur" a
               | FE_IMAGE a => tag "feImage" a (many (support FilterImage) xs)
               | FE_MORPHOLOGY a => write "feMorphology" a
               | FE_OFFSET a => write "feOffset" a
               | FE_TILE a => write "feTile" a
               | FE_TURBULENCE a => write "feTurbulence" a
               | _ => invalid "Expected a filter primitive without a specialized child list"
            end
          fun primitive (FE_COMPONENT_TRANSFER (a, xs)) = tag "feComponentTransfer" a (many transfer xs)
            | primitive (FE_DIFFUSE_LIGHTING (a, src)) = tag "feDiffuseLighting" a (light src)
            | primitive (FE_MERGE (a, xs)) = tag "feMerge" a (many merge xs)
            | primitive (FE_SPECULAR_LIGHTING (a, src)) = tag "feSpecularLighting" a (light src)
            | primitive (FILTER_CHILD node) = support Filter node
            | primitive (FE_WITH_CHILDREN (base, xs)) = simple base xs
            | primitive base = simple base []
          fun content draw run node =
            let
              fun restricted parent name (a, xs) = tag name a (many (draw o checkChild parent) xs)
              fun group name (a, xs) = tag name a (many draw xs)
              fun decorated base xs =
                let
                  fun write parent name a = restricted parent name (a, xs)
                  fun shape name a = write Shape name a
                in case base of
                     USE a => write ImageOrUse "use" a
                   | IMAGE a => write ImageOrUse "image" a
                   | VIEW a => write Drawing "view" a
                   | PATH a => shape "path" a
                   | RECT a => shape "rect" a
                   | CIRCLE a => shape "circle" a
                   | ELLIPSE a => shape "ellipse" a
                   | LINE a => shape "line" a
                   | POLYLINE a => shape "polyline" a
                   | POLYGON a => shape "polygon" a
                   | _ => support Drawing node
                end
            in case node of
                 G args => group "g" args
               | DEFS args => group "defs" args
               | SYMBOL args => group "symbol" args
               | NESTED_SVG args => group "svg" args
               | SWITCH args => restricted Switch "switch" args
               | FOREIGN_OBJECT (a, xs) => tag "foreignObject" a (html xs)
               | TEXT (a, xs) => tag "text" a (many (run TextRoot) xs)
               | LINEAR_GRADIENT (a, xs) => tag "linearGradient" a (many gradientChild xs)
               | RADIAL_GRADIENT (a, xs) => tag "radialGradient" a (many gradientChild xs)
               | PATTERN args => group "pattern" args
               | CLIP_PATH args => restricted ClipPath "clipPath" args
               | MASK args => group "mask" args
               | MARKER args => group "marker" args
               | FILTER (a, xs) => tag "filter" a (many primitive xs)
               | WITH_CHILDREN (base, xs) => decorated base xs
               | _ => decorated node []
            end

          fun draw (A (a, xs)) = tag "a" (linkAttrs a) (many linked xs)
            | draw node = content draw run node
          and run _ (STRING s) = escape s
            | run _ (TSPAN (a, xs)) = tag "tspan" a (many (run TextSpan) xs)
            | run TextRoot (TEXT_PATH (a, xs)) = tag "textPath" a (many (run TextPath) xs)
            | run _ (TEXT_PATH _) = invalid "Nested SVG textPath"
            | run parent (TEXT_A (a, xs)) = tag "a" (linkAttrs a) (many (linkedRun parent) xs)
            | run parent (TEXT_CHILD child) = content draw run (checkChild parent child)
        in {draw=draw, run=run} end
      val linked = writeDrawing linkedFlow linkedPhrasing nestedLink {draw=nestedLink, run=nestedLink}
      val {draw, ...} = writeDrawing flow phrasing (if linksAllowed then fn () => () else nestedLink) linked
    in tag "svg" attrs (many draw nodes) end
end
