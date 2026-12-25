structure HTMLParserInternal =
struct
  datatype parsetree = datatype HTMLSyntax.parsetree
  (* Keep foreign content on the stream so ML-Antlr can revisit positions.
     Integration points reopen HTML inside SVG drawings and formulas. *)
  datatype context = Drawing | Formula | Integration of string
  structure Lexer =
  struct
    type strm = HTMLLexer.strm * context list
    type pos = HTMLLexer.pos
    fun getPos (s, _) = HTMLLexer.getPos s
  end
  structure Parser = HTMLParseFn (Lexer)
  structure Check = HTMLCheck
  structure Read = HTMLAttrsInternal.Read
  open HTMLInternal

  type stream = (Lexer.strm -> HTMLTokens.token * (Lexer.pos * Lexer.pos) * Lexer.strm) * Lexer.strm

  fun source input =
    let
      val sourceMap = AntlrStreamPos.mkSourcemap ()
      fun lex (stream, stack) =
        let
          val inForeign = case stack of Drawing :: _ => true | Formula :: _ => true | _ => false
          val inIntegration = case stack of Integration _ :: _ => true | _ => false
          val (token, span, rest) =
            HTMLLexer.lex sourceMap {tag=ref "", attrs=ref [], inForeign=inForeign, inIntegration=inIntegration}
                                     stream
          val next =
            case (token, stack) of
              (HTMLTokens.START ("svg", _), _) => Drawing :: stack
            | (HTMLTokens.START ("math", _), _) => Formula :: stack
            | (HTMLTokens.START (tag, a), Formula :: _) =>
                if HTMLSyntax.mathIntegration (tag, a) then Integration tag :: stack else stack
            | (HTMLTokens.START (tag, _), Drawing :: _) =>
                if HTMLSyntax.svgIntegration tag
                then Integration tag :: stack else stack
            | (HTMLTokens.END "svg", Drawing :: outer) => outer
            | (HTMLTokens.END "math", Formula :: outer) => outer
            | (HTMLTokens.END tag, Integration opened :: outer) => if tag = opened then outer else stack
            | _ => stack
        in (token, span, (rest, next)) end
    in (lex, (HTMLLexer.streamifyInstream input, [])) end

  fun checked f = f ()
    handle InvalidHTML _ => NONE
         | ULexBuffer.Invalid => NONE
         | ULexBuffer.Incomplete => NONE

  (* A malformed token is not the end of the input. *)
  fun atEnd (lex, pos) =
    case checked (fn () => SOME (lex pos)) of
      SOME (HTMLTokens.EOF, _, _) => true
    | _ => false

  (* Return ML-Antlr's remainder, including any lookahead. Reject its
     automatic token insertions and deletions at every entry point. *)
  fun read parser (lex, pos) =
    checked (fn () =>
      case parser lex pos of
        (SOME value, rest, []) => SOME (value, (lex, rest))
      | _ => NONE)

  fun whole parser input =
    let
      (* Even an early lexical error must leave the caller's stream at EOF. *)
      fun drain () = if TextIO.input input = "" then NONE else drain ()
    in case read parser (source input) of
         SOME (value, rest) => if atEnd rest then SOME value else drain ()
       | NONE => drain ()
    end

  fun parseStream input = whole Parser.parse input

  fun invalid message = raise InvalidHTML message
  val lower = String.map Char.toLower
  val space = Char.contains " \t\n\r\f"
  fun blank (Text s) = CharVector.all space s
    | blank _ = false
  fun text children =
    String.concat (map (fn Text s => s | _ => invalid "Expected text") children)
  fun extract (key : string) attrs =
    (Check.find attrs key, List.filter (fn (name, _) => name <> key) attrs)

  (* Script kind determines both the constructor and the attribute set. *)
  fun script attrs children =
    let
      val (kind, fields) = extract "type" attrs
      val mime = getOpt (kind, "")
      val code = Check.rawText "script" (text children)
      val external = Check.has fields "src"
      val () = Check.require (not external orelse CharVector.all space code)
                             "An external script cannot contain code"
    in
      case lower mime of
        "module" => if external then MODULE_SCRIPT (Read.moduleScript fields)
                    else INLINE_MODULE (Read.inlineModule fields, code)
      | "importmap" => IMPORT_MAP (Read.globals fields, code)
      | "speculationrules" => SPECULATION_RULES (Read.globals fields, code)
      | _ =>
          if Check.javascript mime then
            if external then SCRIPT (Read.script fields)
            else INLINE_SCRIPT (Read.inlineScript fields, code)
          else DATA_BLOCK (Read.globals fields, Check.dataType mime, code)
    end

  fun fallback (Element ("link", attrs, [])) = LINK (Read.link attrs)
    | fallback (Element ("meta", attrs, [])) = META (Read.meta attrs)
    | fallback (Element ("style", attrs, children)) =
        STYLE (Read.style attrs, Check.rawText "style" (text children))
    | fallback _ = invalid "Expected link, meta or style"
  fun headFallback node =
    let val item = fallback node
    in case item of
         STYLE (_, css) => (ignore (Check.rawText "noscript" css); item)
       | _ => item
    end

  fun metadata template (Element ("template", attrs, children)) =
        Head_TEMPLATE (Read.templateAttrs attrs, template children)
    | metadata _ (Element ("base", attrs, [])) = Head_BASE (Read.base attrs)
    | metadata _ (Element ("title", attrs, children)) = TITLE (Read.globals attrs, text children)
    | metadata _ (Element ("script", attrs, children)) = script attrs children
    | metadata _ (Element ("noscript", attrs, children)) =
        HEAD_NOSCRIPT (Read.globals attrs, map headFallback children)
    | metadata _ node = fallback node

  fun area attrs =
    let
      val (shape, attrs) = extract "shape" attrs
      val (coords, attrs) = extract "coords" attrs
      val (alt, attrs) = extract "alt" attrs
      fun coordinate field =
        let val digits = if String.isPrefix "-" field then String.extract (field,1,NONE) else field
        in if digits <> "" andalso CharVector.all Char.isDigit digits then
             case Int.fromString field of SOME n => n | NONE => invalid "Invalid coordinate"
           else invalid "Invalid coordinate"
        end
      val numbers = map coordinate (String.tokens (fn c => space c orelse c = #",")
                                                  (getOpt (coords, "")))
      fun points [] = []
        | points (x :: y :: rest) = (x, y) :: points rest
        | points _ = invalid "Unpaired polygon coordinate"
      val region =
        case (lower (getOpt (shape, "rect")), numbers) of
          ("default", []) => Default
        | ("rect", [x,y,u,v]) => Rect (x,y,u,v)
        | ("circle", [x,y,r]) => Circle (x,y,r)
        | ("poly", ns) => Polygon (points ns)
        | _ => invalid "Invalid area shape"
    in case alt of
         SOME label => AREA (Read.area attrs, label, region)
       | NONE => INERT_AREA (Read.globals attrs, region)
    end

  fun elements xs = List.filter (not o blank) xs

  fun pictureSupport _ (Element ("script", a, xs)) = PICTURE_SCRIPT (script a xs)
    | pictureSupport template (Element ("template", a, xs)) = PICTURE_TEMPLATE (Read.templateAttrs a, template xs)
    | pictureSupport _ _ = invalid "Expected SCRIPT or TEMPLATE in PICTURE"
  fun pictureSource _ (Element ("source", a, [])) = SOURCE (Read.source a)
    | pictureSource template child = pictureSupport template child

  fun picture image template attrs children =
    let
      val fields = Read.globals attrs
      fun split (Element ("img", a, []) :: rest) sources =
            (case rest of
               [] => PICTURE (fields, rev sources, image a)
             | _ => PICTURE_WITH_SCRIPTS (fields, rev sources, image a, map (pictureSupport template) rest))
        | split (child :: rest) sources = split rest (pictureSource template child :: sources)
        | split [] _ = invalid "Expected a fallback image"
    in split (elements children) [] end

  fun rubyChildren phrasing rubyBase children =
    let fun child (Element ("rt", attrs, body)) = RT (Read.globals attrs, map phrasing body)
          | child (Element ("rp", attrs, body)) = RP (Read.globals attrs, text body)
          | child node = rubyBase node
    in map child children end

  fun skipSpace (nodes as first :: rest) = if blank first then skipSpace rest else nodes
    | skipSpace [] = []

  fun cell flow _ (Element ("th", a, xs)) = TH (Read.th a, map flow xs)
    | cell flow _ (Element ("td", a, xs)) = TD (Read.td a, map flow xs)
    | cell _ _ (Element ("script", a, xs)) = CELL_SCRIPT (script a xs)
    | cell _ template (Element ("template", a, xs)) = CELL_TEMPLATE (Read.templateAttrs a, template xs)
    | cell _ _ _ = invalid "Expected a table cell, script or template"

  fun row flow template (Element ("tr", a, xs)) =
        TR (Read.globals a, map (cell flow template) (elements xs))
    | row _ _ (Element ("script", a, xs)) = ROW_SCRIPT (script a xs)
    | row _ template (Element ("template", a, xs)) = ROW_TEMPLATE (Read.templateAttrs a, template xs)
    | row _ _ _ = invalid "Expected a table row, script or template"

  fun isSupport (Element ("script", _, _)) = true
    | isSupport (Element ("template", _, _)) = true
    | isSupport _ = false

  (* Pair each structural child with the scripts and templates following
     it. The leading run also represents an otherwise empty container. *)
  fun splitSupport template children =
    let
      fun take (Element ("script", a, xs) :: rest) acc =
            take rest (SUPPORT_SCRIPT (script a xs) :: acc)
        | take (Element ("template", a, xs) :: rest) acc =
            take rest (SUPPORT_TEMPLATE (Read.templateAttrs a, template xs) :: acc)
        | take rest acc = (rev acc, rest)
      fun pairs [] acc = rev acc
        | pairs (child :: rest) acc =
            let val (after, rest) = take rest []
            in pairs rest ((child, after) :: acc) end
      val (leading, rest) = take (elements children) []
    in (leading, pairs rest []) end

  fun columnGroup template attrs children =
    let
      val cols = elements children
      fun col (Element ("col", a, [])) = Read.col a
        | col _ = invalid "Expected COL"
      fun child (Element ("template", a, xs)) = GROUP_COL_TEMPLATE (Read.templateAttrs a, template xs)
        | child node = GROUP_COL (col node)
    in
      if Check.has attrs "span" then
        (Check.require (null cols) "A spanned COLGROUP must be empty";
         COLGROUP_SPAN (Read.col attrs))
      else if List.exists isSupport cols then COLGROUP_WITH_TEMPLATES (Read.globals attrs, map child cols)
      else COLGROUP (Read.globals attrs, map col cols)
    end

  fun tableData flow template plain withScripts nodes =
    let
      val (leading, parts) = splitSupport template nodes
      (* Check the sequence here too, since fromParseTree accepts hand-built trees. *)
      fun columns ((Element ("col", a, []), after) :: rest) acc =
            columns rest ((COL (Read.col a), after) :: acc)
        | columns ((Element ("colgroup", a, xs), after) :: rest) acc =
            columns rest ((columnGroup template a xs, after) :: acc)
        | columns rest acc = (rev acc, rest)
      fun rows a xs = (Read.globals a, map (row flow template) (elements xs))
      fun bodies ((Element ("tbody", a, xs), after) :: rest) acc =
            bodies rest ((TBODY (rows a xs), after) :: acc)
        | bodies rest acc = (rev acc, rest)
      val (caption, rest) =
        case parts of
          (Element ("caption", a, xs), after) :: rest =>
            (SOME (CAPTION (Read.globals a, map flow xs), after), rest)
        | rest => (NONE, rest)
      val (cols, rest) = columns rest []
      val (head, rest) =
        case rest of
          (Element ("thead", a, xs), after) :: rest => (SOME (THEAD (rows a xs), after), rest)
        | rest => (NONE, rest)
      val (groups, rest) = bodies rest []
      val foot =
        case rest of
          [] => NONE
        | [(Element ("tfoot", a, xs), after)] => SOME (TFOOT (rows a xs), after)
        | _ => invalid "Unexpected or misplaced TABLE child"
    in
      if null leading andalso List.all (null o #2) parts then
        plain {caption=Option.map #1 caption, columns=map #1 cols, head=Option.map #1 head,
               bodies=map #1 groups, foot=Option.map #1 foot}
      else withScripts (leading, {caption=caption, columns=cols, head=head, bodies=groups, foot=foot})
    end

  fun figure flow attrs children =
    let
      fun caption position fields xs = FIGCAPTION (position, Read.globals fields, map flow xs)
      fun build c xs = FIGURE (Read.globals attrs, c, map flow xs)
    in
      case skipSpace children of
        Element ("figcaption", a, xs) :: rest => build (caption First a xs) rest
      | _ =>
          (case skipSpace (rev children) of
             Element ("figcaption", a, xs) :: rest => build (caption Last a xs) (rev rest)
           | _ => build NoCaption children)
    end

  fun headingGroup phrasing template attrs children =
    let
      fun inline a xs = (Read.globals a, map phrasing xs)
      fun extra (Element ("p", a, xs)) = GROUP_P (inline a xs)
        | extra (Element ("script", a, xs)) = GROUP_SCRIPT (script a xs)
        | extra (Element ("template", a, xs)) = GROUP_TEMPLATE (Read.templateAttrs a, template xs)
        | extra _ = invalid "Expected a paragraph, script or template in HGROUP"
      fun level "h1" = SOME Level1 | level "h2" = SOME Level2
        | level "h3" = SOME Level3 | level "h4" = SOME Level4
        | level "h5" = SOME Level5 | level "h6" = SOME Level6
        | level _ = NONE
      fun scan ((node as Element (name, a, xs)) :: rest) acc =
            (case level name of
               SOME n => HGROUP (Read.globals attrs, rev acc,
                                 HEADING (n, Read.globals a, map phrasing xs), map extra rest)
             | NONE => scan rest (extra node :: acc))
        | scan _ _ = invalid "HGROUP requires one heading"
    in scan (elements children) [] end

  fun optionContent flow _ (Element ("option", a, xs)) =
        OPTION (Read.option a, map flow xs)
    | optionContent _ _ (Element ("script", a, xs)) = SELECT_SCRIPT (script a xs)
    | optionContent _ template (Element ("template", a, xs)) =
        SELECT_TEMPLATE (Read.templateAttrs a, template xs)
    | optionContent _ _ _ = invalid "Expected an option, script or template"

  fun choices phrasing flow template =
    let
      fun items children = map choice (elements children)
      and choice (Element ("optgroup", a, xs)) =
            (case skipSpace xs of
               Element ("legend", attrs, title) :: rest =>
                 OPTGROUP_WITH_LEGEND (Read.legendGroup a,
                   LEGEND (Read.globals attrs, map phrasing title), items rest)
             | _ => OPTGROUP (Read.optgroup a, items xs))
        | choice (Element ("div", a, xs)) = SELECT_DIV (Read.globals a, items xs)
        | choice (Element ("noscript", a, xs)) = SELECT_NOSCRIPT (Read.globals a, items xs)
        | choice (Element ("hr", a, [])) = SELECT_HR (Read.globals a)
        | choice node = optionContent flow template node
    in items end

  (* Only the first direct child can be the select button. Nested option
     lists use choices, which has no button case. *)
  fun select phrasing flow template attrs children =
    let val items = choices phrasing flow template
    in case skipSpace children of
         Element ("button", a, xs) :: rest =>
           SELECT_WITH_BUTTON (Read.select attrs, SELECT_BUTTON (Read.button a, map phrasing xs), items rest)
       | xs => SELECT (Read.select attrs, items xs)
    end

  (* Sources precede tracks. After either run, leave whitespace in the
     fallback content intact. A later source or track is not flow content. *)
  fun mediaParts children =
    let
      fun sources nodes acc =
        case skipSpace nodes of
          Element ("source", a, []) :: rest => sources rest (MEDIA_SOURCE (Read.mediaSource a) :: acc)
        | _ => (rev acc, nodes)
      fun tracks nodes acc =
        case skipSpace nodes of
          Element ("track", a, []) :: rest => tracks rest (TRACK (Read.track a) :: acc)
        | _ => (rev acc, nodes)
      val (sources, rest) = sources children []
      val (tracks, rest) = tracks rest []
    in (sources, tracks, rest) end

  fun media same direct withSources attrs children =
    let val (sources, tracks, rest) = mediaParts children
    in case sources of
         [] => direct (attrs, tracks, map same rest)
       | _ => withSources (Read.withoutSrc attrs, sources, tracks, map same rest)
    end

  (* Each conversion returns a node at its actual content category. The
     fallback handles tags outside this group without weakening the types. *)
  fun common {same, flow, phrasing, rubyBase, template, linkedFlow, linkedPhrasing, image, audio, video, svgLink}
             other node =
    let fun inline attrs children = (Read.globals attrs, map phrasing children)
    in
      case node of
        Text s => TEXT s
      | Element ("svg", a, xs) =>
          SVG (SVGInternal.read {link=svgLink, flow=flow, phrasing=phrasing,
                                 linkedFlow=linkedFlow, linkedPhrasing=linkedPhrasing} (a, xs))
      | Element ("math", a, xs) => MATH (Read.math a, MathMLInternal.read {flow=flow, phrasing=phrasing} xs)
      | Element ("meta", a, []) => BODY_META (Read.meta a)
      | Element ("link", a, []) => BODY_LINK (Read.link a)
      | Element ("template", a, xs) => TEMPLATE (Read.templateAttrs a, template xs)
      | Element ("slot", a, xs) => SLOT (Read.slot a, map same xs)
      | Element ("canvas", a, xs) => CANVAS (Read.canvas a, map same xs)
      | Element ("object", a, xs) => OBJECT (Read.object a, map same xs)
      | Element ("audio", a, xs) => media same AUDIO AUDIO_WITH_SOURCES (audio a) xs
      | Element ("video", a, xs) => media same VIDEO VIDEO_WITH_SOURCES (video a) xs
      | Element ("output", a, xs) => OUTPUT (Read.output a, map phrasing xs)
      | Element ("meter", a, xs) =>
          METER (Read.meter a, map phrasing xs)
      | Element ("progress", a, xs) =>
          PROGRESS (Read.progress a, map phrasing xs)
      | Element ("datalist", a, xs) =>
          let fun optionChild (Element ("option", _, _)) = true
                | optionChild node = isSupport node
              val items = elements xs
          in if List.all optionChild items then
               DATALIST (Read.globals a, map (optionContent linkedFlow template) items)
             else DATALIST_WITH_CONTENT (Read.globals a, map phrasing xs)
          end
      | Element ("img", attrs, []) => IMG (image attrs)
      | Element ("picture", attrs, children) => picture image template attrs children
      | Element ("map", attrs, children) =>
          MAP (Read.map attrs, map same children)
      | Element ("area", attrs, []) => area attrs
      | Element ("script", attrs, children) =>
          BODY_SCRIPT (script attrs children)
      | Element ("noscript", attrs, children) =>
          NOSCRIPT (Read.globals attrs, map same children)
      | Element ("time", attrs, children) =>
          if List.all (fn Text _ => true | _ => false) children
          then TIME (Read.time attrs, text children)
          else TIME_WITH_CONTENT (Read.datedTime attrs, map phrasing children)
      | Element ("span", a, xs) => SPAN (inline a xs)
      | Element ("code", a, xs) => CODE (inline a xs)
      | Element ("b", a, xs) => B (inline a xs)
      | Element ("i", a, xs) => I (inline a xs)
      | Element ("em", a, xs) => EM (inline a xs)
      | Element ("strong", a, xs) => STRONG (inline a xs)
      | Element ("small", a, xs) => SMALL (inline a xs)
      | Element ("s", a, xs) => S (inline a xs)
      | Element ("cite", a, xs) => CITE (inline a xs)
      | Element ("abbr", a, xs) => ABBR (inline a xs)
      | Element ("var", a, xs) => VAR (inline a xs)
      | Element ("samp", a, xs) => SAMP (inline a xs)
      | Element ("kbd", a, xs) => KBD (inline a xs)
      | Element ("sub", a, xs) => SUB (inline a xs)
      | Element ("sup", a, xs) => SUP (inline a xs)
      | Element ("u", a, xs) => U (inline a xs)
      | Element ("mark", a, xs) => MARK (inline a xs)
      | Element ("bdi", a, xs) => BDI (inline a xs)
      | Element ("dfn", a, xs) =>
          DFN (Read.globals a, map phrasing xs)
      | Element ("q", a, xs) => Q (Read.quote a, map phrasing xs)
      | Element ("data", a, xs) => DATA (Read.data a, map phrasing xs)
      | Element ("bdo", a, xs) => BDO (Read.bdo a, map phrasing xs)
      | Element ("br", a, []) => BR (Read.globals a)
      | Element ("wbr", a, []) => WBR (Read.globals a)
      | Element ("ruby", a, xs) => RUBY (Read.globals a, rubyChildren phrasing rubyBase xs)
      | Element ("ins", a, xs) => INS (Read.edit a, map same xs)
      | Element ("del", a, xs) => DEL (Read.edit a, map same xs)
      | _ => other node
    end

  fun interactive link label button linkedFlow template node =
    case node of
      Element ("a", attrs, children) =>
        A (Read.anchor attrs, map link children)
    | Element ("button", attrs, children) => BUTTON (Read.button attrs, map button children)
    | Element ("label", a, xs) => LABEL (label (a, xs))
    | Element ("iframe", a, []) => IFRAME (Read.iframe a)
    | Element ("embed", a, []) => EMBED (Read.embed a)
    | Element ("textarea", a, xs) => TEXTAREA (Read.textarea a, text xs)
    | Element ("select", a, xs) => select button linkedFlow template a xs
    | Element ("input", attrs, []) =>
        if Option.map lower (Check.find attrs "type") = SOME "image" then
          IMAGE_INPUT (Read.imageInput (#2 (extract "type" attrs)))
        else INPUT (Read.input attrs)
    | _ => invalid "Unexpected element in phrasing content"

  fun passive (Element ("selectedcontent", a, [])) = SELECTEDCONTENT (Read.globals a)
    | passive _ = invalid "Unexpected element in noninteractive content"

  (* Pick the term constructor before converting any children. *)
  fun requiresFlow (Text _) = false
    | requiresFlow (Element ("template", _, _)) = false
    | requiresFlow (Element ("svg", _, _)) = false
    | requiresFlow (node as Element (name, _, children)) =
        name = "p" orelse HTMLSyntax.closesParagraph name orelse List.exists requiresFlow children

  fun item flow _ read (Element ("li", attrs, children)) = LI (read attrs, map flow children)
    | item _ _ _ (Element ("script", attrs, children)) = LIST_SCRIPT (script attrs children)
    | item _ template _ (Element ("template", attrs, children)) =
        LIST_TEMPLATE (Read.templateAttrs attrs, template children)
    | item _ _ _ _ = invalid "Expected a list item"

  fun heading phrasing template other node =
    let fun inline attrs children = (Read.globals attrs, map phrasing children)
    in
      case node of
        Element ("h1", a, xs) => H1 (inline a xs)
      | Element ("h2", a, xs) => H2 (inline a xs)
      | Element ("h3", a, xs) => H3 (inline a xs)
      | Element ("h4", a, xs) => H4 (inline a xs)
      | Element ("h5", a, xs) => H5 (inline a xs)
      | Element ("h6", a, xs) => H6 (inline a xs)
      | Element ("hgroup", a, xs) => headingGroup phrasing template a xs
      | _ => other node
    end

  fun term flow phrasing attrs children =
    if List.exists requiresFlow children
    then DT_FLOW (Read.globals attrs, map flow children)
    else DT (Read.globals attrs, map phrasing children)

  fun block flow phrasing template form other node =
    let
      fun blocks attrs children = (Read.globals attrs, map flow children)
      fun inline attrs children = (Read.globals attrs, map phrasing children)
      (* Each group still needs a term and a description, even if it
         contains arbitrarily many script-supporting elements. *)
      fun takeRun name convert nodes =
        let fun more (nodes as (Element (tag, attrs, children), after) :: rest) acc =
                  if tag = name then more rest ((convert attrs children, after) :: acc)
                  else (rev acc, nodes)
              | more rest acc = (rev acc, rest)
        in case more nodes [] of
             (first :: others, rest) => ((first, others), rest)
           | _ => invalid ("Expected " ^ name ^ " in dl")
        end
      fun group nodes =
        let val (terms, rest) = takeRun "dt" (term flow phrasing) nodes
            val (descriptions, rest) = takeRun "dd" (fn a => DD o blocks a) rest
        in ({terms=terms, descriptions=descriptions}, rest) end
      fun groups [] = []
        | groups nodes = let val (entry, rest) = group nodes in entry :: groups rest end
      fun wrappedGroup (Element ("div", attrs, children), after) =
            let val (leading, parts) = splitSupport template children
            in case group parts of
                 (entry, []) => (Read.globals attrs, leading, entry, after)
               | _ => invalid "Expected one description group per DIV"
            end
        | wrappedGroup _ = invalid "Cannot mix wrapped and bare description groups"
      fun plainGroup {terms=((dt, _), terms), descriptions=((dd, _), descriptions)} =
        let fun first (x, _) = x
        in {terms=(dt, map first terms), descriptions=(dd, map first descriptions)} end
      fun descriptionList attrs children =
        let
          val (leading, parts) = splitSupport template children
          val plain = null leading andalso List.all (null o #2) parts
          fun inWrapper (Element ("div", _, xs), _) = List.exists isSupport xs
            | inWrapper _ = false
        in case parts of
             (Element ("div", _, _), _) :: _ =>
               let val entries = map wrappedGroup parts
               in if plain andalso not (List.exists inWrapper parts) then
                    DL_WITH_DIVS (attrs, map (fn (a, _, entry, _) => (a, plainGroup entry)) entries)
                  else DL_WITH_SCRIPTS (attrs, leading, WRAPPED_GROUPS entries)
               end
           | _ => if plain then DL (attrs, map plainGroup (groups parts))
                  else DL_WITH_SCRIPTS (attrs, leading, BARE_GROUPS (groups parts))
        end
    in
      case node of
        Element ("p", a, xs) => P (inline a xs)
      | Element ("pre", a, xs) => PRE (inline a xs)
      | Element ("address", a, xs) => ADDRESS (blocks a xs)
      | Element ("search", a, xs) => SEARCH (blocks a xs)
      | Element ("hr", a, []) => HR (Read.globals a)
      | Element ("ol", a, xs) => OL (Read.ol a, map (item flow template Read.orderedItem) (elements xs))
      | Element ("menu", a, xs) => MENU (Read.globals a, map (item flow template Read.li) (elements xs))
      | Element ("table", a, xs) =>
          let val attrs = Read.globals a
          in tableData flow template (fn parts => TABLE (attrs, parts))
               (fn (leading, parts) => TABLE_WITH_SCRIPTS (attrs, leading, parts)) xs
          end
      | Element ("form", a, xs) => form (a, xs)
      | Element ("fieldset", a, xs) =>
          (case skipSpace xs of
             Element ("legend", fields, title) :: rest =>
               FIELDSET (Read.fieldset a, SOME (LEGEND (blocks fields title)), map flow rest)
           | _ => FIELDSET (Read.fieldset a, NONE, map flow xs))
      | Element ("ul", a, xs) => UL (Read.globals a, map (item flow template Read.li) (elements xs))
      | Element ("dl", a, xs) => descriptionList (Read.globals a) xs
      | Element ("header", a, xs) => HEADER (blocks a xs)
      | Element ("nav", a, xs) => NAV (blocks a xs)
      | Element ("main", a, xs) => MAIN (blocks a xs)
      | Element ("section", a, xs) => SECTION (blocks a xs)
      | Element ("aside", a, xs) => ASIDE (blocks a xs)
      | Element ("article", a, xs) => ARTICLE (blocks a xs)
      | Element ("footer", a, xs) => FOOTER (blocks a xs)
      | Element ("div", a, xs) => DIV (blocks a xs)
      | Element ("dialog", a, xs) => DIALOG (Read.dialog a, map flow xs)
      | Element ("figure", a, xs) => figure flow a xs
      | Element ("blockquote", a, xs) => BLOCKQUOTE (Read.quote a, map flow xs)
      | _ => heading phrasing template other node
    end

  fun active same link {flow, phrasing, rubyBase, template, button, linkedFlow, label} =
    common {same=same, flow=flow, phrasing=phrasing, rubyBase=rubyBase, template=template,
            svgLink=SVGInternal.link, linkedPhrasing=button,
            linkedFlow=linkedFlow, image=Read.image, audio=Read.audio, video=Read.video}
           (interactive link label button linkedFlow template)
  fun restricted same {phrasing, rubyBase, template, linkedFlow} =
    common {same=same, flow=linkedFlow, phrasing=phrasing, rubyBase=rubyBase, template=template,
            svgLink=fn _ => invalid "SVG link in noninteractive content",
            linkedFlow=linkedFlow, linkedPhrasing=phrasing, image=Read.passiveImage, audio=Read.passiveAudio,
            video=Read.passiveVideo} passive

  (* Link, form and label restrictions propagate independently. *)
  fun readers {template, form, linkedForm, label} =
    let
      fun activeChildren () =
            {flow=flow, phrasing=phrasing, rubyBase=rubyBase, template=template,
             button=linkedPhrasing, linkedFlow=linkedFlow, label=label}
      and restrictedChildren () =
            {phrasing=linkedPhrasing, rubyBase=linkedRubyBase, template=template, linkedFlow=linkedFlow}
      and flow (Element ("details", a, xs)) =
            (case skipSpace xs of
               Element ("summary", fields, title) :: rest =>
                 DETAILS (Read.details a, SUMMARY (Read.globals fields, map summary title), map flow rest)
             | _ => invalid "DETAILS requires a leading SUMMARY")
        | flow node = block flow phrasing template form (active flow linkedFlow (activeChildren ())) node
      and phrasing node = active phrasing linkedPhrasing (activeChildren ()) node
      and summary node =
            heading phrasing template (active summary linkedSummary (activeChildren ())) node
      and linkedSummary node =
            heading linkedPhrasing template (restricted linkedSummary (restrictedChildren ())) node
      and rubyBase node = active rubyBase linkedRubyBase (activeChildren ()) node
      and linkedFlow node =
            block linkedFlow linkedPhrasing template linkedForm
              (restricted linkedFlow (restrictedChildren ())) node
      and linkedPhrasing node = restricted linkedPhrasing (restrictedChildren ()) node
      and linkedRubyBase node = restricted linkedRubyBase (restrictedChildren ()) node
    in {flow=flow, linkedFlow=linkedFlow, phrasing=phrasing, linkedPhrasing=linkedPhrasing,
        summary=summary, rubyBase=rubyBase} end

  (* A template starts a fresh tree even when it occurs inside a label or form. *)
  fun rootReaders template =
    let
      fun nestedForm _ = invalid "A form cannot contain another form"
      fun nestedLabel _ = invalid "A label cannot contain another label"
      fun form read (attrs, xs) = FORM (Read.form attrs, map read xs)
      fun label read (attrs, xs) = (Read.label attrs, map read xs)
      fun inForm readLabel =
        readers {template=template, form=nestedForm, linkedForm=nestedForm, label=readLabel}
      fun outsideForm flow linkedFlow readLabel =
        readers {template=template, form=form flow, linkedForm=form linkedFlow, label=readLabel}
      val both = inForm nestedLabel
      val insideLabel = outsideForm (#flow both) (#linkedFlow both) nestedLabel
      val insideForm = inForm (label (#phrasing both))
      val outside = outsideForm (#flow insideForm) (#linkedFlow insideForm) (label (#phrasing insideLabel))
    in outside end

  (* Inspect direct children only. Nested templates have their own insertion
     contexts. A select can also have div and noscript wrappers. *)
  fun template children =
    let
      val {flow, linkedFlow, phrasing, linkedPhrasing, summary, rubyBase} = rootReaders template
      val items = elements children
      fun named names (Element (name, _, _)) = List.exists (fn n => n = name) names
        | named _ _ = false
      fun selection (node as Element (_, _, xs)) =
            named ["option","optgroup"] node orelse
            (named ["div","noscript"] node andalso List.exists selection xs)
        | selection _ = false
      fun definition (Element ("dt", a, xs)) = TERM (term flow phrasing a xs)
        | definition (Element ("dd", a, xs)) = DESCRIPTION (DD (Read.globals a, map flow xs))
        | definition (Element ("script", a, xs)) = DESCRIPTION_SUPPORT (SUPPORT_SCRIPT (script a xs))
        | definition (Element ("template", a, xs)) =
            DESCRIPTION_SUPPORT (SUPPORT_TEMPLATE (Read.templateAttrs a, template xs))
        | definition _ = invalid "Unexpected child of a description fragment"
      val headTag = named ["title","base","style","meta","link"]
      fun mixed node = if headTag node then PART_METADATA (metadata template node)
                       else PART_FLOW (flow node)
      fun sourceSet (Element ("source", a, _)) = Check.has a "srcset"
        | sourceSet _ = false
      fun contains names = List.exists (named names) items
    in
      if contains ["li"] then ITEMS (map (item flow template Read.orderedItem) items)
      else if contains ["dt","dd"] then DESCRIPTION_PARTS (map definition items)
      else if contains ["rt","rp"] then RUBY_PARTS (rubyChildren phrasing rubyBase children)
      else if List.exists headTag items then
        if List.all (fn n => headTag n orelse isSupport n) items
        then HEAD_PARTS (map (metadata template) items)
        else MIXED_PARTS (map mixed children)
      else if contains ["option"] andalso List.all (fn n => isSupport n orelse named ["option"] n) items
      then OPTIONS (map (optionContent linkedFlow template) items)
      else if List.exists selection items then SELECT_PARTS (choices linkedPhrasing linkedFlow template items)
      else if List.exists sourceSet items then PICTURE_SOURCES (map (pictureSource template) items)
      else if contains ["source","track"] then
        (case mediaParts items of
           (sources, tracks, []) => MEDIA_PARTS (sources, tracks)
         | _ => invalid "Expected media sources followed by tracks")
      else if contains ["tr"] then ROWS (map (row flow template) items)
      else if contains ["td","th"] then CELLS (map (cell flow template) items)
      else if contains ["caption","col","colgroup","thead","tbody","tfoot"]
      then tableData flow template TABLE_PARTS TABLE_PARTS_WITH_SCRIPTS items
      else case items of
        [Element ("summary", a, xs)] => SUMMARY_PART (SUMMARY (Read.globals a, map summary xs))
      | [Element ("legend", a, xs)] => LEGEND_PART (LEGEND (Read.globals a, map flow xs))
      | [Element ("figcaption", a, xs)] => FIGCAPTION_PART (Read.globals a, map flow xs)
      | _ => FLOW (map flow children)
    end

  (* External trees have no placement types. Check the four exclusions
     before handing the tree to the typed constructors. A template owns
     a separate tree, which must also be valid on its own. *)
  datatype exclusion = HeaderOrFooter | Definition | Progress | Media

  fun exclusion "header" = SOME HeaderOrFooter
    | exclusion "footer" = SOME HeaderOrFooter
    | exclusion "dfn" = SOME Definition
    | exclusion "progress" = SOME Progress
    | exclusion "audio" = SOME Media
    | exclusion "video" = SOME Media
    | exclusion _ = NONE

  fun checkNesting tree =
    let
      fun walk _ (Text _) = ()
        | walk _ (Element ("template", _, children)) = List.app (walk []) children
        | walk ancestors (Element (name, _, children)) =
            let
              val ancestors =
                case exclusion name of
                  NONE => ancestors
                | SOME group =>
                    if List.exists (fn outer => outer = group) ancestors
                    then invalid ("Disallowed descendant " ^ name)
                    else group :: ancestors
            in List.app (walk ancestors) children end
    in walk [] tree end

  fun fromParseTree (tree as Element ("html", attrs, [Element ("head", h, head), Element ("body", b, body)])) =
        ((checkNesting tree;
          SOME (HTML (Read.globals attrs, HEAD (Read.globals h, map (metadata template) head),
                     BODY (Read.body b, map (#flow (rootReaders template)) body))))
         handle InvalidHTML _ => NONE | Overflow => NONE)
    | fromParseTree _ = NONE
end
