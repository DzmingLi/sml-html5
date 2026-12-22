#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")/.."
if ! command -v mlton >/dev/null; then
  exec nix shell --offline nixpkgs#mlton -c sh tests/html.sh
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp html5-lib.mlb html5.sml "$tmp"
cd "$tmp"
cat > check.mlb <<'MLB'
$(SML_LIB)/basis/basis.mlb
html5-lib.mlb
example.sml
MLB

# 同一个日期函数可以用在正文、段落和链接里。
cat > example.sml <<'SML'
open HTML5
fun date () = TIME [] "2025-03-24"
val line = P [] [date (), PCDATA " & ", mkA [("href","/")] "ML"]
val box = DIV [] [date (), line, UL [] [mkLI [] "A", LI [] [line]]]
val review : flow = A [] [SPAN [] [date (), IMG [("src","photo.jpg")]]]
val contact = DL [] [(DT [] "Email", DD [] [review])]
val quote : flow = BLOCKQUOTE [] [P [] [I [] [PCDATA "A"], B [] [PCDATA "B"]]]
val page = document "en" [TITLE [] "Test"] [MAIN [] [box, contact, FIGURE [] [quote]]]

(* A 在正文中可以容纳标题和段落，在段落中仍可容纳日期。 *)
val story : flow = A [("href","/post/")]
  [H2 [] [PCDATA "Notes"], P [] [PCDATA "A & B"]]
val expected = "<a href=\"/post/\"><h2>Notes</h2><p>A &amp; B</p></a>"
val () = if String.isSubstring expected (document "en" [] [DIV [] [story]]) then ()
         else raise Fail "The link must contain both the heading and the paragraph"
val detail : flow = A []
  [DIV [] [mkH2 [] "More", mkP [] "Text"],
   UL [] [LI [] [date ()]], DL [] [(DT [] "When", DD [] [date ()])]]
val byline : flow = P [] [A [] [SPAN [] [date ()]]]
SML
mlton -output check check.mlb
./check

# 逐条编译，保证每一例都因参数类型不匹配而失败。
reject() {
  printf 'open HTML5\nval _ = %s\n' "$1" > example.sml
  if mlton -stop tc check.mlb >log 2>&1; then
    echo "应当被拒绝的写法通过了编译  $1" >&2
    exit 1
  fi
  grep -q 'expects:' log || { cat log >&2; exit 1; }
}

reject 'document "en" [mkP [] "text"] []'
reject 'document "en" [] [META []]'
reject 'UL [] [mkH1 [] "title"]'
reject 'UL [] [PCDATA "text"]'
reject 'SECTION [] [mkLI [] "item"]'
reject 'DL [] [(DD [] [], DT [] "name")]'
reject 'P [] [mkP [] "nested"]'
reject 'H2 [] [UL [] []]'
reject 'P [] [toHtmlNode "<div></div>"]'
reject 'A [] [A [] [PCDATA "link"]]'
reject 'A [] [SPAN [] [mkA [] "link"]]'
reject 'A [] [DIV [] [P [] [mkA [] "link"]]]'
reject 'A [] [H2 [] [A [] []]]'
reject 'A [] [UL [] [LI [] [mkA [] "link"]]]'
reject 'A [] [DL [] [(DT [] "key", DD [] [mkA [] "link"])]]'
reject 'A [] [P [] [INPUT []]]'
reject 'P [] [A [] [mkH2 [] "title"]]'
reject 'H2 [] [A [] [mkP [] "text"]]'
reject 'A [] [toHtmlNode "<p>raw</p>"]'
reject 'BUTTON [] [INPUT []]'
reject 'A [] [fragment [mkBUTTON [] "click"]]'
