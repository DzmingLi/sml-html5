#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")/.."
if ! command -v mlton >/dev/null; then
  exec nix shell --offline nixpkgs#mlton -c sh tests/html.sh
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
# Keep the sibling dependency layout and build both CM caches in the sandbox.
mkdir -p "$tmp/sml-html/cm" "$tmp/Calendar/date" "$tmp/Calendar/time"
cp ../Calendar/calendar.mlb ../Calendar/calendar.sml "$tmp/Calendar/"
for dir in date time; do
  cp ../Calendar/"$dir"/*.mlb ../Calendar/"$dir"/*.sig ../Calendar/"$dir"/*.sml "$tmp/Calendar/$dir/"
done
cp cm/*.cm cm/*.sml "$tmp/sml-html/cm/"
cp html-lib.cm html-lib.mlb html.g html.l html*.sml mathml.sml svg.sml "$tmp/sml-html/"
cat tests/html-test.sml tests/html-parser-test.sml tests/mathml-test.sml tests/svg-test.sml > "$tmp/sml-html/example.sml"
cd "$tmp/sml-html"
# Regenerate when possible. MLton can also use the distributed SML files.
if command -v ml-ulex >/dev/null; then
  ml-ulex html.l
fi
if command -v ml-antlr >/dev/null; then
  ml-antlr html.g
fi
cat > check.mlb <<'MLB'
$(SML_LIB)/basis/basis.mlb
html-lib.mlb
example.sml
MLB

mlton -output check check.mlb
./check

# Use the public CM interface as well when SML/NJ is installed.
if command -v sml >/dev/null; then
  cat > check.sml <<'SML'
val () = if CM.make "html-lib.cm" then () else raise Fail "CM.make";
use "example.sml";
val () = print "Tests passed\n";
val () = OS.Process.exit OS.Process.success;
SML
  sml < check.sml >sml.log 2>&1
  if grep -Eq 'Error:|uncaught exception' sml.log || ! grep -q 'Tests passed' sml.log; then
    cat sml.log >&2
    exit 1
  fi
fi

# Compile each case separately and check that it fails on an argument type mismatch.
reject() {
  cat > example.sml <<SML
open HTML HTMLAttrs HTMLPrint
infix 6 %
val leapDay = Calendar.Date.date {year=2024, month=Calendar.Month.Feb, day=29}
val february = Calendar.Date.fromYearMonth {year=2024, month=Calendar.Month.Feb}
val noon = Calendar.TimeOfDay.time {hour=12, minute=0, second=0}
val _ = $1
SML
  if mlton -stop tc check.mlb >log 2>&1; then
    echo "The compiler unexpectedly accepted $1" >&2
    exit 1
  fi
  grep -Eq 'expects:|Case object and match argument disagree' log ||
    { cat log >&2; exit 1; }
  if [ -f check.sml ]; then
    sml < check.sml >sml.log 2>&1 || :
    grep -Eq 'example.sml:.*Error: .*(do not agree|don.t agree|tycon mismatch)' sml.log ||
      { echo "SML/NJ: $1" >&2; tail -25 sml.log >&2; exit 1; }
  fi
}

reject 'document "en" [P (noAttrs, [TEXT "text"])] []'
reject 'document "en" [] [META utf8]'
reject 'A (noAttrs, [fragment [BUTTON (noAttrs, [TEXT "click"])]])'
# Attribute names, value types, and permitted elements
reject 'A ([("href","/")], [])'
reject 'P (href "/", [])'
reject 'A (mimeType "text/plain" % width 1, [TEXT "text"])'
# Duplicate attributes, including those separated by other attributes
reject 'A (href "/" % class "nav" % href "/posts/", [])'
reject 'P (class "a" % id "b" % class "c", [])'
reject 'P ((class "x" % noAttrs) % (noAttrs % class "y"), [])'
# Required and mutually exclusive attributes
reject 'IMG noAttrs'
reject 'IMG (src "avatar.jpg")'
reject 'META (content "text" % utf8)'
# Public attributes stay opaque across the module boundary.
reject 'HTML.IMG (HTMLAttrs.toList (src "photo.jpg" % alt ""))'
reject 'HTML.P (HTMLAttrs.href "/", [])'
reject 'HTMLPrint.render (HTML.P (HTMLAttrs.noAttrs, [P (noAttrs, [TEXT "nested"])]))'
# Check exposed constructors and reuse of attributes after pattern matching.
reject 'P ([("href", "/")], [])'
reject 'P (noAttrs, [P (noAttrs, [])])'
reject 'case DD (noAttrs, [A (noAttrs, [TEXT "x"])]) of DD args => A (noAttrs, [DL (noAttrs, [descriptionPair (DT (noAttrs, [TEXT "x"]), DD args)])])'
# Image source alternatives, element-specific attributes and interactive images.
reject 'IMG (alt "")'
reject 'IMG (srcset "x 1x")'
reject 'P (noAttrs, [FIGCAPTION (First, noAttrs, [])])'
# The type of script determines its source, attributes and permitted locations.
reject 'SCRIPT noAttrs'
reject 'SCRIPT (srcset "main.js")'
reject 'A (noAttrs, [NOSCRIPT (noAttrs, [A (noAttrs, [TEXT "x"])])])'
# Extracting attributes from a parsed document does not bypass the type checks.
reject 'case HTMLParser.fromString "<p>ok</p>" of SOME (HTML (_, _, BODY (_, [P (attrs, _)]))) => IMG attrs | _ => TEXT ""'
# Text-level elements keep the content and interaction rules of their parents.
reject 'EM (noAttrs, [P (noAttrs, [TEXT "block"])])'
reject 'STRONG (noAttrs, [DIV (noAttrs, [])])'
reject 'TIME_WITH_CONTENT (datetime "2026", [DIV (noAttrs, [])])'
# Element placement, typed child lists and required attributes.
reject 'document "en" [] [Head_BASE (href "/")]'
reject 'document "en" [Head_BASE (src "/")] []'
reject 'FORM (src "/submit", [])'
# Forms inherit the interaction policy and require a fresh form context.
reject 'FORM (noAttrs, [FORM (noAttrs, [])])'
reject 'FORM (id "outer", [DIV (noAttrs, [FORM (id "inner", [])])])'
reject 'BUTTON (noAttrs, [LABEL (noAttrs, [TEXT "nested"])])'
# Calendar's date precision and clock types are part of the public interface.
reject 'INPUT (inputType Date % inputValue (Input.date "2024-02-29"))'
reject 'INPUT (inputType Month % min (Input.month "2024-02"))'
reject 'INPUT (inputType DateTimeLocal % min (Input.dateTimeLocal {date=february, time=noon}))'
# The input format applies in either order and through unrelated attributes.
reject 'INPUT (inputType Date % inputValue "#FF8000")'
reject 'INPUT (inputType Color % inputValue (Input.date leapDay))'
reject 'IMG (src "x" % alt "X" % colorSpace DisplayP3)'
# Table section types prevent duplicate or out-of-order sections.
reject 'TABLE (noAttrs, [TFOOT (noAttrs, []), TBODY (noAttrs, [])])'
reject 'TABLE (noAttrs, {caption=NONE, columns=[], head=NONE, bodies=[TFOOT (noAttrs, [])], foot=NONE})'
reject 'COLGROUP_SPAN (id "x" % span 2 % span 3)'
# A figure has one caption slot. A heading group has one required heading.
reject 'render (FIGCAPTION (First, noAttrs, []))'
reject 'FIGURE (noAttrs, NoCaption, [FIGCAPTION (Last, noAttrs, [])])'
reject 'A (noAttrs, [HGROUP (noAttrs, [], HEADING (Level1, noAttrs, [A (noAttrs, [])]), [])])'
# The label context survives phrasing nodes, fragments and pattern matching.
reject 'LABEL (noAttrs, [LABEL (noAttrs, [])])'
reject 'LABEL (noAttrs, [SPAN (noAttrs, [LABEL (noAttrs, [])])])'
reject 'case LABEL (noAttrs, []) of LABEL args => LABEL (noAttrs, [LABEL args]) | _ => LABEL (noAttrs, [])'
# Input applicability is independent of setter order, grouping and other attributes.
reject 'INPUT checked'
reject 'INPUT (inputType Date % (name "x" % checked))'
reject 'INPUT (inputType Range % colorSpace DisplayP3)'
# Template fragments keep their own content model.
reject 'TEMPLATE (noAttrs, ROWS [TD (noAttrs, [])])'
reject 'TEMPLATE (noAttrs, CELLS [TR (noAttrs, [])])'
reject 'TR (noAttrs, [ROW_TEMPLATE (noAttrs, ROWS [])])'
# Only scripts and templates may follow the image in a picture.
reject 'PICTURE_WITH_SCRIPTS (noAttrs, [], src "x" % alt "", [SOURCE (srcset "y")])'
reject 'PICTURE_WITH_SCRIPTS (noAttrs, [], src "x" % alt "", [IMG (src "y" % alt "")])'
reject 'case SOURCE (srcset "x") of SOURCE attrs => PICTURE_WITH_SCRIPTS (noAttrs, [], src "x" % alt "", [SOURCE attrs]) | _ => TEXT ""'
# An exclusion must survive all intervening elements and fragments.
reject 'HEADER (noAttrs, [HEADER (noAttrs, [])])'
reject 'HEADER (noAttrs, [FOOTER (noAttrs, [])])'
reject 'TEMPLATE (noAttrs, FLOW [PROGRESS (noAttrs, [PROGRESS (noAttrs, [])])])'
# Reusing a matched attribute set must not erase an exclusion.
reject 'case HEADER (noAttrs, []) of HEADER args => FOOTER (noAttrs, [HEADER args]) | _ => TEXT ""'
reject 'case DFN (noAttrs, []) of DFN args => DFN (noAttrs, [DFN args]) | _ => TEXT ""'
reject 'case VIDEO (noAttrs, [], []) of VIDEO args => AUDIO (noAttrs, [], [VIDEO args]) | _ => TEXT ""'
# Every input requires an interactive context, including type=hidden.
reject 'BUTTON (noAttrs, [INPUT (inputType Text)])'
reject 'BUTTON (noAttrs, [INPUT (name "x" % inputType Checkbox)])'
reject 'case toHtmlNode "<video></video>" of RAW html => AUDIO (noAttrs, [], [RAW html]) | _ => TEXT ""'
# Scripts cannot replace a required group member or a table section.
reject 'DL_WITH_SCRIPTS (noAttrs, [], BARE_GROUPS [{terms=((SUPPORT_SCRIPT (INLINE_SCRIPT (noAttrs, "")), []), []), descriptions=((DD (noAttrs, []), []), [])}])'
reject 'TABLE_WITH_SCRIPTS (noAttrs, [], {caption=NONE, columns=[], head=NONE, bodies=[(TFOOT (noAttrs, []), [])], foot=NONE})'
reject 'case INPUT (inputType Hidden) of INPUT attrs => A (noAttrs, [INPUT attrs]) | _ => TEXT ""'
# The button occupies its own leading position, outside the option list.
reject 'SELECT (noAttrs, [OPTION (noAttrs, [])] @ [SELECT_BUTTON (noAttrs, [])])'
reject 'SELECT (noAttrs, [SELECT_BUTTON (noAttrs, []), SELECT_BUTTON (noAttrs, [])])'
reject 'DFN (noAttrs, [SELECT_WITH_BUTTON (noAttrs, SELECT_BUTTON (noAttrs, [DFN (noAttrs, [])]), [])])'
# Summaries admit headings but do not open an ordinary flow context.
reject 'SUMMARY (noAttrs, [P (noAttrs, [TEXT "A"])])'
reject 'DETAILS (noAttrs, SUMMARY (noAttrs, [DIV (noAttrs, [])]), [])'
reject 'SUMMARY (noAttrs, [H1 (noAttrs, [P (noAttrs, [])])])'
# Source elements precede tracks and exclude the parent src attribute.
reject 'VIDEO (src "a", [MEDIA_SOURCE (src "b")], [])'
reject 'AUDIO (src "a", [MEDIA_SOURCE (src "b")], [])'
reject 'case VIDEO (src "v", [], []) of VIDEO (a, _, _) => VIDEO_WITH_SOURCES (a, [], [], []) | _ => TEXT ""'
# Only MATH embeds MathML. Its operands, rows and annotations have distinct types.
reject 'P (noAttrs, [MathML.MI "x"])'
reject 'MATH (noAttrs, [TEXT "x"])'
reject 'document "en" [MATH (noAttrs, [])] []'
# SVG attributes and content stay separate from HTML, MathML and raw icons.
reject 'SVG "<svg/>"'
reject 'SVG ([("onload","handler")], [])'
reject 'document "en" [SVG ([], [])] []'
# Links carry the same placement rule through both namespaces.
reject 'SVG.A ([SVG.Attr.href "/"], [])'
reject 'A (href "/", [SVG ([], [SVG.A (SVG.link [], [])])])'
reject 'SVG.WITH_CHILDREN (SVG.CIRCLE [], [P (noAttrs, [])])'
# SVG gradient, text and animation child types.
reject 'SVG ([], [SVG.STOP_WITH_CHILDREN ([], [])])'
reject 'SVG.RADIAL_GRADIENT ([], [SVG.ANIMATE []])'
reject 'SVG.FE_MERGE ([], [SVG.TRANSFER_CHILD (SVG.DESC ([], "Wrong"))])'
# SVG container child models and HTML integration points.
reject 'SVG ([], [SVG.TITLE_WITH_CONTENT ([], [P (noAttrs, [])])])'
reject 'SVG ([], [SVG.DESC_WITH_CONTENT ([], [SVG.RECT []])])'
reject 'SVG.METADATA_WITH_CONTENT ([], [HTML.TEXT "x"])'
# Mixed MathML tokens inherit the HTML content category and exclusions.
reject 'MATH (noAttrs, [MathML.MI_WITH_CONTENT [P (noAttrs, [])]])'
reject 'MATH (noAttrs, [MathML.MO_WITH_CONTENT [MathML.MI "x"]])'
reject 'MathML.Attr.tabIndex "0"'
# Metadata, global attributes and placement of element-specific setters.
reject 'P (tabIndex 0 % id "x" % tabIndex 1, [])'
reject 'P (tabIndex "1", [])'
reject 'INPUT (inputType Number % name "x" % switch)'
