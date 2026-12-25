(* Generate html.l.sml with ml-ulex html.l. *)
%name HTMLLexer;
%arg ({tag, attrs, inForeign, inIntegration});
%defs (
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
);

%states INITIAL, AFTER_PRE, TAG, ATTRIBUTE, VALUE, COMMENT, CDATA, TITLE_TEXT, TEXTAREA_TEXT, IFRAME_TEXT, STYLE_TEXT, SCRIPT_TEXT;
%let ws=[\ \t\r\n\f];
%let namechar=[-A-Za-z0-9_.:];
%let name=[A-Za-z]{namechar}*;
%let doctype=[dD][oO][cC][tT][yY][pP][eE];
%let html=[hH][tT][mM][lL];
%let title=[tT][iI][tT][lL][eE];
%let textarea=[tT][eE][xX][tT][aA][rR][eE][aA];
%let iframe=[iI][fF][rR][aA][mM][eE];
%let style=[sS][tT][yY][lL][eE];
%let script=[sS][cC][rR][iI][pP][tT];
%let data=([^<\u0000]|"<"+[^<A-Za-z/!?\u0000])+;

(* In SVG and MathML, CDATA contains literal text, including less-than signs and
   ampersands. Treat a bracket as text unless it starts the terminator. *)
<INITIAL>"<![CDATA[" =>
  (if inForeign orelse inIntegration then (YYBEGIN CDATA; skip()) else invalid "CDATA outside foreign content");
<CDATA>"]]>" => (YYBEGIN INITIAL; skip());
<CDATA>[^\]\u0000]+|"]" =>
  (if inForeign then data (normalizeNewlines yytext) else FOREIGN_DATA (normalizeNewlines yytext));
<CDATA><<EOF>> => (invalid "Unclosed foreign CDATA");

<INITIAL,AFTER_PRE>"<!--" => (YYBEGIN COMMENT; continue());
<COMMENT>"-->" => (YYBEGIN INITIAL; skip());
<COMMENT>[^\-\u0000]+|"-" => (continue());
<INITIAL,AFTER_PRE>"<!"{doctype}{ws}+{html}{ws}*">" => (YYBEGIN INITIAL; DOCTYPE);
<INITIAL,AFTER_PRE>"</"{name}{ws}*">" => (YYBEGIN INITIAL; finish inForeign yysubstr);
<INITIAL,AFTER_PRE>"<"[/!?] => (invalid "Malformed markup");

<INITIAL,AFTER_PRE>"<"{name} =>
  (tag := lower (String.extract (yytext, 1, NONE)); YYBEGIN TAG; continue());
<TAG,ATTRIBUTE>{ws}+{namechar}+ =>
  (attribute attrs yysubstr; YYBEGIN ATTRIBUTE; continue());
<ATTRIBUTE>{ws}*"="{ws}* => (YYBEGIN VALUE; continue());
<VALUE>\"[^\"\u0000]*\"|"'"[^'\u0000]*"'" =>
  (value attrs (unquote yytext); YYBEGIN TAG; continue());
<VALUE>[^\ \t\r\n\f\"'=<>\u0060\u0000]+ =>
  (value attrs yytext; YYBEGIN TAG; continue());
<TAG,ATTRIBUTE>{ws}*"/"{ws}+ => (invalid "Whitespace after self-closing slash");
<TAG,ATTRIBUTE>{ws}*"/"?">" =>
  (YYBEGIN (if inForeign then INITIAL else case !tag of
       "title" => TITLE_TEXT | "style" => STYLE_TEXT | "script" => SCRIPT_TEXT
     | "textarea" => TEXTAREA_TEXT
     | "iframe" => IFRAME_TEXT
     | "pre" => AFTER_PRE | _ => INITIAL);
   start inForeign (!tag, rev (!attrs), String.isSuffix "/>" yytext));

<INITIAL>{data}|"<" =>
  (case stripBOM (yypos, yytext) of "" => skip() | s => data (decode s));
<AFTER_PRE>{data}|"<" =>
  (YYBEGIN INITIAL; case dropLF (decode yytext) of "" => skip() | s => data s);

(* A less-than sign is literal unless it starts the matching end tag. *)
<TITLE_TEXT>"</"{title}{ws}*">" => (YYBEGIN INITIAL; ENDTITLE);
<IFRAME_TEXT>"</"{iframe}{ws}*">" => (YYBEGIN INITIAL; ENDIFRAME);
<TEXTAREA_TEXT>"</"{textarea}{ws}*">" => (YYBEGIN INITIAL; ENDTEXTAREA);
<STYLE_TEXT>"</"{style}{ws}*">" => (YYBEGIN INITIAL; ENDSTYLE);
<SCRIPT_TEXT>"</"{script}{ws}*">" => (YYBEGIN INITIAL; ENDSCRIPT);
<TITLE_TEXT>"</"{title}{ws} => (invalid "Malformed title end tag");
<IFRAME_TEXT>"</"{iframe}{ws} => (invalid "Malformed iframe end tag");
<TEXTAREA_TEXT>"</"{textarea}{ws} => (invalid "Malformed textarea end tag");
<STYLE_TEXT>"</"{style}{ws} => (invalid "Malformed style end tag");
<SCRIPT_TEXT>"</"{script}{ws} => (invalid "Malformed script end tag");
<TITLE_TEXT,TEXTAREA_TEXT,IFRAME_TEXT,STYLE_TEXT,SCRIPT_TEXT>[^<\u0000]+|"<" => (RAW yytext);

<INITIAL,AFTER_PRE><<EOF>> => (EOF);
<COMMENT><<EOF>> => (invalid "Unclosed comment");
<TAG,ATTRIBUTE,VALUE><<EOF>> => (invalid "Unclosed tag");
<TITLE_TEXT,TEXTAREA_TEXT,IFRAME_TEXT,STYLE_TEXT,SCRIPT_TEXT><<EOF>> => (invalid "Missing end tag");
.|\n => (invalid "Invalid HTML input");
