(* Generate html.g.sml with ml-antlr html.g. *)
%name HTML;
%defs (
  open HTMLSyntax
  fun spaceText s = Text s
  fun documentNode (doctype, html, head, body) =
    if isSome doctype orelse isSome html orelse isSome head orelse isSome body
    then Element ("html", getOpt (html, []),
                  [getOpt (head, Element ("head", [], [])), getOpt (body, Element ("body", [], []))])
    else raise HTMLCheck.InvalidHTML "Empty input"
  (* Bare rows imply a tbody in a table, but stay direct children of a template. *)
  fun tableChildren (prefix, [], suffix) = prefix @ suffix
    | tableChildren (prefix, rows, suffix) = prefix @ (Element ("tbody", [], rows) :: suffix)
  fun container ((name, attrs), children, closing) =
    if name = closing then flowElement (name, attrs, children)
    else raise HTMLCheck.InvalidHTML ("Mismatched end tag for " ^ name)
);

%tokens
  : DOCTYPE
  | STARTHTML of HTMLSyntax.fields | ENDHTML
  | STARTHEAD of HTMLSyntax.fields | ENDHEAD
  | STARTBODY of HTMLSyntax.fields | ENDBODY
  | TITLE of HTMLSyntax.fields | ENDTITLE
  | META of HTMLSyntax.fields | LINK of HTMLSyntax.fields
  | STYLE of HTMLSyntax.fields | ENDSTYLE
  | SCRIPT of HTMLSyntax.fields | ENDSCRIPT
  | NOSCRIPT of HTMLSyntax.fields | ENDNOSCRIPT
  | STARTP of HTMLSyntax.fields | ENDP
  | DIV of HTMLSyntax.fields | ENDDIV
  | RUBY of HTMLSyntax.fields | ENDRUBY
  | RT of HTMLSyntax.fields | ENDRT
  | RP of HTMLSyntax.fields | ENDRP
  | UL of HTMLSyntax.fields | ENDUL
  | LI of HTMLSyntax.fields | ENDLI
  | DL of HTMLSyntax.fields | ENDDL
  | DT of HTMLSyntax.fields | ENDDT
  | DD of HTMLSyntax.fields | ENDDD
  | PICTURE of HTMLSyntax.fields | ENDPICTURE
  | IMG of HTMLSyntax.fields | SOURCE of HTMLSyntax.fields
  | BASE of HTMLSyntax.fields | COL of HTMLSyntax.fields | HR of HTMLSyntax.fields
  | TEXTAREA of HTMLSyntax.fields | ENDTEXTAREA
  | IFRAME of HTMLSyntax.fields | ENDIFRAME
  | OL of HTMLSyntax.fields | ENDOL
  | MENU of HTMLSyntax.fields | ENDMENU
  | TABLE of HTMLSyntax.fields | ENDTABLE
  | CAPTION of HTMLSyntax.fields | ENDCAPTION
  | COLGROUP of HTMLSyntax.fields | ENDCOLGROUP
  | THEAD of HTMLSyntax.fields | ENDTHEAD
  | TBODY of HTMLSyntax.fields | ENDTBODY
  | TFOOT of HTMLSyntax.fields | ENDTFOOT
  | TR of HTMLSyntax.fields | ENDTR
  | TH of HTMLSyntax.fields | ENDTH
  | TD of HTMLSyntax.fields | ENDTD
  | SELECT of HTMLSyntax.fields | ENDSELECT
  | DATALIST of HTMLSyntax.fields | ENDDATALIST
  | OPTGROUP of HTMLSyntax.fields | ENDOPTGROUP
  | OPTION of HTMLSyntax.fields | ENDOPTION
  | TEMPLATE of HTMLSyntax.fields | ENDTEMPLATE
  | BLOCK of string * HTMLSyntax.fields
  | START of string * HTMLSyntax.fields
  | VOID of string * HTMLSyntax.fields
  | END of string
  | RAW of string | SPACE of string | DATA of string | FOREIGN_DATA of string;

%start document;
%nonterms
  : document of HTMLSyntax.parsetree
  | non_hr_block of HTMLSyntax.flow_item
  | inline of HTMLSyntax.flow_item
  | extra of HTMLSyntax.flow_item
  | paragraph of HTMLSyntax.flow_item list
  | head of HTMLSyntax.parsetree option
  | body of HTMLSyntax.parsetree
  | metadata of HTMLSyntax.parsetree
  | shared_metadata of HTMLSyntax.parsetree
  | fallback of HTMLSyntax.parsetree
  | script of HTMLSyntax.parsetree
  | flow of HTMLSyntax.flow_item
  | non_hr of HTMLSyntax.flow_item
  | content of HTMLSyntax.flow_item
  | node of HTMLSyntax.parsetree
  | annotation of HTMLSyntax.flow_item list
  | list of HTMLSyntax.parsetree
  | list_gap of HTMLSyntax.parsetree list
  | list_items of HTMLSyntax.parsetree list
  | support of HTMLSyntax.parsetree
  | supports of HTMLSyntax.parsetree list
  | column_child of HTMLSyntax.parsetree
  | item of HTMLSyntax.parsetree list
  | description_list of HTMLSyntax.parsetree list
  | wrapped_group of HTMLSyntax.parsetree
  | description_group of HTMLSyntax.parsetree list
  | term of HTMLSyntax.parsetree list
  | description of HTMLSyntax.parsetree list
  | source of HTMLSyntax.parsetree
  | template of HTMLSyntax.parsetree
  | template_definition of HTMLSyntax.parsetree list
  | template_parts of HTMLSyntax.flow_item list
  | row_group of HTMLSyntax.parsetree list
  | table_row of HTMLSyntax.parsetree list
  | cell of HTMLSyntax.parsetree list
  | columns of HTMLSyntax.parsetree list
  | table_head of HTMLSyntax.parsetree list * HTMLSyntax.parsetree list
  | table_contents of HTMLSyntax.parsetree list * HTMLSyntax.parsetree list * HTMLSyntax.parsetree list
  | options of HTMLSyntax.flow_item list
  | choice of HTMLSyntax.flow_item list
  | optgroup of HTMLSyntax.flow_item list
  | option_group of HTMLSyntax.flow_item list
  | raw_text of string
  | gap of HTMLSyntax.parsetree list;


document : gap (DOCTYPE gap)? (STARTHTML gap => (STARTHTML))? head body? (ENDHTML gap)?
           => (documentNode (SR1, SR2, head, body));
gap : SPACE* => ([]);
head : (STARTHEAD gap => (STARTHEAD))? (metadata gap => (metadata))* (ENDHEAD gap)?
       => (if isSome SR1 orelse not (null SR2) orelse isSome SR3
           then SOME (Element ("head", getOpt (SR1, []), SR2)) else NONE);
(* Keep one text node even when a raw element is empty. *)
raw_text : RAW* => (normalizeNewlines (String.concat RAW));
metadata : shared_metadata => (shared_metadata)
         | NOSCRIPT gap (fallback gap => (fallback))* ENDNOSCRIPT
           => (Element ("noscript", NOSCRIPT, SR));
shared_metadata : TITLE raw_text ENDTITLE => (Element ("title", TITLE, [Text (HTMLEntities.text raw_text)]))
                | BASE => (Element ("base", BASE, []))
                | template => (template)
                | fallback => (fallback)
                | script => (script);
fallback : META => (Element ("meta", META, []))
         | LINK => (Element ("link", LINK, []))
         | STYLE raw_text ENDSTYLE => (Element ("style", STYLE, [Text raw_text]));
script : SCRIPT raw_text ENDSCRIPT => (Element ("script", SCRIPT, [Text raw_text]));

(* Choose the insertion context from the fragment, without adding a
   surrounding list, table, ruby or select to the template contents. *)
template : TEMPLATE flow* template_parts ENDTEMPLATE
           => (flowElement ("template", TEMPLATE, flow @ template_parts));
template_definition : term => (term) | description => (description);
template_parts : item+ => (map Child (List.concat item))
               | template_definition+ => (map Child (List.concat template_definition))
               | annotation+ => (List.concat annotation)
               | choice+ optgroup* => (List.concat (choice @ optgroup))
               | option_group optgroup* => (List.concat (option_group :: optgroup))
               | cell+ => (map Child (List.concat cell))
               | table_contents => (map Child (case table_contents of ([], rows, []) => rows
                                                                    | parts => tableChildren parts));

body : STARTBODY flow* (ENDBODY gap)? => (flowElement ("body", STARTBODY, flow))
     | ENDBODY gap => (Element ("body", [], []))
     | HR flow* (ENDBODY gap)? => (flowElement ("body", [], Child (Element ("hr", HR, [])) :: flow))
     | content flow* (ENDBODY gap)? => (flowElement ("body", [], content :: flow));
(* Keep HR separate for select separators, and keep metadata out of
   the first token set of an implicitly opened body. *)
flow : HR => (Child (Element ("hr", HR, []))) | non_hr => (non_hr);
non_hr : content => (content) | extra => (extra);
content : non_hr_block => (non_hr_block)
        | FOREIGN_DATA => (ForeignText FOREIGN_DATA)
        | node => (Child node);
inline : node => (Child node) | extra => (extra);
extra : SPACE => (Child (spaceText SPACE))
      | shared_metadata => (Child shared_metadata)
      | NOSCRIPT non_hr* options ENDNOSCRIPT
        => (Child (flowElement ("noscript", NOSCRIPT, non_hr @ options)));

(* Prefer another inline child to an implicit paragraph end. The first
   following block remains available to the caller of parseflow. *)
paragraph : %try inline paragraph => (inline :: paragraph)
          | %try ENDP => ([])
          | %try => ([]);
non_hr_block : STARTP paragraph => (Child (flowElement ("p", STARTP, paragraph)))
             | BLOCK flow* END => (Child (container (BLOCK, flow, END)))
             | DIV non_hr* options ENDDIV => (Child (flowElement ("div", DIV, non_hr @ options)))
             | list => (Child list)
             | TABLE gap supports table_contents ENDTABLE
               => (Child (Element ("table", TABLE, gap @ supports @ tableChildren table_contents)))
             | DL gap supports description_list ENDDL
               => (Child (Element ("dl", DL, gap @ supports @ description_list)));

node : DATA => (Text DATA)
     | START flow* END => (container (START, flow, END))
     | VOID => (let val (name, attrs) = VOID in Element (name, attrs, []) end)
     | TEXTAREA raw_text ENDTEXTAREA
       => (Element ("textarea", TEXTAREA, [Text (dropLF (HTMLEntities.text raw_text))]))
     | IFRAME raw_text ENDIFRAME
       => (Element ("iframe", IFRAME, if raw_text = "" then [] else [Text raw_text]))
     | SOURCE => (Element ("source", SOURCE, []))
     | IMG => (Element ("img", IMG, []))
     | RUBY flow* annotation* ENDRUBY
       => (flowElement ("ruby", RUBY, flow @ List.concat annotation))
     | SELECT non_hr* options ENDSELECT => (flowElement ("select", SELECT, non_hr @ options))
     | DATALIST non_hr* options ENDDATALIST => (flowElement ("datalist", DATALIST, non_hr @ options))
     | PICTURE gap (source gap => (source :: gap))* IMG gap (support gap => (support :: gap))* ENDPICTURE
       => (Element ("picture", PICTURE, gap1 @ List.concat SR1 @
                    (Element ("img", IMG, []) :: gap2) @ List.concat SR2));
(* Base text can resume only after an explicit end tag. Otherwise the
   next RT or RP, or the end of RUBY, ends the current annotation. *)
annotation : RT flow* (ENDRT flow* => (flow))?
             => (Child (flowElement ("rt", RT, flow)) :: getOpt (SR, []))
           | RP flow* (ENDRP flow* => (flow))?
             => (Child (flowElement ("rp", RP, flow)) :: getOpt (SR, []));

(* Scripts and templates are list siblings only after an explicit LI end
   or before the first item. Otherwise they belong to the current item. *)
list : UL list_items ENDUL => (Element ("ul", UL, list_items))
     | OL list_items ENDOL => (Element ("ol", OL, list_items))
     | MENU list_items ENDMENU => (Element ("menu", MENU, list_items));
list_items : list_gap item* => (list_gap @ List.concat item);
(* A nested list after an explicit LI end stays a sibling in the
   syntax tree. Conversion still requires a list item around it. *)
list_gap : gap supports (list gap supports => (list :: gap @ supports))*
           => (gap @ supports @ List.concat SR);
supports : (support gap => (support :: gap))* => (List.concat SR);
support : script => (script) | template => (template);
item : LI flow* (ENDLI list_gap => (list_gap))?
       => (flowElement ("li", LI, flow) :: getOpt (SR, []));

(* A DL can contain bare groups or one DIV per group. *)
description_list : description_group+ => (List.concat description_group)
                 | (wrapped_group gap supports => (wrapped_group :: gap @ supports))* => (List.concat SR);
wrapped_group : DIV gap supports description_group ENDDIV
                => (Element ("div", DIV, gap @ supports @ description_group));
description_group : term+ description+ => (List.concat (term @ description));
term : DT flow* (ENDDT gap supports => (gap @ supports))?
       => (flowElement ("dt", DT, flow) :: getOpt (SR, []));
description : DD flow* (ENDDD gap supports => (gap @ supports))?
              => (flowElement ("dd", DD, flow) :: getOpt (SR, []));
source : SOURCE => (Element ("source", SOURCE, []))
       | support => (support);

(* An omitted option end leaves the next option or group in the input.
   After an explicit end, flow belongs to the surrounding select. *)
options : choice* optgroup* => (List.concat (choice @ optgroup));
choice : OPTION non_hr* (ENDOPTION non_hr* => (non_hr))?
         => (Child (flowElement ("option", OPTION, non_hr)) :: getOpt (SR, []));
option_group : OPTGROUP non_hr* choice* (ENDOPTGROUP non_hr* choice* => (non_hr @ List.concat choice))?
               => (Child (flowElement ("optgroup", OPTGROUP, non_hr @ List.concat choice)) :: getOpt (SR, []));
optgroup : option_group => (option_group)
         | HR non_hr* choice* => (Child (Element ("hr", HR, [])) :: non_hr @ List.concat choice);

(* Bare rows have an implied TBODY. Keep explicitly supplied row groups. *)
column_child : COL => (Element ("col", COL, [])) | template => (template);
columns : COLGROUP gap (column_child gap => (column_child :: gap))*
          (ENDCOLGROUP gap supports (COL gap => (Element ("col", COL, []) :: gap))* => (gap @ supports @ List.concat SR))?
          => (Element ("colgroup", COLGROUP, gap @ List.concat SR1) :: getOpt (SR2, []));
table_contents : (CAPTION flow* (ENDCAPTION gap supports => (gap @ supports))?
                  => (flowElement ("caption", CAPTION, flow) :: getOpt (SR, [])))?
                 (COL gap => (Element ("col", COL, []) :: gap))* columns* table_head
                 (TBODY gap row_group (ENDTBODY gap supports => (gap @ supports))?
                  => (Element ("tbody", TBODY, gap @ row_group) :: getOpt (SR, [])))*
                 (TFOOT gap row_group (ENDTFOOT gap supports => (gap @ supports))?
                  => (Element ("tfoot", TFOOT, gap @ row_group) :: getOpt (SR, [])))?
                 => (let val (head, rows) = table_head
                     in (getOpt (SR1, []) @ List.concat SR2 @ List.concat columns @ head, rows,
                         List.concat SR3 @ getOpt (SR4, [])) end);
table_head : THEAD gap row_group (ENDTHEAD gap supports table_row* => (gap @ supports, List.concat table_row))?
             => (let val (scripts, rows) = getOpt (SR, ([], []))
                 in (Element ("thead", THEAD, gap @ row_group) :: scripts, rows) end)
           | table_row* => ([], List.concat table_row);

(* After an explicit end tag a script or template belongs to the parent.
   Without the end tag it stays in the open cell or row. *)
row_group : supports table_row* => (supports @ List.concat table_row);
table_row : TR gap supports cell* (ENDTR gap supports => (gap @ supports))?
            => (Element ("tr", TR, gap @ supports @ List.concat cell) :: getOpt (SR, []));
cell : TD flow* (ENDTD gap supports => (gap @ supports))?
       => (flowElement ("td", TD, flow) :: getOpt (SR, []))
     | TH flow* (ENDTH gap supports => (gap @ supports))?
       => (flowElement ("th", TH, flow) :: getOpt (SR, []));
