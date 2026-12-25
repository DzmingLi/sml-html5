structure HTMLLexer
  = struct

    datatype yystart_state = ATTRIBUTE | STYLE_TEXT | TITLE_TEXT | COMMENT | SCRIPT_TEXT | VALUE | IFRAME_TEXT | INITIAL | TAG | AFTER_PRE | CDATA | TEXTAREA_TEXT

    local

    structure UserDeclarations =
      struct

         
  open HTMLTokens
  type lex_result = token
  fun invalid message = raise HTMLCheck.InvalidHTML message
  val space = Char.contains " \t\r\n\f"
  val lower = String.map Char.toLower

  (* An attribute starts with an empty value. Only the immediately
     following equals sign can replace it with an explicit value. *)
  fun attribute attrs s =
    let val key = lower (Substring.string (Substring.dropl space s))
    in attrs := (key, "") :: !attrs
    end

  fun value attrs s =
    case !attrs of
      (key, _) :: rest => attrs := (key, HTMLEntities.attribute s) :: rest
    | [] => invalid "Missing attribute name"

  fun unquote s = String.substring (s, 1, size s - 2)

  (* SVG title, style and image are foreign elements. In particular,
     their names must not trigger HTML raw text or void-element rules. *)
  fun start inForeign (tag, attrs, closed) =
    if inForeign orelse tag = "svg" orelse tag = "math" then
      if closed then VOID (tag, attrs) else START (tag, attrs)
    else case tag of
      "meta" => META attrs | "link" => LINK attrs
    | "base" => BASE attrs | "col" => COL attrs
    | "track" => VOID (tag, attrs) | "embed" => VOID (tag, attrs)
    | "img" => IMG attrs | "source" => SOURCE attrs
    | "input" => VOID (tag, attrs) | "area" => VOID (tag, attrs)
    | "hr" => HR attrs | "br" => VOID (tag, attrs) | "wbr" => VOID (tag, attrs)
    | "html" => STARTHTML attrs | "head" => STARTHEAD attrs | "body" => STARTBODY attrs
    | "title" => TITLE attrs | "style" => STYLE attrs | "script" => SCRIPT attrs
    | "noscript" => NOSCRIPT attrs | "picture" => PICTURE attrs
    | "p" => STARTP attrs
    | "div" => DIV attrs
    | "ruby" => RUBY attrs | "rt" => RT attrs | "rp" => RP attrs
    | "ul" => UL attrs | "li" => LI attrs
    | "dl" => DL attrs | "dt" => DT attrs | "dd" => DD attrs
    | "textarea" => TEXTAREA attrs
    | "iframe" => IFRAME attrs
    | "ol" => OL attrs
    | "menu" => MENU attrs
    | "table" => TABLE attrs
    | "caption" => CAPTION attrs
    | "colgroup" => COLGROUP attrs
    | "thead" => THEAD attrs
    | "tbody" => TBODY attrs
    | "tfoot" => TFOOT attrs
    | "tr" => TR attrs
    | "th" => TH attrs
    | "td" => TD attrs
    | "select" => SELECT attrs
    | "datalist" => DATALIST attrs
    | "optgroup" => OPTGROUP attrs
    | "option" => OPTION attrs
    | "template" => TEMPLATE attrs
    | _ => if HTMLSyntax.closesParagraph tag then BLOCK (tag, attrs) else START (tag, attrs)

  fun finish inForeign s =
    let val tag = lower (Substring.string (Substring.dropr space
                    (Substring.triml 2 (Substring.trimr 1 s))))
    in if inForeign then END tag else case tag of
         "html" => ENDHTML | "head" => ENDHEAD | "body" => ENDBODY
       | "noscript" => ENDNOSCRIPT | "picture" => ENDPICTURE
       | "p" => ENDP
       | "div" => ENDDIV
       | "ruby" => ENDRUBY | "rt" => ENDRT | "rp" => ENDRP
       | "ul" => ENDUL | "li" => ENDLI | "dl" => ENDDL | "dt" => ENDDT | "dd" => ENDDD
       | "ol" => ENDOL
       | "menu" => ENDMENU
       | "table" => ENDTABLE
       | "caption" => ENDCAPTION
       | "colgroup" => ENDCOLGROUP
       | "thead" => ENDTHEAD
       | "tbody" => ENDTBODY
       | "tfoot" => ENDTFOOT
       | "tr" => ENDTR
       | "th" => ENDTH
       | "td" => ENDTD
       | "select" => ENDSELECT
       | "datalist" => ENDDATALIST
       | "optgroup" => ENDOPTGROUP
       | "option" => ENDOPTION
       | "template" => ENDTEMPLATE
       | _ => END tag
    end

  val dropLF = HTMLSyntax.dropLF
  val normalizeNewlines = HTMLSyntax.normalizeNewlines

  (* Normalize literal CR and CRLF before decoding character references.
     Only an LF directly after PRE is ignored, including a decoded LF. *)
  fun decode s = HTMLEntities.text (normalizeNewlines s)
  fun data s = if CharVector.all space s then SPACE s else DATA s
  fun stripBOM (pos, s) =
    if pos = 0 andalso String.isPrefix "\239\187\191" s then String.extract (s, 3, NONE)
    else s


      end

    datatype yymatch
      = yyNO_MATCH
      | yyMATCH of ULexBuffer.stream * action * yymatch
    withtype action = ULexBuffer.stream * yymatch -> UserDeclarations.lex_result

    val yytable : ((UTF8.wchar * UTF8.wchar * int) list * int list) Vector.vector =
          Vector.fromList []

    fun yystreamify' p input = ULexBuffer.mkStream (p, input)

    fun yystreamifyReader' p readFn strm = let
          val s = ref strm
	  fun iter(strm, n, accum) =
	        if n > 1024 then (String.implode (rev accum), strm)
		else (case readFn strm
		       of NONE => (String.implode (rev accum), strm)
			| SOME(c, strm') => iter (strm', n+1, c::accum))
          fun input() = let
	        val (data, strm) = iter(!s, 0, [])
	        in
	          s := strm;
		  data
	        end
          in
            yystreamify' p input
          end

    fun yystreamifyInstream' p strm = yystreamify' p (fn ()=>TextIO.input strm)

    fun innerLex (yyarg as  {tag, attrs, inForeign, inIntegration}) (yystrm_, yyss_, yysm) = let
        (* current start state *)
          val yyss = ref yyss_
	  fun YYBEGIN ss = (yyss := ss)
	(* current input stream *)
          val yystrm = ref yystrm_
	  fun yysetStrm strm = yystrm := strm
	  fun yygetPos() = ULexBuffer.getpos (!yystrm)
	  fun yystreamify input = yystreamify' (yygetPos()) input
	  fun yystreamifyReader readFn strm = yystreamifyReader' (yygetPos()) readFn strm
	  fun yystreamifyInstream strm = yystreamifyInstream' (yygetPos()) strm
        (* start position of token -- can be updated via skip() *)
	  val yystartPos = ref (yygetPos())
	(* get one char of input *)
	  fun yygetc strm = (case ULexBuffer.getu strm
                 of (SOME (0w10, s')) =>
                      (AntlrStreamPos.markNewLine yysm (ULexBuffer.getpos strm);
                       SOME (0w10, s'))
                  | x => x)
          fun yygetList getc strm = let
                val get1 = UTF8.getu getc
                fun iter (strm, accum) =
                    (case get1 strm
                      of NONE => rev accum
                       | SOME (w, strm') => iter (strm', w::accum)
                     (* end case *))
                in
                  iter (strm, [])
                end
	(* create yytext *)
	  fun yymksubstr(strm) = ULexBuffer.subtract (strm, !yystrm)
	  fun yymktext(strm) = Substring.string (yymksubstr strm)
	  fun yymkunicode(strm) = yygetList Substring.getc (yymksubstr strm)
          open UserDeclarations
          fun lex () = let
                fun yystuck (yyNO_MATCH) = raise Fail "lexer reached a stuck state"
                  | yystuck (yyMATCH (strm, action, old)) =
                      action (strm, old)
                val yypos = yygetPos()
                fun yygetlineNo strm = AntlrStreamPos.lineNo yysm (ULexBuffer.getpos strm)
                fun yygetcolNo  strm = AntlrStreamPos.colNo  yysm (ULexBuffer.getpos strm)
                fun yyactsToMatches (strm, [],	  oldMatches) = oldMatches
                  | yyactsToMatches (strm, act::acts, oldMatches) =
                      yyMATCH (strm, act, yyactsToMatches (strm, acts, oldMatches))
                fun yygo actTable =
                    (fn (~1, _, oldMatches) => yystuck oldMatches
                      | (curState, strm, oldMatches) => let
                          val (transitions, finals') = Vector.sub (yytable, curState)
                          val finals = List.map (fn i => Vector.sub (actTable, i)) finals'
                          fun tryfinal() =
                                yystuck (yyactsToMatches (strm, finals, oldMatches))
                          fun find (c, []) = NONE
                            | find (c, (c1, c2, s)::ts) =
                                if c1 <= c andalso c <= c2 then SOME s
                                else find (c, ts)
                          in case yygetc strm
                              of SOME(c, strm') =>
                                   (case find (c, transitions)
                                     of NONE => tryfinal()
                                      | SOME n =>
                                          yygo actTable
                                            (n, strm',
                                             yyactsToMatches (strm, finals, oldMatches)))
                               | NONE => tryfinal()
                          end)
                val yylastwasnref = ref false
                fun skip() = let
                      val yypos = yygetPos()
                      fun continue() = let
                            val yylastwasn = !yylastwasnref
                            in
                              let
fun yyAction0 (strm, lastMatch : yymatch) = (yystrm := strm;
      
  if inForeign orelse inIntegration then (YYBEGIN CDATA; skip()) else invalid "CDATA outside foreign content")
fun yyAction1 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN INITIAL; skip())
fun yyAction2 (strm, lastMatch : yymatch) = let
      val yytext = yymktext(strm)
      in
        yystrm := strm;
        
  if inForeign then data (normalizeNewlines yytext) else FOREIGN_DATA (normalizeNewlines yytext)
      end
fun yyAction3 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN COMMENT; continue())
fun yyAction4 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN INITIAL; skip())
fun yyAction5 (strm, lastMatch : yymatch) = (yystrm := strm;  continue())
fun yyAction6 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN INITIAL; DOCTYPE)
fun yyAction7 (strm, lastMatch : yymatch) = let
      val yysubstr = yymksubstr(strm)
      in
        yystrm := strm;  YYBEGIN INITIAL; finish inForeign yysubstr
      end
fun yyAction8 (strm, lastMatch : yymatch) = (yystrm := strm;
       invalid "Malformed markup")
fun yyAction9 (strm, lastMatch : yymatch) = let
      val yytext = yymktext(strm)
      in
        yystrm := strm;
        
  tag := lower (String.extract (yytext, 1, NONE)); YYBEGIN TAG; continue()
      end
fun yyAction10 (strm, lastMatch : yymatch) = let
      val yysubstr = yymksubstr(strm)
      in
        yystrm := strm;
        
  attribute attrs yysubstr; YYBEGIN ATTRIBUTE; continue()
      end
fun yyAction11 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN VALUE; continue())
fun yyAction12 (strm, lastMatch : yymatch) = let
      val yytext = yymktext(strm)
      in
        yystrm := strm; 
  value attrs (unquote yytext); YYBEGIN TAG; continue()
      end
fun yyAction13 (strm, lastMatch : yymatch) = let
      val yytext = yymktext(strm)
      in
        yystrm := strm; 
  value attrs yytext; YYBEGIN TAG; continue()
      end
fun yyAction14 (strm, lastMatch : yymatch) = (yystrm := strm;
       invalid "Whitespace after self-closing slash")
fun yyAction15 (strm, lastMatch : yymatch) = let
      val yytext = yymktext(strm)
      in
        yystrm := strm;
        
  YYBEGIN (if inForeign then INITIAL else case !tag of
       "title" => TITLE_TEXT | "style" => STYLE_TEXT | "script" => SCRIPT_TEXT
     | "textarea" => TEXTAREA_TEXT
     | "iframe" => IFRAME_TEXT
     | "pre" => AFTER_PRE | _ => INITIAL);
   start inForeign (!tag, rev (!attrs), String.isSuffix "/>" yytext)
      end
fun yyAction16 (strm, lastMatch : yymatch) = let
      val yytext = yymktext(strm)
      in
        yystrm := strm;
        
  case stripBOM (yypos, yytext) of "" => skip() | s => data (decode s)
      end
fun yyAction17 (strm, lastMatch : yymatch) = let
      val yytext = yymktext(strm)
      in
        yystrm := strm;
        
  YYBEGIN INITIAL; case dropLF (decode yytext) of "" => skip() | s => data s
      end
fun yyAction18 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN INITIAL; ENDTITLE)
fun yyAction19 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN INITIAL; ENDIFRAME)
fun yyAction20 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN INITIAL; ENDTEXTAREA)
fun yyAction21 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN INITIAL; ENDSTYLE)
fun yyAction22 (strm, lastMatch : yymatch) = (yystrm := strm;
       YYBEGIN INITIAL; ENDSCRIPT)
fun yyAction23 (strm, lastMatch : yymatch) = (yystrm := strm;
       invalid "Malformed title end tag")
fun yyAction24 (strm, lastMatch : yymatch) = (yystrm := strm;
       invalid "Malformed iframe end tag")
fun yyAction25 (strm, lastMatch : yymatch) = (yystrm := strm;
       invalid "Malformed textarea end tag")
fun yyAction26 (strm, lastMatch : yymatch) = (yystrm := strm;
       invalid "Malformed style end tag")
fun yyAction27 (strm, lastMatch : yymatch) = (yystrm := strm;
       invalid "Malformed script end tag")
fun yyAction28 (strm, lastMatch : yymatch) = let
      val yytext = yymktext(strm)
      in
        yystrm := strm;  RAW yytext
      end
fun yyAction29 (strm, lastMatch : yymatch) = (yystrm := strm;
       invalid "Invalid HTML input")
fun yyQ135 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction20(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction20(strm, yyNO_MATCH)
      (* end case *))
fun yyQ136 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ136(strm', lastMatch)
                  else yyQ136(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ136(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ135(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ134 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction25(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yyAction25(strm, yyNO_MATCH)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yyAction25(strm, yyNO_MATCH)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yyAction25(strm, yyNO_MATCH)
                      else yyQ136(strm', yyMATCH(strm, yyAction25, yyNO_MATCH))
                  else yyQ136(strm', yyMATCH(strm, yyAction25, yyNO_MATCH))
            else if inp = 0wx21
              then yyAction25(strm, yyNO_MATCH)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ136(strm', yyMATCH(strm, yyAction25, yyNO_MATCH))
                  else yyAction25(strm, yyNO_MATCH)
            else if inp = 0wx3E
              then yyQ135(strm', yyMATCH(strm, yyAction25, yyNO_MATCH))
              else yyAction25(strm, yyNO_MATCH)
      (* end case *))
fun yyQ133 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ134(strm', lastMatch)
                  else yyQ134(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ134(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ135(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ132 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx42
              then yystuck(lastMatch)
            else if inp < 0wx42
              then if inp = 0wx41
                  then yyQ133(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx61
              then yyQ133(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ131 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx46
              then yystuck(lastMatch)
            else if inp < 0wx46
              then if inp = 0wx45
                  then yyQ132(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx65
              then yyQ132(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ130 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx53
              then yystuck(lastMatch)
            else if inp < 0wx53
              then if inp = 0wx52
                  then yyQ131(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx72
              then yyQ131(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ129 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx42
              then yystuck(lastMatch)
            else if inp < 0wx42
              then if inp = 0wx41
                  then yyQ130(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx61
              then yyQ130(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ128 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx55
              then yystuck(lastMatch)
            else if inp < 0wx55
              then if inp = 0wx54
                  then yyQ129(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx74
              then yyQ129(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ127 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx59
              then yystuck(lastMatch)
            else if inp < 0wx59
              then if inp = 0wx58
                  then yyQ128(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx78
              then yyQ128(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ126 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx46
              then yystuck(lastMatch)
            else if inp < 0wx46
              then if inp = 0wx45
                  then yyQ127(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx65
              then yyQ127(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ125 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx55
              then yystuck(lastMatch)
            else if inp < 0wx55
              then if inp = 0wx54
                  then yyQ126(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx74
              then yyQ126(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ124 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction28(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx2F
              then yyQ125(strm', yyMATCH(strm, yyAction28, yyNO_MATCH))
              else yyAction28(strm, yyNO_MATCH)
      (* end case *))
fun yyQ34 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction28(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyAction28(strm, yyNO_MATCH)
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyAction28(strm, yyNO_MATCH)
                  else yyQ34(strm', yyMATCH(strm, yyAction28, yyNO_MATCH))
              else yyQ34(strm', yyMATCH(strm, yyAction28, yyNO_MATCH))
      (* end case *))
fun yyQ23 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction28(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyAction28(strm, yyNO_MATCH)
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyAction28(strm, yyNO_MATCH)
                  else yyQ34(strm', yyMATCH(strm, yyAction28, yyNO_MATCH))
              else yyQ34(strm', yyMATCH(strm, yyAction28, yyNO_MATCH))
      (* end case *))
fun yyQ12 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction29(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction29(strm, yyNO_MATCH)
      (* end case *))
fun yyQ11 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ124(strm', lastMatch)
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyQ12(strm', lastMatch)
                  else yyQ23(strm', lastMatch)
              else yyQ23(strm', lastMatch)
      (* end case *))
fun yyQ122 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction1(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction1(strm, yyNO_MATCH)
      (* end case *))
fun yyQ121 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3E
              then yyQ122(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ120 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction2(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx5D
              then yyQ121(strm', yyMATCH(strm, yyAction2, yyNO_MATCH))
              else yyAction2(strm, yyNO_MATCH)
      (* end case *))
fun yyQ123 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction2(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx5D
              then yyAction2(strm, yyNO_MATCH)
            else if inp < 0wx5D
              then if inp = 0wx0
                  then yyAction2(strm, yyNO_MATCH)
                  else yyQ123(strm', yyMATCH(strm, yyAction2, yyNO_MATCH))
              else yyQ123(strm', yyMATCH(strm, yyAction2, yyNO_MATCH))
      (* end case *))
fun yyQ119 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction2(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx5D
              then yyAction2(strm, yyNO_MATCH)
            else if inp < 0wx5D
              then if inp = 0wx0
                  then yyAction2(strm, yyNO_MATCH)
                  else yyQ123(strm', yyMATCH(strm, yyAction2, yyNO_MATCH))
              else yyQ123(strm', yyMATCH(strm, yyAction2, yyNO_MATCH))
      (* end case *))
fun yyQ10 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx5D
              then yyQ120(strm', lastMatch)
            else if inp < 0wx5D
              then if inp = 0wx0
                  then yyQ12(strm', lastMatch)
                  else yyQ119(strm', lastMatch)
              else yyQ119(strm', lastMatch)
      (* end case *))
fun yyQ86 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction9(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx41
              then yyQ86(strm', yyMATCH(strm, yyAction9, yyNO_MATCH))
            else if inp < 0wx41
              then if inp = 0wx2F
                  then yyAction9(strm, yyNO_MATCH)
                else if inp < 0wx2F
                  then if inp <= 0wx2C
                      then yyAction9(strm, yyNO_MATCH)
                      else yyQ86(strm', yyMATCH(strm, yyAction9, yyNO_MATCH))
                else if inp <= 0wx3A
                  then yyQ86(strm', yyMATCH(strm, yyAction9, yyNO_MATCH))
                  else yyAction9(strm, yyNO_MATCH)
            else if inp = 0wx60
              then yyAction9(strm, yyNO_MATCH)
            else if inp < 0wx60
              then if inp = 0wx5B
                  then yyAction9(strm, yyNO_MATCH)
                else if inp < 0wx5B
                  then yyQ86(strm', yyMATCH(strm, yyAction9, yyNO_MATCH))
                else if inp = 0wx5F
                  then yyQ86(strm', yyMATCH(strm, yyAction9, yyNO_MATCH))
                  else yyAction9(strm, yyNO_MATCH)
            else if inp <= 0wx7A
              then yyQ86(strm', yyMATCH(strm, yyAction9, yyNO_MATCH))
              else yyAction9(strm, yyNO_MATCH)
      (* end case *))
fun yyQ85 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction8(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction8(strm, yyNO_MATCH)
      (* end case *))
fun yyQ118 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3D
              then yyQ116(strm', lastMatch)
            else if inp < 0wx3D
              then if inp = 0wx22
                  then yyQ116(strm', lastMatch)
                else if inp < 0wx22
                  then if inp = 0wx1
                      then yyQ116(strm', lastMatch)
                    else if inp < 0wx1
                      then yystuck(lastMatch)
                    else if inp = 0wx21
                      then yystuck(lastMatch)
                      else yyQ116(strm', lastMatch)
                else if inp = 0wx30
                  then yyQ116(strm', lastMatch)
                else if inp < 0wx30
                  then if inp = 0wx2F
                      then yystuck(lastMatch)
                      else yyQ116(strm', lastMatch)
                else if inp = 0wx3C
                  then yyQ118(strm', lastMatch)
                  else yyQ116(strm', lastMatch)
            else if inp = 0wx41
              then yystuck(lastMatch)
            else if inp < 0wx41
              then if inp = 0wx3F
                  then yystuck(lastMatch)
                  else yyQ116(strm', lastMatch)
            else if inp = 0wx61
              then yystuck(lastMatch)
            else if inp < 0wx61
              then if inp <= 0wx5A
                  then yystuck(lastMatch)
                  else yyQ116(strm', lastMatch)
            else if inp <= 0wx7A
              then yystuck(lastMatch)
              else yyQ116(strm', lastMatch)
      (* end case *))
and yyQ116 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction17(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ118(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyAction17(strm, yyNO_MATCH)
                  else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
              else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
      (* end case *))
fun yyQ89 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction7(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction7(strm, yyNO_MATCH)
      (* end case *))
fun yyQ88 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ88(strm', lastMatch)
                  else yyQ88(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ88(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ89(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ87 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx30
              then yyQ87(strm', lastMatch)
            else if inp < 0wx30
              then if inp = 0wxE
                  then yystuck(lastMatch)
                else if inp < 0wxE
                  then if inp = 0wxB
                      then yystuck(lastMatch)
                    else if inp < 0wxB
                      then if inp <= 0wx8
                          then yystuck(lastMatch)
                          else yyQ88(strm', lastMatch)
                      else yyQ88(strm', lastMatch)
                else if inp = 0wx21
                  then yystuck(lastMatch)
                else if inp < 0wx21
                  then if inp = 0wx20
                      then yyQ88(strm', lastMatch)
                      else yystuck(lastMatch)
                else if inp = 0wx2D
                  then yyQ87(strm', lastMatch)
                else if inp < 0wx2D
                  then yystuck(lastMatch)
                else if inp = 0wx2F
                  then yystuck(lastMatch)
                  else yyQ87(strm', lastMatch)
            else if inp = 0wx5B
              then yystuck(lastMatch)
            else if inp < 0wx5B
              then if inp = 0wx3E
                  then yyQ89(strm', lastMatch)
                else if inp < 0wx3E
                  then if inp <= 0wx3A
                      then yyQ87(strm', lastMatch)
                      else yystuck(lastMatch)
                else if inp <= 0wx40
                  then yystuck(lastMatch)
                  else yyQ87(strm', lastMatch)
            else if inp = 0wx60
              then yystuck(lastMatch)
            else if inp < 0wx60
              then if inp = 0wx5F
                  then yyQ87(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp <= 0wx7A
              then yyQ87(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ83 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction8(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx5B
              then yyAction8(strm, yyNO_MATCH)
            else if inp < 0wx5B
              then if inp <= 0wx40
                  then yyAction8(strm, yyNO_MATCH)
                  else yyQ87(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
            else if inp = 0wx61
              then yyQ87(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
            else if inp < 0wx61
              then yyAction8(strm, yyNO_MATCH)
            else if inp <= 0wx7A
              then yyQ87(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
              else yyAction8(strm, yyNO_MATCH)
      (* end case *))
fun yyQ110 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction6(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction6(strm, yyNO_MATCH)
      (* end case *))
fun yyQ109 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ109(strm', lastMatch)
                  else yyQ109(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ109(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ110(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ108 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx4D
              then yystuck(lastMatch)
            else if inp < 0wx4D
              then if inp = 0wx4C
                  then yyQ109(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx6C
              then yyQ109(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ107 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx4E
              then yystuck(lastMatch)
            else if inp < 0wx4E
              then if inp = 0wx4D
                  then yyQ108(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx6D
              then yyQ108(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ106 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx55
              then yystuck(lastMatch)
            else if inp < 0wx55
              then if inp = 0wx54
                  then yyQ107(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx74
              then yyQ107(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ105 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx20
              then yyQ105(strm', lastMatch)
            else if inp < 0wx20
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ105(strm', lastMatch)
                else if inp <= 0wxD
                  then yyQ105(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx49
              then yystuck(lastMatch)
            else if inp < 0wx49
              then if inp = 0wx48
                  then yyQ106(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx68
              then yyQ106(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ104 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxC
              then yyQ105(strm', lastMatch)
            else if inp < 0wxC
              then if inp = 0wx9
                  then yyQ105(strm', lastMatch)
                else if inp < 0wx9
                  then yystuck(lastMatch)
                else if inp = 0wxB
                  then yystuck(lastMatch)
                  else yyQ105(strm', lastMatch)
            else if inp = 0wx20
              then yyQ105(strm', lastMatch)
            else if inp < 0wx20
              then if inp <= 0wxD
                  then yyQ105(strm', lastMatch)
                  else yystuck(lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ103 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx46
              then yystuck(lastMatch)
            else if inp < 0wx46
              then if inp = 0wx45
                  then yyQ104(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx65
              then yyQ104(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ102 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx51
              then yystuck(lastMatch)
            else if inp < 0wx51
              then if inp = 0wx50
                  then yyQ103(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx70
              then yyQ103(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ101 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx5A
              then yystuck(lastMatch)
            else if inp < 0wx5A
              then if inp = 0wx59
                  then yyQ102(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx79
              then yyQ102(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ100 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx55
              then yystuck(lastMatch)
            else if inp < 0wx55
              then if inp = 0wx54
                  then yyQ101(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx74
              then yyQ101(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ99 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx44
              then yystuck(lastMatch)
            else if inp < 0wx44
              then if inp = 0wx43
                  then yyQ100(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx63
              then yyQ100(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ91 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx50
              then yystuck(lastMatch)
            else if inp < 0wx50
              then if inp = 0wx4F
                  then yyQ99(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx6F
              then yyQ99(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ111 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction3(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction3(strm, yyNO_MATCH)
      (* end case *))
fun yyQ90 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx2D
              then yyQ111(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ117 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction8(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx44
              then yyQ91(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
            else if inp < 0wx44
              then if inp = 0wx2D
                  then yyQ90(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
                  else yyAction8(strm, yyNO_MATCH)
            else if inp = 0wx64
              then yyQ91(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
              else yyAction8(strm, yyNO_MATCH)
      (* end case *))
fun yyQ115 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction17(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx3D
              then yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
            else if inp < 0wx3D
              then if inp = 0wx22
                  then yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                else if inp < 0wx22
                  then if inp = 0wx1
                      then yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                    else if inp < 0wx1
                      then yyAction17(strm, yyNO_MATCH)
                    else if inp = 0wx21
                      then yyQ117(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                      else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                else if inp = 0wx30
                  then yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                else if inp < 0wx30
                  then if inp = 0wx2F
                      then yyQ83(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                      else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                else if inp = 0wx3C
                  then yyQ118(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                  else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
            else if inp = 0wx41
              then yyQ86(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
            else if inp < 0wx41
              then if inp = 0wx3F
                  then yyQ85(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                  else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
            else if inp = 0wx61
              then yyQ86(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
            else if inp < 0wx61
              then if inp <= 0wx5A
                  then yyQ86(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
                  else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
            else if inp <= 0wx7A
              then yyQ86(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
              else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
      (* end case *))
fun yyQ114 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction17(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ118(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyAction17(strm, yyNO_MATCH)
                  else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
              else yyQ116(strm', yyMATCH(strm, yyAction17, yyNO_MATCH))
      (* end case *))
fun yyQ9 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ115(strm', lastMatch)
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyQ12(strm', lastMatch)
                  else yyQ114(strm', lastMatch)
              else yyQ114(strm', lastMatch)
      (* end case *))
fun yyQ16 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction15(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction15(strm, yyNO_MATCH)
      (* end case *))
fun yyQ19 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction15(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction15(strm, yyNO_MATCH)
      (* end case *))
fun yyQ18 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction14(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wxC
              then yyQ18(strm', yyMATCH(strm, yyAction14, yyNO_MATCH))
            else if inp < 0wxC
              then if inp = 0wx9
                  then yyQ18(strm', yyMATCH(strm, yyAction14, yyNO_MATCH))
                else if inp < 0wx9
                  then yyAction14(strm, yyNO_MATCH)
                else if inp = 0wxB
                  then yyAction14(strm, yyNO_MATCH)
                  else yyQ18(strm', yyMATCH(strm, yyAction14, yyNO_MATCH))
            else if inp = 0wx20
              then yyQ18(strm', yyMATCH(strm, yyAction14, yyNO_MATCH))
            else if inp < 0wx20
              then if inp <= 0wxD
                  then yyQ18(strm', yyMATCH(strm, yyAction14, yyNO_MATCH))
                  else yyAction14(strm, yyNO_MATCH)
              else yyAction14(strm, yyNO_MATCH)
      (* end case *))
fun yyQ14 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction29(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yyAction29(strm, yyNO_MATCH)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yyAction29(strm, yyNO_MATCH)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yyAction29(strm, yyNO_MATCH)
                      else yyQ18(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                  else yyQ18(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
            else if inp = 0wx21
              then yyAction29(strm, yyNO_MATCH)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ18(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                  else yyAction29(strm, yyNO_MATCH)
            else if inp = 0wx3E
              then yyQ19(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
              else yyAction29(strm, yyNO_MATCH)
      (* end case *))
fun yyQ22 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ18(strm', lastMatch)
                  else yyQ18(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ18(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ19(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ21 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction10(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx41
              then yyQ21(strm', yyMATCH(strm, yyAction10, yyNO_MATCH))
            else if inp < 0wx41
              then if inp = 0wx2F
                  then yyAction10(strm, yyNO_MATCH)
                else if inp < 0wx2F
                  then if inp <= 0wx2C
                      then yyAction10(strm, yyNO_MATCH)
                      else yyQ21(strm', yyMATCH(strm, yyAction10, yyNO_MATCH))
                else if inp <= 0wx3A
                  then yyQ21(strm', yyMATCH(strm, yyAction10, yyNO_MATCH))
                  else yyAction10(strm, yyNO_MATCH)
            else if inp = 0wx60
              then yyAction10(strm, yyNO_MATCH)
            else if inp < 0wx60
              then if inp = 0wx5B
                  then yyAction10(strm, yyNO_MATCH)
                else if inp < 0wx5B
                  then yyQ21(strm', yyMATCH(strm, yyAction10, yyNO_MATCH))
                else if inp = 0wx5F
                  then yyQ21(strm', yyMATCH(strm, yyAction10, yyNO_MATCH))
                  else yyAction10(strm, yyNO_MATCH)
            else if inp <= 0wx7A
              then yyQ21(strm', yyMATCH(strm, yyAction10, yyNO_MATCH))
              else yyAction10(strm, yyNO_MATCH)
      (* end case *))
fun yyQ113 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx30
              then yyQ21(strm', lastMatch)
            else if inp < 0wx30
              then if inp = 0wxE
                  then yystuck(lastMatch)
                else if inp < 0wxE
                  then if inp = 0wxB
                      then yystuck(lastMatch)
                    else if inp < 0wxB
                      then if inp <= 0wx8
                          then yystuck(lastMatch)
                          else yyQ113(strm', lastMatch)
                      else yyQ113(strm', lastMatch)
                else if inp = 0wx21
                  then yystuck(lastMatch)
                else if inp < 0wx21
                  then if inp = 0wx20
                      then yyQ113(strm', lastMatch)
                      else yystuck(lastMatch)
                else if inp = 0wx2D
                  then yyQ21(strm', lastMatch)
                else if inp < 0wx2D
                  then yystuck(lastMatch)
                else if inp = 0wx2F
                  then yyQ22(strm', lastMatch)
                  else yyQ21(strm', lastMatch)
            else if inp = 0wx5B
              then yystuck(lastMatch)
            else if inp < 0wx5B
              then if inp = 0wx3E
                  then yyQ19(strm', lastMatch)
                else if inp < 0wx3E
                  then if inp <= 0wx3A
                      then yyQ21(strm', lastMatch)
                      else yystuck(lastMatch)
                else if inp <= 0wx40
                  then yystuck(lastMatch)
                  else yyQ21(strm', lastMatch)
            else if inp = 0wx60
              then yystuck(lastMatch)
            else if inp < 0wx60
              then if inp = 0wx5F
                  then yyQ21(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp <= 0wx7A
              then yyQ21(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ112 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction29(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx30
              then yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
            else if inp < 0wx30
              then if inp = 0wxE
                  then yyAction29(strm, yyNO_MATCH)
                else if inp < 0wxE
                  then if inp = 0wxB
                      then yyAction29(strm, yyNO_MATCH)
                    else if inp < 0wxB
                      then if inp <= 0wx8
                          then yyAction29(strm, yyNO_MATCH)
                          else yyQ113(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                      else yyQ113(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                else if inp = 0wx21
                  then yyAction29(strm, yyNO_MATCH)
                else if inp < 0wx21
                  then if inp = 0wx20
                      then yyQ113(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                      else yyAction29(strm, yyNO_MATCH)
                else if inp = 0wx2D
                  then yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                else if inp < 0wx2D
                  then yyAction29(strm, yyNO_MATCH)
                else if inp = 0wx2F
                  then yyQ22(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                  else yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
            else if inp = 0wx5B
              then yyAction29(strm, yyNO_MATCH)
            else if inp < 0wx5B
              then if inp = 0wx3E
                  then yyQ19(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                else if inp < 0wx3E
                  then if inp <= 0wx3A
                      then yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                      else yyAction29(strm, yyNO_MATCH)
                else if inp <= 0wx40
                  then yyAction29(strm, yyNO_MATCH)
                  else yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
            else if inp = 0wx60
              then yyAction29(strm, yyNO_MATCH)
            else if inp < 0wx60
              then if inp = 0wx5F
                  then yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                  else yyAction29(strm, yyNO_MATCH)
            else if inp <= 0wx7A
              then yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
              else yyAction29(strm, yyNO_MATCH)
      (* end case *))
fun yyQ8 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx20
              then yyQ112(strm', lastMatch)
            else if inp < 0wx20
              then if inp = 0wxB
                  then yyQ12(strm', lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yyQ12(strm', lastMatch)
                      else yyQ112(strm', lastMatch)
                else if inp <= 0wxD
                  then yyQ112(strm', lastMatch)
                  else yyQ12(strm', lastMatch)
            else if inp = 0wx30
              then yyQ12(strm', lastMatch)
            else if inp < 0wx30
              then if inp = 0wx2F
                  then yyQ14(strm', lastMatch)
                  else yyQ12(strm', lastMatch)
            else if inp = 0wx3E
              then yyQ16(strm', lastMatch)
              else yyQ12(strm', lastMatch)
      (* end case *))
fun yyQ84 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3D
              then yyQ81(strm', lastMatch)
            else if inp < 0wx3D
              then if inp = 0wx22
                  then yyQ81(strm', lastMatch)
                else if inp < 0wx22
                  then if inp = 0wx1
                      then yyQ81(strm', lastMatch)
                    else if inp < 0wx1
                      then yystuck(lastMatch)
                    else if inp = 0wx21
                      then yystuck(lastMatch)
                      else yyQ81(strm', lastMatch)
                else if inp = 0wx30
                  then yyQ81(strm', lastMatch)
                else if inp < 0wx30
                  then if inp = 0wx2F
                      then yystuck(lastMatch)
                      else yyQ81(strm', lastMatch)
                else if inp = 0wx3C
                  then yyQ84(strm', lastMatch)
                  else yyQ81(strm', lastMatch)
            else if inp = 0wx41
              then yystuck(lastMatch)
            else if inp < 0wx41
              then if inp = 0wx3F
                  then yystuck(lastMatch)
                  else yyQ81(strm', lastMatch)
            else if inp = 0wx61
              then yystuck(lastMatch)
            else if inp < 0wx61
              then if inp <= 0wx5A
                  then yystuck(lastMatch)
                  else yyQ81(strm', lastMatch)
            else if inp <= 0wx7A
              then yystuck(lastMatch)
              else yyQ81(strm', lastMatch)
      (* end case *))
and yyQ81 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction16(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ84(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyAction16(strm, yyNO_MATCH)
                  else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
              else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
      (* end case *))
fun yyQ98 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction0(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction0(strm, yyNO_MATCH)
      (* end case *))
fun yyQ97 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx5B
              then yyQ98(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ96 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx41
              then yyQ97(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ95 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx54
              then yyQ96(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ94 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx41
              then yyQ95(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ93 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx44
              then yyQ94(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ92 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx43
              then yyQ93(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ82 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction8(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx45
              then yyAction8(strm, yyNO_MATCH)
            else if inp < 0wx45
              then if inp = 0wx2E
                  then yyAction8(strm, yyNO_MATCH)
                else if inp < 0wx2E
                  then if inp = 0wx2D
                      then yyQ90(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
                      else yyAction8(strm, yyNO_MATCH)
                else if inp = 0wx44
                  then yyQ91(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
                  else yyAction8(strm, yyNO_MATCH)
            else if inp = 0wx5C
              then yyAction8(strm, yyNO_MATCH)
            else if inp < 0wx5C
              then if inp = 0wx5B
                  then yyQ92(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
                  else yyAction8(strm, yyNO_MATCH)
            else if inp = 0wx64
              then yyQ91(strm', yyMATCH(strm, yyAction8, yyNO_MATCH))
              else yyAction8(strm, yyNO_MATCH)
      (* end case *))
fun yyQ80 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction16(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx3D
              then yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
            else if inp < 0wx3D
              then if inp = 0wx22
                  then yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                else if inp < 0wx22
                  then if inp = 0wx1
                      then yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                    else if inp < 0wx1
                      then yyAction16(strm, yyNO_MATCH)
                    else if inp = 0wx21
                      then yyQ82(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                      else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                else if inp = 0wx30
                  then yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                else if inp < 0wx30
                  then if inp = 0wx2F
                      then yyQ83(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                      else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                else if inp = 0wx3C
                  then yyQ84(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                  else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
            else if inp = 0wx41
              then yyQ86(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
            else if inp < 0wx41
              then if inp = 0wx3F
                  then yyQ85(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                  else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
            else if inp = 0wx61
              then yyQ86(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
            else if inp < 0wx61
              then if inp <= 0wx5A
                  then yyQ86(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
                  else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
            else if inp <= 0wx7A
              then yyQ86(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
              else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
      (* end case *))
fun yyQ79 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction16(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ84(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyAction16(strm, yyNO_MATCH)
                  else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
              else yyQ81(strm', yyMATCH(strm, yyAction16, yyNO_MATCH))
      (* end case *))
fun yyQ7 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ80(strm', lastMatch)
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyQ12(strm', lastMatch)
                  else yyQ79(strm', lastMatch)
              else yyQ79(strm', lastMatch)
      (* end case *))
fun yyQ77 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction19(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction19(strm, yyNO_MATCH)
      (* end case *))
fun yyQ78 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ78(strm', lastMatch)
                  else yyQ78(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ78(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ77(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ76 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction24(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yyAction24(strm, yyNO_MATCH)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yyAction24(strm, yyNO_MATCH)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yyAction24(strm, yyNO_MATCH)
                      else yyQ78(strm', yyMATCH(strm, yyAction24, yyNO_MATCH))
                  else yyQ78(strm', yyMATCH(strm, yyAction24, yyNO_MATCH))
            else if inp = 0wx21
              then yyAction24(strm, yyNO_MATCH)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ78(strm', yyMATCH(strm, yyAction24, yyNO_MATCH))
                  else yyAction24(strm, yyNO_MATCH)
            else if inp = 0wx3E
              then yyQ77(strm', yyMATCH(strm, yyAction24, yyNO_MATCH))
              else yyAction24(strm, yyNO_MATCH)
      (* end case *))
fun yyQ75 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ76(strm', lastMatch)
                  else yyQ76(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ76(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ77(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ74 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx46
              then yystuck(lastMatch)
            else if inp < 0wx46
              then if inp = 0wx45
                  then yyQ75(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx65
              then yyQ75(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ73 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx4E
              then yystuck(lastMatch)
            else if inp < 0wx4E
              then if inp = 0wx4D
                  then yyQ74(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx6D
              then yyQ74(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ72 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx42
              then yystuck(lastMatch)
            else if inp < 0wx42
              then if inp = 0wx41
                  then yyQ73(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx61
              then yyQ73(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ71 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx53
              then yystuck(lastMatch)
            else if inp < 0wx53
              then if inp = 0wx52
                  then yyQ72(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx72
              then yyQ72(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ70 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx47
              then yystuck(lastMatch)
            else if inp < 0wx47
              then if inp = 0wx46
                  then yyQ71(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx66
              then yyQ71(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ69 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx4A
              then yystuck(lastMatch)
            else if inp < 0wx4A
              then if inp = 0wx49
                  then yyQ70(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx69
              then yyQ70(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ68 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction28(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx2F
              then yyQ69(strm', yyMATCH(strm, yyAction28, yyNO_MATCH))
              else yyAction28(strm, yyNO_MATCH)
      (* end case *))
fun yyQ6 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ68(strm', lastMatch)
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyQ12(strm', lastMatch)
                  else yyQ23(strm', lastMatch)
              else yyQ23(strm', lastMatch)
      (* end case *))
fun yyQ65 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction12(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction12(strm, yyNO_MATCH)
      (* end case *))
fun yyQ64 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx27
              then yyQ65(strm', lastMatch)
            else if inp < 0wx27
              then if inp = 0wx0
                  then yystuck(lastMatch)
                  else yyQ64(strm', lastMatch)
              else yyQ64(strm', lastMatch)
      (* end case *))
fun yyQ63 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction29(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx27
              then yyQ65(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
            else if inp < 0wx27
              then if inp = 0wx0
                  then yyAction29(strm, yyNO_MATCH)
                  else yyQ64(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
              else yyQ64(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
      (* end case *))
fun yyQ66 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx22
              then yyQ65(strm', lastMatch)
            else if inp < 0wx22
              then if inp = 0wx0
                  then yystuck(lastMatch)
                  else yyQ66(strm', lastMatch)
              else yyQ66(strm', lastMatch)
      (* end case *))
fun yyQ62 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction29(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx22
              then yyQ65(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
            else if inp < 0wx22
              then if inp = 0wx0
                  then yyAction29(strm, yyNO_MATCH)
                  else yyQ66(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
              else yyQ66(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
      (* end case *))
fun yyQ67 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction13(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx22
              then yyAction13(strm, yyNO_MATCH)
            else if inp < 0wx22
              then if inp = 0wxC
                  then yyAction13(strm, yyNO_MATCH)
                else if inp < 0wxC
                  then if inp = 0wx9
                      then yyAction13(strm, yyNO_MATCH)
                    else if inp < 0wx9
                      then if inp = 0wx0
                          then yyAction13(strm, yyNO_MATCH)
                          else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
                    else if inp = 0wxB
                      then yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
                      else yyAction13(strm, yyNO_MATCH)
                else if inp = 0wx20
                  then yyAction13(strm, yyNO_MATCH)
                else if inp < 0wx20
                  then if inp <= 0wxD
                      then yyAction13(strm, yyNO_MATCH)
                      else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
                  else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
            else if inp = 0wx3C
              then yyAction13(strm, yyNO_MATCH)
            else if inp < 0wx3C
              then if inp = 0wx27
                  then yyAction13(strm, yyNO_MATCH)
                  else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
            else if inp = 0wx60
              then yyAction13(strm, yyNO_MATCH)
            else if inp < 0wx60
              then if inp <= 0wx3E
                  then yyAction13(strm, yyNO_MATCH)
                  else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
              else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
      (* end case *))
fun yyQ61 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction13(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx22
              then yyAction13(strm, yyNO_MATCH)
            else if inp < 0wx22
              then if inp = 0wxC
                  then yyAction13(strm, yyNO_MATCH)
                else if inp < 0wxC
                  then if inp = 0wx9
                      then yyAction13(strm, yyNO_MATCH)
                    else if inp < 0wx9
                      then if inp = 0wx0
                          then yyAction13(strm, yyNO_MATCH)
                          else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
                    else if inp = 0wxB
                      then yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
                      else yyAction13(strm, yyNO_MATCH)
                else if inp = 0wx20
                  then yyAction13(strm, yyNO_MATCH)
                else if inp < 0wx20
                  then if inp <= 0wxD
                      then yyAction13(strm, yyNO_MATCH)
                      else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
                  else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
            else if inp = 0wx3C
              then yyAction13(strm, yyNO_MATCH)
            else if inp < 0wx3C
              then if inp = 0wx27
                  then yyAction13(strm, yyNO_MATCH)
                  else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
            else if inp = 0wx60
              then yyAction13(strm, yyNO_MATCH)
            else if inp < 0wx60
              then if inp <= 0wx3E
                  then yyAction13(strm, yyNO_MATCH)
                  else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
              else yyQ67(strm', yyMATCH(strm, yyAction13, yyNO_MATCH))
      (* end case *))
fun yyQ5 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx22
              then yyQ62(strm', lastMatch)
            else if inp < 0wx22
              then if inp = 0wxC
                  then yyQ12(strm', lastMatch)
                else if inp < 0wxC
                  then if inp = 0wx9
                      then yyQ12(strm', lastMatch)
                    else if inp < 0wx9
                      then if inp = 0wx0
                          then yyQ12(strm', lastMatch)
                          else yyQ61(strm', lastMatch)
                    else if inp = 0wxB
                      then yyQ61(strm', lastMatch)
                      else yyQ12(strm', lastMatch)
                else if inp = 0wx20
                  then yyQ12(strm', lastMatch)
                else if inp < 0wx20
                  then if inp <= 0wxD
                      then yyQ12(strm', lastMatch)
                      else yyQ61(strm', lastMatch)
                  else yyQ61(strm', lastMatch)
            else if inp = 0wx3C
              then yyQ12(strm', lastMatch)
            else if inp < 0wx3C
              then if inp = 0wx27
                  then yyQ63(strm', lastMatch)
                  else yyQ61(strm', lastMatch)
            else if inp = 0wx60
              then yyQ12(strm', lastMatch)
            else if inp < 0wx60
              then if inp <= 0wx3E
                  then yyQ12(strm', lastMatch)
                  else yyQ61(strm', lastMatch)
              else yyQ61(strm', lastMatch)
      (* end case *))
fun yyQ59 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction22(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction22(strm, yyNO_MATCH)
      (* end case *))
fun yyQ60 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ60(strm', lastMatch)
                  else yyQ60(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ60(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ59(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ58 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction27(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yyAction27(strm, yyNO_MATCH)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yyAction27(strm, yyNO_MATCH)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yyAction27(strm, yyNO_MATCH)
                      else yyQ60(strm', yyMATCH(strm, yyAction27, yyNO_MATCH))
                  else yyQ60(strm', yyMATCH(strm, yyAction27, yyNO_MATCH))
            else if inp = 0wx21
              then yyAction27(strm, yyNO_MATCH)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ60(strm', yyMATCH(strm, yyAction27, yyNO_MATCH))
                  else yyAction27(strm, yyNO_MATCH)
            else if inp = 0wx3E
              then yyQ59(strm', yyMATCH(strm, yyAction27, yyNO_MATCH))
              else yyAction27(strm, yyNO_MATCH)
      (* end case *))
fun yyQ57 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ58(strm', lastMatch)
                  else yyQ58(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ58(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ59(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ56 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx55
              then yystuck(lastMatch)
            else if inp < 0wx55
              then if inp = 0wx54
                  then yyQ57(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx74
              then yyQ57(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ55 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx51
              then yystuck(lastMatch)
            else if inp < 0wx51
              then if inp = 0wx50
                  then yyQ56(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx70
              then yyQ56(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ54 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx4A
              then yystuck(lastMatch)
            else if inp < 0wx4A
              then if inp = 0wx49
                  then yyQ55(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx69
              then yyQ55(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ53 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx53
              then yystuck(lastMatch)
            else if inp < 0wx53
              then if inp = 0wx52
                  then yyQ54(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx72
              then yyQ54(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ52 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx44
              then yystuck(lastMatch)
            else if inp < 0wx44
              then if inp = 0wx43
                  then yyQ53(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx63
              then yyQ53(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ51 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx54
              then yystuck(lastMatch)
            else if inp < 0wx54
              then if inp = 0wx53
                  then yyQ52(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx73
              then yyQ52(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ50 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction28(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx2F
              then yyQ51(strm', yyMATCH(strm, yyAction28, yyNO_MATCH))
              else yyAction28(strm, yyNO_MATCH)
      (* end case *))
fun yyQ4 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ50(strm', lastMatch)
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyQ12(strm', lastMatch)
                  else yyQ23(strm', lastMatch)
              else yyQ23(strm', lastMatch)
      (* end case *))
fun yyQ48 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction4(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction4(strm, yyNO_MATCH)
      (* end case *))
fun yyQ47 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3E
              then yyQ48(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ46 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction5(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx2D
              then yyQ47(strm', yyMATCH(strm, yyAction5, yyNO_MATCH))
              else yyAction5(strm, yyNO_MATCH)
      (* end case *))
fun yyQ49 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction5(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx2D
              then yyAction5(strm, yyNO_MATCH)
            else if inp < 0wx2D
              then if inp = 0wx0
                  then yyAction5(strm, yyNO_MATCH)
                  else yyQ49(strm', yyMATCH(strm, yyAction5, yyNO_MATCH))
              else yyQ49(strm', yyMATCH(strm, yyAction5, yyNO_MATCH))
      (* end case *))
fun yyQ45 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction5(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx2D
              then yyAction5(strm, yyNO_MATCH)
            else if inp < 0wx2D
              then if inp = 0wx0
                  then yyAction5(strm, yyNO_MATCH)
                  else yyQ49(strm', yyMATCH(strm, yyAction5, yyNO_MATCH))
              else yyQ49(strm', yyMATCH(strm, yyAction5, yyNO_MATCH))
      (* end case *))
fun yyQ3 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx2D
              then yyQ46(strm', lastMatch)
            else if inp < 0wx2D
              then if inp = 0wx0
                  then yyQ12(strm', lastMatch)
                  else yyQ45(strm', lastMatch)
              else yyQ45(strm', lastMatch)
      (* end case *))
fun yyQ43 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction18(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction18(strm, yyNO_MATCH)
      (* end case *))
fun yyQ44 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ44(strm', lastMatch)
                  else yyQ44(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ44(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ43(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ42 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction23(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yyAction23(strm, yyNO_MATCH)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yyAction23(strm, yyNO_MATCH)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yyAction23(strm, yyNO_MATCH)
                      else yyQ44(strm', yyMATCH(strm, yyAction23, yyNO_MATCH))
                  else yyQ44(strm', yyMATCH(strm, yyAction23, yyNO_MATCH))
            else if inp = 0wx21
              then yyAction23(strm, yyNO_MATCH)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ44(strm', yyMATCH(strm, yyAction23, yyNO_MATCH))
                  else yyAction23(strm, yyNO_MATCH)
            else if inp = 0wx3E
              then yyQ43(strm', yyMATCH(strm, yyAction23, yyNO_MATCH))
              else yyAction23(strm, yyNO_MATCH)
      (* end case *))
fun yyQ41 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ42(strm', lastMatch)
                  else yyQ42(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ42(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ43(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ40 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx46
              then yystuck(lastMatch)
            else if inp < 0wx46
              then if inp = 0wx45
                  then yyQ41(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx65
              then yyQ41(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ39 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx4D
              then yystuck(lastMatch)
            else if inp < 0wx4D
              then if inp = 0wx4C
                  then yyQ40(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx6C
              then yyQ40(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ38 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx55
              then yystuck(lastMatch)
            else if inp < 0wx55
              then if inp = 0wx54
                  then yyQ39(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx74
              then yyQ39(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ37 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx4A
              then yystuck(lastMatch)
            else if inp < 0wx4A
              then if inp = 0wx49
                  then yyQ38(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx69
              then yyQ38(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ36 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx55
              then yystuck(lastMatch)
            else if inp < 0wx55
              then if inp = 0wx54
                  then yyQ37(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx74
              then yyQ37(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ35 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction28(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx2F
              then yyQ36(strm', yyMATCH(strm, yyAction28, yyNO_MATCH))
              else yyAction28(strm, yyNO_MATCH)
      (* end case *))
fun yyQ2 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ35(strm', lastMatch)
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyQ12(strm', lastMatch)
                  else yyQ23(strm', lastMatch)
              else yyQ23(strm', lastMatch)
      (* end case *))
fun yyQ32 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction21(strm, yyNO_MATCH)
        | SOME(inp, strm') => yyAction21(strm, yyNO_MATCH)
      (* end case *))
fun yyQ33 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ33(strm', lastMatch)
                  else yyQ33(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ33(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ32(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ31 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction26(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yyAction26(strm, yyNO_MATCH)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yyAction26(strm, yyNO_MATCH)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yyAction26(strm, yyNO_MATCH)
                      else yyQ33(strm', yyMATCH(strm, yyAction26, yyNO_MATCH))
                  else yyQ33(strm', yyMATCH(strm, yyAction26, yyNO_MATCH))
            else if inp = 0wx21
              then yyAction26(strm, yyNO_MATCH)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ33(strm', yyMATCH(strm, yyAction26, yyNO_MATCH))
                  else yyAction26(strm, yyNO_MATCH)
            else if inp = 0wx3E
              then yyQ32(strm', yyMATCH(strm, yyAction26, yyNO_MATCH))
              else yyAction26(strm, yyNO_MATCH)
      (* end case *))
fun yyQ30 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wxE
              then yystuck(lastMatch)
            else if inp < 0wxE
              then if inp = 0wxB
                  then yystuck(lastMatch)
                else if inp < 0wxB
                  then if inp <= 0wx8
                      then yystuck(lastMatch)
                      else yyQ31(strm', lastMatch)
                  else yyQ31(strm', lastMatch)
            else if inp = 0wx21
              then yystuck(lastMatch)
            else if inp < 0wx21
              then if inp = 0wx20
                  then yyQ31(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx3E
              then yyQ32(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ29 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx46
              then yystuck(lastMatch)
            else if inp < 0wx46
              then if inp = 0wx45
                  then yyQ30(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx65
              then yyQ30(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ28 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx4D
              then yystuck(lastMatch)
            else if inp < 0wx4D
              then if inp = 0wx4C
                  then yyQ29(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx6C
              then yyQ29(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ27 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx5A
              then yystuck(lastMatch)
            else if inp < 0wx5A
              then if inp = 0wx59
                  then yyQ28(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx79
              then yyQ28(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ26 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx55
              then yystuck(lastMatch)
            else if inp < 0wx55
              then if inp = 0wx54
                  then yyQ27(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx74
              then yyQ27(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ25 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx54
              then yystuck(lastMatch)
            else if inp < 0wx54
              then if inp = 0wx53
                  then yyQ26(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp = 0wx73
              then yyQ26(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ24 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction28(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx2F
              then yyQ25(strm', yyMATCH(strm, yyAction28, yyNO_MATCH))
              else yyAction28(strm, yyNO_MATCH)
      (* end case *))
fun yyQ1 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3C
              then yyQ24(strm', lastMatch)
            else if inp < 0wx3C
              then if inp = 0wx0
                  then yyQ12(strm', lastMatch)
                  else yyQ23(strm', lastMatch)
              else yyQ23(strm', lastMatch)
      (* end case *))
fun yyQ17 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction11(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wxC
              then yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
            else if inp < 0wxC
              then if inp = 0wx9
                  then yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
                else if inp < 0wx9
                  then yyAction11(strm, yyNO_MATCH)
                else if inp = 0wxB
                  then yyAction11(strm, yyNO_MATCH)
                  else yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
            else if inp = 0wx20
              then yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
            else if inp < 0wx20
              then if inp <= 0wxD
                  then yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
                  else yyAction11(strm, yyNO_MATCH)
              else yyAction11(strm, yyNO_MATCH)
      (* end case *))
fun yyQ15 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction11(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wxC
              then yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
            else if inp < 0wxC
              then if inp = 0wx9
                  then yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
                else if inp < 0wx9
                  then yyAction11(strm, yyNO_MATCH)
                else if inp = 0wxB
                  then yyAction11(strm, yyNO_MATCH)
                  else yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
            else if inp = 0wx20
              then yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
            else if inp < 0wx20
              then if inp <= 0wxD
                  then yyQ17(strm', yyMATCH(strm, yyAction11, yyNO_MATCH))
                  else yyAction11(strm, yyNO_MATCH)
              else yyAction11(strm, yyNO_MATCH)
      (* end case *))
fun yyQ20 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx3B
              then yystuck(lastMatch)
            else if inp < 0wx3B
              then if inp = 0wx20
                  then yyQ20(strm', lastMatch)
                else if inp < 0wx20
                  then if inp = 0wxB
                      then yystuck(lastMatch)
                    else if inp < 0wxB
                      then if inp <= 0wx8
                          then yystuck(lastMatch)
                          else yyQ20(strm', lastMatch)
                    else if inp <= 0wxD
                      then yyQ20(strm', lastMatch)
                      else yystuck(lastMatch)
                else if inp = 0wx2F
                  then yyQ22(strm', lastMatch)
                else if inp < 0wx2F
                  then if inp <= 0wx2C
                      then yystuck(lastMatch)
                      else yyQ21(strm', lastMatch)
                  else yyQ21(strm', lastMatch)
            else if inp = 0wx5B
              then yystuck(lastMatch)
            else if inp < 0wx5B
              then if inp = 0wx3E
                  then yyQ19(strm', lastMatch)
                else if inp < 0wx3E
                  then if inp = 0wx3D
                      then yyQ17(strm', lastMatch)
                      else yystuck(lastMatch)
                else if inp <= 0wx40
                  then yystuck(lastMatch)
                  else yyQ21(strm', lastMatch)
            else if inp = 0wx60
              then yystuck(lastMatch)
            else if inp < 0wx60
              then if inp = 0wx5F
                  then yyQ21(strm', lastMatch)
                  else yystuck(lastMatch)
            else if inp <= 0wx7A
              then yyQ21(strm', lastMatch)
              else yystuck(lastMatch)
      (* end case *))
fun yyQ13 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE => yyAction29(strm, yyNO_MATCH)
        | SOME(inp, strm') =>
            if inp = 0wx3B
              then yyAction29(strm, yyNO_MATCH)
            else if inp < 0wx3B
              then if inp = 0wx20
                  then yyQ20(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                else if inp < 0wx20
                  then if inp = 0wxB
                      then yyAction29(strm, yyNO_MATCH)
                    else if inp < 0wxB
                      then if inp <= 0wx8
                          then yyAction29(strm, yyNO_MATCH)
                          else yyQ20(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                    else if inp <= 0wxD
                      then yyQ20(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                      else yyAction29(strm, yyNO_MATCH)
                else if inp = 0wx2F
                  then yyQ22(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                else if inp < 0wx2F
                  then if inp <= 0wx2C
                      then yyAction29(strm, yyNO_MATCH)
                      else yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                  else yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
            else if inp = 0wx5B
              then yyAction29(strm, yyNO_MATCH)
            else if inp < 0wx5B
              then if inp = 0wx3E
                  then yyQ19(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                else if inp < 0wx3E
                  then if inp = 0wx3D
                      then yyQ17(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                      else yyAction29(strm, yyNO_MATCH)
                else if inp <= 0wx40
                  then yyAction29(strm, yyNO_MATCH)
                  else yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
            else if inp = 0wx60
              then yyAction29(strm, yyNO_MATCH)
            else if inp < 0wx60
              then if inp = 0wx5F
                  then yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
                  else yyAction29(strm, yyNO_MATCH)
            else if inp <= 0wx7A
              then yyQ21(strm', yyMATCH(strm, yyAction29, yyNO_MATCH))
              else yyAction29(strm, yyNO_MATCH)
      (* end case *))
fun yyQ0 (strm, lastMatch : yymatch) = (case (yygetc(strm))
       of NONE =>
            if ULexBuffer.eof(!(yystrm))
              then let
                val yycolno = ref(yygetcolNo(!(yystrm)))
                val yylineno = ref(yygetlineNo(!(yystrm)))
                in
                  (case (!(yyss))
                   of SCRIPT_TEXT => ( invalid "Missing end tag")
                    | STYLE_TEXT => ( invalid "Missing end tag")
                    | IFRAME_TEXT => ( invalid "Missing end tag")
                    | TEXTAREA_TEXT => ( invalid "Missing end tag")
                    | TITLE_TEXT => ( invalid "Missing end tag")
                    | VALUE => ( invalid "Unclosed tag")
                    | ATTRIBUTE => ( invalid "Unclosed tag")
                    | TAG => ( invalid "Unclosed tag")
                    | COMMENT => ( invalid "Unclosed comment")
                    | AFTER_PRE => ( EOF)
                    | INITIAL => ( EOF)
                    | CDATA => ( invalid "Unclosed foreign CDATA")
                  (* end case *))
                end
              else yystuck(lastMatch)
        | SOME(inp, strm') =>
            if inp = 0wx21
              then yyQ12(strm', lastMatch)
            else if inp < 0wx21
              then if inp = 0wxC
                  then yyQ13(strm', lastMatch)
                else if inp < 0wxC
                  then if inp = 0wx9
                      then yyQ13(strm', lastMatch)
                    else if inp < 0wx9
                      then yyQ12(strm', lastMatch)
                    else if inp = 0wxB
                      then yyQ12(strm', lastMatch)
                      else yyQ13(strm', lastMatch)
                else if inp = 0wxE
                  then yyQ12(strm', lastMatch)
                else if inp < 0wxE
                  then yyQ13(strm', lastMatch)
                else if inp = 0wx20
                  then yyQ13(strm', lastMatch)
                  else yyQ12(strm', lastMatch)
            else if inp = 0wx3D
              then yyQ15(strm', lastMatch)
            else if inp < 0wx3D
              then if inp = 0wx2F
                  then yyQ14(strm', lastMatch)
                  else yyQ12(strm', lastMatch)
            else if inp = 0wx3E
              then yyQ16(strm', lastMatch)
              else yyQ12(strm', lastMatch)
      (* end case *))
in
  (case (!(yyss))
   of ATTRIBUTE => yyQ0(!(yystrm), yyNO_MATCH)
    | STYLE_TEXT => yyQ1(!(yystrm), yyNO_MATCH)
    | TITLE_TEXT => yyQ2(!(yystrm), yyNO_MATCH)
    | COMMENT => yyQ3(!(yystrm), yyNO_MATCH)
    | SCRIPT_TEXT => yyQ4(!(yystrm), yyNO_MATCH)
    | VALUE => yyQ5(!(yystrm), yyNO_MATCH)
    | IFRAME_TEXT => yyQ6(!(yystrm), yyNO_MATCH)
    | INITIAL => yyQ7(!(yystrm), yyNO_MATCH)
    | TAG => yyQ8(!(yystrm), yyNO_MATCH)
    | AFTER_PRE => yyQ9(!(yystrm), yyNO_MATCH)
    | CDATA => yyQ10(!(yystrm), yyNO_MATCH)
    | TEXTAREA_TEXT => yyQ11(!(yystrm), yyNO_MATCH)
  (* end case *))
end
                            end (* continue *)
                      in
                        yystartPos := yypos;
                        yylastwasnref := ULexBuffer.lastWasNL (!yystrm);
                        continue()
                      end
	        in
                  (skip(), (!yystartPos, yygetPos()-1), !yystrm, !yyss)
                end (* lex *)
          in
            lex()
          end (* innerLex *)
    in
    type pos = AntlrStreamPos.pos
    type span = AntlrStreamPos.span
    type tok = UserDeclarations.lex_result

    datatype prestrm = STRM of ULexBuffer.stream *
		(yystart_state * tok * span * prestrm * yystart_state) option ref
    type strm = (prestrm * yystart_state)

    fun lex sm (yyarg as  {tag, attrs, inForeign, inIntegration}) (STRM (yystrm, memo), ss) = (
          case !memo
           of NONE => let
                val (tok, span, yystrm', ss') = innerLex yyarg (yystrm, ss, sm)
                val strm' = STRM (yystrm', ref NONE);
                in
                  memo := SOME (ss, tok, span, strm', ss');
                  (tok, span, (strm', ss'))
                end
	    | SOME (ss', tok, span, strm', ss'') => if ss = ss'
                then (tok, span, (strm', ss''))
	        else (
		 memo := NONE;
		 lex sm yyarg (STRM (yystrm, memo), ss))
          (* end case *))

    fun streamify input = (STRM (yystreamify' 0 input, ref NONE), INITIAL)
    fun streamifyReader readFn strm =
          (STRM (yystreamifyReader' 0 readFn strm, ref NONE), INITIAL)
    fun streamifyInstream strm =
          (STRM (yystreamifyInstream' 0 strm, ref NONE), INITIAL)

    fun getPos (STRM(strm, _), _) = ULexBuffer.getpos strm

    end (* local *)

  end
