structure HTMLPrintInternal =
struct
  open HTMLInternal
  structure Check = HTMLCheck
  val toList = HTMLAttrs.toList

  val escape = String.translate
    (fn #"&" => "&amp;" | #"<" => "&lt;" | #">" => "&gt;"
      | #"\"" => "&quot;" | #"\r" => "&#13;" | c => str c)

  fun attribute (key, value) = " " ^ key ^ "=\"" ^ escape value ^ "\""
  fun start name attrs = "<" ^ name ^ String.concat (map attribute attrs) ^ ">"
  fun element name attrs body = String.concat [start name attrs, body, "</", name, ">"]

  fun renderMetadata renderTemplate fallback node =
    let
      fun script text = element "script" (headAttributes node) (Check.rawText "script" text)
    in
      case node of
        TITLE (attrs, text) => element "title" (toList attrs) (escape text)
      | Head_BASE attrs => start "base" (toList attrs)
      | Head_TEMPLATE (attrs, children) => element "template" (toList attrs) (renderTemplate children)
      | META attrs => start "meta" (toList attrs)
      | LINK attrs => start "link" (toList attrs)
      | STYLE (attrs, css) => element "style" (toList attrs) (Check.rawText "style" css)
      | HEAD_NOSCRIPT (attrs, children) =>
          element "noscript" (toList attrs)
            (Check.rawText "noscript" (String.concat (map fallback children)))
      | SCRIPT _ => script ""
      | MODULE_SCRIPT _ => script ""
      | INLINE_SCRIPT (_, code) => script code
      | INLINE_MODULE (_, code) => script code
      | IMPORT_MAP (_, json) => script json
      | SPECULATION_RULES (_, json) => script json
      | DATA_BLOCK (_, _, data) => script data
    end

  fun renderHead renderTemplate node =
    let fun fallback child = renderMetadata renderTemplate fallback child
    in renderMetadata renderTemplate fallback node end

  (* Tables and template fragments share the same cell and row renderers.
     The caller supplies the flow context used inside a cell or caption. *)
  fun renderCells template flow cells =
    let
      fun cell (TH (a, xs)) = element "th" (toList a) (flow xs)
        | cell (TD (a, xs)) = element "td" (toList a) (flow xs)
        | cell (CELL_SCRIPT child) = renderHead template child
        | cell (CELL_TEMPLATE (a, xs)) = element "template" (toList a) (template xs)
    in String.concat (map cell cells) end

  fun renderRows template flow rows =
    let
      fun row (TR (a, xs)) = element "tr" (toList a) (renderCells template flow xs)
        | row (ROW_SCRIPT child) = renderHead template child
        | row (ROW_TEMPLATE (a, xs)) = element "template" (toList a) (template xs)
    in String.concat (map row rows) end

  fun renderSupport template nodes =
    let fun one (SUPPORT_SCRIPT child) = renderHead template child
          | one (SUPPORT_TEMPLATE (a, xs)) = element "template" (toList a) (template xs)
    in String.concat (map one nodes) end

  fun followedBy template write (child, siblings) =
    write child ^ renderSupport template siblings

  fun renderTableWithScripts template flow (leading, {caption, columns, head, bodies, foot}) =
    let
      fun section tag (attrs, rows) = element tag (toList attrs) (renderRows template flow rows)
      fun col attrs = start "col" (toList attrs)
      fun child (GROUP_COL a) = col a
        | child (GROUP_COL_TEMPLATE (a, xs)) = element "template" (toList a) (template xs)
      fun column (COL attrs) = col attrs
        | column (COLGROUP (attrs, cols)) =
            element "colgroup" (toList attrs) (String.concat (map col cols))
        | column (COLGROUP_SPAN attrs) = element "colgroup" (toList attrs) ""
        | column (COLGROUP_WITH_TEMPLATES (attrs, xs)) =
            element "colgroup" (toList attrs) (String.concat (map child xs))
      fun optional _ NONE = ""
        | optional write (SOME x) = followedBy template write x
    in
      String.concat [renderSupport template leading,
                     optional (fn CAPTION (a, xs) => element "caption" (toList a) (flow xs)) caption,
                     String.concat (map (followedBy template column) columns),
                     optional (fn THEAD args => section "thead" args) head,
                     String.concat (map (followedBy template (fn TBODY args => section "tbody" args)) bodies),
                     optional (fn TFOOT args => section "tfoot" args) foot]
    end

  fun renderTable template flow {caption, columns, head, bodies, foot} =
    let fun plain child = (child, [])
    in renderTableWithScripts template flow
         ([], {caption=Option.map plain caption, columns=map plain columns,
               head=Option.map plain head, bodies=map plain bodies, foot=Option.map plain foot})
    end

  fun renderItems template flow items =
    let fun item (LI (a, xs)) = element "li" (toList a) (flow xs)
          | item (LIST_SCRIPT child) = renderHead template child
          | item (LIST_TEMPLATE (a, xs)) = element "template" (toList a) (template xs)
    in String.concat (map item items) end

  fun renderChoices template button linkedFlow children =
    let
      fun choices items = String.concat (map choice items)
      and choice (OPTION (a, xs)) =
            element "option" (toList a) (linkedFlow xs)
        | choice (OPTGROUP (a, xs)) = element "optgroup" (toList a) (choices xs)
        | choice (OPTGROUP_WITH_LEGEND (a, LEGEND (attrs, title), xs)) =
            element "optgroup" (toList a) (element "legend" (toList attrs) (button title) ^ choices xs)
        | choice (SELECT_DIV (a, xs)) = element "div" (toList a) (choices xs)
        | choice (SELECT_NOSCRIPT (a, xs)) =
            element "noscript" (toList a) (Check.rawText "noscript" (choices xs))
        | choice (SELECT_HR attrs) = start "hr" (toList attrs)
        | choice (SELECT_SCRIPT child) = renderHead template child
        | choice (SELECT_TEMPLATE (a, xs)) = element "template" (toList a) (template xs)
    in choices children end

  fun pictureSource _ (SOURCE attrs) = start "source" (toList attrs)
    | pictureSource template (PICTURE_SCRIPT node) = renderHead template node
    | pictureSource template (PICTURE_TEMPLATE (a, xs)) = element "template" (toList a) (template xs)
  fun mediaParts (sources, tracks) =
    let fun sourceTag (MEDIA_SOURCE attrs) = start "source" (toList attrs)
        fun trackTag (TRACK attrs) = start "track" (toList attrs)
    in String.concat (map sourceTag sources @ map trackTag tracks) end

  fun renderTerm flow phrasing (DT (a, xs)) = element "dt" (toList a) (phrasing xs)
    | renderTerm flow phrasing (DT_FLOW (a, xs)) = element "dt" (toList a) (flow xs)
  fun renderDescription flow (DD (a, xs)) = element "dd" (toList a) (flow xs)

  (* PRE and TEXTAREA consume one initial newline on parsing. *)
  fun preserveLF s = if String.isPrefix "\n" s then "\n" ^ s else s

  fun renderers renderTemplate =
    let
      fun script node = renderHead renderTemplate node
      fun source node = pictureSource renderTemplate node
      fun picture (attrs, sources, fallback, trailing) =
        element "picture" (toList attrs)
          (String.concat (map source sources) ^ start "img" (toList fallback) ^
           String.concat (map source trailing))

      (* The child renderer depends on the element's content model.
         A link keeps the parent's category and forbids interaction. *)
      fun renderChildren {flow, phrasing, summary, rubyBase, button, linkedFlow, linksAllowed,
                          formBody, labelBody} link =
        let
          fun many nodes = String.concat (map one nodes)
          and one node =
            let
              fun container render tag (attrs, children) =
                element tag (toList attrs) (render children)
              fun list tag (attrs, items) =
                element tag (toList attrs) (renderItems renderTemplate flow items)
              fun table parts = renderTable renderTemplate flow parts
              fun figure NoCaption children = flow children
                | figure (FIGCAPTION (position, attrs, xs)) children =
                    let val caption = container flow "figcaption" (attrs, xs)
                    in case position of First => caption ^ flow children
                                      | Last => flow children ^ caption
                    end
              fun headingTag Level1 = "h1" | headingTag Level2 = "h2"
                | headingTag Level3 = "h3" | headingTag Level4 = "h4"
                | headingTag Level5 = "h5" | headingTag Level6 = "h6"
              fun extra (GROUP_P args) = container phrasing "p" args
                | extra (GROUP_SCRIPT node) = script node
                | extra (GROUP_TEMPLATE (attrs, children)) =
                    element "template" (toList attrs) (renderTemplate children)
              fun headingGroup (prefix, HEADING (level, attrs, xs), suffix) =
                String.concat [String.concat (map extra prefix),
                               container phrasing (headingTag level) (attrs, xs),
                               String.concat (map extra suffix)]
              fun legend NONE = ""
                | legend (SOME (LEGEND args)) = container flow "legend" args
              fun choices items = renderChoices renderTemplate button linkedFlow items
              fun media tag (attrs, sources, tracks, fallback) =
                element tag (toList attrs)
                  (mediaParts (sources, tracks) ^ many fallback)
              fun dt node = renderTerm flow phrasing node
              fun dd node = renderDescription flow node
              fun group term description {terms=(t, ts), descriptions=(d, ds)} =
                String.concat (map term (t :: ts) @ map description (d :: ds))
              fun wrappedGroup (attrs, entry) = element "div" (toList attrs) (group dt dd entry)
              fun extendedGroup entry =
                group (followedBy renderTemplate dt) (followedBy renderTemplate dd) entry
              fun wrapped (attrs, leading, entry, after) =
                element "div" (toList attrs) (renderSupport renderTemplate leading ^ extendedGroup entry)
                ^ renderSupport renderTemplate after
              fun extendedGroups (BARE_GROUPS entries) = String.concat (map extendedGroup entries)
                | extendedGroups (WRAPPED_GROUPS entries) = String.concat (map wrapped entries)
            in
              case node of
                TEXT text => escape text
              | SVG drawing =>
                  SVGInternal.render {element=element, escape=escape, flow=flow, phrasing=phrasing,
                                      linkedFlow=linkedFlow, linkedPhrasing=button, linksAllowed=linksAllowed}
                                     drawing
              | MATH (attrs, xs) =>
                  element "math" (toList attrs)
                    (MathMLInternal.render {element=element, escape=escape, flow=flow, phrasing=phrasing} xs)
              | IMG attrs => start "img" (toList attrs)
              | PICTURE (attrs, sources, fallback) => picture (attrs, sources, fallback, [])
              | PICTURE_WITH_SCRIPTS args => picture args
              | MAP args => container many "map" args
              | AREA _ => start "area" (attributes node)
              | INERT_AREA _ => start "area" (attributes node)
              | BODY_META attrs => renderHead renderTemplate (META attrs)
              | BODY_LINK attrs => renderHead renderTemplate (LINK attrs)
              | BODY_SCRIPT child => script child
              | NOSCRIPT (attrs, children) =>
                  element "noscript" (toList attrs)
                    (Check.rawText "noscript" (many children))
              | TIME (attrs, text) => element "time" (toList attrs) (escape text)
              | SPAN args => container phrasing "span" args
              | CODE args => container phrasing "code" args
              | B args => container phrasing "b" args
              | I args => container phrasing "i" args
              | EM args => container phrasing "em" args
              | STRONG args => container phrasing "strong" args
              | SMALL args => container phrasing "small" args
              | S args => container phrasing "s" args
              | CITE args => container phrasing "cite" args
              | ABBR args => container phrasing "abbr" args
              | VAR args => container phrasing "var" args
              | SAMP args => container phrasing "samp" args
              | KBD args => container phrasing "kbd" args
              | SUB args => container phrasing "sub" args
              | SUP args => container phrasing "sup" args
              | U args => container phrasing "u" args
              | MARK args => container phrasing "mark" args
              | BDI args => container phrasing "bdi" args
              | Q args => container phrasing "q" args
              | DATA args => container phrasing "data" args
              | TIME_WITH_CONTENT args => container phrasing "time" args
              | DFN args => container phrasing "dfn" args
              | BDO args => container phrasing "bdo" args
              | BR attrs => start "br" (toList attrs)
              | WBR attrs => start "wbr" (toList attrs)
              | RUBY args => container rubyBase "ruby" args
              | RT args => container phrasing "rt" args
              | RP (attrs, s) => element "rp" (toList attrs) (escape s)
              | INS args => container many "ins" args
              | DEL args => container many "del" args
              | A args => container link "a" args
              | BUTTON args => container button "button" args
              | LABEL (a, xs) => element "label" (toList a) (labelBody (toList a) xs)
              | INPUT attrs => start "input" (toList attrs)
              | IMAGE_INPUT _ => start "input" (attributes node)
              | SELECTEDCONTENT attrs => element "selectedcontent" (toList attrs) ""
              | SLOT args => container many "slot" args
              | TEMPLATE (attrs, children) => element "template" (toList attrs) (renderTemplate children)
              | IFRAME attrs => element "iframe" (toList attrs) ""
              | EMBED attrs => start "embed" (toList attrs)
              | OBJECT args => container many "object" args
              | CANVAS args => container many "canvas" args
              | AUDIO (a, tracks, xs) => media "audio" (a, [], tracks, xs)
              | AUDIO_WITH_SOURCES args => media "audio" args
              | VIDEO (a, tracks, xs) => media "video" (a, [], tracks, xs)
              | VIDEO_WITH_SOURCES args => media "video" args
              | TEXTAREA (attrs, text) => element "textarea" (toList attrs) (preserveLF (escape text))
              | OUTPUT args => container phrasing "output" args
              | METER args => container phrasing "meter" args
              | PROGRESS args => container phrasing "progress" args
              | SELECT (a, xs) => element "select" (toList a) (choices xs)
              | SELECT_WITH_BUTTON (a, SELECT_BUTTON title, xs) =>
                  element "select" (toList a) (container button "button" title ^ choices xs)
              | DATALIST (a, xs) => element "datalist" (toList a) (choices xs)
              | DATALIST_WITH_CONTENT args => container phrasing "datalist" args
              | H1 args => container phrasing "h1" args
              | H2 args => container phrasing "h2" args
              | H3 args => container phrasing "h3" args
              | H4 args => container phrasing "h4" args
              | H5 args => container phrasing "h5" args
              | H6 args => container phrasing "h6" args
              | HR attrs => start "hr" (toList attrs)
              | HGROUP (attrs, prefix, heading, suffix) =>
                  element "hgroup" (toList attrs) (headingGroup (prefix, heading, suffix))
              | ADDRESS args => container flow "address" args
              | SEARCH args => container flow "search" args
              | P args => container phrasing "p" args
              | PRE (attrs, children) =>
                  element "pre" (toList attrs) (preserveLF (phrasing children))
              | UL args => list "ul" args
              | OL args => list "ol" args
              | MENU args => list "menu" args
              | TABLE args => container table "table" args
              | TABLE_WITH_SCRIPTS (attrs, leading, parts) =>
                  element "table" (toList attrs) (renderTableWithScripts renderTemplate flow (leading, parts))
              | FORM args => container formBody "form" args
              | FIELDSET (attrs, title, xs) =>
                  element "fieldset" (toList attrs) (legend title ^ flow xs)
              | DETAILS (attrs, SUMMARY title, xs) =>
                  element "details" (toList attrs) (container summary "summary" title ^ flow xs)
              | DL (attrs, groups) => element "dl" (toList attrs) (String.concat (map (group dt dd) groups))
              | DL_WITH_SCRIPTS (attrs, leading, groups) =>
                  element "dl" (toList attrs) (renderSupport renderTemplate leading ^ extendedGroups groups)
              | DL_WITH_DIVS (attrs, groups) =>
                  element "dl" (toList attrs) (String.concat (map wrappedGroup groups))
              | HEADER args => container flow "header" args
              | NAV args => container flow "nav" args
              | MAIN args => container flow "main" args
              | SECTION args => container flow "section" args
              | ASIDE args => container flow "aside" args
              | ARTICLE args => container flow "article" args
              | FOOTER args => container flow "footer" args
              | DIV args => container flow "div" args
              | DIALOG args => container flow "dialog" args
              | FIGURE (attrs, caption, xs) => container (figure caption) "figure" (attrs, xs)
              | BLOCKQUOTE args => container flow "blockquote" args
              | FRAGMENT children => many children
              | RAW html => rawString html
              | RAW_SVG markup => svgString markup
            end
        in many end

      (* Instantiate the traversal once for each form and label context. *)
      fun renderContext formBody linkedFormBody labelBody =
        let
          fun active () =
            {flow=flow, phrasing=phrasing, summary=summary, rubyBase=rubyBase, linksAllowed=true,
             button=linkedPhrasing, linkedFlow=linkedFlow, formBody=formBody, labelBody=labelBody}
          and restricted () =
            {flow=linkedFlow, phrasing=linkedPhrasing, summary=linkedSummary, rubyBase=linkedRubyBase, linksAllowed=false,
             button=linkedPhrasing, linkedFlow=linkedFlow, formBody=linkedFormBody, labelBody=labelBody}
          and flow xs = renderChildren (active ()) linkedFlow xs
          and phrasing xs = renderChildren (active ()) linkedPhrasing xs
          and summary xs = renderChildren (active ()) linkedSummary xs
          and rubyBase xs = renderChildren (active ()) linkedRubyBase xs
          and linkedFlow xs = renderChildren (restricted ()) linkedFlow xs
          and linkedPhrasing xs = renderChildren (restricted ()) linkedPhrasing xs
          and linkedSummary xs = renderChildren (restricted ()) linkedSummary xs
          and linkedRubyBase xs = renderChildren (restricted ()) linkedRubyBase xs
        in {flow=flow, linkedFlow=linkedFlow, phrasing=phrasing, linkedPhrasing=linkedPhrasing,
            summary=summary, rubyBase=rubyBase} end

      (* Form and label contexts are independent. A template calls
         renderers again, so controls in it have a fresh label scope. *)
      fun nested _ = raise InvalidHTML "Nested form or label"
      fun inForm labelBody =
        let val writers = renderContext nested nested labelBody
        in (#flow writers, #linkedFlow writers) end
      fun label attrs xs =
        let val (form, linked) = inForm nested
        in #phrasing (renderContext form linked nested) xs end
      val (form, linkedForm) = inForm label
    in renderContext form linkedForm label end

  fun renderTemplate (FLOW nodes) = renderBody nodes
    | renderTemplate (ITEMS items) = renderItems renderTemplate renderBody items
    | renderTemplate (OPTIONS options) =
        let val {linkedPhrasing, linkedFlow, ...} = renderers renderTemplate
        in renderChoices renderTemplate linkedPhrasing linkedFlow options end
    | renderTemplate (SELECT_PARTS options) =
        let val {linkedPhrasing, linkedFlow, ...} = renderers renderTemplate
        in renderChoices renderTemplate linkedPhrasing linkedFlow options end
    | renderTemplate (HEAD_PARTS nodes) = String.concat (map (renderHead renderTemplate) nodes)
    | renderTemplate (MIXED_PARTS parts) =
        let val {flow, ...} = renderers renderTemplate
            fun part (PART_METADATA node) = renderHead renderTemplate node
              | part (PART_FLOW node) = flow [node]
        in String.concat (map part parts) end
    | renderTemplate (DESCRIPTION_PARTS parts) =
        let val {flow, phrasing, ...} = renderers renderTemplate
            fun part (TERM node) = renderTerm flow phrasing node
              | part (DESCRIPTION node) = renderDescription flow node
              | part (DESCRIPTION_SUPPORT node) = renderSupport renderTemplate [node]
        in String.concat (map part parts) end
    | renderTemplate (RUBY_PARTS nodes) = #rubyBase (renderers renderTemplate) nodes
    | renderTemplate (PICTURE_SOURCES nodes) = String.concat (map (pictureSource renderTemplate) nodes)
    | renderTemplate (MEDIA_PARTS parts) = mediaParts parts
    | renderTemplate (SUMMARY_PART (SUMMARY (a, xs))) =
        element "summary" (toList a) (#summary (renderers renderTemplate) xs)
    | renderTemplate (LEGEND_PART (LEGEND (a, xs))) = element "legend" (toList a) (renderBody xs)
    | renderTemplate (FIGCAPTION_PART (a, xs)) = element "figcaption" (toList a) (renderBody xs)
    | renderTemplate (ROWS rows) = renderRows renderTemplate renderBody rows
    | renderTemplate (CELLS cells) = renderCells renderTemplate renderBody cells
    | renderTemplate (TABLE_PARTS parts) = renderTable renderTemplate renderBody parts
    | renderTemplate (TABLE_PARTS_WITH_SCRIPTS parts) =
        renderTableWithScripts renderTemplate renderBody parts
  and renderBody nodes = #flow (renderers renderTemplate) nodes

  fun render node = #flow (renderers renderTemplate) [node]
  fun toString (HTML (attrs, HEAD (headAttrs, head), BODY (bodyAttrs, body))) =
    let val metadata = String.concat (map (renderHead renderTemplate) head)
    in String.concat ["<!DOCTYPE html>\n", start "html" (toList attrs),
                      element "head" (toList headAttrs) metadata,
                      element "body" (toList bodyAttrs) (renderBody body), "</html>\n"]
    end
end
