structure HTMLTokens =
  struct
    datatype token
      = DOCTYPE
      | STARTHTML of HTMLSyntax.fields
      | ENDHTML
      | STARTHEAD of HTMLSyntax.fields
      | ENDHEAD
      | STARTBODY of HTMLSyntax.fields
      | ENDBODY
      | TITLE of HTMLSyntax.fields
      | ENDTITLE
      | META of HTMLSyntax.fields
      | LINK of HTMLSyntax.fields
      | STYLE of HTMLSyntax.fields
      | ENDSTYLE
      | SCRIPT of HTMLSyntax.fields
      | ENDSCRIPT
      | NOSCRIPT of HTMLSyntax.fields
      | ENDNOSCRIPT
      | STARTP of HTMLSyntax.fields
      | ENDP
      | DIV of HTMLSyntax.fields
      | ENDDIV
      | RUBY of HTMLSyntax.fields
      | ENDRUBY
      | RT of HTMLSyntax.fields
      | ENDRT
      | RP of HTMLSyntax.fields
      | ENDRP
      | UL of HTMLSyntax.fields
      | ENDUL
      | LI of HTMLSyntax.fields
      | ENDLI
      | DL of HTMLSyntax.fields
      | ENDDL
      | DT of HTMLSyntax.fields
      | ENDDT
      | DD of HTMLSyntax.fields
      | ENDDD
      | PICTURE of HTMLSyntax.fields
      | ENDPICTURE
      | IMG of HTMLSyntax.fields
      | SOURCE of HTMLSyntax.fields
      | BASE of HTMLSyntax.fields
      | COL of HTMLSyntax.fields
      | HR of HTMLSyntax.fields
      | TEXTAREA of HTMLSyntax.fields
      | ENDTEXTAREA
      | IFRAME of HTMLSyntax.fields
      | ENDIFRAME
      | OL of HTMLSyntax.fields
      | ENDOL
      | MENU of HTMLSyntax.fields
      | ENDMENU
      | TABLE of HTMLSyntax.fields
      | ENDTABLE
      | CAPTION of HTMLSyntax.fields
      | ENDCAPTION
      | COLGROUP of HTMLSyntax.fields
      | ENDCOLGROUP
      | THEAD of HTMLSyntax.fields
      | ENDTHEAD
      | TBODY of HTMLSyntax.fields
      | ENDTBODY
      | TFOOT of HTMLSyntax.fields
      | ENDTFOOT
      | TR of HTMLSyntax.fields
      | ENDTR
      | TH of HTMLSyntax.fields
      | ENDTH
      | TD of HTMLSyntax.fields
      | ENDTD
      | SELECT of HTMLSyntax.fields
      | ENDSELECT
      | DATALIST of HTMLSyntax.fields
      | ENDDATALIST
      | OPTGROUP of HTMLSyntax.fields
      | ENDOPTGROUP
      | OPTION of HTMLSyntax.fields
      | ENDOPTION
      | TEMPLATE of HTMLSyntax.fields
      | ENDTEMPLATE
      | BLOCK of string * HTMLSyntax.fields
      | START of string * HTMLSyntax.fields
      | VOID of string * HTMLSyntax.fields
      | END of string
      | RAW of string
      | SPACE of string
      | DATA of string
      | FOREIGN_DATA of string
      | EOF
    val allToks = [
            DOCTYPE, ENDHTML, ENDHEAD, ENDBODY, ENDTITLE, ENDSTYLE, ENDSCRIPT, ENDNOSCRIPT, ENDP, ENDDIV, ENDRUBY, ENDRT, ENDRP, ENDUL, ENDLI, ENDDL, ENDDT, ENDDD, ENDPICTURE, ENDTEXTAREA, ENDIFRAME, ENDOL, ENDMENU, ENDTABLE, ENDCAPTION, ENDCOLGROUP, ENDTHEAD, ENDTBODY, ENDTFOOT, ENDTR, ENDTH, ENDTD, ENDSELECT, ENDDATALIST, ENDOPTGROUP, ENDOPTION, ENDTEMPLATE, EOF
           ]
    fun toString tok =
(case (tok)
 of (DOCTYPE) => "DOCTYPE"
  | (STARTHTML(_)) => "STARTHTML"
  | (ENDHTML) => "ENDHTML"
  | (STARTHEAD(_)) => "STARTHEAD"
  | (ENDHEAD) => "ENDHEAD"
  | (STARTBODY(_)) => "STARTBODY"
  | (ENDBODY) => "ENDBODY"
  | (TITLE(_)) => "TITLE"
  | (ENDTITLE) => "ENDTITLE"
  | (META(_)) => "META"
  | (LINK(_)) => "LINK"
  | (STYLE(_)) => "STYLE"
  | (ENDSTYLE) => "ENDSTYLE"
  | (SCRIPT(_)) => "SCRIPT"
  | (ENDSCRIPT) => "ENDSCRIPT"
  | (NOSCRIPT(_)) => "NOSCRIPT"
  | (ENDNOSCRIPT) => "ENDNOSCRIPT"
  | (STARTP(_)) => "STARTP"
  | (ENDP) => "ENDP"
  | (DIV(_)) => "DIV"
  | (ENDDIV) => "ENDDIV"
  | (RUBY(_)) => "RUBY"
  | (ENDRUBY) => "ENDRUBY"
  | (RT(_)) => "RT"
  | (ENDRT) => "ENDRT"
  | (RP(_)) => "RP"
  | (ENDRP) => "ENDRP"
  | (UL(_)) => "UL"
  | (ENDUL) => "ENDUL"
  | (LI(_)) => "LI"
  | (ENDLI) => "ENDLI"
  | (DL(_)) => "DL"
  | (ENDDL) => "ENDDL"
  | (DT(_)) => "DT"
  | (ENDDT) => "ENDDT"
  | (DD(_)) => "DD"
  | (ENDDD) => "ENDDD"
  | (PICTURE(_)) => "PICTURE"
  | (ENDPICTURE) => "ENDPICTURE"
  | (IMG(_)) => "IMG"
  | (SOURCE(_)) => "SOURCE"
  | (BASE(_)) => "BASE"
  | (COL(_)) => "COL"
  | (HR(_)) => "HR"
  | (TEXTAREA(_)) => "TEXTAREA"
  | (ENDTEXTAREA) => "ENDTEXTAREA"
  | (IFRAME(_)) => "IFRAME"
  | (ENDIFRAME) => "ENDIFRAME"
  | (OL(_)) => "OL"
  | (ENDOL) => "ENDOL"
  | (MENU(_)) => "MENU"
  | (ENDMENU) => "ENDMENU"
  | (TABLE(_)) => "TABLE"
  | (ENDTABLE) => "ENDTABLE"
  | (CAPTION(_)) => "CAPTION"
  | (ENDCAPTION) => "ENDCAPTION"
  | (COLGROUP(_)) => "COLGROUP"
  | (ENDCOLGROUP) => "ENDCOLGROUP"
  | (THEAD(_)) => "THEAD"
  | (ENDTHEAD) => "ENDTHEAD"
  | (TBODY(_)) => "TBODY"
  | (ENDTBODY) => "ENDTBODY"
  | (TFOOT(_)) => "TFOOT"
  | (ENDTFOOT) => "ENDTFOOT"
  | (TR(_)) => "TR"
  | (ENDTR) => "ENDTR"
  | (TH(_)) => "TH"
  | (ENDTH) => "ENDTH"
  | (TD(_)) => "TD"
  | (ENDTD) => "ENDTD"
  | (SELECT(_)) => "SELECT"
  | (ENDSELECT) => "ENDSELECT"
  | (DATALIST(_)) => "DATALIST"
  | (ENDDATALIST) => "ENDDATALIST"
  | (OPTGROUP(_)) => "OPTGROUP"
  | (ENDOPTGROUP) => "ENDOPTGROUP"
  | (OPTION(_)) => "OPTION"
  | (ENDOPTION) => "ENDOPTION"
  | (TEMPLATE(_)) => "TEMPLATE"
  | (ENDTEMPLATE) => "ENDTEMPLATE"
  | (BLOCK(_)) => "BLOCK"
  | (START(_)) => "START"
  | (VOID(_)) => "VOID"
  | (END(_)) => "END"
  | (RAW(_)) => "RAW"
  | (SPACE(_)) => "SPACE"
  | (DATA(_)) => "DATA"
  | (FOREIGN_DATA(_)) => "FOREIGN_DATA"
  | (EOF) => "EOF"
(* end case *))
    fun isKW tok =
(case (tok)
 of (DOCTYPE) => false
  | (STARTHTML(_)) => false
  | (ENDHTML) => false
  | (STARTHEAD(_)) => false
  | (ENDHEAD) => false
  | (STARTBODY(_)) => false
  | (ENDBODY) => false
  | (TITLE(_)) => false
  | (ENDTITLE) => false
  | (META(_)) => false
  | (LINK(_)) => false
  | (STYLE(_)) => false
  | (ENDSTYLE) => false
  | (SCRIPT(_)) => false
  | (ENDSCRIPT) => false
  | (NOSCRIPT(_)) => false
  | (ENDNOSCRIPT) => false
  | (STARTP(_)) => false
  | (ENDP) => false
  | (DIV(_)) => false
  | (ENDDIV) => false
  | (RUBY(_)) => false
  | (ENDRUBY) => false
  | (RT(_)) => false
  | (ENDRT) => false
  | (RP(_)) => false
  | (ENDRP) => false
  | (UL(_)) => false
  | (ENDUL) => false
  | (LI(_)) => false
  | (ENDLI) => false
  | (DL(_)) => false
  | (ENDDL) => false
  | (DT(_)) => false
  | (ENDDT) => false
  | (DD(_)) => false
  | (ENDDD) => false
  | (PICTURE(_)) => false
  | (ENDPICTURE) => false
  | (IMG(_)) => false
  | (SOURCE(_)) => false
  | (BASE(_)) => false
  | (COL(_)) => false
  | (HR(_)) => false
  | (TEXTAREA(_)) => false
  | (ENDTEXTAREA) => false
  | (IFRAME(_)) => false
  | (ENDIFRAME) => false
  | (OL(_)) => false
  | (ENDOL) => false
  | (MENU(_)) => false
  | (ENDMENU) => false
  | (TABLE(_)) => false
  | (ENDTABLE) => false
  | (CAPTION(_)) => false
  | (ENDCAPTION) => false
  | (COLGROUP(_)) => false
  | (ENDCOLGROUP) => false
  | (THEAD(_)) => false
  | (ENDTHEAD) => false
  | (TBODY(_)) => false
  | (ENDTBODY) => false
  | (TFOOT(_)) => false
  | (ENDTFOOT) => false
  | (TR(_)) => false
  | (ENDTR) => false
  | (TH(_)) => false
  | (ENDTH) => false
  | (TD(_)) => false
  | (ENDTD) => false
  | (SELECT(_)) => false
  | (ENDSELECT) => false
  | (DATALIST(_)) => false
  | (ENDDATALIST) => false
  | (OPTGROUP(_)) => false
  | (ENDOPTGROUP) => false
  | (OPTION(_)) => false
  | (ENDOPTION) => false
  | (TEMPLATE(_)) => false
  | (ENDTEMPLATE) => false
  | (BLOCK(_)) => false
  | (START(_)) => false
  | (VOID(_)) => false
  | (END(_)) => false
  | (RAW(_)) => false
  | (SPACE(_)) => false
  | (DATA(_)) => false
  | (FOREIGN_DATA(_)) => false
  | (EOF) => false
(* end case *))
    fun isEOF EOF = true
      | isEOF _ = false
  end (* HTMLTokens *)


functor HTMLParseFn (Lex : ANTLR_LEXER)
 = struct

  local
    structure Tok = HTMLTokens

    structure UserCode =
      struct
        
  open HTMLSyntax
  fun spaceText s = Text s
  fun documentNode (doctype, html, head, body) =
    if isSome doctype orelse isSome html orelse isSome head orelse isSome body
    then Element ("html", getOpt (html, []),
                  [getOpt (head, Element ("head", [], [])), getOpt (body, Element ("body", [], []))])
    else raise HTMLCheck.InvalidHTML "Empty input"
  
  fun tableChildren (prefix, [], suffix) = prefix @ suffix
    | tableChildren (prefix, rows, suffix) = prefix @ (Element ("tbody", [], rows) :: suffix)
  fun container ((name, attrs), children, closing) =
    if name = closing then flowElement (name, attrs, children)
    else raise HTMLCheck.InvalidHTML ("Mismatched end tag for " ^ name)


        fun document_PROD_1_SUBRULE_2_PROD_1_ACT (SR1, STARTHTML, gap, SR1_SPAN : (Lex.pos * Lex.pos), STARTHTML_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (STARTHTML)
fun document_PROD_1_ACT (head, SR1, SR2, SR3, body, gap, head_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), body_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (documentNode (SR1, SR2, head, body)) : HTMLSyntax.parsetree
fun gap_PROD_1_ACT (SPACE, SPACE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  ([]) : HTMLSyntax.parsetree list
fun head_PROD_1_SUBRULE_1_PROD_1_ACT (STARTHEAD, gap, STARTHEAD_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (STARTHEAD)
fun head_PROD_1_SUBRULE_2_PROD_1_ACT (SR1, metadata, gap, SR1_SPAN : (Lex.pos * Lex.pos), metadata_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (metadata)
fun head_PROD_1_ACT (SR1, SR2, SR3, SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (if isSome SR1 orelse not (null SR2) orelse isSome SR3
           then SOME (Element ("head", getOpt (SR1, []), SR2)) else NONE) : HTMLSyntax.parsetree option
fun raw_text_PROD_1_ACT (RAW, RAW_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (normalizeNewlines (String.concat RAW)) : string
fun metadata_PROD_1_ACT (shared_metadata, shared_metadata_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (shared_metadata) : HTMLSyntax.parsetree
fun metadata_PROD_2_SUBRULE_1_PROD_1_ACT (fallback, NOSCRIPT, gap, fallback_SPAN : (Lex.pos * Lex.pos), NOSCRIPT_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (fallback)
fun metadata_PROD_2_ACT (SR, ENDNOSCRIPT, NOSCRIPT, gap, SR_SPAN : (Lex.pos * Lex.pos), ENDNOSCRIPT_SPAN : (Lex.pos * Lex.pos), NOSCRIPT_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("noscript", NOSCRIPT, SR)) : HTMLSyntax.parsetree
fun shared_metadata_PROD_1_ACT (TITLE, ENDTITLE, raw_text, TITLE_SPAN : (Lex.pos * Lex.pos), ENDTITLE_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("title", TITLE, [Text (HTMLEntities.text raw_text)])) : HTMLSyntax.parsetree
fun shared_metadata_PROD_2_ACT (BASE, BASE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("base", BASE, [])) : HTMLSyntax.parsetree
fun shared_metadata_PROD_3_ACT (template, template_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (template) : HTMLSyntax.parsetree
fun shared_metadata_PROD_4_ACT (fallback, fallback_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (fallback) : HTMLSyntax.parsetree
fun shared_metadata_PROD_5_ACT (script, script_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (script) : HTMLSyntax.parsetree
fun fallback_PROD_1_ACT (META, META_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("meta", META, [])) : HTMLSyntax.parsetree
fun fallback_PROD_2_ACT (LINK, LINK_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("link", LINK, [])) : HTMLSyntax.parsetree
fun fallback_PROD_3_ACT (STYLE, ENDSTYLE, raw_text, STYLE_SPAN : (Lex.pos * Lex.pos), ENDSTYLE_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("style", STYLE, [Text raw_text])) : HTMLSyntax.parsetree
fun script_PROD_1_ACT (SCRIPT, raw_text, ENDSCRIPT, SCRIPT_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), ENDSCRIPT_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("script", SCRIPT, [Text raw_text])) : HTMLSyntax.parsetree
fun template_PROD_1_ACT (TEMPLATE, flow, template_parts, ENDTEMPLATE, TEMPLATE_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), template_parts_SPAN : (Lex.pos * Lex.pos), ENDTEMPLATE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("template", TEMPLATE, flow @ template_parts)) : HTMLSyntax.parsetree
fun template_definition_PROD_1_ACT (term, term_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (term) : HTMLSyntax.parsetree list
fun template_definition_PROD_2_ACT (description, description_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (description) : HTMLSyntax.parsetree list
fun template_parts_PROD_1_ACT (item, item_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (map Child (List.concat item)) : HTMLSyntax.flow_item list
fun template_parts_PROD_2_ACT (template_definition, template_definition_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (map Child (List.concat template_definition)) : HTMLSyntax.flow_item list
fun template_parts_PROD_3_ACT (annotation, annotation_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (List.concat annotation) : HTMLSyntax.flow_item list
fun template_parts_PROD_4_ACT (optgroup, choice, optgroup_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (List.concat (choice @ optgroup)) : HTMLSyntax.flow_item list
fun template_parts_PROD_5_ACT (option_group, optgroup, option_group_SPAN : (Lex.pos * Lex.pos), optgroup_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (List.concat (option_group :: optgroup)) : HTMLSyntax.flow_item list
fun template_parts_PROD_6_ACT (cell, cell_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (map Child (List.concat cell)) : HTMLSyntax.flow_item list
fun template_parts_PROD_7_ACT (table_contents, table_contents_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (map Child (case table_contents of ([], rows, []) => rows
                                                                    | parts => tableChildren parts)) : HTMLSyntax.flow_item list
fun body_PROD_1_ACT (SR, STARTBODY, flow, SR_SPAN : (Lex.pos * Lex.pos), STARTBODY_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("body", STARTBODY, flow)) : HTMLSyntax.parsetree
fun body_PROD_2_ACT (ENDBODY, gap, ENDBODY_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("body", [], [])) : HTMLSyntax.parsetree
fun body_PROD_3_ACT (HR, SR, flow, HR_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("body", [], Child (Element ("hr", HR, [])) :: flow)) : HTMLSyntax.parsetree
fun body_PROD_4_ACT (SR, content, flow, SR_SPAN : (Lex.pos * Lex.pos), content_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("body", [], content :: flow)) : HTMLSyntax.parsetree
fun flow_PROD_1_ACT (HR, HR_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (Element ("hr", HR, []))) : HTMLSyntax.flow_item
fun flow_PROD_2_ACT (non_hr, non_hr_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (non_hr) : HTMLSyntax.flow_item
fun non_hr_PROD_1_ACT (content, content_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (content) : HTMLSyntax.flow_item
fun non_hr_PROD_2_ACT (extra, extra_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (extra) : HTMLSyntax.flow_item
fun content_PROD_1_ACT (non_hr_block, non_hr_block_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (non_hr_block) : HTMLSyntax.flow_item
fun content_PROD_2_ACT (FOREIGN_DATA, FOREIGN_DATA_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (ForeignText FOREIGN_DATA) : HTMLSyntax.flow_item
fun content_PROD_3_ACT (node, node_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child node) : HTMLSyntax.flow_item
fun inline_PROD_1_ACT (node, node_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child node) : HTMLSyntax.flow_item
fun inline_PROD_2_ACT (extra, extra_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (extra) : HTMLSyntax.flow_item
fun extra_PROD_1_ACT (SPACE, SPACE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (spaceText SPACE)) : HTMLSyntax.flow_item
fun extra_PROD_2_ACT (shared_metadata, shared_metadata_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child shared_metadata) : HTMLSyntax.flow_item
fun extra_PROD_3_ACT (ENDNOSCRIPT, non_hr, NOSCRIPT, options, ENDNOSCRIPT_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), NOSCRIPT_SPAN : (Lex.pos * Lex.pos), options_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (flowElement ("noscript", NOSCRIPT, non_hr @ options))) : HTMLSyntax.flow_item
fun paragraph_PROD_1_ACT (inline, paragraph, inline_SPAN : (Lex.pos * Lex.pos), paragraph_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (inline :: paragraph) : HTMLSyntax.flow_item list
fun paragraph_PROD_2_ACT (ENDP, ENDP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  ([]) : HTMLSyntax.flow_item list
fun paragraph_PROD_3_ACT (FULL_SPAN : (Lex.pos * Lex.pos)) = 
  ([]) : HTMLSyntax.flow_item list
fun non_hr_block_PROD_1_ACT (STARTP, paragraph, STARTP_SPAN : (Lex.pos * Lex.pos), paragraph_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (flowElement ("p", STARTP, paragraph))) : HTMLSyntax.flow_item
fun non_hr_block_PROD_2_ACT (BLOCK, flow, END, BLOCK_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), END_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (container (BLOCK, flow, END))) : HTMLSyntax.flow_item
fun non_hr_block_PROD_3_ACT (non_hr, options, ENDDIV, DIV, non_hr_SPAN : (Lex.pos * Lex.pos), options_SPAN : (Lex.pos * Lex.pos), ENDDIV_SPAN : (Lex.pos * Lex.pos), DIV_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (flowElement ("div", DIV, non_hr @ options))) : HTMLSyntax.flow_item
fun non_hr_block_PROD_4_ACT (list, list_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child list) : HTMLSyntax.flow_item
fun non_hr_block_PROD_5_ACT (TABLE, ENDTABLE, gap, table_contents, supports, TABLE_SPAN : (Lex.pos * Lex.pos), ENDTABLE_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), table_contents_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (Element ("table", TABLE, gap @ supports @ tableChildren table_contents))) : HTMLSyntax.flow_item
fun non_hr_block_PROD_6_ACT (ENDDL, DL, gap, description_list, supports, ENDDL_SPAN : (Lex.pos * Lex.pos), DL_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), description_list_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (Element ("dl", DL, gap @ supports @ description_list))) : HTMLSyntax.flow_item
fun node_PROD_1_ACT (DATA, DATA_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Text DATA) : HTMLSyntax.parsetree
fun node_PROD_2_ACT (START, flow, END, START_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), END_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (container (START, flow, END)) : HTMLSyntax.parsetree
fun node_PROD_3_ACT (VOID, VOID_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (let val (name, attrs) = VOID in Element (name, attrs, []) end) : HTMLSyntax.parsetree
fun node_PROD_4_ACT (TEXTAREA, ENDTEXTAREA, raw_text, TEXTAREA_SPAN : (Lex.pos * Lex.pos), ENDTEXTAREA_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("textarea", TEXTAREA, [Text (dropLF (HTMLEntities.text raw_text))])) : HTMLSyntax.parsetree
fun node_PROD_5_ACT (ENDIFRAME, IFRAME, raw_text, ENDIFRAME_SPAN : (Lex.pos * Lex.pos), IFRAME_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("iframe", IFRAME, if raw_text = "" then [] else [Text raw_text])) : HTMLSyntax.parsetree
fun node_PROD_6_ACT (SOURCE, SOURCE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("source", SOURCE, [])) : HTMLSyntax.parsetree
fun node_PROD_7_ACT (IMG, IMG_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("img", IMG, [])) : HTMLSyntax.parsetree
fun node_PROD_8_ACT (RUBY, flow, annotation, ENDRUBY, RUBY_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), annotation_SPAN : (Lex.pos * Lex.pos), ENDRUBY_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("ruby", RUBY, flow @ List.concat annotation)) : HTMLSyntax.parsetree
fun node_PROD_9_ACT (non_hr, ENDSELECT, options, SELECT, non_hr_SPAN : (Lex.pos * Lex.pos), ENDSELECT_SPAN : (Lex.pos * Lex.pos), options_SPAN : (Lex.pos * Lex.pos), SELECT_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("select", SELECT, non_hr @ options)) : HTMLSyntax.parsetree
fun node_PROD_10_ACT (ENDDATALIST, non_hr, options, DATALIST, ENDDATALIST_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), options_SPAN : (Lex.pos * Lex.pos), DATALIST_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("datalist", DATALIST, non_hr @ options)) : HTMLSyntax.parsetree
fun node_PROD_11_SUBRULE_1_PROD_1_ACT (gap1, gap, source, PICTURE, gap1_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), source_SPAN : (Lex.pos * Lex.pos), PICTURE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (source :: gap)
fun node_PROD_11_SUBRULE_2_PROD_1_ACT (gap2, gap1, support, SR1, IMG, gap, PICTURE, gap2_SPAN : (Lex.pos * Lex.pos), gap1_SPAN : (Lex.pos * Lex.pos), support_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), IMG_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), PICTURE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (support :: gap)
fun node_PROD_11_ACT (gap2, gap1, ENDPICTURE, SR1, SR2, IMG, PICTURE, gap2_SPAN : (Lex.pos * Lex.pos), gap1_SPAN : (Lex.pos * Lex.pos), ENDPICTURE_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), IMG_SPAN : (Lex.pos * Lex.pos), PICTURE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("picture", PICTURE, gap1 @ List.concat SR1 @
                    (Element ("img", IMG, []) :: gap2) @ List.concat SR2)) : HTMLSyntax.parsetree
fun annotation_PROD_1_SUBRULE_2_PROD_1_ACT (ENDRT, RT, flow, ENDRT_SPAN : (Lex.pos * Lex.pos), RT_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flow)
fun annotation_PROD_1_ACT (SR, RT, flow, SR_SPAN : (Lex.pos * Lex.pos), RT_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (flowElement ("rt", RT, flow)) :: getOpt (SR, [])) : HTMLSyntax.flow_item list
fun annotation_PROD_2_SUBRULE_2_PROD_1_ACT (ENDRP, RP, flow, ENDRP_SPAN : (Lex.pos * Lex.pos), RP_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flow)
fun annotation_PROD_2_ACT (SR, RP, flow, SR_SPAN : (Lex.pos * Lex.pos), RP_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (flowElement ("rp", RP, flow)) :: getOpt (SR, [])) : HTMLSyntax.flow_item list
fun list_PROD_1_ACT (ENDUL, UL, list_items, ENDUL_SPAN : (Lex.pos * Lex.pos), UL_SPAN : (Lex.pos * Lex.pos), list_items_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("ul", UL, list_items)) : HTMLSyntax.parsetree
fun list_PROD_2_ACT (ENDOL, OL, list_items, ENDOL_SPAN : (Lex.pos * Lex.pos), OL_SPAN : (Lex.pos * Lex.pos), list_items_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("ol", OL, list_items)) : HTMLSyntax.parsetree
fun list_PROD_3_ACT (MENU, list_items, ENDMENU, MENU_SPAN : (Lex.pos * Lex.pos), list_items_SPAN : (Lex.pos * Lex.pos), ENDMENU_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("menu", MENU, list_items)) : HTMLSyntax.parsetree
fun list_items_PROD_1_ACT (item, list_gap, item_SPAN : (Lex.pos * Lex.pos), list_gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (list_gap @ List.concat item) : HTMLSyntax.parsetree list
fun list_gap_PROD_1_SUBRULE_1_PROD_1_ACT (list, gap, supports, list_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (list :: gap @ supports)
fun list_gap_PROD_1_ACT (SR, gap, supports, SR_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports @ List.concat SR) : HTMLSyntax.parsetree list
fun supports_PROD_1_SUBRULE_1_PROD_1_ACT (support, gap, support_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (support :: gap)
fun supports_PROD_1_ACT (SR, SR_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (List.concat SR) : HTMLSyntax.parsetree list
fun support_PROD_1_ACT (script, script_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (script) : HTMLSyntax.parsetree
fun support_PROD_2_ACT (template, template_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (template) : HTMLSyntax.parsetree
fun item_PROD_1_SUBRULE_2_PROD_1_ACT (ENDLI, LI, list_gap, flow, ENDLI_SPAN : (Lex.pos * Lex.pos), LI_SPAN : (Lex.pos * Lex.pos), list_gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (list_gap)
fun item_PROD_1_ACT (LI, SR, flow, LI_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("li", LI, flow) :: getOpt (SR, [])) : HTMLSyntax.parsetree list
fun description_list_PROD_1_ACT (description_group, description_group_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (List.concat description_group) : HTMLSyntax.parsetree list
fun description_list_PROD_2_SUBRULE_1_PROD_1_ACT (gap, supports, wrapped_group, gap_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), wrapped_group_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (wrapped_group :: gap @ supports)
fun description_list_PROD_2_ACT (SR, SR_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (List.concat SR) : HTMLSyntax.parsetree list
fun wrapped_group_PROD_1_ACT (description_group, gap, ENDDIV, DIV, supports, description_group_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), ENDDIV_SPAN : (Lex.pos * Lex.pos), DIV_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("div", DIV, gap @ supports @ description_group)) : HTMLSyntax.parsetree
fun description_group_PROD_1_ACT (description, term, description_SPAN : (Lex.pos * Lex.pos), term_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (List.concat (term @ description)) : HTMLSyntax.parsetree list
fun term_PROD_1_SUBRULE_2_PROD_1_ACT (ENDDT, DT, gap, flow, supports, ENDDT_SPAN : (Lex.pos * Lex.pos), DT_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports)
fun term_PROD_1_ACT (DT, SR, flow, DT_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("dt", DT, flow) :: getOpt (SR, [])) : HTMLSyntax.parsetree list
fun description_PROD_1_SUBRULE_2_PROD_1_ACT (ENDDD, DD, gap, flow, supports, ENDDD_SPAN : (Lex.pos * Lex.pos), DD_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports)
fun description_PROD_1_ACT (DD, SR, flow, DD_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("dd", DD, flow) :: getOpt (SR, [])) : HTMLSyntax.parsetree list
fun source_PROD_1_ACT (SOURCE, SOURCE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("source", SOURCE, [])) : HTMLSyntax.parsetree
fun source_PROD_2_ACT (support, support_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (support) : HTMLSyntax.parsetree
fun options_PROD_1_ACT (optgroup, choice, optgroup_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (List.concat (choice @ optgroup)) : HTMLSyntax.flow_item list
fun choice_PROD_1_SUBRULE_2_PROD_1_ACT (OPTION, non_hr, ENDOPTION, OPTION_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), ENDOPTION_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (non_hr)
fun choice_PROD_1_ACT (SR, OPTION, non_hr, SR_SPAN : (Lex.pos * Lex.pos), OPTION_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (flowElement ("option", OPTION, non_hr)) :: getOpt (SR, [])) : HTMLSyntax.flow_item list
fun option_group_PROD_1_SUBRULE_3_PROD_1_ACT (OPTGROUP, non_hr, choice, ENDOPTGROUP, OPTGROUP_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), ENDOPTGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (non_hr @ List.concat choice)
fun option_group_PROD_1_ACT (SR, OPTGROUP, non_hr, choice, SR_SPAN : (Lex.pos * Lex.pos), OPTGROUP_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (flowElement ("optgroup", OPTGROUP, non_hr @ List.concat choice)) :: getOpt (SR, [])) : HTMLSyntax.flow_item list
fun optgroup_PROD_1_ACT (option_group, option_group_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (option_group) : HTMLSyntax.flow_item list
fun optgroup_PROD_2_ACT (HR, non_hr, choice, HR_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Child (Element ("hr", HR, [])) :: non_hr @ List.concat choice) : HTMLSyntax.flow_item list
fun column_child_PROD_1_ACT (COL, COL_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("col", COL, [])) : HTMLSyntax.parsetree
fun column_child_PROD_2_ACT (template, template_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (template) : HTMLSyntax.parsetree
fun columns_PROD_1_SUBRULE_1_PROD_1_ACT (column_child, gap, COLGROUP, column_child_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), COLGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (column_child :: gap)
fun columns_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_PROD_1_ACT (COL, SR1, gap, ENDCOLGROUP, supports, COLGROUP, COL_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), ENDCOLGROUP_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), COLGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("col", COL, []) :: gap)
fun columns_PROD_1_SUBRULE_2_PROD_1_ACT (SR, SR1, gap, ENDCOLGROUP, supports, COLGROUP, SR_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), ENDCOLGROUP_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), COLGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports @ List.concat SR)
fun columns_PROD_1_ACT (SR1, SR2, gap, COLGROUP, SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), COLGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("colgroup", COLGROUP, gap @ List.concat SR1) :: getOpt (SR2, [])) : HTMLSyntax.parsetree list
fun table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_2_PROD_1_ACT (gap, flow, CAPTION, ENDCAPTION, supports, gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), CAPTION_SPAN : (Lex.pos * Lex.pos), ENDCAPTION_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports)
fun table_contents_PROD_1_SUBRULE_1_PROD_1_ACT (SR, flow, CAPTION, SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), CAPTION_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("caption", CAPTION, flow) :: getOpt (SR, []))
fun table_contents_PROD_1_SUBRULE_2_PROD_1_ACT (COL, SR1, gap, COL_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("col", COL, []) :: gap)
fun table_contents_PROD_1_SUBRULE_4_PROD_1_SUBRULE_1_PROD_1_ACT (columns, TBODY, SR1, SR2, ENDTBODY, gap, row_group, supports, table_head, columns_SPAN : (Lex.pos * Lex.pos), TBODY_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), ENDTBODY_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports)
fun table_contents_PROD_1_SUBRULE_4_PROD_1_ACT (columns, SR, TBODY, SR1, SR2, gap, row_group, table_head, columns_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), TBODY_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("tbody", TBODY, gap @ row_group) :: getOpt (SR, []))
fun table_contents_PROD_1_SUBRULE_5_PROD_1_SUBRULE_1_PROD_1_ACT (columns, TFOOT, SR1, SR2, SR3, ENDTFOOT, gap, row_group, supports, table_head, columns_SPAN : (Lex.pos * Lex.pos), TFOOT_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), ENDTFOOT_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports)
fun table_contents_PROD_1_SUBRULE_5_PROD_1_ACT (columns, SR, TFOOT, SR1, SR2, SR3, gap, row_group, table_head, columns_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), TFOOT_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("tfoot", TFOOT, gap @ row_group) :: getOpt (SR, []))
fun table_contents_PROD_1_ACT (columns, SR1, SR2, SR3, SR4, table_head, columns_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), SR4_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (let val (head, rows) = table_head
                     in (getOpt (SR1, []) @ List.concat SR2 @ List.concat columns @ head, rows,
                         List.concat SR3 @ getOpt (SR4, [])) end) : HTMLSyntax.parsetree list * HTMLSyntax.parsetree list * HTMLSyntax.parsetree list
fun table_head_PROD_1_SUBRULE_1_PROD_1_ACT (THEAD, ENDTHEAD, table_row, gap, row_group, supports, THEAD_SPAN : (Lex.pos * Lex.pos), ENDTHEAD_SPAN : (Lex.pos * Lex.pos), table_row_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports, List.concat table_row)
fun table_head_PROD_1_ACT (SR, THEAD, gap, row_group, SR_SPAN : (Lex.pos * Lex.pos), THEAD_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (let val (scripts, rows) = getOpt (SR, ([], []))
                 in (Element ("thead", THEAD, gap @ row_group) :: scripts, rows) end) : HTMLSyntax.parsetree list * HTMLSyntax.parsetree list
fun table_head_PROD_2_ACT (table_row, table_row_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  ([], List.concat table_row) : HTMLSyntax.parsetree list * HTMLSyntax.parsetree list
fun row_group_PROD_1_ACT (table_row, supports, table_row_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (supports @ List.concat table_row) : HTMLSyntax.parsetree list
fun table_row_PROD_1_SUBRULE_2_PROD_1_ACT (ENDTR, TR, gap, cell, supports, ENDTR_SPAN : (Lex.pos * Lex.pos), TR_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), cell_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports)
fun table_row_PROD_1_ACT (TR, SR, gap, cell, supports, TR_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), cell_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (Element ("tr", TR, gap @ supports @ List.concat cell) :: getOpt (SR, [])) : HTMLSyntax.parsetree list
fun cell_PROD_1_SUBRULE_2_PROD_1_ACT (ENDTD, TD, gap, flow, supports, ENDTD_SPAN : (Lex.pos * Lex.pos), TD_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports)
fun cell_PROD_1_ACT (TD, SR, flow, TD_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("td", TD, flow) :: getOpt (SR, [])) : HTMLSyntax.parsetree list
fun cell_PROD_2_SUBRULE_2_PROD_1_ACT (ENDTH, TH, gap, flow, supports, ENDTH_SPAN : (Lex.pos * Lex.pos), TH_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (gap @ supports)
fun cell_PROD_2_ACT (TH, SR, flow, TH_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)) = 
  (flowElement ("th", TH, flow) :: getOpt (SR, [])) : HTMLSyntax.parsetree list

      end (* UserCode *)

    structure Err = AntlrErrHandler(
      structure Tok = Tok
      structure Lex = Lex)

    structure EBNF =
      struct
	fun optional (pred, parse, strm) =
	      if pred strm
		then let
		  val (y, span, strm') = parse strm
		  in
		    (SOME y, span, strm')
		  end
		else (NONE, Err.getSpan strm, strm)

	fun closure (pred, parse, strm) = let
	      fun iter (strm, (left, right), ys) =
		    if pred strm
		      then let
			val (y, (_, right'), strm') = parse strm
			in iter (strm', (left, right'), y::ys)
			end
		      else (List.rev ys, (left, right), strm)
	      in
		iter (strm, Err.getSpan strm, [])
	      end

	fun posclos (pred, parse, strm) = let
	      val (y, (left, _), strm') = parse strm
	      val (ys, (_, right), strm'') = closure (pred, parse, strm')
	      in
		(y::ys, (left, right), strm'')
	      end
      end (* EBNF *)

    fun mk lexFn = let
        fun getS() = {}
fun putS{} = ()
fun unwrap (ret, strm, repairs) = (ret, strm, repairs)

        val (eh, lex) = Err.mkErrHandler {get = getS, put = putS}
	fun fail() = Err.failure eh
	fun tryProds (strm, prods) = let
              fun try [] = fail()
                | try (prod :: prods) =
                    (Err.whileDisabled eh (fn() => prod strm))
                    handle Err.ParseError => try (prods)
              in try prods end
        fun matchDOCTYPE strm = (case (lex(strm))
 of (Tok.DOCTYPE, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchSTARTHTML strm = (case (lex(strm))
 of (Tok.STARTHTML(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDHTML strm = (case (lex(strm))
 of (Tok.ENDHTML, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchSTARTHEAD strm = (case (lex(strm))
 of (Tok.STARTHEAD(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDHEAD strm = (case (lex(strm))
 of (Tok.ENDHEAD, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchSTARTBODY strm = (case (lex(strm))
 of (Tok.STARTBODY(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDBODY strm = (case (lex(strm))
 of (Tok.ENDBODY, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchTITLE strm = (case (lex(strm))
 of (Tok.TITLE(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTITLE strm = (case (lex(strm))
 of (Tok.ENDTITLE, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchMETA strm = (case (lex(strm))
 of (Tok.META(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchLINK strm = (case (lex(strm))
 of (Tok.LINK(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchSTYLE strm = (case (lex(strm))
 of (Tok.STYLE(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDSTYLE strm = (case (lex(strm))
 of (Tok.ENDSTYLE, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchSCRIPT strm = (case (lex(strm))
 of (Tok.SCRIPT(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDSCRIPT strm = (case (lex(strm))
 of (Tok.ENDSCRIPT, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchNOSCRIPT strm = (case (lex(strm))
 of (Tok.NOSCRIPT(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDNOSCRIPT strm = (case (lex(strm))
 of (Tok.ENDNOSCRIPT, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchSTARTP strm = (case (lex(strm))
 of (Tok.STARTP(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDP strm = (case (lex(strm))
 of (Tok.ENDP, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchDIV strm = (case (lex(strm))
 of (Tok.DIV(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDDIV strm = (case (lex(strm))
 of (Tok.ENDDIV, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchRUBY strm = (case (lex(strm))
 of (Tok.RUBY(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDRUBY strm = (case (lex(strm))
 of (Tok.ENDRUBY, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchRT strm = (case (lex(strm))
 of (Tok.RT(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDRT strm = (case (lex(strm))
 of (Tok.ENDRT, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchRP strm = (case (lex(strm))
 of (Tok.RP(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDRP strm = (case (lex(strm))
 of (Tok.ENDRP, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchUL strm = (case (lex(strm))
 of (Tok.UL(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDUL strm = (case (lex(strm))
 of (Tok.ENDUL, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchLI strm = (case (lex(strm))
 of (Tok.LI(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDLI strm = (case (lex(strm))
 of (Tok.ENDLI, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchDL strm = (case (lex(strm))
 of (Tok.DL(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDDL strm = (case (lex(strm))
 of (Tok.ENDDL, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchDT strm = (case (lex(strm))
 of (Tok.DT(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDDT strm = (case (lex(strm))
 of (Tok.ENDDT, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchDD strm = (case (lex(strm))
 of (Tok.DD(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDDD strm = (case (lex(strm))
 of (Tok.ENDDD, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchPICTURE strm = (case (lex(strm))
 of (Tok.PICTURE(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDPICTURE strm = (case (lex(strm))
 of (Tok.ENDPICTURE, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchIMG strm = (case (lex(strm))
 of (Tok.IMG(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchSOURCE strm = (case (lex(strm))
 of (Tok.SOURCE(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchBASE strm = (case (lex(strm))
 of (Tok.BASE(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchCOL strm = (case (lex(strm))
 of (Tok.COL(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchHR strm = (case (lex(strm))
 of (Tok.HR(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchTEXTAREA strm = (case (lex(strm))
 of (Tok.TEXTAREA(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTEXTAREA strm = (case (lex(strm))
 of (Tok.ENDTEXTAREA, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchIFRAME strm = (case (lex(strm))
 of (Tok.IFRAME(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDIFRAME strm = (case (lex(strm))
 of (Tok.ENDIFRAME, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchOL strm = (case (lex(strm))
 of (Tok.OL(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDOL strm = (case (lex(strm))
 of (Tok.ENDOL, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchMENU strm = (case (lex(strm))
 of (Tok.MENU(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDMENU strm = (case (lex(strm))
 of (Tok.ENDMENU, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchTABLE strm = (case (lex(strm))
 of (Tok.TABLE(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTABLE strm = (case (lex(strm))
 of (Tok.ENDTABLE, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchCAPTION strm = (case (lex(strm))
 of (Tok.CAPTION(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDCAPTION strm = (case (lex(strm))
 of (Tok.ENDCAPTION, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchCOLGROUP strm = (case (lex(strm))
 of (Tok.COLGROUP(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDCOLGROUP strm = (case (lex(strm))
 of (Tok.ENDCOLGROUP, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchTHEAD strm = (case (lex(strm))
 of (Tok.THEAD(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTHEAD strm = (case (lex(strm))
 of (Tok.ENDTHEAD, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchTBODY strm = (case (lex(strm))
 of (Tok.TBODY(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTBODY strm = (case (lex(strm))
 of (Tok.ENDTBODY, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchTFOOT strm = (case (lex(strm))
 of (Tok.TFOOT(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTFOOT strm = (case (lex(strm))
 of (Tok.ENDTFOOT, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchTR strm = (case (lex(strm))
 of (Tok.TR(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTR strm = (case (lex(strm))
 of (Tok.ENDTR, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchTH strm = (case (lex(strm))
 of (Tok.TH(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTH strm = (case (lex(strm))
 of (Tok.ENDTH, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchTD strm = (case (lex(strm))
 of (Tok.TD(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTD strm = (case (lex(strm))
 of (Tok.ENDTD, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchSELECT strm = (case (lex(strm))
 of (Tok.SELECT(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDSELECT strm = (case (lex(strm))
 of (Tok.ENDSELECT, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchDATALIST strm = (case (lex(strm))
 of (Tok.DATALIST(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDDATALIST strm = (case (lex(strm))
 of (Tok.ENDDATALIST, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchOPTGROUP strm = (case (lex(strm))
 of (Tok.OPTGROUP(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDOPTGROUP strm = (case (lex(strm))
 of (Tok.ENDOPTGROUP, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchOPTION strm = (case (lex(strm))
 of (Tok.OPTION(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDOPTION strm = (case (lex(strm))
 of (Tok.ENDOPTION, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchTEMPLATE strm = (case (lex(strm))
 of (Tok.TEMPLATE(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchENDTEMPLATE strm = (case (lex(strm))
 of (Tok.ENDTEMPLATE, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))
fun matchBLOCK strm = (case (lex(strm))
 of (Tok.BLOCK(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchSTART strm = (case (lex(strm))
 of (Tok.START(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchVOID strm = (case (lex(strm))
 of (Tok.VOID(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchEND strm = (case (lex(strm))
 of (Tok.END(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchRAW strm = (case (lex(strm))
 of (Tok.RAW(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchSPACE strm = (case (lex(strm))
 of (Tok.SPACE(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchDATA strm = (case (lex(strm))
 of (Tok.DATA(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchFOREIGN_DATA strm = (case (lex(strm))
 of (Tok.FOREIGN_DATA(x), span, strm') => (x, span, strm')
  | _ => fail()
(* end case *))
fun matchEOF strm = (case (lex(strm))
 of (Tok.EOF, span, strm') => ((), span, strm')
  | _ => fail()
(* end case *))


val (document_NT) = 
let
fun gap_NT (strm) = let
      fun gap_PROD_1_SUBRULE_1_NT (strm) = let
            val (SPACE_RES, SPACE_SPAN, strm') = matchSPACE(strm)
            val FULL_SPAN = (#1(SPACE_SPAN), #2(SPACE_SPAN))
            in
              ((SPACE_RES), FULL_SPAN, strm')
            end
      fun gap_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.SPACE(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SPACE_RES, SPACE_SPAN, strm') = EBNF.closure(gap_PROD_1_SUBRULE_1_PRED, gap_PROD_1_SUBRULE_1_NT, strm)
      val FULL_SPAN = (#1(SPACE_SPAN), #2(SPACE_SPAN))
      in
        (UserCode.gap_PROD_1_ACT (SPACE_RES, SPACE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
fun raw_text_NT (strm) = let
      fun raw_text_PROD_1_SUBRULE_1_NT (strm) = let
            val (RAW_RES, RAW_SPAN, strm') = matchRAW(strm)
            val FULL_SPAN = (#1(RAW_SPAN), #2(RAW_SPAN))
            in
              ((RAW_RES), FULL_SPAN, strm')
            end
      fun raw_text_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.RAW(_), _, strm') => true
              | _ => false
            (* end case *))
      val (RAW_RES, RAW_SPAN, strm') = EBNF.closure(raw_text_PROD_1_SUBRULE_1_PRED, raw_text_PROD_1_SUBRULE_1_NT, strm)
      val FULL_SPAN = (#1(RAW_SPAN), #2(RAW_SPAN))
      in
        (UserCode.raw_text_PROD_1_ACT (RAW_RES, RAW_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
fun script_NT (strm) = let
      val (SCRIPT_RES, SCRIPT_SPAN, strm') = matchSCRIPT(strm)
      val (raw_text_RES, raw_text_SPAN, strm') = raw_text_NT(strm')
      val (ENDSCRIPT_RES, ENDSCRIPT_SPAN, strm') = matchENDSCRIPT(strm')
      val FULL_SPAN = (#1(SCRIPT_SPAN), #2(ENDSCRIPT_SPAN))
      in
        (UserCode.script_PROD_1_ACT (SCRIPT_RES, raw_text_RES, ENDSCRIPT_RES, SCRIPT_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), ENDSCRIPT_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
fun fallback_NT (strm) = let
      fun fallback_PROD_1 (strm) = let
            val (META_RES, META_SPAN, strm') = matchMETA(strm)
            val FULL_SPAN = (#1(META_SPAN), #2(META_SPAN))
            in
              (UserCode.fallback_PROD_1_ACT (META_RES, META_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun fallback_PROD_2 (strm) = let
            val (LINK_RES, LINK_SPAN, strm') = matchLINK(strm)
            val FULL_SPAN = (#1(LINK_SPAN), #2(LINK_SPAN))
            in
              (UserCode.fallback_PROD_2_ACT (LINK_RES, LINK_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun fallback_PROD_3 (strm) = let
            val (STYLE_RES, STYLE_SPAN, strm') = matchSTYLE(strm)
            val (raw_text_RES, raw_text_SPAN, strm') = raw_text_NT(strm')
            val (ENDSTYLE_RES, ENDSTYLE_SPAN, strm') = matchENDSTYLE(strm')
            val FULL_SPAN = (#1(STYLE_SPAN), #2(ENDSTYLE_SPAN))
            in
              (UserCode.fallback_PROD_3_ACT (STYLE_RES, ENDSTYLE_RES, raw_text_RES, STYLE_SPAN : (Lex.pos * Lex.pos), ENDSTYLE_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.STYLE(_), _, strm') => fallback_PROD_3(strm)
          | (Tok.META(_), _, strm') => fallback_PROD_1(strm)
          | (Tok.LINK(_), _, strm') => fallback_PROD_2(strm)
          | _ => fail()
        (* end case *))
      end
fun flow_NT (strm) = let
      fun flow_PROD_1 (strm) = let
            val (HR_RES, HR_SPAN, strm') = matchHR(strm)
            val FULL_SPAN = (#1(HR_SPAN), #2(HR_SPAN))
            in
              (UserCode.flow_PROD_1_ACT (HR_RES, HR_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun flow_PROD_2 (strm) = let
            val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
            val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
            in
              (UserCode.flow_PROD_2_ACT (non_hr_RES, non_hr_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.TITLE(_), _, strm') => flow_PROD_2(strm)
          | (Tok.META(_), _, strm') => flow_PROD_2(strm)
          | (Tok.LINK(_), _, strm') => flow_PROD_2(strm)
          | (Tok.STYLE(_), _, strm') => flow_PROD_2(strm)
          | (Tok.SCRIPT(_), _, strm') => flow_PROD_2(strm)
          | (Tok.NOSCRIPT(_), _, strm') => flow_PROD_2(strm)
          | (Tok.STARTP(_), _, strm') => flow_PROD_2(strm)
          | (Tok.DIV(_), _, strm') => flow_PROD_2(strm)
          | (Tok.RUBY(_), _, strm') => flow_PROD_2(strm)
          | (Tok.UL(_), _, strm') => flow_PROD_2(strm)
          | (Tok.DL(_), _, strm') => flow_PROD_2(strm)
          | (Tok.PICTURE(_), _, strm') => flow_PROD_2(strm)
          | (Tok.IMG(_), _, strm') => flow_PROD_2(strm)
          | (Tok.SOURCE(_), _, strm') => flow_PROD_2(strm)
          | (Tok.BASE(_), _, strm') => flow_PROD_2(strm)
          | (Tok.TEXTAREA(_), _, strm') => flow_PROD_2(strm)
          | (Tok.IFRAME(_), _, strm') => flow_PROD_2(strm)
          | (Tok.OL(_), _, strm') => flow_PROD_2(strm)
          | (Tok.MENU(_), _, strm') => flow_PROD_2(strm)
          | (Tok.TABLE(_), _, strm') => flow_PROD_2(strm)
          | (Tok.SELECT(_), _, strm') => flow_PROD_2(strm)
          | (Tok.DATALIST(_), _, strm') => flow_PROD_2(strm)
          | (Tok.TEMPLATE(_), _, strm') => flow_PROD_2(strm)
          | (Tok.BLOCK(_), _, strm') => flow_PROD_2(strm)
          | (Tok.START(_), _, strm') => flow_PROD_2(strm)
          | (Tok.VOID(_), _, strm') => flow_PROD_2(strm)
          | (Tok.SPACE(_), _, strm') => flow_PROD_2(strm)
          | (Tok.DATA(_), _, strm') => flow_PROD_2(strm)
          | (Tok.FOREIGN_DATA(_), _, strm') => flow_PROD_2(strm)
          | (Tok.HR(_), _, strm') => flow_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and non_hr_NT (strm) = let
      fun non_hr_PROD_1 (strm) = let
            val (content_RES, content_SPAN, strm') = content_NT(strm)
            val FULL_SPAN = (#1(content_SPAN), #2(content_SPAN))
            in
              (UserCode.non_hr_PROD_1_ACT (content_RES, content_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun non_hr_PROD_2 (strm) = let
            val (extra_RES, extra_SPAN, strm') = extra_NT(strm)
            val FULL_SPAN = (#1(extra_SPAN), #2(extra_SPAN))
            in
              (UserCode.non_hr_PROD_2_ACT (extra_RES, extra_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.TITLE(_), _, strm') => non_hr_PROD_2(strm)
          | (Tok.META(_), _, strm') => non_hr_PROD_2(strm)
          | (Tok.LINK(_), _, strm') => non_hr_PROD_2(strm)
          | (Tok.STYLE(_), _, strm') => non_hr_PROD_2(strm)
          | (Tok.SCRIPT(_), _, strm') => non_hr_PROD_2(strm)
          | (Tok.NOSCRIPT(_), _, strm') => non_hr_PROD_2(strm)
          | (Tok.BASE(_), _, strm') => non_hr_PROD_2(strm)
          | (Tok.TEMPLATE(_), _, strm') => non_hr_PROD_2(strm)
          | (Tok.SPACE(_), _, strm') => non_hr_PROD_2(strm)
          | (Tok.STARTP(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.DIV(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.RUBY(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.UL(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.DL(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.PICTURE(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.IMG(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.SOURCE(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.TEXTAREA(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.IFRAME(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.OL(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.MENU(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.TABLE(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.SELECT(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.DATALIST(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.BLOCK(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.START(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.VOID(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.DATA(_), _, strm') => non_hr_PROD_1(strm)
          | (Tok.FOREIGN_DATA(_), _, strm') => non_hr_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and extra_NT (strm) = let
      fun extra_PROD_1 (strm) = let
            val (SPACE_RES, SPACE_SPAN, strm') = matchSPACE(strm)
            val FULL_SPAN = (#1(SPACE_SPAN), #2(SPACE_SPAN))
            in
              (UserCode.extra_PROD_1_ACT (SPACE_RES, SPACE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun extra_PROD_2 (strm) = let
            val (shared_metadata_RES, shared_metadata_SPAN, strm') = shared_metadata_NT(strm)
            val FULL_SPAN = (#1(shared_metadata_SPAN), #2(shared_metadata_SPAN))
            in
              (UserCode.extra_PROD_2_ACT (shared_metadata_RES, shared_metadata_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun extra_PROD_3 (strm) = let
            val (NOSCRIPT_RES, NOSCRIPT_SPAN, strm') = matchNOSCRIPT(strm)
            fun extra_PROD_3_SUBRULE_1_NT (strm) = let
                  val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
                  val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
                  in
                    ((non_hr_RES), FULL_SPAN, strm')
                  end
            fun extra_PROD_3_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (non_hr_RES, non_hr_SPAN, strm') = EBNF.closure(extra_PROD_3_SUBRULE_1_PRED, extra_PROD_3_SUBRULE_1_NT, strm')
            val (options_RES, options_SPAN, strm') = options_NT(strm')
            val (ENDNOSCRIPT_RES, ENDNOSCRIPT_SPAN, strm') = matchENDNOSCRIPT(strm')
            val FULL_SPAN = (#1(NOSCRIPT_SPAN), #2(ENDNOSCRIPT_SPAN))
            in
              (UserCode.extra_PROD_3_ACT (ENDNOSCRIPT_RES, non_hr_RES, NOSCRIPT_RES, options_RES, ENDNOSCRIPT_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), NOSCRIPT_SPAN : (Lex.pos * Lex.pos), options_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.NOSCRIPT(_), _, strm') => extra_PROD_3(strm)
          | (Tok.SPACE(_), _, strm') => extra_PROD_1(strm)
          | (Tok.TITLE(_), _, strm') => extra_PROD_2(strm)
          | (Tok.META(_), _, strm') => extra_PROD_2(strm)
          | (Tok.LINK(_), _, strm') => extra_PROD_2(strm)
          | (Tok.STYLE(_), _, strm') => extra_PROD_2(strm)
          | (Tok.SCRIPT(_), _, strm') => extra_PROD_2(strm)
          | (Tok.BASE(_), _, strm') => extra_PROD_2(strm)
          | (Tok.TEMPLATE(_), _, strm') => extra_PROD_2(strm)
          | _ => fail()
        (* end case *))
      end
and options_NT (strm) = let
      fun options_PROD_1_SUBRULE_1_NT (strm) = let
            val (choice_RES, choice_SPAN, strm') = choice_NT(strm)
            val FULL_SPAN = (#1(choice_SPAN), #2(choice_SPAN))
            in
              ((choice_RES), FULL_SPAN, strm')
            end
      fun options_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.OPTION(_), _, strm') => true
              | _ => false
            (* end case *))
      val (choice_RES, choice_SPAN, strm') = EBNF.closure(options_PROD_1_SUBRULE_1_PRED, options_PROD_1_SUBRULE_1_NT, strm)
      fun options_PROD_1_SUBRULE_2_NT (strm) = let
            val (optgroup_RES, optgroup_SPAN, strm') = optgroup_NT(strm)
            val FULL_SPAN = (#1(optgroup_SPAN), #2(optgroup_SPAN))
            in
              ((optgroup_RES), FULL_SPAN, strm')
            end
      fun options_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.HR(_), _, strm') => true
              | (Tok.OPTGROUP(_), _, strm') => true
              | _ => false
            (* end case *))
      val (optgroup_RES, optgroup_SPAN, strm') = EBNF.closure(options_PROD_1_SUBRULE_2_PRED, options_PROD_1_SUBRULE_2_NT, strm')
      val FULL_SPAN = (#1(choice_SPAN), #2(optgroup_SPAN))
      in
        (UserCode.options_PROD_1_ACT (optgroup_RES, choice_RES, optgroup_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and optgroup_NT (strm) = let
      fun optgroup_PROD_1 (strm) = let
            val (option_group_RES, option_group_SPAN, strm') = option_group_NT(strm)
            val FULL_SPAN = (#1(option_group_SPAN), #2(option_group_SPAN))
            in
              (UserCode.optgroup_PROD_1_ACT (option_group_RES, option_group_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun optgroup_PROD_2 (strm) = let
            val (HR_RES, HR_SPAN, strm') = matchHR(strm)
            fun optgroup_PROD_2_SUBRULE_1_NT (strm) = let
                  val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
                  val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
                  in
                    ((non_hr_RES), FULL_SPAN, strm')
                  end
            fun optgroup_PROD_2_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (non_hr_RES, non_hr_SPAN, strm') = EBNF.closure(optgroup_PROD_2_SUBRULE_1_PRED, optgroup_PROD_2_SUBRULE_1_NT, strm')
            fun optgroup_PROD_2_SUBRULE_2_NT (strm) = let
                  val (choice_RES, choice_SPAN, strm') = choice_NT(strm)
                  val FULL_SPAN = (#1(choice_SPAN), #2(choice_SPAN))
                  in
                    ((choice_RES), FULL_SPAN, strm')
                  end
            fun optgroup_PROD_2_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.OPTION(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (choice_RES, choice_SPAN, strm') = EBNF.closure(optgroup_PROD_2_SUBRULE_2_PRED, optgroup_PROD_2_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(HR_SPAN), #2(choice_SPAN))
            in
              (UserCode.optgroup_PROD_2_ACT (HR_RES, non_hr_RES, choice_RES, HR_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.HR(_), _, strm') => optgroup_PROD_2(strm)
          | (Tok.OPTGROUP(_), _, strm') => optgroup_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and choice_NT (strm) = let
      val (OPTION_RES, OPTION_SPAN, strm') = matchOPTION(strm)
      fun choice_PROD_1_SUBRULE_1_NT (strm) = let
            val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
            val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
            in
              ((non_hr_RES), FULL_SPAN, strm')
            end
      fun choice_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.TITLE(_), _, strm') => true
              | (Tok.META(_), _, strm') => true
              | (Tok.LINK(_), _, strm') => true
              | (Tok.STYLE(_), _, strm') => true
              | (Tok.SCRIPT(_), _, strm') => true
              | (Tok.NOSCRIPT(_), _, strm') => true
              | (Tok.STARTP(_), _, strm') => true
              | (Tok.DIV(_), _, strm') => true
              | (Tok.RUBY(_), _, strm') => true
              | (Tok.UL(_), _, strm') => true
              | (Tok.DL(_), _, strm') => true
              | (Tok.PICTURE(_), _, strm') => true
              | (Tok.IMG(_), _, strm') => true
              | (Tok.SOURCE(_), _, strm') => true
              | (Tok.BASE(_), _, strm') => true
              | (Tok.TEXTAREA(_), _, strm') => true
              | (Tok.IFRAME(_), _, strm') => true
              | (Tok.OL(_), _, strm') => true
              | (Tok.MENU(_), _, strm') => true
              | (Tok.TABLE(_), _, strm') => true
              | (Tok.SELECT(_), _, strm') => true
              | (Tok.DATALIST(_), _, strm') => true
              | (Tok.TEMPLATE(_), _, strm') => true
              | (Tok.BLOCK(_), _, strm') => true
              | (Tok.START(_), _, strm') => true
              | (Tok.VOID(_), _, strm') => true
              | (Tok.SPACE(_), _, strm') => true
              | (Tok.DATA(_), _, strm') => true
              | (Tok.FOREIGN_DATA(_), _, strm') => true
              | _ => false
            (* end case *))
      val (non_hr_RES, non_hr_SPAN, strm') = EBNF.closure(choice_PROD_1_SUBRULE_1_PRED, choice_PROD_1_SUBRULE_1_NT, strm')
      fun choice_PROD_1_SUBRULE_2_NT (strm) = let
            val (ENDOPTION_RES, ENDOPTION_SPAN, strm') = matchENDOPTION(strm)
            fun choice_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_NT (strm) = let
                  val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
                  val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
                  in
                    ((non_hr_RES), FULL_SPAN, strm')
                  end
            fun choice_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (non_hr_RES, non_hr_SPAN, strm') = EBNF.closure(choice_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_PRED, choice_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_NT, strm')
            val FULL_SPAN = (#1(ENDOPTION_SPAN), #2(non_hr_SPAN))
            in
              (UserCode.choice_PROD_1_SUBRULE_2_PROD_1_ACT (OPTION_RES, non_hr_RES, ENDOPTION_RES, OPTION_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), ENDOPTION_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun choice_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.ENDOPTION, _, strm') => true
              | _ => false
            (* end case *))
      val (SR_RES, SR_SPAN, strm') = EBNF.optional(choice_PROD_1_SUBRULE_2_PRED, choice_PROD_1_SUBRULE_2_NT, strm')
      val FULL_SPAN = (#1(OPTION_SPAN), #2(SR_SPAN))
      in
        (UserCode.choice_PROD_1_ACT (SR_RES, OPTION_RES, non_hr_RES, SR_SPAN : (Lex.pos * Lex.pos), OPTION_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and option_group_NT (strm) = let
      val (OPTGROUP_RES, OPTGROUP_SPAN, strm') = matchOPTGROUP(strm)
      fun option_group_PROD_1_SUBRULE_1_NT (strm) = let
            val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
            val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
            in
              ((non_hr_RES), FULL_SPAN, strm')
            end
      fun option_group_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.TITLE(_), _, strm') => true
              | (Tok.META(_), _, strm') => true
              | (Tok.LINK(_), _, strm') => true
              | (Tok.STYLE(_), _, strm') => true
              | (Tok.SCRIPT(_), _, strm') => true
              | (Tok.NOSCRIPT(_), _, strm') => true
              | (Tok.STARTP(_), _, strm') => true
              | (Tok.DIV(_), _, strm') => true
              | (Tok.RUBY(_), _, strm') => true
              | (Tok.UL(_), _, strm') => true
              | (Tok.DL(_), _, strm') => true
              | (Tok.PICTURE(_), _, strm') => true
              | (Tok.IMG(_), _, strm') => true
              | (Tok.SOURCE(_), _, strm') => true
              | (Tok.BASE(_), _, strm') => true
              | (Tok.TEXTAREA(_), _, strm') => true
              | (Tok.IFRAME(_), _, strm') => true
              | (Tok.OL(_), _, strm') => true
              | (Tok.MENU(_), _, strm') => true
              | (Tok.TABLE(_), _, strm') => true
              | (Tok.SELECT(_), _, strm') => true
              | (Tok.DATALIST(_), _, strm') => true
              | (Tok.TEMPLATE(_), _, strm') => true
              | (Tok.BLOCK(_), _, strm') => true
              | (Tok.START(_), _, strm') => true
              | (Tok.VOID(_), _, strm') => true
              | (Tok.SPACE(_), _, strm') => true
              | (Tok.DATA(_), _, strm') => true
              | (Tok.FOREIGN_DATA(_), _, strm') => true
              | _ => false
            (* end case *))
      val (non_hr_RES, non_hr_SPAN, strm') = EBNF.closure(option_group_PROD_1_SUBRULE_1_PRED, option_group_PROD_1_SUBRULE_1_NT, strm')
      fun option_group_PROD_1_SUBRULE_2_NT (strm) = let
            val (choice_RES, choice_SPAN, strm') = choice_NT(strm)
            val FULL_SPAN = (#1(choice_SPAN), #2(choice_SPAN))
            in
              ((choice_RES), FULL_SPAN, strm')
            end
      fun option_group_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.OPTION(_), _, strm') => true
              | _ => false
            (* end case *))
      val (choice_RES, choice_SPAN, strm') = EBNF.closure(option_group_PROD_1_SUBRULE_2_PRED, option_group_PROD_1_SUBRULE_2_NT, strm')
      fun option_group_PROD_1_SUBRULE_3_NT (strm) = let
            val (ENDOPTGROUP_RES, ENDOPTGROUP_SPAN, strm') = matchENDOPTGROUP(strm)
            fun option_group_PROD_1_SUBRULE_3_PROD_1_SUBRULE_1_NT (strm) = let
                  val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
                  val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
                  in
                    ((non_hr_RES), FULL_SPAN, strm')
                  end
            fun option_group_PROD_1_SUBRULE_3_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (non_hr_RES, non_hr_SPAN, strm') = EBNF.closure(option_group_PROD_1_SUBRULE_3_PROD_1_SUBRULE_1_PRED, option_group_PROD_1_SUBRULE_3_PROD_1_SUBRULE_1_NT, strm')
            fun option_group_PROD_1_SUBRULE_3_PROD_1_SUBRULE_2_NT (strm) = let
                  val (choice_RES, choice_SPAN, strm') = choice_NT(strm)
                  val FULL_SPAN = (#1(choice_SPAN), #2(choice_SPAN))
                  in
                    ((choice_RES), FULL_SPAN, strm')
                  end
            fun option_group_PROD_1_SUBRULE_3_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.OPTION(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (choice_RES, choice_SPAN, strm') = EBNF.closure(option_group_PROD_1_SUBRULE_3_PROD_1_SUBRULE_2_PRED, option_group_PROD_1_SUBRULE_3_PROD_1_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(ENDOPTGROUP_SPAN), #2(choice_SPAN))
            in
              (UserCode.option_group_PROD_1_SUBRULE_3_PROD_1_ACT (OPTGROUP_RES, non_hr_RES, choice_RES, ENDOPTGROUP_RES, OPTGROUP_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), ENDOPTGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun option_group_PROD_1_SUBRULE_3_PRED (strm) = (case (lex(strm))
             of (Tok.ENDOPTGROUP, _, strm') => true
              | _ => false
            (* end case *))
      val (SR_RES, SR_SPAN, strm') = EBNF.optional(option_group_PROD_1_SUBRULE_3_PRED, option_group_PROD_1_SUBRULE_3_NT, strm')
      val FULL_SPAN = (#1(OPTGROUP_SPAN), #2(SR_SPAN))
      in
        (UserCode.option_group_PROD_1_ACT (SR_RES, OPTGROUP_RES, non_hr_RES, choice_RES, SR_SPAN : (Lex.pos * Lex.pos), OPTGROUP_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and shared_metadata_NT (strm) = let
      fun shared_metadata_PROD_1 (strm) = let
            val (TITLE_RES, TITLE_SPAN, strm') = matchTITLE(strm)
            val (raw_text_RES, raw_text_SPAN, strm') = raw_text_NT(strm')
            val (ENDTITLE_RES, ENDTITLE_SPAN, strm') = matchENDTITLE(strm')
            val FULL_SPAN = (#1(TITLE_SPAN), #2(ENDTITLE_SPAN))
            in
              (UserCode.shared_metadata_PROD_1_ACT (TITLE_RES, ENDTITLE_RES, raw_text_RES, TITLE_SPAN : (Lex.pos * Lex.pos), ENDTITLE_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun shared_metadata_PROD_2 (strm) = let
            val (BASE_RES, BASE_SPAN, strm') = matchBASE(strm)
            val FULL_SPAN = (#1(BASE_SPAN), #2(BASE_SPAN))
            in
              (UserCode.shared_metadata_PROD_2_ACT (BASE_RES, BASE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun shared_metadata_PROD_3 (strm) = let
            val (template_RES, template_SPAN, strm') = template_NT(strm)
            val FULL_SPAN = (#1(template_SPAN), #2(template_SPAN))
            in
              (UserCode.shared_metadata_PROD_3_ACT (template_RES, template_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun shared_metadata_PROD_4 (strm) = let
            val (fallback_RES, fallback_SPAN, strm') = fallback_NT(strm)
            val FULL_SPAN = (#1(fallback_SPAN), #2(fallback_SPAN))
            in
              (UserCode.shared_metadata_PROD_4_ACT (fallback_RES, fallback_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun shared_metadata_PROD_5 (strm) = let
            val (script_RES, script_SPAN, strm') = script_NT(strm)
            val FULL_SPAN = (#1(script_SPAN), #2(script_SPAN))
            in
              (UserCode.shared_metadata_PROD_5_ACT (script_RES, script_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.SCRIPT(_), _, strm') => shared_metadata_PROD_5(strm)
          | (Tok.TEMPLATE(_), _, strm') => shared_metadata_PROD_3(strm)
          | (Tok.TITLE(_), _, strm') => shared_metadata_PROD_1(strm)
          | (Tok.BASE(_), _, strm') => shared_metadata_PROD_2(strm)
          | (Tok.META(_), _, strm') => shared_metadata_PROD_4(strm)
          | (Tok.LINK(_), _, strm') => shared_metadata_PROD_4(strm)
          | (Tok.STYLE(_), _, strm') => shared_metadata_PROD_4(strm)
          | _ => fail()
        (* end case *))
      end
and template_NT (strm) = let
      val (TEMPLATE_RES, TEMPLATE_SPAN, strm') = matchTEMPLATE(strm)
      fun template_PROD_1_SUBRULE_1_NT (strm) = let
            val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
            val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
            in
              ((flow_RES), FULL_SPAN, strm')
            end
      fun template_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.TITLE(_), _, strm') => true
              | (Tok.META(_), _, strm') => true
              | (Tok.LINK(_), _, strm') => true
              | (Tok.STYLE(_), _, strm') => true
              | (Tok.SCRIPT(_), _, strm') => true
              | (Tok.NOSCRIPT(_), _, strm') => true
              | (Tok.STARTP(_), _, strm') => true
              | (Tok.DIV(_), _, strm') => true
              | (Tok.RUBY(_), _, strm') => true
              | (Tok.UL(_), _, strm') => true
              | (Tok.DL(_), _, strm') => true
              | (Tok.PICTURE(_), _, strm') => true
              | (Tok.IMG(_), _, strm') => true
              | (Tok.SOURCE(_), _, strm') => true
              | (Tok.BASE(_), _, strm') => true
              | (Tok.HR(_), _, strm') => true
              | (Tok.TEXTAREA(_), _, strm') => true
              | (Tok.IFRAME(_), _, strm') => true
              | (Tok.OL(_), _, strm') => true
              | (Tok.MENU(_), _, strm') => true
              | (Tok.TABLE(_), _, strm') => true
              | (Tok.SELECT(_), _, strm') => true
              | (Tok.DATALIST(_), _, strm') => true
              | (Tok.TEMPLATE(_), _, strm') => true
              | (Tok.BLOCK(_), _, strm') => true
              | (Tok.START(_), _, strm') => true
              | (Tok.VOID(_), _, strm') => true
              | (Tok.SPACE(_), _, strm') => true
              | (Tok.DATA(_), _, strm') => true
              | (Tok.FOREIGN_DATA(_), _, strm') => true
              | _ => false
            (* end case *))
      val (flow_RES, flow_SPAN, strm') = EBNF.closure(template_PROD_1_SUBRULE_1_PRED, template_PROD_1_SUBRULE_1_NT, strm')
      val (template_parts_RES, template_parts_SPAN, strm') = template_parts_NT(strm')
      val (ENDTEMPLATE_RES, ENDTEMPLATE_SPAN, strm') = matchENDTEMPLATE(strm')
      val FULL_SPAN = (#1(TEMPLATE_SPAN), #2(ENDTEMPLATE_SPAN))
      in
        (UserCode.template_PROD_1_ACT (TEMPLATE_RES, flow_RES, template_parts_RES, ENDTEMPLATE_RES, TEMPLATE_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), template_parts_SPAN : (Lex.pos * Lex.pos), ENDTEMPLATE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and template_parts_NT (strm) = let
      fun template_parts_PROD_1 (strm) = let
            fun template_parts_PROD_1_SUBRULE_1_NT (strm) = let
                  val (item_RES, item_SPAN, strm') = item_NT(strm)
                  val FULL_SPAN = (#1(item_SPAN), #2(item_SPAN))
                  in
                    ((item_RES), FULL_SPAN, strm')
                  end
            fun template_parts_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.LI(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (item_RES, item_SPAN, strm') = EBNF.posclos(template_parts_PROD_1_SUBRULE_1_PRED, template_parts_PROD_1_SUBRULE_1_NT, strm)
            val FULL_SPAN = (#1(item_SPAN), #2(item_SPAN))
            in
              (UserCode.template_parts_PROD_1_ACT (item_RES, item_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun template_parts_PROD_2 (strm) = let
            fun template_parts_PROD_2_SUBRULE_1_NT (strm) = let
                  val (template_definition_RES, template_definition_SPAN, strm') = template_definition_NT(strm)
                  val FULL_SPAN = (#1(template_definition_SPAN),
                    #2(template_definition_SPAN))
                  in
                    ((template_definition_RES), FULL_SPAN, strm')
                  end
            fun template_parts_PROD_2_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.DT(_), _, strm') => true
                    | (Tok.DD(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (template_definition_RES, template_definition_SPAN, strm') = EBNF.posclos(template_parts_PROD_2_SUBRULE_1_PRED, template_parts_PROD_2_SUBRULE_1_NT, strm)
            val FULL_SPAN = (#1(template_definition_SPAN),
              #2(template_definition_SPAN))
            in
              (UserCode.template_parts_PROD_2_ACT (template_definition_RES, template_definition_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun template_parts_PROD_3 (strm) = let
            fun template_parts_PROD_3_SUBRULE_1_NT (strm) = let
                  val (annotation_RES, annotation_SPAN, strm') = annotation_NT(strm)
                  val FULL_SPAN = (#1(annotation_SPAN), #2(annotation_SPAN))
                  in
                    ((annotation_RES), FULL_SPAN, strm')
                  end
            fun template_parts_PROD_3_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.RT(_), _, strm') => true
                    | (Tok.RP(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (annotation_RES, annotation_SPAN, strm') = EBNF.posclos(template_parts_PROD_3_SUBRULE_1_PRED, template_parts_PROD_3_SUBRULE_1_NT, strm)
            val FULL_SPAN = (#1(annotation_SPAN), #2(annotation_SPAN))
            in
              (UserCode.template_parts_PROD_3_ACT (annotation_RES, annotation_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun template_parts_PROD_4 (strm) = let
            fun template_parts_PROD_4_SUBRULE_1_NT (strm) = let
                  val (choice_RES, choice_SPAN, strm') = choice_NT(strm)
                  val FULL_SPAN = (#1(choice_SPAN), #2(choice_SPAN))
                  in
                    ((choice_RES), FULL_SPAN, strm')
                  end
            fun template_parts_PROD_4_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.OPTION(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (choice_RES, choice_SPAN, strm') = EBNF.posclos(template_parts_PROD_4_SUBRULE_1_PRED, template_parts_PROD_4_SUBRULE_1_NT, strm)
            fun template_parts_PROD_4_SUBRULE_2_NT (strm) = let
                  val (optgroup_RES, optgroup_SPAN, strm') = optgroup_NT(strm)
                  val FULL_SPAN = (#1(optgroup_SPAN), #2(optgroup_SPAN))
                  in
                    ((optgroup_RES), FULL_SPAN, strm')
                  end
            fun template_parts_PROD_4_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.HR(_), _, strm') => true
                    | (Tok.OPTGROUP(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (optgroup_RES, optgroup_SPAN, strm') = EBNF.closure(template_parts_PROD_4_SUBRULE_2_PRED, template_parts_PROD_4_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(choice_SPAN), #2(optgroup_SPAN))
            in
              (UserCode.template_parts_PROD_4_ACT (optgroup_RES, choice_RES, optgroup_SPAN : (Lex.pos * Lex.pos), choice_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun template_parts_PROD_5 (strm) = let
            val (option_group_RES, option_group_SPAN, strm') = option_group_NT(strm)
            fun template_parts_PROD_5_SUBRULE_1_NT (strm) = let
                  val (optgroup_RES, optgroup_SPAN, strm') = optgroup_NT(strm)
                  val FULL_SPAN = (#1(optgroup_SPAN), #2(optgroup_SPAN))
                  in
                    ((optgroup_RES), FULL_SPAN, strm')
                  end
            fun template_parts_PROD_5_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.HR(_), _, strm') => true
                    | (Tok.OPTGROUP(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (optgroup_RES, optgroup_SPAN, strm') = EBNF.closure(template_parts_PROD_5_SUBRULE_1_PRED, template_parts_PROD_5_SUBRULE_1_NT, strm')
            val FULL_SPAN = (#1(option_group_SPAN), #2(optgroup_SPAN))
            in
              (UserCode.template_parts_PROD_5_ACT (option_group_RES, optgroup_RES, option_group_SPAN : (Lex.pos * Lex.pos), optgroup_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun template_parts_PROD_6 (strm) = let
            fun template_parts_PROD_6_SUBRULE_1_NT (strm) = let
                  val (cell_RES, cell_SPAN, strm') = cell_NT(strm)
                  val FULL_SPAN = (#1(cell_SPAN), #2(cell_SPAN))
                  in
                    ((cell_RES), FULL_SPAN, strm')
                  end
            fun template_parts_PROD_6_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TH(_), _, strm') => true
                    | (Tok.TD(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (cell_RES, cell_SPAN, strm') = EBNF.posclos(template_parts_PROD_6_SUBRULE_1_PRED, template_parts_PROD_6_SUBRULE_1_NT, strm)
            val FULL_SPAN = (#1(cell_SPAN), #2(cell_SPAN))
            in
              (UserCode.template_parts_PROD_6_ACT (cell_RES, cell_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun template_parts_PROD_7 (strm) = let
            val (table_contents_RES, table_contents_SPAN, strm') = table_contents_NT(strm)
            val FULL_SPAN = (#1(table_contents_SPAN), #2(table_contents_SPAN))
            in
              (UserCode.template_parts_PROD_7_ACT (table_contents_RES, table_contents_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.COL(_), _, strm') => template_parts_PROD_7(strm)
          | (Tok.CAPTION(_), _, strm') => template_parts_PROD_7(strm)
          | (Tok.COLGROUP(_), _, strm') => template_parts_PROD_7(strm)
          | (Tok.THEAD(_), _, strm') => template_parts_PROD_7(strm)
          | (Tok.TBODY(_), _, strm') => template_parts_PROD_7(strm)
          | (Tok.TFOOT(_), _, strm') => template_parts_PROD_7(strm)
          | (Tok.TR(_), _, strm') => template_parts_PROD_7(strm)
          | (Tok.ENDTEMPLATE, _, strm') => template_parts_PROD_7(strm)
          | (Tok.OPTGROUP(_), _, strm') => template_parts_PROD_5(strm)
          | (Tok.RT(_), _, strm') => template_parts_PROD_3(strm)
          | (Tok.RP(_), _, strm') => template_parts_PROD_3(strm)
          | (Tok.LI(_), _, strm') => template_parts_PROD_1(strm)
          | (Tok.DT(_), _, strm') => template_parts_PROD_2(strm)
          | (Tok.DD(_), _, strm') => template_parts_PROD_2(strm)
          | (Tok.OPTION(_), _, strm') => template_parts_PROD_4(strm)
          | (Tok.TH(_), _, strm') => template_parts_PROD_6(strm)
          | (Tok.TD(_), _, strm') => template_parts_PROD_6(strm)
          | _ => fail()
        (* end case *))
      end
and table_contents_NT (strm) = let
      fun table_contents_PROD_1_SUBRULE_1_NT (strm) = let
            val (CAPTION_RES, CAPTION_SPAN, strm') = matchCAPTION(strm)
            fun table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_1_NT (strm) = let
                  
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_1_PRED, table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_1_NT, strm')
            fun table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_2_NT (strm) = let
                  
                  val (ENDCAPTION_RES, ENDCAPTION_SPAN, strm') = matchENDCAPTION(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
                  val FULL_SPAN = (#1(ENDCAPTION_SPAN), #2(supports_SPAN))
                  in
                    (UserCode.table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_2_PROD_1_ACT (gap_RES, flow_RES, CAPTION_RES, ENDCAPTION_RES, supports_RES, gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), CAPTION_SPAN : (Lex.pos * Lex.pos), ENDCAPTION_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDCAPTION, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_2_PRED, table_contents_PROD_1_SUBRULE_1_PROD_1_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(CAPTION_SPAN), #2(SR_SPAN))
            in
              (UserCode.table_contents_PROD_1_SUBRULE_1_PROD_1_ACT (SR_RES, flow_RES, CAPTION_RES, SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), CAPTION_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun table_contents_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.CAPTION(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR1_RES, SR1_SPAN, strm') = EBNF.optional(table_contents_PROD_1_SUBRULE_1_PRED, table_contents_PROD_1_SUBRULE_1_NT, strm)
      fun table_contents_PROD_1_SUBRULE_2_NT (strm) = let
            val (COL_RES, COL_SPAN, strm') = matchCOL(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(COL_SPAN), #2(gap_SPAN))
            in
              (UserCode.table_contents_PROD_1_SUBRULE_2_PROD_1_ACT (COL_RES, SR1_RES, gap_RES, COL_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun table_contents_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.COL(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR2_RES, SR2_SPAN, strm') = EBNF.closure(table_contents_PROD_1_SUBRULE_2_PRED, table_contents_PROD_1_SUBRULE_2_NT, strm')
      fun table_contents_PROD_1_SUBRULE_3_NT (strm) = let
            val (columns_RES, columns_SPAN, strm') = columns_NT(strm)
            val FULL_SPAN = (#1(columns_SPAN), #2(columns_SPAN))
            in
              ((columns_RES), FULL_SPAN, strm')
            end
      fun table_contents_PROD_1_SUBRULE_3_PRED (strm) = (case (lex(strm))
             of (Tok.COLGROUP(_), _, strm') => true
              | _ => false
            (* end case *))
      val (columns_RES, columns_SPAN, strm') = EBNF.closure(table_contents_PROD_1_SUBRULE_3_PRED, table_contents_PROD_1_SUBRULE_3_NT, strm')
      val (table_head_RES, table_head_SPAN, strm') = table_head_NT(strm')
      fun table_contents_PROD_1_SUBRULE_4_NT (strm) = let
            val (TBODY_RES, TBODY_SPAN, strm') = matchTBODY(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (row_group_RES, row_group_SPAN, strm') = row_group_NT(strm')
            fun table_contents_PROD_1_SUBRULE_4_PROD_1_SUBRULE_1_NT (strm) = let
                  
                  val (ENDTBODY_RES, ENDTBODY_SPAN, strm') = matchENDTBODY(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
                  val FULL_SPAN = (#1(ENDTBODY_SPAN), #2(supports_SPAN))
                  in
                    (UserCode.table_contents_PROD_1_SUBRULE_4_PROD_1_SUBRULE_1_PROD_1_ACT (columns_RES, TBODY_RES, SR1_RES, SR2_RES, ENDTBODY_RES, gap_RES, row_group_RES, supports_RES, table_head_RES, columns_SPAN : (Lex.pos * Lex.pos), TBODY_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), ENDTBODY_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun table_contents_PROD_1_SUBRULE_4_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDTBODY, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(table_contents_PROD_1_SUBRULE_4_PROD_1_SUBRULE_1_PRED, table_contents_PROD_1_SUBRULE_4_PROD_1_SUBRULE_1_NT, strm')
            val FULL_SPAN = (#1(TBODY_SPAN), #2(SR_SPAN))
            in
              (UserCode.table_contents_PROD_1_SUBRULE_4_PROD_1_ACT (columns_RES, SR_RES, TBODY_RES, SR1_RES, SR2_RES, gap_RES, row_group_RES, table_head_RES, columns_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), TBODY_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun table_contents_PROD_1_SUBRULE_4_PRED (strm) = (case (lex(strm))
             of (Tok.TBODY(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR3_RES, SR3_SPAN, strm') = EBNF.closure(table_contents_PROD_1_SUBRULE_4_PRED, table_contents_PROD_1_SUBRULE_4_NT, strm')
      fun table_contents_PROD_1_SUBRULE_5_NT (strm) = let
            val (TFOOT_RES, TFOOT_SPAN, strm') = matchTFOOT(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (row_group_RES, row_group_SPAN, strm') = row_group_NT(strm')
            fun table_contents_PROD_1_SUBRULE_5_PROD_1_SUBRULE_1_NT (strm) = let
                  
                  val (ENDTFOOT_RES, ENDTFOOT_SPAN, strm') = matchENDTFOOT(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
                  val FULL_SPAN = (#1(ENDTFOOT_SPAN), #2(supports_SPAN))
                  in
                    (UserCode.table_contents_PROD_1_SUBRULE_5_PROD_1_SUBRULE_1_PROD_1_ACT (columns_RES, TFOOT_RES, SR1_RES, SR2_RES, SR3_RES, ENDTFOOT_RES, gap_RES, row_group_RES, supports_RES, table_head_RES, columns_SPAN : (Lex.pos * Lex.pos), TFOOT_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), ENDTFOOT_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun table_contents_PROD_1_SUBRULE_5_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDTFOOT, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(table_contents_PROD_1_SUBRULE_5_PROD_1_SUBRULE_1_PRED, table_contents_PROD_1_SUBRULE_5_PROD_1_SUBRULE_1_NT, strm')
            val FULL_SPAN = (#1(TFOOT_SPAN), #2(SR_SPAN))
            in
              (UserCode.table_contents_PROD_1_SUBRULE_5_PROD_1_ACT (columns_RES, SR_RES, TFOOT_RES, SR1_RES, SR2_RES, SR3_RES, gap_RES, row_group_RES, table_head_RES, columns_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), TFOOT_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun table_contents_PROD_1_SUBRULE_5_PRED (strm) = (case (lex(strm))
             of (Tok.TFOOT(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR4_RES, SR4_SPAN, strm') = EBNF.optional(table_contents_PROD_1_SUBRULE_5_PRED, table_contents_PROD_1_SUBRULE_5_NT, strm')
      val FULL_SPAN = (#1(SR1_SPAN), #2(SR4_SPAN))
      in
        (UserCode.table_contents_PROD_1_ACT (columns_RES, SR1_RES, SR2_RES, SR3_RES, SR4_RES, table_head_RES, columns_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), SR4_SPAN : (Lex.pos * Lex.pos), table_head_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and supports_NT (strm) = let
      fun supports_PROD_1_SUBRULE_1_NT (strm) = let
            val (support_RES, support_SPAN, strm') = support_NT(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(support_SPAN), #2(gap_SPAN))
            in
              (UserCode.supports_PROD_1_SUBRULE_1_PROD_1_ACT (support_RES, gap_RES, support_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun supports_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.SCRIPT(_), _, strm') => true
              | (Tok.TEMPLATE(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR_RES, SR_SPAN, strm') = EBNF.closure(supports_PROD_1_SUBRULE_1_PRED, supports_PROD_1_SUBRULE_1_NT, strm)
      val FULL_SPAN = (#1(SR_SPAN), #2(SR_SPAN))
      in
        (UserCode.supports_PROD_1_ACT (SR_RES, SR_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and support_NT (strm) = let
      fun support_PROD_1 (strm) = let
            val (script_RES, script_SPAN, strm') = script_NT(strm)
            val FULL_SPAN = (#1(script_SPAN), #2(script_SPAN))
            in
              (UserCode.support_PROD_1_ACT (script_RES, script_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun support_PROD_2 (strm) = let
            val (template_RES, template_SPAN, strm') = template_NT(strm)
            val FULL_SPAN = (#1(template_SPAN), #2(template_SPAN))
            in
              (UserCode.support_PROD_2_ACT (template_RES, template_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.TEMPLATE(_), _, strm') => support_PROD_2(strm)
          | (Tok.SCRIPT(_), _, strm') => support_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and row_group_NT (strm) = let
      val (supports_RES, supports_SPAN, strm') = supports_NT(strm)
      fun row_group_PROD_1_SUBRULE_1_NT (strm) = let
            val (table_row_RES, table_row_SPAN, strm') = table_row_NT(strm)
            val FULL_SPAN = (#1(table_row_SPAN), #2(table_row_SPAN))
            in
              ((table_row_RES), FULL_SPAN, strm')
            end
      fun row_group_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.TR(_), _, strm') => true
              | _ => false
            (* end case *))
      val (table_row_RES, table_row_SPAN, strm') = EBNF.closure(row_group_PROD_1_SUBRULE_1_PRED, row_group_PROD_1_SUBRULE_1_NT, strm')
      val FULL_SPAN = (#1(supports_SPAN), #2(table_row_SPAN))
      in
        (UserCode.row_group_PROD_1_ACT (table_row_RES, supports_RES, table_row_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and table_row_NT (strm) = let
      val (TR_RES, TR_SPAN, strm') = matchTR(strm)
      val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
      val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
      fun table_row_PROD_1_SUBRULE_1_NT (strm) = let
            val (cell_RES, cell_SPAN, strm') = cell_NT(strm)
            val FULL_SPAN = (#1(cell_SPAN), #2(cell_SPAN))
            in
              ((cell_RES), FULL_SPAN, strm')
            end
      fun table_row_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.TH(_), _, strm') => true
              | (Tok.TD(_), _, strm') => true
              | _ => false
            (* end case *))
      val (cell_RES, cell_SPAN, strm') = EBNF.closure(table_row_PROD_1_SUBRULE_1_PRED, table_row_PROD_1_SUBRULE_1_NT, strm')
      fun table_row_PROD_1_SUBRULE_2_NT (strm) = let
            val (ENDTR_RES, ENDTR_SPAN, strm') = matchENDTR(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
            val FULL_SPAN = (#1(ENDTR_SPAN), #2(supports_SPAN))
            in
              (UserCode.table_row_PROD_1_SUBRULE_2_PROD_1_ACT (ENDTR_RES, TR_RES, gap_RES, cell_RES, supports_RES, ENDTR_SPAN : (Lex.pos * Lex.pos), TR_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), cell_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun table_row_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.ENDTR, _, strm') => true
              | _ => false
            (* end case *))
      val (SR_RES, SR_SPAN, strm') = EBNF.optional(table_row_PROD_1_SUBRULE_2_PRED, table_row_PROD_1_SUBRULE_2_NT, strm')
      val FULL_SPAN = (#1(TR_SPAN), #2(SR_SPAN))
      in
        (UserCode.table_row_PROD_1_ACT (TR_RES, SR_RES, gap_RES, cell_RES, supports_RES, TR_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), cell_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and cell_NT (strm) = let
      fun cell_PROD_1 (strm) = let
            val (TD_RES, TD_SPAN, strm') = matchTD(strm)
            fun cell_PROD_1_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun cell_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(cell_PROD_1_SUBRULE_1_PRED, cell_PROD_1_SUBRULE_1_NT, strm')
            fun cell_PROD_1_SUBRULE_2_NT (strm) = let
                  val (ENDTD_RES, ENDTD_SPAN, strm') = matchENDTD(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
                  val FULL_SPAN = (#1(ENDTD_SPAN), #2(supports_SPAN))
                  in
                    (UserCode.cell_PROD_1_SUBRULE_2_PROD_1_ACT (ENDTD_RES, TD_RES, gap_RES, flow_RES, supports_RES, ENDTD_SPAN : (Lex.pos * Lex.pos), TD_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun cell_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDTD, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(cell_PROD_1_SUBRULE_2_PRED, cell_PROD_1_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(TD_SPAN), #2(SR_SPAN))
            in
              (UserCode.cell_PROD_1_ACT (TD_RES, SR_RES, flow_RES, TD_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun cell_PROD_2 (strm) = let
            val (TH_RES, TH_SPAN, strm') = matchTH(strm)
            fun cell_PROD_2_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun cell_PROD_2_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(cell_PROD_2_SUBRULE_1_PRED, cell_PROD_2_SUBRULE_1_NT, strm')
            fun cell_PROD_2_SUBRULE_2_NT (strm) = let
                  val (ENDTH_RES, ENDTH_SPAN, strm') = matchENDTH(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
                  val FULL_SPAN = (#1(ENDTH_SPAN), #2(supports_SPAN))
                  in
                    (UserCode.cell_PROD_2_SUBRULE_2_PROD_1_ACT (ENDTH_RES, TH_RES, gap_RES, flow_RES, supports_RES, ENDTH_SPAN : (Lex.pos * Lex.pos), TH_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun cell_PROD_2_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDTH, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(cell_PROD_2_SUBRULE_2_PRED, cell_PROD_2_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(TH_SPAN), #2(SR_SPAN))
            in
              (UserCode.cell_PROD_2_ACT (TH_RES, SR_RES, flow_RES, TH_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.TH(_), _, strm') => cell_PROD_2(strm)
          | (Tok.TD(_), _, strm') => cell_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and table_head_NT (strm) = let
      fun table_head_PROD_1 (strm) = let
            val (THEAD_RES, THEAD_SPAN, strm') = matchTHEAD(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (row_group_RES, row_group_SPAN, strm') = row_group_NT(strm')
            fun table_head_PROD_1_SUBRULE_1_NT (strm) = let
                  val (ENDTHEAD_RES, ENDTHEAD_SPAN, strm') = matchENDTHEAD(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
                  fun table_head_PROD_1_SUBRULE_1_PROD_1_SUBRULE_1_NT (strm) = let
                        
                        val (table_row_RES, table_row_SPAN, strm') = table_row_NT(strm)
                        val FULL_SPAN = (#1(table_row_SPAN), #2(table_row_SPAN))
                        in
                          ((table_row_RES), FULL_SPAN, strm')
                        end
                  fun table_head_PROD_1_SUBRULE_1_PROD_1_SUBRULE_1_PRED (strm) = 
                        (case (lex(strm))
                         of (Tok.TR(_), _, strm') => true
                          | _ => false
                        (* end case *))
                  val (table_row_RES, table_row_SPAN, strm') = EBNF.closure(table_head_PROD_1_SUBRULE_1_PROD_1_SUBRULE_1_PRED, table_head_PROD_1_SUBRULE_1_PROD_1_SUBRULE_1_NT, strm')
                  val FULL_SPAN = (#1(ENDTHEAD_SPAN), #2(table_row_SPAN))
                  in
                    (UserCode.table_head_PROD_1_SUBRULE_1_PROD_1_ACT (THEAD_RES, ENDTHEAD_RES, table_row_RES, gap_RES, row_group_RES, supports_RES, THEAD_SPAN : (Lex.pos * Lex.pos), ENDTHEAD_SPAN : (Lex.pos * Lex.pos), table_row_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun table_head_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDTHEAD, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(table_head_PROD_1_SUBRULE_1_PRED, table_head_PROD_1_SUBRULE_1_NT, strm')
            val FULL_SPAN = (#1(THEAD_SPAN), #2(SR_SPAN))
            in
              (UserCode.table_head_PROD_1_ACT (SR_RES, THEAD_RES, gap_RES, row_group_RES, SR_SPAN : (Lex.pos * Lex.pos), THEAD_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), row_group_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun table_head_PROD_2 (strm) = let
            fun table_head_PROD_2_SUBRULE_1_NT (strm) = let
                  val (table_row_RES, table_row_SPAN, strm') = table_row_NT(strm)
                  val FULL_SPAN = (#1(table_row_SPAN), #2(table_row_SPAN))
                  in
                    ((table_row_RES), FULL_SPAN, strm')
                  end
            fun table_head_PROD_2_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TR(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (table_row_RES, table_row_SPAN, strm') = EBNF.closure(table_head_PROD_2_SUBRULE_1_PRED, table_head_PROD_2_SUBRULE_1_NT, strm)
            val FULL_SPAN = (#1(table_row_SPAN), #2(table_row_SPAN))
            in
              (UserCode.table_head_PROD_2_ACT (table_row_RES, table_row_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.ENDTABLE, _, strm') => table_head_PROD_2(strm)
          | (Tok.TBODY(_), _, strm') => table_head_PROD_2(strm)
          | (Tok.TFOOT(_), _, strm') => table_head_PROD_2(strm)
          | (Tok.TR(_), _, strm') => table_head_PROD_2(strm)
          | (Tok.ENDTEMPLATE, _, strm') => table_head_PROD_2(strm)
          | (Tok.THEAD(_), _, strm') => table_head_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and columns_NT (strm) = let
      val (COLGROUP_RES, COLGROUP_SPAN, strm') = matchCOLGROUP(strm)
      val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
      fun columns_PROD_1_SUBRULE_1_NT (strm) = let
            val (column_child_RES, column_child_SPAN, strm') = column_child_NT(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(column_child_SPAN), #2(gap_SPAN))
            in
              (UserCode.columns_PROD_1_SUBRULE_1_PROD_1_ACT (column_child_RES, gap_RES, COLGROUP_RES, column_child_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), COLGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun columns_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.COL(_), _, strm') => true
              | (Tok.TEMPLATE(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR1_RES, SR1_SPAN, strm') = EBNF.closure(columns_PROD_1_SUBRULE_1_PRED, columns_PROD_1_SUBRULE_1_NT, strm')
      fun columns_PROD_1_SUBRULE_2_NT (strm) = let
            val (ENDCOLGROUP_RES, ENDCOLGROUP_SPAN, strm') = matchENDCOLGROUP(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
            fun columns_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_NT (strm) = let
                  val (COL_RES, COL_SPAN, strm') = matchCOL(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val FULL_SPAN = (#1(COL_SPAN), #2(gap_SPAN))
                  in
                    (UserCode.columns_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_PROD_1_ACT (COL_RES, SR1_RES, gap_RES, ENDCOLGROUP_RES, supports_RES, COLGROUP_RES, COL_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), ENDCOLGROUP_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), COLGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun columns_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.COL(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.closure(columns_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_PRED, columns_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_NT, strm')
            val FULL_SPAN = (#1(ENDCOLGROUP_SPAN), #2(SR_SPAN))
            in
              (UserCode.columns_PROD_1_SUBRULE_2_PROD_1_ACT (SR_RES, SR1_RES, gap_RES, ENDCOLGROUP_RES, supports_RES, COLGROUP_RES, SR_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), ENDCOLGROUP_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), COLGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun columns_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.ENDCOLGROUP, _, strm') => true
              | _ => false
            (* end case *))
      val (SR2_RES, SR2_SPAN, strm') = EBNF.optional(columns_PROD_1_SUBRULE_2_PRED, columns_PROD_1_SUBRULE_2_NT, strm')
      val FULL_SPAN = (#1(COLGROUP_SPAN), #2(SR2_SPAN))
      in
        (UserCode.columns_PROD_1_ACT (SR1_RES, SR2_RES, gap_RES, COLGROUP_RES, SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), COLGROUP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and column_child_NT (strm) = let
      fun column_child_PROD_1 (strm) = let
            val (COL_RES, COL_SPAN, strm') = matchCOL(strm)
            val FULL_SPAN = (#1(COL_SPAN), #2(COL_SPAN))
            in
              (UserCode.column_child_PROD_1_ACT (COL_RES, COL_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun column_child_PROD_2 (strm) = let
            val (template_RES, template_SPAN, strm') = template_NT(strm)
            val FULL_SPAN = (#1(template_SPAN), #2(template_SPAN))
            in
              (UserCode.column_child_PROD_2_ACT (template_RES, template_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.TEMPLATE(_), _, strm') => column_child_PROD_2(strm)
          | (Tok.COL(_), _, strm') => column_child_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and annotation_NT (strm) = let
      fun annotation_PROD_1 (strm) = let
            val (RT_RES, RT_SPAN, strm') = matchRT(strm)
            fun annotation_PROD_1_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun annotation_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(annotation_PROD_1_SUBRULE_1_PRED, annotation_PROD_1_SUBRULE_1_NT, strm')
            fun annotation_PROD_1_SUBRULE_2_NT (strm) = let
                  val (ENDRT_RES, ENDRT_SPAN, strm') = matchENDRT(strm)
                  fun annotation_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_NT (strm) = let
                        
                        val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                        val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                        in
                          ((flow_RES), FULL_SPAN, strm')
                        end
                  fun annotation_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_PRED (strm) = 
                        (case (lex(strm))
                         of (Tok.TITLE(_), _, strm') => true
                          | (Tok.META(_), _, strm') => true
                          | (Tok.LINK(_), _, strm') => true
                          | (Tok.STYLE(_), _, strm') => true
                          | (Tok.SCRIPT(_), _, strm') => true
                          | (Tok.NOSCRIPT(_), _, strm') => true
                          | (Tok.STARTP(_), _, strm') => true
                          | (Tok.DIV(_), _, strm') => true
                          | (Tok.RUBY(_), _, strm') => true
                          | (Tok.UL(_), _, strm') => true
                          | (Tok.DL(_), _, strm') => true
                          | (Tok.PICTURE(_), _, strm') => true
                          | (Tok.IMG(_), _, strm') => true
                          | (Tok.SOURCE(_), _, strm') => true
                          | (Tok.BASE(_), _, strm') => true
                          | (Tok.HR(_), _, strm') => true
                          | (Tok.TEXTAREA(_), _, strm') => true
                          | (Tok.IFRAME(_), _, strm') => true
                          | (Tok.OL(_), _, strm') => true
                          | (Tok.MENU(_), _, strm') => true
                          | (Tok.TABLE(_), _, strm') => true
                          | (Tok.SELECT(_), _, strm') => true
                          | (Tok.DATALIST(_), _, strm') => true
                          | (Tok.TEMPLATE(_), _, strm') => true
                          | (Tok.BLOCK(_), _, strm') => true
                          | (Tok.START(_), _, strm') => true
                          | (Tok.VOID(_), _, strm') => true
                          | (Tok.SPACE(_), _, strm') => true
                          | (Tok.DATA(_), _, strm') => true
                          | (Tok.FOREIGN_DATA(_), _, strm') => true
                          | _ => false
                        (* end case *))
                  val (flow_RES, flow_SPAN, strm') = EBNF.closure(annotation_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_PRED, annotation_PROD_1_SUBRULE_2_PROD_1_SUBRULE_1_NT, strm')
                  val FULL_SPAN = (#1(ENDRT_SPAN), #2(flow_SPAN))
                  in
                    (UserCode.annotation_PROD_1_SUBRULE_2_PROD_1_ACT (ENDRT_RES, RT_RES, flow_RES, ENDRT_SPAN : (Lex.pos * Lex.pos), RT_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun annotation_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDRT, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(annotation_PROD_1_SUBRULE_2_PRED, annotation_PROD_1_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(RT_SPAN), #2(SR_SPAN))
            in
              (UserCode.annotation_PROD_1_ACT (SR_RES, RT_RES, flow_RES, SR_SPAN : (Lex.pos * Lex.pos), RT_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun annotation_PROD_2 (strm) = let
            val (RP_RES, RP_SPAN, strm') = matchRP(strm)
            fun annotation_PROD_2_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun annotation_PROD_2_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(annotation_PROD_2_SUBRULE_1_PRED, annotation_PROD_2_SUBRULE_1_NT, strm')
            fun annotation_PROD_2_SUBRULE_2_NT (strm) = let
                  val (ENDRP_RES, ENDRP_SPAN, strm') = matchENDRP(strm)
                  fun annotation_PROD_2_SUBRULE_2_PROD_1_SUBRULE_1_NT (strm) = let
                        
                        val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                        val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                        in
                          ((flow_RES), FULL_SPAN, strm')
                        end
                  fun annotation_PROD_2_SUBRULE_2_PROD_1_SUBRULE_1_PRED (strm) = 
                        (case (lex(strm))
                         of (Tok.TITLE(_), _, strm') => true
                          | (Tok.META(_), _, strm') => true
                          | (Tok.LINK(_), _, strm') => true
                          | (Tok.STYLE(_), _, strm') => true
                          | (Tok.SCRIPT(_), _, strm') => true
                          | (Tok.NOSCRIPT(_), _, strm') => true
                          | (Tok.STARTP(_), _, strm') => true
                          | (Tok.DIV(_), _, strm') => true
                          | (Tok.RUBY(_), _, strm') => true
                          | (Tok.UL(_), _, strm') => true
                          | (Tok.DL(_), _, strm') => true
                          | (Tok.PICTURE(_), _, strm') => true
                          | (Tok.IMG(_), _, strm') => true
                          | (Tok.SOURCE(_), _, strm') => true
                          | (Tok.BASE(_), _, strm') => true
                          | (Tok.HR(_), _, strm') => true
                          | (Tok.TEXTAREA(_), _, strm') => true
                          | (Tok.IFRAME(_), _, strm') => true
                          | (Tok.OL(_), _, strm') => true
                          | (Tok.MENU(_), _, strm') => true
                          | (Tok.TABLE(_), _, strm') => true
                          | (Tok.SELECT(_), _, strm') => true
                          | (Tok.DATALIST(_), _, strm') => true
                          | (Tok.TEMPLATE(_), _, strm') => true
                          | (Tok.BLOCK(_), _, strm') => true
                          | (Tok.START(_), _, strm') => true
                          | (Tok.VOID(_), _, strm') => true
                          | (Tok.SPACE(_), _, strm') => true
                          | (Tok.DATA(_), _, strm') => true
                          | (Tok.FOREIGN_DATA(_), _, strm') => true
                          | _ => false
                        (* end case *))
                  val (flow_RES, flow_SPAN, strm') = EBNF.closure(annotation_PROD_2_SUBRULE_2_PROD_1_SUBRULE_1_PRED, annotation_PROD_2_SUBRULE_2_PROD_1_SUBRULE_1_NT, strm')
                  val FULL_SPAN = (#1(ENDRP_SPAN), #2(flow_SPAN))
                  in
                    (UserCode.annotation_PROD_2_SUBRULE_2_PROD_1_ACT (ENDRP_RES, RP_RES, flow_RES, ENDRP_SPAN : (Lex.pos * Lex.pos), RP_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun annotation_PROD_2_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDRP, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(annotation_PROD_2_SUBRULE_2_PRED, annotation_PROD_2_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(RP_SPAN), #2(SR_SPAN))
            in
              (UserCode.annotation_PROD_2_ACT (SR_RES, RP_RES, flow_RES, SR_SPAN : (Lex.pos * Lex.pos), RP_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.RP(_), _, strm') => annotation_PROD_2(strm)
          | (Tok.RT(_), _, strm') => annotation_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and template_definition_NT (strm) = let
      fun template_definition_PROD_1 (strm) = let
            val (term_RES, term_SPAN, strm') = term_NT(strm)
            val FULL_SPAN = (#1(term_SPAN), #2(term_SPAN))
            in
              (UserCode.template_definition_PROD_1_ACT (term_RES, term_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun template_definition_PROD_2 (strm) = let
            val (description_RES, description_SPAN, strm') = description_NT(strm)
            val FULL_SPAN = (#1(description_SPAN), #2(description_SPAN))
            in
              (UserCode.template_definition_PROD_2_ACT (description_RES, description_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.DD(_), _, strm') => template_definition_PROD_2(strm)
          | (Tok.DT(_), _, strm') => template_definition_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and description_NT (strm) = let
      val (DD_RES, DD_SPAN, strm') = matchDD(strm)
      fun description_PROD_1_SUBRULE_1_NT (strm) = let
            val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
            val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
            in
              ((flow_RES), FULL_SPAN, strm')
            end
      fun description_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.TITLE(_), _, strm') => true
              | (Tok.META(_), _, strm') => true
              | (Tok.LINK(_), _, strm') => true
              | (Tok.STYLE(_), _, strm') => true
              | (Tok.SCRIPT(_), _, strm') => true
              | (Tok.NOSCRIPT(_), _, strm') => true
              | (Tok.STARTP(_), _, strm') => true
              | (Tok.DIV(_), _, strm') => true
              | (Tok.RUBY(_), _, strm') => true
              | (Tok.UL(_), _, strm') => true
              | (Tok.DL(_), _, strm') => true
              | (Tok.PICTURE(_), _, strm') => true
              | (Tok.IMG(_), _, strm') => true
              | (Tok.SOURCE(_), _, strm') => true
              | (Tok.BASE(_), _, strm') => true
              | (Tok.HR(_), _, strm') => true
              | (Tok.TEXTAREA(_), _, strm') => true
              | (Tok.IFRAME(_), _, strm') => true
              | (Tok.OL(_), _, strm') => true
              | (Tok.MENU(_), _, strm') => true
              | (Tok.TABLE(_), _, strm') => true
              | (Tok.SELECT(_), _, strm') => true
              | (Tok.DATALIST(_), _, strm') => true
              | (Tok.TEMPLATE(_), _, strm') => true
              | (Tok.BLOCK(_), _, strm') => true
              | (Tok.START(_), _, strm') => true
              | (Tok.VOID(_), _, strm') => true
              | (Tok.SPACE(_), _, strm') => true
              | (Tok.DATA(_), _, strm') => true
              | (Tok.FOREIGN_DATA(_), _, strm') => true
              | _ => false
            (* end case *))
      val (flow_RES, flow_SPAN, strm') = EBNF.closure(description_PROD_1_SUBRULE_1_PRED, description_PROD_1_SUBRULE_1_NT, strm')
      fun description_PROD_1_SUBRULE_2_NT (strm) = let
            val (ENDDD_RES, ENDDD_SPAN, strm') = matchENDDD(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
            val FULL_SPAN = (#1(ENDDD_SPAN), #2(supports_SPAN))
            in
              (UserCode.description_PROD_1_SUBRULE_2_PROD_1_ACT (ENDDD_RES, DD_RES, gap_RES, flow_RES, supports_RES, ENDDD_SPAN : (Lex.pos * Lex.pos), DD_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun description_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.ENDDD, _, strm') => true
              | _ => false
            (* end case *))
      val (SR_RES, SR_SPAN, strm') = EBNF.optional(description_PROD_1_SUBRULE_2_PRED, description_PROD_1_SUBRULE_2_NT, strm')
      val FULL_SPAN = (#1(DD_SPAN), #2(SR_SPAN))
      in
        (UserCode.description_PROD_1_ACT (DD_RES, SR_RES, flow_RES, DD_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and term_NT (strm) = let
      val (DT_RES, DT_SPAN, strm') = matchDT(strm)
      fun term_PROD_1_SUBRULE_1_NT (strm) = let
            val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
            val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
            in
              ((flow_RES), FULL_SPAN, strm')
            end
      fun term_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.TITLE(_), _, strm') => true
              | (Tok.META(_), _, strm') => true
              | (Tok.LINK(_), _, strm') => true
              | (Tok.STYLE(_), _, strm') => true
              | (Tok.SCRIPT(_), _, strm') => true
              | (Tok.NOSCRIPT(_), _, strm') => true
              | (Tok.STARTP(_), _, strm') => true
              | (Tok.DIV(_), _, strm') => true
              | (Tok.RUBY(_), _, strm') => true
              | (Tok.UL(_), _, strm') => true
              | (Tok.DL(_), _, strm') => true
              | (Tok.PICTURE(_), _, strm') => true
              | (Tok.IMG(_), _, strm') => true
              | (Tok.SOURCE(_), _, strm') => true
              | (Tok.BASE(_), _, strm') => true
              | (Tok.HR(_), _, strm') => true
              | (Tok.TEXTAREA(_), _, strm') => true
              | (Tok.IFRAME(_), _, strm') => true
              | (Tok.OL(_), _, strm') => true
              | (Tok.MENU(_), _, strm') => true
              | (Tok.TABLE(_), _, strm') => true
              | (Tok.SELECT(_), _, strm') => true
              | (Tok.DATALIST(_), _, strm') => true
              | (Tok.TEMPLATE(_), _, strm') => true
              | (Tok.BLOCK(_), _, strm') => true
              | (Tok.START(_), _, strm') => true
              | (Tok.VOID(_), _, strm') => true
              | (Tok.SPACE(_), _, strm') => true
              | (Tok.DATA(_), _, strm') => true
              | (Tok.FOREIGN_DATA(_), _, strm') => true
              | _ => false
            (* end case *))
      val (flow_RES, flow_SPAN, strm') = EBNF.closure(term_PROD_1_SUBRULE_1_PRED, term_PROD_1_SUBRULE_1_NT, strm')
      fun term_PROD_1_SUBRULE_2_NT (strm) = let
            val (ENDDT_RES, ENDDT_SPAN, strm') = matchENDDT(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
            val FULL_SPAN = (#1(ENDDT_SPAN), #2(supports_SPAN))
            in
              (UserCode.term_PROD_1_SUBRULE_2_PROD_1_ACT (ENDDT_RES, DT_RES, gap_RES, flow_RES, supports_RES, ENDDT_SPAN : (Lex.pos * Lex.pos), DT_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun term_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.ENDDT, _, strm') => true
              | _ => false
            (* end case *))
      val (SR_RES, SR_SPAN, strm') = EBNF.optional(term_PROD_1_SUBRULE_2_PRED, term_PROD_1_SUBRULE_2_NT, strm')
      val FULL_SPAN = (#1(DT_SPAN), #2(SR_SPAN))
      in
        (UserCode.term_PROD_1_ACT (DT_RES, SR_RES, flow_RES, DT_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and item_NT (strm) = let
      val (LI_RES, LI_SPAN, strm') = matchLI(strm)
      fun item_PROD_1_SUBRULE_1_NT (strm) = let
            val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
            val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
            in
              ((flow_RES), FULL_SPAN, strm')
            end
      fun item_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.TITLE(_), _, strm') => true
              | (Tok.META(_), _, strm') => true
              | (Tok.LINK(_), _, strm') => true
              | (Tok.STYLE(_), _, strm') => true
              | (Tok.SCRIPT(_), _, strm') => true
              | (Tok.NOSCRIPT(_), _, strm') => true
              | (Tok.STARTP(_), _, strm') => true
              | (Tok.DIV(_), _, strm') => true
              | (Tok.RUBY(_), _, strm') => true
              | (Tok.UL(_), _, strm') => true
              | (Tok.DL(_), _, strm') => true
              | (Tok.PICTURE(_), _, strm') => true
              | (Tok.IMG(_), _, strm') => true
              | (Tok.SOURCE(_), _, strm') => true
              | (Tok.BASE(_), _, strm') => true
              | (Tok.HR(_), _, strm') => true
              | (Tok.TEXTAREA(_), _, strm') => true
              | (Tok.IFRAME(_), _, strm') => true
              | (Tok.OL(_), _, strm') => true
              | (Tok.MENU(_), _, strm') => true
              | (Tok.TABLE(_), _, strm') => true
              | (Tok.SELECT(_), _, strm') => true
              | (Tok.DATALIST(_), _, strm') => true
              | (Tok.TEMPLATE(_), _, strm') => true
              | (Tok.BLOCK(_), _, strm') => true
              | (Tok.START(_), _, strm') => true
              | (Tok.VOID(_), _, strm') => true
              | (Tok.SPACE(_), _, strm') => true
              | (Tok.DATA(_), _, strm') => true
              | (Tok.FOREIGN_DATA(_), _, strm') => true
              | _ => false
            (* end case *))
      val (flow_RES, flow_SPAN, strm') = EBNF.closure(item_PROD_1_SUBRULE_1_PRED, item_PROD_1_SUBRULE_1_NT, strm')
      fun item_PROD_1_SUBRULE_2_NT (strm) = let
            val (ENDLI_RES, ENDLI_SPAN, strm') = matchENDLI(strm)
            val (list_gap_RES, list_gap_SPAN, strm') = list_gap_NT(strm')
            val FULL_SPAN = (#1(ENDLI_SPAN), #2(list_gap_SPAN))
            in
              (UserCode.item_PROD_1_SUBRULE_2_PROD_1_ACT (ENDLI_RES, LI_RES, list_gap_RES, flow_RES, ENDLI_SPAN : (Lex.pos * Lex.pos), LI_SPAN : (Lex.pos * Lex.pos), list_gap_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun item_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.ENDLI, _, strm') => true
              | _ => false
            (* end case *))
      val (SR_RES, SR_SPAN, strm') = EBNF.optional(item_PROD_1_SUBRULE_2_PRED, item_PROD_1_SUBRULE_2_NT, strm')
      val FULL_SPAN = (#1(LI_SPAN), #2(SR_SPAN))
      in
        (UserCode.item_PROD_1_ACT (LI_RES, SR_RES, flow_RES, LI_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and list_gap_NT (strm) = let
      val (gap_RES, gap_SPAN, strm') = gap_NT(strm)
      val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
      fun list_gap_PROD_1_SUBRULE_1_NT (strm) = let
            val (list_RES, list_SPAN, strm') = list_NT(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
            val FULL_SPAN = (#1(list_SPAN), #2(supports_SPAN))
            in
              (UserCode.list_gap_PROD_1_SUBRULE_1_PROD_1_ACT (list_RES, gap_RES, supports_RES, list_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun list_gap_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.UL(_), _, strm') => true
              | (Tok.OL(_), _, strm') => true
              | (Tok.MENU(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR_RES, SR_SPAN, strm') = EBNF.closure(list_gap_PROD_1_SUBRULE_1_PRED, list_gap_PROD_1_SUBRULE_1_NT, strm')
      val FULL_SPAN = (#1(gap_SPAN), #2(SR_SPAN))
      in
        (UserCode.list_gap_PROD_1_ACT (SR_RES, gap_RES, supports_RES, SR_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and list_NT (strm) = let
      fun list_PROD_1 (strm) = let
            val (UL_RES, UL_SPAN, strm') = matchUL(strm)
            val (list_items_RES, list_items_SPAN, strm') = list_items_NT(strm')
            val (ENDUL_RES, ENDUL_SPAN, strm') = matchENDUL(strm')
            val FULL_SPAN = (#1(UL_SPAN), #2(ENDUL_SPAN))
            in
              (UserCode.list_PROD_1_ACT (ENDUL_RES, UL_RES, list_items_RES, ENDUL_SPAN : (Lex.pos * Lex.pos), UL_SPAN : (Lex.pos * Lex.pos), list_items_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun list_PROD_2 (strm) = let
            val (OL_RES, OL_SPAN, strm') = matchOL(strm)
            val (list_items_RES, list_items_SPAN, strm') = list_items_NT(strm')
            val (ENDOL_RES, ENDOL_SPAN, strm') = matchENDOL(strm')
            val FULL_SPAN = (#1(OL_SPAN), #2(ENDOL_SPAN))
            in
              (UserCode.list_PROD_2_ACT (ENDOL_RES, OL_RES, list_items_RES, ENDOL_SPAN : (Lex.pos * Lex.pos), OL_SPAN : (Lex.pos * Lex.pos), list_items_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun list_PROD_3 (strm) = let
            val (MENU_RES, MENU_SPAN, strm') = matchMENU(strm)
            val (list_items_RES, list_items_SPAN, strm') = list_items_NT(strm')
            val (ENDMENU_RES, ENDMENU_SPAN, strm') = matchENDMENU(strm')
            val FULL_SPAN = (#1(MENU_SPAN), #2(ENDMENU_SPAN))
            in
              (UserCode.list_PROD_3_ACT (MENU_RES, list_items_RES, ENDMENU_RES, MENU_SPAN : (Lex.pos * Lex.pos), list_items_SPAN : (Lex.pos * Lex.pos), ENDMENU_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.MENU(_), _, strm') => list_PROD_3(strm)
          | (Tok.UL(_), _, strm') => list_PROD_1(strm)
          | (Tok.OL(_), _, strm') => list_PROD_2(strm)
          | _ => fail()
        (* end case *))
      end
and list_items_NT (strm) = let
      val (list_gap_RES, list_gap_SPAN, strm') = list_gap_NT(strm)
      fun list_items_PROD_1_SUBRULE_1_NT (strm) = let
            val (item_RES, item_SPAN, strm') = item_NT(strm)
            val FULL_SPAN = (#1(item_SPAN), #2(item_SPAN))
            in
              ((item_RES), FULL_SPAN, strm')
            end
      fun list_items_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.LI(_), _, strm') => true
              | _ => false
            (* end case *))
      val (item_RES, item_SPAN, strm') = EBNF.closure(list_items_PROD_1_SUBRULE_1_PRED, list_items_PROD_1_SUBRULE_1_NT, strm')
      val FULL_SPAN = (#1(list_gap_SPAN), #2(item_SPAN))
      in
        (UserCode.list_items_PROD_1_ACT (item_RES, list_gap_RES, item_SPAN : (Lex.pos * Lex.pos), list_gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and content_NT (strm) = let
      fun content_PROD_1 (strm) = let
            val (non_hr_block_RES, non_hr_block_SPAN, strm') = non_hr_block_NT(strm)
            val FULL_SPAN = (#1(non_hr_block_SPAN), #2(non_hr_block_SPAN))
            in
              (UserCode.content_PROD_1_ACT (non_hr_block_RES, non_hr_block_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun content_PROD_2 (strm) = let
            val (FOREIGN_DATA_RES, FOREIGN_DATA_SPAN, strm') = matchFOREIGN_DATA(strm)
            val FULL_SPAN = (#1(FOREIGN_DATA_SPAN), #2(FOREIGN_DATA_SPAN))
            in
              (UserCode.content_PROD_2_ACT (FOREIGN_DATA_RES, FOREIGN_DATA_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun content_PROD_3 (strm) = let
            val (node_RES, node_SPAN, strm') = node_NT(strm)
            val FULL_SPAN = (#1(node_SPAN), #2(node_SPAN))
            in
              (UserCode.content_PROD_3_ACT (node_RES, node_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.RUBY(_), _, strm') => content_PROD_3(strm)
          | (Tok.PICTURE(_), _, strm') => content_PROD_3(strm)
          | (Tok.IMG(_), _, strm') => content_PROD_3(strm)
          | (Tok.SOURCE(_), _, strm') => content_PROD_3(strm)
          | (Tok.TEXTAREA(_), _, strm') => content_PROD_3(strm)
          | (Tok.IFRAME(_), _, strm') => content_PROD_3(strm)
          | (Tok.SELECT(_), _, strm') => content_PROD_3(strm)
          | (Tok.DATALIST(_), _, strm') => content_PROD_3(strm)
          | (Tok.START(_), _, strm') => content_PROD_3(strm)
          | (Tok.VOID(_), _, strm') => content_PROD_3(strm)
          | (Tok.DATA(_), _, strm') => content_PROD_3(strm)
          | (Tok.STARTP(_), _, strm') => content_PROD_1(strm)
          | (Tok.DIV(_), _, strm') => content_PROD_1(strm)
          | (Tok.UL(_), _, strm') => content_PROD_1(strm)
          | (Tok.DL(_), _, strm') => content_PROD_1(strm)
          | (Tok.OL(_), _, strm') => content_PROD_1(strm)
          | (Tok.MENU(_), _, strm') => content_PROD_1(strm)
          | (Tok.TABLE(_), _, strm') => content_PROD_1(strm)
          | (Tok.BLOCK(_), _, strm') => content_PROD_1(strm)
          | (Tok.FOREIGN_DATA(_), _, strm') => content_PROD_2(strm)
          | _ => fail()
        (* end case *))
      end
and node_NT (strm) = let
      fun node_PROD_1 (strm) = let
            val (DATA_RES, DATA_SPAN, strm') = matchDATA(strm)
            val FULL_SPAN = (#1(DATA_SPAN), #2(DATA_SPAN))
            in
              (UserCode.node_PROD_1_ACT (DATA_RES, DATA_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_2 (strm) = let
            val (START_RES, START_SPAN, strm') = matchSTART(strm)
            fun node_PROD_2_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun node_PROD_2_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(node_PROD_2_SUBRULE_1_PRED, node_PROD_2_SUBRULE_1_NT, strm')
            val (END_RES, END_SPAN, strm') = matchEND(strm')
            val FULL_SPAN = (#1(START_SPAN), #2(END_SPAN))
            in
              (UserCode.node_PROD_2_ACT (START_RES, flow_RES, END_RES, START_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), END_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_3 (strm) = let
            val (VOID_RES, VOID_SPAN, strm') = matchVOID(strm)
            val FULL_SPAN = (#1(VOID_SPAN), #2(VOID_SPAN))
            in
              (UserCode.node_PROD_3_ACT (VOID_RES, VOID_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_4 (strm) = let
            val (TEXTAREA_RES, TEXTAREA_SPAN, strm') = matchTEXTAREA(strm)
            val (raw_text_RES, raw_text_SPAN, strm') = raw_text_NT(strm')
            val (ENDTEXTAREA_RES, ENDTEXTAREA_SPAN, strm') = matchENDTEXTAREA(strm')
            val FULL_SPAN = (#1(TEXTAREA_SPAN), #2(ENDTEXTAREA_SPAN))
            in
              (UserCode.node_PROD_4_ACT (TEXTAREA_RES, ENDTEXTAREA_RES, raw_text_RES, TEXTAREA_SPAN : (Lex.pos * Lex.pos), ENDTEXTAREA_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_5 (strm) = let
            val (IFRAME_RES, IFRAME_SPAN, strm') = matchIFRAME(strm)
            val (raw_text_RES, raw_text_SPAN, strm') = raw_text_NT(strm')
            val (ENDIFRAME_RES, ENDIFRAME_SPAN, strm') = matchENDIFRAME(strm')
            val FULL_SPAN = (#1(IFRAME_SPAN), #2(ENDIFRAME_SPAN))
            in
              (UserCode.node_PROD_5_ACT (ENDIFRAME_RES, IFRAME_RES, raw_text_RES, ENDIFRAME_SPAN : (Lex.pos * Lex.pos), IFRAME_SPAN : (Lex.pos * Lex.pos), raw_text_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_6 (strm) = let
            val (SOURCE_RES, SOURCE_SPAN, strm') = matchSOURCE(strm)
            val FULL_SPAN = (#1(SOURCE_SPAN), #2(SOURCE_SPAN))
            in
              (UserCode.node_PROD_6_ACT (SOURCE_RES, SOURCE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_7 (strm) = let
            val (IMG_RES, IMG_SPAN, strm') = matchIMG(strm)
            val FULL_SPAN = (#1(IMG_SPAN), #2(IMG_SPAN))
            in
              (UserCode.node_PROD_7_ACT (IMG_RES, IMG_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_8 (strm) = let
            val (RUBY_RES, RUBY_SPAN, strm') = matchRUBY(strm)
            fun node_PROD_8_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun node_PROD_8_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(node_PROD_8_SUBRULE_1_PRED, node_PROD_8_SUBRULE_1_NT, strm')
            fun node_PROD_8_SUBRULE_2_NT (strm) = let
                  val (annotation_RES, annotation_SPAN, strm') = annotation_NT(strm)
                  val FULL_SPAN = (#1(annotation_SPAN), #2(annotation_SPAN))
                  in
                    ((annotation_RES), FULL_SPAN, strm')
                  end
            fun node_PROD_8_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.RT(_), _, strm') => true
                    | (Tok.RP(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (annotation_RES, annotation_SPAN, strm') = EBNF.closure(node_PROD_8_SUBRULE_2_PRED, node_PROD_8_SUBRULE_2_NT, strm')
            val (ENDRUBY_RES, ENDRUBY_SPAN, strm') = matchENDRUBY(strm')
            val FULL_SPAN = (#1(RUBY_SPAN), #2(ENDRUBY_SPAN))
            in
              (UserCode.node_PROD_8_ACT (RUBY_RES, flow_RES, annotation_RES, ENDRUBY_RES, RUBY_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), annotation_SPAN : (Lex.pos * Lex.pos), ENDRUBY_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_9 (strm) = let
            val (SELECT_RES, SELECT_SPAN, strm') = matchSELECT(strm)
            fun node_PROD_9_SUBRULE_1_NT (strm) = let
                  val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
                  val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
                  in
                    ((non_hr_RES), FULL_SPAN, strm')
                  end
            fun node_PROD_9_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (non_hr_RES, non_hr_SPAN, strm') = EBNF.closure(node_PROD_9_SUBRULE_1_PRED, node_PROD_9_SUBRULE_1_NT, strm')
            val (options_RES, options_SPAN, strm') = options_NT(strm')
            val (ENDSELECT_RES, ENDSELECT_SPAN, strm') = matchENDSELECT(strm')
            val FULL_SPAN = (#1(SELECT_SPAN), #2(ENDSELECT_SPAN))
            in
              (UserCode.node_PROD_9_ACT (non_hr_RES, ENDSELECT_RES, options_RES, SELECT_RES, non_hr_SPAN : (Lex.pos * Lex.pos), ENDSELECT_SPAN : (Lex.pos * Lex.pos), options_SPAN : (Lex.pos * Lex.pos), SELECT_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_10 (strm) = let
            val (DATALIST_RES, DATALIST_SPAN, strm') = matchDATALIST(strm)
            fun node_PROD_10_SUBRULE_1_NT (strm) = let
                  val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
                  val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
                  in
                    ((non_hr_RES), FULL_SPAN, strm')
                  end
            fun node_PROD_10_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (non_hr_RES, non_hr_SPAN, strm') = EBNF.closure(node_PROD_10_SUBRULE_1_PRED, node_PROD_10_SUBRULE_1_NT, strm')
            val (options_RES, options_SPAN, strm') = options_NT(strm')
            val (ENDDATALIST_RES, ENDDATALIST_SPAN, strm') = matchENDDATALIST(strm')
            val FULL_SPAN = (#1(DATALIST_SPAN), #2(ENDDATALIST_SPAN))
            in
              (UserCode.node_PROD_10_ACT (ENDDATALIST_RES, non_hr_RES, options_RES, DATALIST_RES, ENDDATALIST_SPAN : (Lex.pos * Lex.pos), non_hr_SPAN : (Lex.pos * Lex.pos), options_SPAN : (Lex.pos * Lex.pos), DATALIST_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun node_PROD_11 (strm) = let
            val (PICTURE_RES, PICTURE_SPAN, strm') = matchPICTURE(strm)
            val (gap1_RES, gap1_SPAN, strm') = gap_NT(strm')
            fun node_PROD_11_SUBRULE_1_NT (strm) = let
                  val (source_RES, source_SPAN, strm') = source_NT(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val FULL_SPAN = (#1(source_SPAN), #2(gap_SPAN))
                  in
                    (UserCode.node_PROD_11_SUBRULE_1_PROD_1_ACT (gap1_RES, gap_RES, source_RES, PICTURE_RES, gap1_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), source_SPAN : (Lex.pos * Lex.pos), PICTURE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun node_PROD_11_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR1_RES, SR1_SPAN, strm') = EBNF.closure(node_PROD_11_SUBRULE_1_PRED, node_PROD_11_SUBRULE_1_NT, strm')
            val (IMG_RES, IMG_SPAN, strm') = matchIMG(strm')
            val (gap2_RES, gap2_SPAN, strm') = gap_NT(strm')
            fun node_PROD_11_SUBRULE_2_NT (strm) = let
                  val (support_RES, support_SPAN, strm') = support_NT(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val FULL_SPAN = (#1(support_SPAN), #2(gap_SPAN))
                  in
                    (UserCode.node_PROD_11_SUBRULE_2_PROD_1_ACT (gap2_RES, gap1_RES, support_RES, SR1_RES, IMG_RES, gap_RES, PICTURE_RES, gap2_SPAN : (Lex.pos * Lex.pos), gap1_SPAN : (Lex.pos * Lex.pos), support_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), IMG_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), PICTURE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun node_PROD_11_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR2_RES, SR2_SPAN, strm') = EBNF.closure(node_PROD_11_SUBRULE_2_PRED, node_PROD_11_SUBRULE_2_NT, strm')
            val (ENDPICTURE_RES, ENDPICTURE_SPAN, strm') = matchENDPICTURE(strm')
            val FULL_SPAN = (#1(PICTURE_SPAN), #2(ENDPICTURE_SPAN))
            in
              (UserCode.node_PROD_11_ACT (gap2_RES, gap1_RES, ENDPICTURE_RES, SR1_RES, SR2_RES, IMG_RES, PICTURE_RES, gap2_SPAN : (Lex.pos * Lex.pos), gap1_SPAN : (Lex.pos * Lex.pos), ENDPICTURE_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), IMG_SPAN : (Lex.pos * Lex.pos), PICTURE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.PICTURE(_), _, strm') => node_PROD_11(strm)
          | (Tok.SELECT(_), _, strm') => node_PROD_9(strm)
          | (Tok.IMG(_), _, strm') => node_PROD_7(strm)
          | (Tok.IFRAME(_), _, strm') => node_PROD_5(strm)
          | (Tok.VOID(_), _, strm') => node_PROD_3(strm)
          | (Tok.DATA(_), _, strm') => node_PROD_1(strm)
          | (Tok.START(_), _, strm') => node_PROD_2(strm)
          | (Tok.TEXTAREA(_), _, strm') => node_PROD_4(strm)
          | (Tok.SOURCE(_), _, strm') => node_PROD_6(strm)
          | (Tok.RUBY(_), _, strm') => node_PROD_8(strm)
          | (Tok.DATALIST(_), _, strm') => node_PROD_10(strm)
          | _ => fail()
        (* end case *))
      end
and source_NT (strm) = let
      fun source_PROD_1 (strm) = let
            val (SOURCE_RES, SOURCE_SPAN, strm') = matchSOURCE(strm)
            val FULL_SPAN = (#1(SOURCE_SPAN), #2(SOURCE_SPAN))
            in
              (UserCode.source_PROD_1_ACT (SOURCE_RES, SOURCE_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun source_PROD_2 (strm) = let
            val (support_RES, support_SPAN, strm') = support_NT(strm)
            val FULL_SPAN = (#1(support_SPAN), #2(support_SPAN))
            in
              (UserCode.source_PROD_2_ACT (support_RES, support_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.SCRIPT(_), _, strm') => source_PROD_2(strm)
          | (Tok.TEMPLATE(_), _, strm') => source_PROD_2(strm)
          | (Tok.SOURCE(_), _, strm') => source_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and non_hr_block_NT (strm) = let
      fun non_hr_block_PROD_1 (strm) = let
            val (STARTP_RES, STARTP_SPAN, strm') = matchSTARTP(strm)
            val (paragraph_RES, paragraph_SPAN, strm') = paragraph_NT(strm')
            val FULL_SPAN = (#1(STARTP_SPAN), #2(paragraph_SPAN))
            in
              (UserCode.non_hr_block_PROD_1_ACT (STARTP_RES, paragraph_RES, STARTP_SPAN : (Lex.pos * Lex.pos), paragraph_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun non_hr_block_PROD_2 (strm) = let
            val (BLOCK_RES, BLOCK_SPAN, strm') = matchBLOCK(strm)
            fun non_hr_block_PROD_2_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun non_hr_block_PROD_2_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(non_hr_block_PROD_2_SUBRULE_1_PRED, non_hr_block_PROD_2_SUBRULE_1_NT, strm')
            val (END_RES, END_SPAN, strm') = matchEND(strm')
            val FULL_SPAN = (#1(BLOCK_SPAN), #2(END_SPAN))
            in
              (UserCode.non_hr_block_PROD_2_ACT (BLOCK_RES, flow_RES, END_RES, BLOCK_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), END_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun non_hr_block_PROD_3 (strm) = let
            val (DIV_RES, DIV_SPAN, strm') = matchDIV(strm)
            fun non_hr_block_PROD_3_SUBRULE_1_NT (strm) = let
                  val (non_hr_RES, non_hr_SPAN, strm') = non_hr_NT(strm)
                  val FULL_SPAN = (#1(non_hr_SPAN), #2(non_hr_SPAN))
                  in
                    ((non_hr_RES), FULL_SPAN, strm')
                  end
            fun non_hr_block_PROD_3_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (non_hr_RES, non_hr_SPAN, strm') = EBNF.closure(non_hr_block_PROD_3_SUBRULE_1_PRED, non_hr_block_PROD_3_SUBRULE_1_NT, strm')
            val (options_RES, options_SPAN, strm') = options_NT(strm')
            val (ENDDIV_RES, ENDDIV_SPAN, strm') = matchENDDIV(strm')
            val FULL_SPAN = (#1(DIV_SPAN), #2(ENDDIV_SPAN))
            in
              (UserCode.non_hr_block_PROD_3_ACT (non_hr_RES, options_RES, ENDDIV_RES, DIV_RES, non_hr_SPAN : (Lex.pos * Lex.pos), options_SPAN : (Lex.pos * Lex.pos), ENDDIV_SPAN : (Lex.pos * Lex.pos), DIV_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun non_hr_block_PROD_4 (strm) = let
            val (list_RES, list_SPAN, strm') = list_NT(strm)
            val FULL_SPAN = (#1(list_SPAN), #2(list_SPAN))
            in
              (UserCode.non_hr_block_PROD_4_ACT (list_RES, list_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun non_hr_block_PROD_5 (strm) = let
            val (TABLE_RES, TABLE_SPAN, strm') = matchTABLE(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
            val (table_contents_RES, table_contents_SPAN, strm') = table_contents_NT(strm')
            val (ENDTABLE_RES, ENDTABLE_SPAN, strm') = matchENDTABLE(strm')
            val FULL_SPAN = (#1(TABLE_SPAN), #2(ENDTABLE_SPAN))
            in
              (UserCode.non_hr_block_PROD_5_ACT (TABLE_RES, ENDTABLE_RES, gap_RES, table_contents_RES, supports_RES, TABLE_SPAN : (Lex.pos * Lex.pos), ENDTABLE_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), table_contents_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun non_hr_block_PROD_6 (strm) = let
            val (DL_RES, DL_SPAN, strm') = matchDL(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
            val (description_list_RES, description_list_SPAN, strm') = description_list_NT(strm')
            val (ENDDL_RES, ENDDL_SPAN, strm') = matchENDDL(strm')
            val FULL_SPAN = (#1(DL_SPAN), #2(ENDDL_SPAN))
            in
              (UserCode.non_hr_block_PROD_6_ACT (ENDDL_RES, DL_RES, gap_RES, description_list_RES, supports_RES, ENDDL_SPAN : (Lex.pos * Lex.pos), DL_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), description_list_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.DL(_), _, strm') => non_hr_block_PROD_6(strm)
          | (Tok.UL(_), _, strm') => non_hr_block_PROD_4(strm)
          | (Tok.OL(_), _, strm') => non_hr_block_PROD_4(strm)
          | (Tok.MENU(_), _, strm') => non_hr_block_PROD_4(strm)
          | (Tok.BLOCK(_), _, strm') => non_hr_block_PROD_2(strm)
          | (Tok.STARTP(_), _, strm') => non_hr_block_PROD_1(strm)
          | (Tok.DIV(_), _, strm') => non_hr_block_PROD_3(strm)
          | (Tok.TABLE(_), _, strm') => non_hr_block_PROD_5(strm)
          | _ => fail()
        (* end case *))
      end
and description_list_NT (strm) = let
      fun description_list_PROD_1 (strm) = let
            fun description_list_PROD_1_SUBRULE_1_NT (strm) = let
                  val (description_group_RES, description_group_SPAN, strm') = description_group_NT(strm)
                  val FULL_SPAN = (#1(description_group_SPAN),
                    #2(description_group_SPAN))
                  in
                    ((description_group_RES), FULL_SPAN, strm')
                  end
            fun description_list_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.DT(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (description_group_RES, description_group_SPAN, strm') = EBNF.posclos(description_list_PROD_1_SUBRULE_1_PRED, description_list_PROD_1_SUBRULE_1_NT, strm)
            val FULL_SPAN = (#1(description_group_SPAN),
              #2(description_group_SPAN))
            in
              (UserCode.description_list_PROD_1_ACT (description_group_RES, description_group_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun description_list_PROD_2 (strm) = let
            fun description_list_PROD_2_SUBRULE_1_NT (strm) = let
                  val (wrapped_group_RES, wrapped_group_SPAN, strm') = wrapped_group_NT(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
                  val FULL_SPAN = (#1(wrapped_group_SPAN), #2(supports_SPAN))
                  in
                    (UserCode.description_list_PROD_2_SUBRULE_1_PROD_1_ACT (gap_RES, supports_RES, wrapped_group_RES, gap_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), wrapped_group_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun description_list_PROD_2_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.DIV(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.closure(description_list_PROD_2_SUBRULE_1_PRED, description_list_PROD_2_SUBRULE_1_NT, strm)
            val FULL_SPAN = (#1(SR_SPAN), #2(SR_SPAN))
            in
              (UserCode.description_list_PROD_2_ACT (SR_RES, SR_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.DIV(_), _, strm') => description_list_PROD_2(strm)
          | (Tok.ENDDL, _, strm') => description_list_PROD_2(strm)
          | (Tok.DT(_), _, strm') => description_list_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
and wrapped_group_NT (strm) = let
      val (DIV_RES, DIV_SPAN, strm') = matchDIV(strm)
      val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
      val (supports_RES, supports_SPAN, strm') = supports_NT(strm')
      val (description_group_RES, description_group_SPAN, strm') = description_group_NT(strm')
      val (ENDDIV_RES, ENDDIV_SPAN, strm') = matchENDDIV(strm')
      val FULL_SPAN = (#1(DIV_SPAN), #2(ENDDIV_SPAN))
      in
        (UserCode.wrapped_group_PROD_1_ACT (description_group_RES, gap_RES, ENDDIV_RES, DIV_RES, supports_RES, description_group_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), ENDDIV_SPAN : (Lex.pos * Lex.pos), DIV_SPAN : (Lex.pos * Lex.pos), supports_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and description_group_NT (strm) = let
      fun description_group_PROD_1_SUBRULE_1_NT (strm) = let
            val (term_RES, term_SPAN, strm') = term_NT(strm)
            val FULL_SPAN = (#1(term_SPAN), #2(term_SPAN))
            in
              ((term_RES), FULL_SPAN, strm')
            end
      fun description_group_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.DT(_), _, strm') => true
              | _ => false
            (* end case *))
      val (term_RES, term_SPAN, strm') = EBNF.posclos(description_group_PROD_1_SUBRULE_1_PRED, description_group_PROD_1_SUBRULE_1_NT, strm)
      fun description_group_PROD_1_SUBRULE_2_NT (strm) = let
            val (description_RES, description_SPAN, strm') = description_NT(strm)
            val FULL_SPAN = (#1(description_SPAN), #2(description_SPAN))
            in
              ((description_RES), FULL_SPAN, strm')
            end
      fun description_group_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.DD(_), _, strm') => true
              | _ => false
            (* end case *))
      val (description_RES, description_SPAN, strm') = EBNF.posclos(description_group_PROD_1_SUBRULE_2_PRED, description_group_PROD_1_SUBRULE_2_NT, strm')
      val FULL_SPAN = (#1(term_SPAN), #2(description_SPAN))
      in
        (UserCode.description_group_PROD_1_ACT (description_RES, term_RES, description_SPAN : (Lex.pos * Lex.pos), term_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
and paragraph_NT (strm) = let
      fun paragraph_PROD_1 (strm) = let
            val (inline_RES, inline_SPAN, strm') = inline_NT(strm)
            val (paragraph_RES, paragraph_SPAN, strm') = paragraph_NT(strm')
            val FULL_SPAN = (#1(inline_SPAN), #2(paragraph_SPAN))
            in
              (UserCode.paragraph_PROD_1_ACT (inline_RES, paragraph_RES, inline_SPAN : (Lex.pos * Lex.pos), paragraph_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun paragraph_PROD_2 (strm) = let
            val (ENDP_RES, ENDP_SPAN, strm') = matchENDP(strm)
            val FULL_SPAN = (#1(ENDP_SPAN), #2(ENDP_SPAN))
            in
              (UserCode.paragraph_PROD_2_ACT (ENDP_RES, ENDP_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun paragraph_PROD_3 (strm) = let
            val FULL_SPAN = (Err.getPos(strm), Err.getPos(strm))
            in
              (UserCode.paragraph_PROD_3_ACT (FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm)
            end
      in
        (case (lex(strm))
         of (Tok.ENDHTML, _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDBODY, _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDNOSCRIPT, _, strm') => paragraph_PROD_3(strm)
          | (Tok.STARTP(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.DIV(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDDIV, _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDRUBY, _, strm') => paragraph_PROD_3(strm)
          | (Tok.RT(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDRT, _, strm') => paragraph_PROD_3(strm)
          | (Tok.RP(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDRP, _, strm') => paragraph_PROD_3(strm)
          | (Tok.UL(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDUL, _, strm') => paragraph_PROD_3(strm)
          | (Tok.LI(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDLI, _, strm') => paragraph_PROD_3(strm)
          | (Tok.DL(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDDL, _, strm') => paragraph_PROD_3(strm)
          | (Tok.DT(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDDT, _, strm') => paragraph_PROD_3(strm)
          | (Tok.DD(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDDD, _, strm') => paragraph_PROD_3(strm)
          | (Tok.COL(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.HR(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.OL(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDOL, _, strm') => paragraph_PROD_3(strm)
          | (Tok.MENU(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDMENU, _, strm') => paragraph_PROD_3(strm)
          | (Tok.TABLE(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDTABLE, _, strm') => paragraph_PROD_3(strm)
          | (Tok.CAPTION(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDCAPTION, _, strm') => paragraph_PROD_3(strm)
          | (Tok.COLGROUP(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.THEAD(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDTHEAD, _, strm') => paragraph_PROD_3(strm)
          | (Tok.TBODY(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDTBODY, _, strm') => paragraph_PROD_3(strm)
          | (Tok.TFOOT(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDTFOOT, _, strm') => paragraph_PROD_3(strm)
          | (Tok.TR(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDTR, _, strm') => paragraph_PROD_3(strm)
          | (Tok.TH(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDTH, _, strm') => paragraph_PROD_3(strm)
          | (Tok.TD(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDTD, _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDSELECT, _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDDATALIST, _, strm') => paragraph_PROD_3(strm)
          | (Tok.OPTGROUP(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDOPTGROUP, _, strm') => paragraph_PROD_3(strm)
          | (Tok.OPTION(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDOPTION, _, strm') => paragraph_PROD_3(strm)
          | (Tok.ENDTEMPLATE, _, strm') => paragraph_PROD_3(strm)
          | (Tok.BLOCK(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.END(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.FOREIGN_DATA(_), _, strm') => paragraph_PROD_3(strm)
          | (Tok.EOF, _, strm') => paragraph_PROD_3(strm)
          | (Tok.TITLE(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.META(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.LINK(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.STYLE(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.SCRIPT(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.NOSCRIPT(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.RUBY(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.PICTURE(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.IMG(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.SOURCE(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.BASE(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.TEXTAREA(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.IFRAME(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.SELECT(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.DATALIST(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.TEMPLATE(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.START(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.VOID(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.SPACE(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.DATA(_), _, strm') =>
              tryProds(strm, [paragraph_PROD_1, paragraph_PROD_3])
          | (Tok.ENDP, _, strm') => paragraph_PROD_2(strm)
          | _ => fail()
        (* end case *))
      end
and inline_NT (strm) = let
      fun inline_PROD_1 (strm) = let
            val (node_RES, node_SPAN, strm') = node_NT(strm)
            val FULL_SPAN = (#1(node_SPAN), #2(node_SPAN))
            in
              (UserCode.inline_PROD_1_ACT (node_RES, node_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun inline_PROD_2 (strm) = let
            val (extra_RES, extra_SPAN, strm') = extra_NT(strm)
            val FULL_SPAN = (#1(extra_SPAN), #2(extra_SPAN))
            in
              (UserCode.inline_PROD_2_ACT (extra_RES, extra_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.TITLE(_), _, strm') => inline_PROD_2(strm)
          | (Tok.META(_), _, strm') => inline_PROD_2(strm)
          | (Tok.LINK(_), _, strm') => inline_PROD_2(strm)
          | (Tok.STYLE(_), _, strm') => inline_PROD_2(strm)
          | (Tok.SCRIPT(_), _, strm') => inline_PROD_2(strm)
          | (Tok.NOSCRIPT(_), _, strm') => inline_PROD_2(strm)
          | (Tok.BASE(_), _, strm') => inline_PROD_2(strm)
          | (Tok.TEMPLATE(_), _, strm') => inline_PROD_2(strm)
          | (Tok.SPACE(_), _, strm') => inline_PROD_2(strm)
          | (Tok.RUBY(_), _, strm') => inline_PROD_1(strm)
          | (Tok.PICTURE(_), _, strm') => inline_PROD_1(strm)
          | (Tok.IMG(_), _, strm') => inline_PROD_1(strm)
          | (Tok.SOURCE(_), _, strm') => inline_PROD_1(strm)
          | (Tok.TEXTAREA(_), _, strm') => inline_PROD_1(strm)
          | (Tok.IFRAME(_), _, strm') => inline_PROD_1(strm)
          | (Tok.SELECT(_), _, strm') => inline_PROD_1(strm)
          | (Tok.DATALIST(_), _, strm') => inline_PROD_1(strm)
          | (Tok.START(_), _, strm') => inline_PROD_1(strm)
          | (Tok.VOID(_), _, strm') => inline_PROD_1(strm)
          | (Tok.DATA(_), _, strm') => inline_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
fun body_NT (strm) = let
      fun body_PROD_1 (strm) = let
            val (STARTBODY_RES, STARTBODY_SPAN, strm') = matchSTARTBODY(strm)
            fun body_PROD_1_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun body_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(body_PROD_1_SUBRULE_1_PRED, body_PROD_1_SUBRULE_1_NT, strm')
            fun body_PROD_1_SUBRULE_2_NT (strm) = let
                  val (ENDBODY_RES, ENDBODY_SPAN, strm') = matchENDBODY(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val FULL_SPAN = (#1(ENDBODY_SPAN), #2(gap_SPAN))
                  in
                    ((gap_RES), FULL_SPAN, strm')
                  end
            fun body_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDBODY, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(body_PROD_1_SUBRULE_2_PRED, body_PROD_1_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(STARTBODY_SPAN), #2(SR_SPAN))
            in
              (UserCode.body_PROD_1_ACT (SR_RES, STARTBODY_RES, flow_RES, SR_SPAN : (Lex.pos * Lex.pos), STARTBODY_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun body_PROD_2 (strm) = let
            val (ENDBODY_RES, ENDBODY_SPAN, strm') = matchENDBODY(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(ENDBODY_SPAN), #2(gap_SPAN))
            in
              (UserCode.body_PROD_2_ACT (ENDBODY_RES, gap_RES, ENDBODY_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun body_PROD_3 (strm) = let
            val (HR_RES, HR_SPAN, strm') = matchHR(strm)
            fun body_PROD_3_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun body_PROD_3_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(body_PROD_3_SUBRULE_1_PRED, body_PROD_3_SUBRULE_1_NT, strm')
            fun body_PROD_3_SUBRULE_2_NT (strm) = let
                  val (ENDBODY_RES, ENDBODY_SPAN, strm') = matchENDBODY(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val FULL_SPAN = (#1(ENDBODY_SPAN), #2(gap_SPAN))
                  in
                    ((gap_RES), FULL_SPAN, strm')
                  end
            fun body_PROD_3_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDBODY, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(body_PROD_3_SUBRULE_2_PRED, body_PROD_3_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(HR_SPAN), #2(SR_SPAN))
            in
              (UserCode.body_PROD_3_ACT (HR_RES, SR_RES, flow_RES, HR_SPAN : (Lex.pos * Lex.pos), SR_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun body_PROD_4 (strm) = let
            val (content_RES, content_SPAN, strm') = content_NT(strm)
            fun body_PROD_4_SUBRULE_1_NT (strm) = let
                  val (flow_RES, flow_SPAN, strm') = flow_NT(strm)
                  val FULL_SPAN = (#1(flow_SPAN), #2(flow_SPAN))
                  in
                    ((flow_RES), FULL_SPAN, strm')
                  end
            fun body_PROD_4_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.TITLE(_), _, strm') => true
                    | (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | (Tok.SCRIPT(_), _, strm') => true
                    | (Tok.NOSCRIPT(_), _, strm') => true
                    | (Tok.STARTP(_), _, strm') => true
                    | (Tok.DIV(_), _, strm') => true
                    | (Tok.RUBY(_), _, strm') => true
                    | (Tok.UL(_), _, strm') => true
                    | (Tok.DL(_), _, strm') => true
                    | (Tok.PICTURE(_), _, strm') => true
                    | (Tok.IMG(_), _, strm') => true
                    | (Tok.SOURCE(_), _, strm') => true
                    | (Tok.BASE(_), _, strm') => true
                    | (Tok.HR(_), _, strm') => true
                    | (Tok.TEXTAREA(_), _, strm') => true
                    | (Tok.IFRAME(_), _, strm') => true
                    | (Tok.OL(_), _, strm') => true
                    | (Tok.MENU(_), _, strm') => true
                    | (Tok.TABLE(_), _, strm') => true
                    | (Tok.SELECT(_), _, strm') => true
                    | (Tok.DATALIST(_), _, strm') => true
                    | (Tok.TEMPLATE(_), _, strm') => true
                    | (Tok.BLOCK(_), _, strm') => true
                    | (Tok.START(_), _, strm') => true
                    | (Tok.VOID(_), _, strm') => true
                    | (Tok.SPACE(_), _, strm') => true
                    | (Tok.DATA(_), _, strm') => true
                    | (Tok.FOREIGN_DATA(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (flow_RES, flow_SPAN, strm') = EBNF.closure(body_PROD_4_SUBRULE_1_PRED, body_PROD_4_SUBRULE_1_NT, strm')
            fun body_PROD_4_SUBRULE_2_NT (strm) = let
                  val (ENDBODY_RES, ENDBODY_SPAN, strm') = matchENDBODY(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val FULL_SPAN = (#1(ENDBODY_SPAN), #2(gap_SPAN))
                  in
                    ((gap_RES), FULL_SPAN, strm')
                  end
            fun body_PROD_4_SUBRULE_2_PRED (strm) = (case (lex(strm))
                   of (Tok.ENDBODY, _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.optional(body_PROD_4_SUBRULE_2_PRED, body_PROD_4_SUBRULE_2_NT, strm')
            val FULL_SPAN = (#1(content_SPAN), #2(SR_SPAN))
            in
              (UserCode.body_PROD_4_ACT (SR_RES, content_RES, flow_RES, SR_SPAN : (Lex.pos * Lex.pos), content_SPAN : (Lex.pos * Lex.pos), flow_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.STARTP(_), _, strm') => body_PROD_4(strm)
          | (Tok.DIV(_), _, strm') => body_PROD_4(strm)
          | (Tok.RUBY(_), _, strm') => body_PROD_4(strm)
          | (Tok.UL(_), _, strm') => body_PROD_4(strm)
          | (Tok.DL(_), _, strm') => body_PROD_4(strm)
          | (Tok.PICTURE(_), _, strm') => body_PROD_4(strm)
          | (Tok.IMG(_), _, strm') => body_PROD_4(strm)
          | (Tok.SOURCE(_), _, strm') => body_PROD_4(strm)
          | (Tok.TEXTAREA(_), _, strm') => body_PROD_4(strm)
          | (Tok.IFRAME(_), _, strm') => body_PROD_4(strm)
          | (Tok.OL(_), _, strm') => body_PROD_4(strm)
          | (Tok.MENU(_), _, strm') => body_PROD_4(strm)
          | (Tok.TABLE(_), _, strm') => body_PROD_4(strm)
          | (Tok.SELECT(_), _, strm') => body_PROD_4(strm)
          | (Tok.DATALIST(_), _, strm') => body_PROD_4(strm)
          | (Tok.BLOCK(_), _, strm') => body_PROD_4(strm)
          | (Tok.START(_), _, strm') => body_PROD_4(strm)
          | (Tok.VOID(_), _, strm') => body_PROD_4(strm)
          | (Tok.DATA(_), _, strm') => body_PROD_4(strm)
          | (Tok.FOREIGN_DATA(_), _, strm') => body_PROD_4(strm)
          | (Tok.ENDBODY, _, strm') => body_PROD_2(strm)
          | (Tok.STARTBODY(_), _, strm') => body_PROD_1(strm)
          | (Tok.HR(_), _, strm') => body_PROD_3(strm)
          | _ => fail()
        (* end case *))
      end
fun metadata_NT (strm) = let
      fun metadata_PROD_1 (strm) = let
            val (shared_metadata_RES, shared_metadata_SPAN, strm') = shared_metadata_NT(strm)
            val FULL_SPAN = (#1(shared_metadata_SPAN), #2(shared_metadata_SPAN))
            in
              (UserCode.metadata_PROD_1_ACT (shared_metadata_RES, shared_metadata_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun metadata_PROD_2 (strm) = let
            val (NOSCRIPT_RES, NOSCRIPT_SPAN, strm') = matchNOSCRIPT(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            fun metadata_PROD_2_SUBRULE_1_NT (strm) = let
                  val (fallback_RES, fallback_SPAN, strm') = fallback_NT(strm)
                  val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
                  val FULL_SPAN = (#1(fallback_SPAN), #2(gap_SPAN))
                  in
                    (UserCode.metadata_PROD_2_SUBRULE_1_PROD_1_ACT (fallback_RES, NOSCRIPT_RES, gap_RES, fallback_SPAN : (Lex.pos * Lex.pos), NOSCRIPT_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                      FULL_SPAN, strm')
                  end
            fun metadata_PROD_2_SUBRULE_1_PRED (strm) = (case (lex(strm))
                   of (Tok.META(_), _, strm') => true
                    | (Tok.LINK(_), _, strm') => true
                    | (Tok.STYLE(_), _, strm') => true
                    | _ => false
                  (* end case *))
            val (SR_RES, SR_SPAN, strm') = EBNF.closure(metadata_PROD_2_SUBRULE_1_PRED, metadata_PROD_2_SUBRULE_1_NT, strm')
            val (ENDNOSCRIPT_RES, ENDNOSCRIPT_SPAN, strm') = matchENDNOSCRIPT(strm')
            val FULL_SPAN = (#1(NOSCRIPT_SPAN), #2(ENDNOSCRIPT_SPAN))
            in
              (UserCode.metadata_PROD_2_ACT (SR_RES, ENDNOSCRIPT_RES, NOSCRIPT_RES, gap_RES, SR_SPAN : (Lex.pos * Lex.pos), ENDNOSCRIPT_SPAN : (Lex.pos * Lex.pos), NOSCRIPT_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      in
        (case (lex(strm))
         of (Tok.NOSCRIPT(_), _, strm') => metadata_PROD_2(strm)
          | (Tok.TITLE(_), _, strm') => metadata_PROD_1(strm)
          | (Tok.META(_), _, strm') => metadata_PROD_1(strm)
          | (Tok.LINK(_), _, strm') => metadata_PROD_1(strm)
          | (Tok.STYLE(_), _, strm') => metadata_PROD_1(strm)
          | (Tok.SCRIPT(_), _, strm') => metadata_PROD_1(strm)
          | (Tok.BASE(_), _, strm') => metadata_PROD_1(strm)
          | (Tok.TEMPLATE(_), _, strm') => metadata_PROD_1(strm)
          | _ => fail()
        (* end case *))
      end
fun head_NT (strm) = let
      fun head_PROD_1_SUBRULE_1_NT (strm) = let
            val (STARTHEAD_RES, STARTHEAD_SPAN, strm') = matchSTARTHEAD(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(STARTHEAD_SPAN), #2(gap_SPAN))
            in
              (UserCode.head_PROD_1_SUBRULE_1_PROD_1_ACT (STARTHEAD_RES, gap_RES, STARTHEAD_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun head_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.STARTHEAD(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR1_RES, SR1_SPAN, strm') = EBNF.optional(head_PROD_1_SUBRULE_1_PRED, head_PROD_1_SUBRULE_1_NT, strm)
      fun head_PROD_1_SUBRULE_2_NT (strm) = let
            val (metadata_RES, metadata_SPAN, strm') = metadata_NT(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(metadata_SPAN), #2(gap_SPAN))
            in
              (UserCode.head_PROD_1_SUBRULE_2_PROD_1_ACT (SR1_RES, metadata_RES, gap_RES, SR1_SPAN : (Lex.pos * Lex.pos), metadata_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun head_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.TITLE(_), _, strm') => true
              | (Tok.META(_), _, strm') => true
              | (Tok.LINK(_), _, strm') => true
              | (Tok.STYLE(_), _, strm') => true
              | (Tok.SCRIPT(_), _, strm') => true
              | (Tok.NOSCRIPT(_), _, strm') => true
              | (Tok.BASE(_), _, strm') => true
              | (Tok.TEMPLATE(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR2_RES, SR2_SPAN, strm') = EBNF.closure(head_PROD_1_SUBRULE_2_PRED, head_PROD_1_SUBRULE_2_NT, strm')
      fun head_PROD_1_SUBRULE_3_NT (strm) = let
            val (ENDHEAD_RES, ENDHEAD_SPAN, strm') = matchENDHEAD(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(ENDHEAD_SPAN), #2(gap_SPAN))
            in
              ((gap_RES), FULL_SPAN, strm')
            end
      fun head_PROD_1_SUBRULE_3_PRED (strm) = (case (lex(strm))
             of (Tok.ENDHEAD, _, strm') => true
              | _ => false
            (* end case *))
      val (SR3_RES, SR3_SPAN, strm') = EBNF.optional(head_PROD_1_SUBRULE_3_PRED, head_PROD_1_SUBRULE_3_NT, strm')
      val FULL_SPAN = (#1(SR1_SPAN), #2(SR3_SPAN))
      in
        (UserCode.head_PROD_1_ACT (SR1_RES, SR2_RES, SR3_RES, SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
fun document_NT (strm) = let
      val (gap_RES, gap_SPAN, strm') = gap_NT(strm)
      fun document_PROD_1_SUBRULE_1_NT (strm) = let
            val (DOCTYPE_RES, DOCTYPE_SPAN, strm') = matchDOCTYPE(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(DOCTYPE_SPAN), #2(gap_SPAN))
            in
              ((gap_RES), FULL_SPAN, strm')
            end
      fun document_PROD_1_SUBRULE_1_PRED (strm) = (case (lex(strm))
             of (Tok.DOCTYPE, _, strm') => true
              | _ => false
            (* end case *))
      val (SR1_RES, SR1_SPAN, strm') = EBNF.optional(document_PROD_1_SUBRULE_1_PRED, document_PROD_1_SUBRULE_1_NT, strm')
      fun document_PROD_1_SUBRULE_2_NT (strm) = let
            val (STARTHTML_RES, STARTHTML_SPAN, strm') = matchSTARTHTML(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(STARTHTML_SPAN), #2(gap_SPAN))
            in
              (UserCode.document_PROD_1_SUBRULE_2_PROD_1_ACT (SR1_RES, STARTHTML_RES, gap_RES, SR1_SPAN : (Lex.pos * Lex.pos), STARTHTML_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
                FULL_SPAN, strm')
            end
      fun document_PROD_1_SUBRULE_2_PRED (strm) = (case (lex(strm))
             of (Tok.STARTHTML(_), _, strm') => true
              | _ => false
            (* end case *))
      val (SR2_RES, SR2_SPAN, strm') = EBNF.optional(document_PROD_1_SUBRULE_2_PRED, document_PROD_1_SUBRULE_2_NT, strm')
      val (head_RES, head_SPAN, strm') = head_NT(strm')
      fun document_PROD_1_SUBRULE_3_NT (strm) = let
            val (body_RES, body_SPAN, strm') = body_NT(strm)
            val FULL_SPAN = (#1(body_SPAN), #2(body_SPAN))
            in
              ((body_RES), FULL_SPAN, strm')
            end
      fun document_PROD_1_SUBRULE_3_PRED (strm) = (case (lex(strm))
             of (Tok.STARTBODY(_), _, strm') => true
              | (Tok.ENDBODY, _, strm') => true
              | (Tok.STARTP(_), _, strm') => true
              | (Tok.DIV(_), _, strm') => true
              | (Tok.RUBY(_), _, strm') => true
              | (Tok.UL(_), _, strm') => true
              | (Tok.DL(_), _, strm') => true
              | (Tok.PICTURE(_), _, strm') => true
              | (Tok.IMG(_), _, strm') => true
              | (Tok.SOURCE(_), _, strm') => true
              | (Tok.HR(_), _, strm') => true
              | (Tok.TEXTAREA(_), _, strm') => true
              | (Tok.IFRAME(_), _, strm') => true
              | (Tok.OL(_), _, strm') => true
              | (Tok.MENU(_), _, strm') => true
              | (Tok.TABLE(_), _, strm') => true
              | (Tok.SELECT(_), _, strm') => true
              | (Tok.DATALIST(_), _, strm') => true
              | (Tok.BLOCK(_), _, strm') => true
              | (Tok.START(_), _, strm') => true
              | (Tok.VOID(_), _, strm') => true
              | (Tok.DATA(_), _, strm') => true
              | (Tok.FOREIGN_DATA(_), _, strm') => true
              | _ => false
            (* end case *))
      val (body_RES, body_SPAN, strm') = EBNF.optional(document_PROD_1_SUBRULE_3_PRED, document_PROD_1_SUBRULE_3_NT, strm')
      fun document_PROD_1_SUBRULE_4_NT (strm) = let
            val (ENDHTML_RES, ENDHTML_SPAN, strm') = matchENDHTML(strm)
            val (gap_RES, gap_SPAN, strm') = gap_NT(strm')
            val FULL_SPAN = (#1(ENDHTML_SPAN), #2(gap_SPAN))
            in
              ((gap_RES), FULL_SPAN, strm')
            end
      fun document_PROD_1_SUBRULE_4_PRED (strm) = (case (lex(strm))
             of (Tok.ENDHTML, _, strm') => true
              | _ => false
            (* end case *))
      val (SR3_RES, SR3_SPAN, strm') = EBNF.optional(document_PROD_1_SUBRULE_4_PRED, document_PROD_1_SUBRULE_4_NT, strm')
      val FULL_SPAN = (#1(gap_SPAN), #2(SR3_SPAN))
      in
        (UserCode.document_PROD_1_ACT (head_RES, SR1_RES, SR2_RES, SR3_RES, body_RES, gap_RES, head_SPAN : (Lex.pos * Lex.pos), SR1_SPAN : (Lex.pos * Lex.pos), SR2_SPAN : (Lex.pos * Lex.pos), SR3_SPAN : (Lex.pos * Lex.pos), body_SPAN : (Lex.pos * Lex.pos), gap_SPAN : (Lex.pos * Lex.pos), FULL_SPAN : (Lex.pos * Lex.pos)),
          FULL_SPAN, strm')
      end
in
  (document_NT)
end
val document_NT =  fn s => unwrap (Err.launch (eh, lexFn, document_NT , true) s)

in (document_NT) end
  in
fun parse lexFn  s = let val (document_NT) = mk lexFn in document_NT s end

  end


end
