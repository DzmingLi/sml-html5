# Working on sml-html

These are deliberate project choices. Preserve them unless the maintainer
changes the decision.

## Scope and style

-  Target the
  HTML Living Standard. 
- Follow the naming and module boundaries of SML/NJ's HTML4 library. Keep
  `HTML`, `HTMLAttrs`, `HTMLParser` and `HTMLPrint` interoperable on SML/NJ
  and MLton. Keep signatures close to their implementations.
- Use real datatype constructors for construction and pattern matching.
  Prefer `P (noAttrs, [TEXT "Hello"])` and attribute composition with `%`.
  Avoid a parallel family of `mk` functions, a separate tree view, or one
  attribute wrapper per tag at the call site.
- Use `default_flow`, `default_phrasing` and `noninteractive_phrasing` for
  the common fixed contexts. Let SML infer the type of reusable children.
- Use ML-ULex and ML-Antlr. Keep the generated SML sources in sync with
  their specifications. Skip HTML comments. Preserve the distinction
  between a syntax tree and a successfully checked document.

## Content and validation

- Prefer compile-time content and attribute checks when ordinary page
  construction stays simple. Use direct checks on dynamic lists and values
  when a type encoding would complicate common calls. Apply the same
  structural rules to parsed HTML and generated pages.
- Require `alt` on `IMG`. An empty string is valid. Accept either `src` or
  `srcset` as the image source.
- Use one interaction rule for every `INPUT`, including `inputType Hidden`.
  Hidden inputs still work in forms. Do not add type machinery to allow
  them inside buttons, links or other noninteractive contexts. This is a
  deliberate restriction relative to the HTML Living Standard. Labelability
  is separate. A hidden input does not count as a label's control.
- Preserve ID values verbatim, including embedded spaces. Do not reject,
  trim, split or normalize an ID to enforce the HTML whitespace rule.
  Compare a label's `for` and a contained control's `id` as whole strings.
- Keep browser-tolerated attribute values when reading HTML. Avoid adding
  general runtime validation for dates, colors, radio groups or document-wide
  ID references. Keep structural checks, required attributes, escaping and
  raw-text boundary checks.
- Reject linear and radial gradient definitions directly in SVG text,
  tspan and textPath, including through transparent text links. Because Chromium
  147 retained these definitions without painting the referencing shape.
