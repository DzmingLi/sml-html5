signature HTML =
sig
  exception InvalidHTML of string

  (* The parent determines which HTML content category fits here. *)
  type flow_content
  type phrasing_content
  type ruby_content

  (* Interactive images and interactive elements share a placement rule. *)
  type interactive_allowed = HTMLAttrs.interactive_allowed
  type interactive_forbidden = SVGInternal.interactive_forbidden

  (* Forms and labels have independent contexts. Template contents start a new tree. *)
  type outside_form
  type inside_form
  type outside_label
  type inside_label

  (* Each independent exclusion starts at unit. The relevant constructor
     requires unit in its slot and passes excluded to its children. *)
  type excluded
  type ('category, 'region) region_attrs =
    (unit, (flow_content * unit) * ('category * 'region), HTMLAttrs.optional) HTMLAttrs.attributes
  type 'definition definition_attrs =
    (unit, unit * 'definition, HTMLAttrs.optional) HTMLAttrs.attributes

  type global_attrs = HTMLAttrs.global_attrs

  (* Setters and noAttrs unify both sides of the placement pair. A block
     needs flow content in both slots. A heading needs only the second,
     so it also fits a summary alongside phrasing content. *)
  type ('category, 'headings) block_element_attrs =
    (unit, (flow_content * flow_content) * ('category * 'headings), HTMLAttrs.optional) HTMLAttrs.attributes
  type ('category, 'headings) heading_attrs =
    (unit, ('category * flow_content) * ('category * 'headings), HTMLAttrs.optional) HTMLAttrs.attributes
  type 'category block_attrs = ('category, 'category) block_element_attrs
  type 'content_category ruby_attrs =
    (unit, ruby_content * 'content_category, HTMLAttrs.optional) HTMLAttrs.attributes

  (* Matching a raw fragment keeps its placement restrictions intact. *)
  type ('category, 'policy, 'form, 'exclusions) raw_markup_in
  type ('category, 'policy, 'form) raw_markup =
    ('category, 'policy, 'form, unit * unit * unit * unit) raw_markup_in
  type 'interactive_policy svg_markup

  datatype shape =
      Default
    | Rect of int * int * int * int
    | Circle of int * int * int
    | Polygon of (int * int) list

  (* Both sides of a group have a first element and zero or more others. *)
  type ('term, 'description) description_group =
    {terms : 'term * 'term list, descriptions : 'description * 'description list}

  type col = HTMLAttrs.col_attrs

  (* Parameterize columns and script-supporting elements here since
     templates and table sections are mutually recursive. *)
  type ('caption, 'head, 'body, 'foot, 'column) table_sections =
    {caption : 'caption option, columns : 'column list,
     head : 'head option, bodies : 'body list, foot : 'foot option}
  type ('caption, 'head, 'body, 'foot, 'column, 'support) scripted_sections =
    ('caption * 'support list, 'head * 'support list, 'body * 'support list,
     'foot * 'support list, 'column * 'support list) table_sections
  type ('term, 'description, 'support) scripted_group =
    ('term * 'support list, 'description * 'support list) description_group

  datatype caption_position = First | Last
  datatype heading_level = Level1 | Level2 | Level3 | Level4 | Level5 | Level6
  datatype media_source = MEDIA_SOURCE of HTMLAttrs.media_source_attrs
  datatype track = TRACK of HTMLAttrs.track_attrs

  type options_only

  (* Head-only elements require both parameters to be unit. META, LINK and
     STYLE check only the location. Scripts check only the script policy. *)
  type scripts_only
  type scripts_forbidden

  datatype ('location, 'script_policy) metadata =
      TITLE of ('location * 'script_policy) HTMLAttrs.title_attrs * string
    | Head_BASE of ('location * 'script_policy) HTMLAttrs.base_attrs
    | Head_TEMPLATE of ('location * 'script_policy) HTMLAttrs.template_attrs * template_content
    | META of 'location HTMLAttrs.metadata_attrs
    | LINK of 'location HTMLAttrs.resource_attrs
    | STYLE of 'location HTMLAttrs.style_attrs * string
    | HEAD_NOSCRIPT of ('location * 'script_policy) HTMLAttrs.title_attrs *
                       (unit, scripts_forbidden) metadata list
    | SCRIPT of 'script_policy HTMLAttrs.script_attrs
    | INLINE_SCRIPT of 'script_policy HTMLAttrs.inline_script_attrs * string
    | MODULE_SCRIPT of 'script_policy HTMLAttrs.module_attrs
    | INLINE_MODULE of 'script_policy HTMLAttrs.inline_module_attrs * string
    | IMPORT_MAP of 'script_policy HTMLAttrs.script_data_attrs * string
    | SPECULATION_RULES of 'script_policy HTMLAttrs.script_data_attrs * string
    | DATA_BLOCK of 'script_policy HTMLAttrs.script_data_attrs * string * string

  and template_content =
      FLOW of (flow_content, flow_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) element list
    | ITEMS of (HTMLAttrs.ordered_list, interactive_allowed, outside_form, outside_label,
                unit, unit, unit, unit) list_entry_in list
    | OPTIONS of (options_only, outside_form, outside_label, unit, unit, unit, unit) optgroup_or_option_in list
    | SELECT_PARTS of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) optgroup_or_option_in list
    | HEAD_PARTS of (unit, unit) metadata list
    | MIXED_PARTS of template_part list
    | DESCRIPTION_PARTS of description_part list
    | RUBY_PARTS of (ruby_content, ruby_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) element list
    | PICTURE_SOURCES of unit picture_child list
    | MEDIA_PARTS of media_source list * track list
    | SUMMARY_PART of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) summary_in
    | LEGEND_PART of (flow_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) legend_in
    | FIGCAPTION_PART of global_attrs *
        (flow_content, flow_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) element list
    | ROWS of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tr_in list
    | CELLS of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) th_or_td_in list
    | TABLE_PARTS of ((interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) caption_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) thead_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tbody_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tfoot_in, column) table_sections
    | TABLE_PARTS_WITH_SCRIPTS of script_support list *
                     ((interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) caption_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) thead_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tbody_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tfoot_in,
                      column, script_support) scripted_sections

  and template_part =
      PART_METADATA of (unit, unit) metadata
    | PART_FLOW of (flow_content, flow_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) element
  (* A template can supply just one side of a description group. *)
  and description_part =
      TERM of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) dt_in
    | DESCRIPTION of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) dd_in
    | DESCRIPTION_SUPPORT of script_support
  and script_support =
      SUPPORT_SCRIPT of (scripts_only, unit) metadata
    | SUPPORT_TEMPLATE of (unit * unit) HTMLAttrs.template_attrs * template_content
  and column =
      COL of col
    | COLGROUP of global_attrs * col list
    | COLGROUP_SPAN of col
    | COLGROUP_WITH_TEMPLATES of global_attrs * column_child list
  and column_child =
      GROUP_COL of col
    | GROUP_COL_TEMPLATE of (unit * unit) HTMLAttrs.template_attrs * template_content
  and ('term, 'description) description_groups =
      BARE_GROUPS of ('term, 'description, script_support) scripted_group list
    | WRAPPED_GROUPS of (global_attrs * script_support list *
                         ('term, 'description, script_support) scripted_group * script_support list) list

  and 'position picture_child =
      SOURCE of 'position HTMLAttrs.picture_source_attrs
    | PICTURE_SCRIPT of (scripts_only, unit) metadata
    | PICTURE_TEMPLATE of (unit * unit) HTMLAttrs.template_attrs * template_content

  (* Ordinary nodes use the same category for blocks and headings.
     SUMMARY permits headings while excluding other block elements. *)
  and ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context,
       'region, 'dfn, 'progress, 'media) element =
      TEXT of string
    | SVG of SVGInternal.attrs *
             ('interactive_policy,
              (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context,
               'region, 'dfn, 'progress, 'media) element,
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context,
               'region, 'dfn, 'progress, 'media) element,
              (flow_content, flow_content, interactive_forbidden, 'form_context, 'label_context,
               'region, 'dfn, 'progress, 'media) element,
              (phrasing_content, phrasing_content, interactive_forbidden, 'form_context, 'label_context,
               'region, 'dfn, 'progress, 'media) element) SVGInternal.element_in list
    | MATH of HTMLAttrs.math_attrs *
              ((flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context,
                'region, 'dfn, 'progress, 'media) element,
               (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context,
                'region, 'dfn, 'progress, 'media) element) MathMLInternal.expression_in list
    | IMG of 'interactive_policy HTMLAttrs.img_attrs
    (* SOURCE requires unit. Only scripts and templates can follow the mandatory image. *)
    | PICTURE of global_attrs * unit picture_child list * 'interactive_policy HTMLAttrs.img_attrs
    | PICTURE_WITH_SCRIPTS of global_attrs * unit picture_child list *
                              'interactive_policy HTMLAttrs.img_attrs * scripts_only picture_child list
    | MAP of HTMLAttrs.map_attrs *
             ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    (* AREA carries the replacement text for a link. INERT_AREA has no href. *)
    | AREA of HTMLAttrs.area_attrs * string * shape
    | INERT_AREA of global_attrs * shape
    | BODY_META of HTMLAttrs.meta_attrs
    | BODY_LINK of HTMLAttrs.link_attrs
    | BODY_SCRIPT of (scripts_only, unit) metadata
    | NOSCRIPT of global_attrs *
                  ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | TIME of HTMLAttrs.time_attrs * string
    | SPAN of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | CODE of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | B of global_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | I of global_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | EM of global_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | STRONG of global_attrs *
                (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SMALL of global_attrs *
               (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | S of global_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | CITE of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DFN of 'dfn definition_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, excluded, 'progress, 'media) element list
    | ABBR of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | VAR of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SAMP of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | KBD of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SUB of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SUP of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | U of global_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | MARK of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BDI of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | Q of HTMLAttrs.quote_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DATA of HTMLAttrs.data_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BDO of HTMLAttrs.bdo_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | TIME_WITH_CONTENT of HTMLAttrs.dated_time_attrs *
                           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BR of global_attrs
    | WBR of global_attrs
    (* RT and RP are restricted to the children of RUBY. *)
    | RUBY of global_attrs *
              (ruby_content, ruby_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | RT of 'content_category ruby_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | RP of 'content_category ruby_attrs * string
    (* Edits inherit all placement parameters. *)
    | INS of HTMLAttrs.edit_attrs *
             ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DEL of HTMLAttrs.edit_attrs *
             ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    (* A inherits its parent's content category and forbids interactive children. *)
    | A of 'interactive_policy HTMLAttrs.anchor_attrs *
           ('content_category, 'heading_context, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BUTTON of 'interactive_policy HTMLAttrs.button_attrs *
                (phrasing_content, phrasing_content, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | LABEL of ((interactive_allowed * outside_label) *
                ('interactive_policy * 'label_context)) HTMLAttrs.label_attrs *
               (phrasing_content, phrasing_content, interactive_allowed, 'form_context, inside_label, 'region, 'dfn, 'progress, 'media) element list
    | INPUT of 'interactive_policy HTMLAttrs.input_attrs
    | IMAGE_INPUT of 'interactive_policy HTMLAttrs.image_input_attrs
    | SELECTEDCONTENT of (unit, interactive_forbidden * 'interactive_policy, HTMLAttrs.optional) HTMLAttrs.attributes
    | SLOT of HTMLAttrs.slot_attrs *
              ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | TEMPLATE of (unit * unit) HTMLAttrs.template_attrs * template_content
    | IFRAME of 'interactive_policy HTMLAttrs.iframe_attrs
    | EMBED of 'interactive_policy HTMLAttrs.embed_attrs
    | OBJECT of HTMLAttrs.object_attrs *
                ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | CANVAS of HTMLAttrs.canvas_attrs *
                ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | AUDIO of ('interactive_policy, 'media) HTMLAttrs.audio_element_attrs * track list *
               ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, excluded) element list
    | AUDIO_WITH_SOURCES of ('interactive_policy, 'media) HTMLAttrs.audio_sources_attrs *
          media_source list * track list *
          ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, excluded) element list
    | VIDEO of ('interactive_policy, 'media) HTMLAttrs.video_element_attrs * track list *
               ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, excluded) element list
    | VIDEO_WITH_SOURCES of ('interactive_policy, 'media) HTMLAttrs.video_sources_attrs *
          media_source list * track list *
          ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, excluded) element list
    | TEXTAREA of 'interactive_policy HTMLAttrs.textarea_attrs * string
    | OUTPUT of HTMLAttrs.output_attrs *
                (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | METER of HTMLAttrs.meter_attrs *
               (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | PROGRESS of 'progress HTMLAttrs.progress_element_attrs *
                  (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, excluded, 'media) element list
    | SELECT of 'interactive_policy HTMLAttrs.select_attrs *
                (interactive_allowed, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | SELECT_WITH_BUTTON of 'interactive_policy HTMLAttrs.select_attrs *
          ('form_context, 'label_context, 'region, 'dfn, 'progress, 'media) select_button_in *
          (interactive_allowed, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | DATALIST of global_attrs *
                  (options_only, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | DATALIST_WITH_CONTENT of global_attrs *
                               (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H1 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H2 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H3 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H4 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H5 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H6 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | HR of ('content_category, 'heading_context) block_element_attrs
    | HGROUP of ('content_category, 'heading_context) heading_attrs *
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_extra_in list *
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_in *
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_extra_in list
    | ADDRESS of ('content_category, 'heading_context) block_element_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SEARCH of ('content_category, 'heading_context) block_element_attrs *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | OL of (flow_content * 'content_category) HTMLAttrs.ol_attrs *
            (HTMLAttrs.ordered_list, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) list_entry_in list
    | MENU of ('content_category, 'heading_context) block_element_attrs *
              (unit, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) list_entry_in list
    | TABLE of ('content_category, 'heading_context) block_element_attrs *
               (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) caption_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) thead_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tbody_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tfoot_in, column) table_sections
    | TABLE_WITH_SCRIPTS of ('content_category, 'heading_context) block_element_attrs * script_support list *
               (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) caption_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) thead_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tbody_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tfoot_in,
                column, script_support) scripted_sections
    (* Attribute placement requires outside_form, even for an empty form. *)
    | FORM of ((flow_content * outside_form) *
               ('content_category * 'form_context)) HTMLAttrs.form_attrs *
              (flow_content, flow_content, 'interactive_policy, inside_form, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | FIELDSET of (flow_content * 'content_category) HTMLAttrs.fieldset_attrs *
                  (flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) legend_in option *
                  (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DETAILS of ((flow_content * interactive_allowed) *
                  ('content_category * 'interactive_policy)) HTMLAttrs.details_attrs *
                 ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) summary_in *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | P of ('content_category, 'heading_context) block_element_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | PRE of ('content_category, 'heading_context) block_element_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | UL of ('content_category, 'heading_context) block_element_attrs *
            (unit, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) list_entry_in list
    | DL of ('content_category, 'heading_context) block_element_attrs *
            (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in,
             ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in) description_group list
    | DL_WITH_SCRIPTS of ('content_category, 'heading_context) block_element_attrs * script_support list *
            (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in,
             ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in) description_groups
    | DL_WITH_DIVS of ('content_category, 'heading_context) block_element_attrs *
        (global_attrs * (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in,
                         ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in) description_group) list
    | HEADER of ('content_category, 'region) region_attrs *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, excluded, 'dfn, 'progress, 'media) element list
    | NAV of ('content_category, 'heading_context) block_element_attrs *
             (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | MAIN of ('content_category, 'heading_context) block_element_attrs *
              (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SECTION of ('content_category, 'heading_context) block_element_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | ASIDE of ('content_category, 'heading_context) block_element_attrs *
               (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | ARTICLE of ('content_category, 'heading_context) block_element_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | FOOTER of ('content_category, 'region) region_attrs *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, excluded, 'dfn, 'progress, 'media) element list
    | DIV of ('content_category, 'heading_context) block_element_attrs *
             (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DIALOG of ((flow_content * flow_content) * ('content_category * 'heading_context)) HTMLAttrs.dialog_attrs *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | FIGURE of ('content_category, 'heading_context) block_element_attrs *
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) figcaption_in *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BLOCKQUOTE of ((flow_content * flow_content) * ('content_category * 'heading_context)) HTMLAttrs.quotation_attrs *
                    (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | FRAGMENT of ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | RAW of ('content_category, 'interactive_policy, 'form_context,
              'region * 'dfn * 'progress * 'media) raw_markup_in
    | RAW_SVG of 'interactive_policy svg_markup
  and ('list_kind, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) list_entry_in =
      LI of 'list_kind HTMLAttrs.li_attrs *
            (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | LIST_SCRIPT of (scripts_only, unit) metadata
    | LIST_TEMPLATE of (unit * unit) HTMLAttrs.template_attrs * template_content
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in =
      DT of global_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DT_FLOW of global_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in =
      DD of global_attrs *
            (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) figcaption_in =
      NoCaption
    | FIGCAPTION of caption_position * global_attrs *
                    (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_in =
      HEADING of heading_level * global_attrs *
                 (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_extra_in =
      GROUP_P of global_attrs *
                 (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | GROUP_SCRIPT of (scripts_only, unit) metadata
    | GROUP_TEMPLATE of (unit * unit) HTMLAttrs.template_attrs * template_content
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) caption_in =
      CAPTION of global_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) thead_in =
      THEAD of global_attrs * ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tr_in list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tbody_in =
      TBODY of global_attrs * ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tr_in list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tfoot_in =
      TFOOT of global_attrs * ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tr_in list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tr_in =
      TR of global_attrs * ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) th_or_td_in list
    | ROW_SCRIPT of (scripts_only, unit) metadata
    | ROW_TEMPLATE of (unit * unit) HTMLAttrs.template_attrs * template_content
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) th_or_td_in =
      TH of HTMLAttrs.th_attrs *
            (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | TD of HTMLAttrs.td_attrs *
            (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | CELL_SCRIPT of (scripts_only, unit) metadata
    | CELL_TEMPLATE of (unit * unit) HTMLAttrs.template_attrs * template_content
  and ('content_category, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) legend_in =
      LEGEND of global_attrs *
                ('content_category, 'content_category, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) summary_in =
      SUMMARY of global_attrs *
                 (phrasing_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('form_context, 'label_context, 'region, 'dfn, 'progress, 'media) select_button_in =
      SELECT_BUTTON of interactive_allowed HTMLAttrs.button_attrs *
                       (phrasing_content, phrasing_content, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in =
      OPTION of HTMLAttrs.option_attrs *
                (flow_content, flow_content, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | OPTGROUP of 'location HTMLAttrs.optgroup_attrs *
                  ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | OPTGROUP_WITH_LEGEND of 'location HTMLAttrs.legend_group_attrs *
                              (phrasing_content, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) legend_in *
                              ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | SELECT_SCRIPT of (scripts_only, unit) metadata
    | SELECT_TEMPLATE of (unit * unit) HTMLAttrs.template_attrs * template_content
    | SELECT_DIV of (unit, interactive_allowed * 'location, HTMLAttrs.optional) HTMLAttrs.attributes *
                    ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | SELECT_NOSCRIPT of (unit, interactive_allowed * 'location, HTMLAttrs.optional) HTMLAttrs.attributes *
                         ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | SELECT_HR of (unit, interactive_allowed * 'location, HTMLAttrs.optional) HTMLAttrs.attributes

  type ('caption, 'head, 'body, 'foot) table_data =
    ('caption, 'head, 'body, 'foot, column) table_sections

  type ('category, 'policy, 'form, 'label, 'region, 'dfn, 'progress, 'media) content_node =
    ('category, 'category, 'policy, 'form, 'label, 'region, 'dfn, 'progress, 'media) element

  (* Common annotations describe nodes outside all four excluded groups. *)
  type ('category, 'policy, 'form, 'label) node =
    ('category, 'policy, 'form, 'label, unit, unit, unit, unit) content_node
  type ('kind, 'policy, 'form, 'label) list_entry =
    ('kind, 'policy, 'form, 'label, unit, unit, unit, unit) list_entry_in
  type ('policy, 'form, 'label) dt =
    ('policy, 'form, 'label, unit, unit, unit, unit) dt_in
  type ('policy, 'form, 'label) dd =
    ('policy, 'form, 'label, unit, unit, unit, unit) dd_in
  type ('policy, 'form, 'label) figcaption =
    ('policy, 'form, 'label, unit, unit, unit, unit) figcaption_in
  type ('policy, 'form, 'label) heading =
    ('policy, 'form, 'label, unit, unit, unit, unit) heading_in
  type ('policy, 'form, 'label) heading_extra =
    ('policy, 'form, 'label, unit, unit, unit, unit) heading_extra_in
  type ('policy, 'form, 'label) caption =
    ('policy, 'form, 'label, unit, unit, unit, unit) caption_in
  type ('policy, 'form, 'label) thead =
    ('policy, 'form, 'label, unit, unit, unit, unit) thead_in
  type ('policy, 'form, 'label) tbody =
    ('policy, 'form, 'label, unit, unit, unit, unit) tbody_in
  type ('policy, 'form, 'label) tfoot =
    ('policy, 'form, 'label, unit, unit, unit, unit) tfoot_in
  type ('policy, 'form, 'label) tr =
    ('policy, 'form, 'label, unit, unit, unit, unit) tr_in
  type ('policy, 'form, 'label) th_or_td =
    ('policy, 'form, 'label, unit, unit, unit, unit) th_or_td_in
  type ('category, 'policy, 'form, 'label) legend =
    ('category, 'policy, 'form, 'label, unit, unit, unit, unit) legend_in
  type ('policy, 'form, 'label) summary =
    ('policy, 'form, 'label, unit, unit, unit, unit) summary_in
  type ('location, 'form, 'label) optgroup_or_option =
    ('location, 'form, 'label, unit, unit, unit, unit) optgroup_or_option_in

  type ('category, 'policy, 'form) content =
    ('category, 'policy, 'form, outside_label) node

  type head_content = (unit, unit) metadata
  type script = (scripts_only, unit) metadata
  type picture_source = unit picture_child

  type ('interactive_policy, 'form_context) flow_node =
    (flow_content, 'interactive_policy, 'form_context) content
  type ('interactive_policy, 'form_context) phrasing_node =
    (phrasing_content, 'interactive_policy, 'form_context) content

  type default_flow = (interactive_allowed, outside_form) flow_node
  type default_phrasing = (interactive_allowed, outside_form) phrasing_node
  type noninteractive_phrasing = (interactive_forbidden, outside_form) phrasing_node

  type ('interactive_policy, 'form_context) li =
    (unit, 'interactive_policy, 'form_context, outside_label) list_entry
  type list_item = (interactive_allowed, outside_form) li
  type ordered_list_item = (HTMLAttrs.ordered_list, interactive_allowed, outside_form, outside_label) list_entry
  type term = (interactive_allowed, outside_form, outside_label) dt
  type definition = (interactive_allowed, outside_form, outside_label) dd

  datatype head = HEAD of global_attrs * head_content list
  datatype body = BODY of HTMLAttrs.body_attrs * default_flow list
  datatype html = HTML of global_attrs * head * body

  val attributes : ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element
                   -> (string * string) list
  val headAttributes : ('location, 'script_policy) metadata -> (string * string) list
  val globalAttributes : (unit, 'placement, HTMLAttrs.optional) HTMLAttrs.attributes
                         -> (string * string) list
  val rawString : ('category, 'policy, 'form, 'exclusions) raw_markup_in -> string
  val svgString : 'interactive_policy svg_markup -> string

  val descriptionPair :
    ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in *
    ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in
    -> (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in,
        ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in)
       description_group

  val nothing : ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element
  val fragment : ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
                 -> ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element
  val toHtmlNode : string -> default_flow
  val svgIcon : string -> ('content_category, 'heading_context, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element
end

(* Only the implementation can identify the four exclusion markers with
   unit. html-lib.sml seals the tree together with its reader and writer. *)
structure HTMLInternal :> HTML where type excluded = unit =
struct
  open HTMLAttrs
  exception InvalidHTML = HTMLCheck.InvalidHTML

  (* Opaque ascription keeps the placement types distinct for callers. *)
  type flow_content = unit
  type phrasing_content = unit
  type ruby_content = unit
  type interactive_forbidden = SVGInternal.interactive_forbidden
  type outside_form = unit
  type inside_form = unit
  type outside_label = unit
  type inside_label = unit
  type excluded = unit
  type ('category, 'region) region_attrs =
    (unit, (flow_content * unit) * ('category * 'region), optional) attributes
  type 'definition definition_attrs = (unit, unit * 'definition, optional) attributes

  type ('category, 'headings) block_element_attrs =
    (unit, (flow_content * flow_content) * ('category * 'headings), optional) attributes
  type ('category, 'headings) heading_attrs =
    (unit, ('category * flow_content) * ('category * 'headings), optional) attributes
  type 'category block_attrs = ('category, 'category) block_element_attrs
  type 'content_category ruby_attrs =
    (unit, ruby_content * 'content_category, optional) attributes

  type ('category, 'policy, 'form, 'exclusions) raw_markup_in = string
  type ('category, 'policy, 'form) raw_markup =
    ('category, 'policy, 'form, unit * unit * unit * unit) raw_markup_in
  type 'interactive_policy svg_markup = string

  datatype shape =
      Default
    | Rect of int * int * int * int
    | Circle of int * int * int
    | Polygon of (int * int) list

  (* Both sides of a group have a first element and zero or more others. *)
  type ('term, 'description) description_group =
    {terms : 'term * 'term list, descriptions : 'description * 'description list}

  type col = col_attrs

  (* Parameterize columns and script-supporting elements here since
     templates and table sections are mutually recursive. *)
  type ('caption, 'head, 'body, 'foot, 'column) table_sections =
    {caption : 'caption option, columns : 'column list,
     head : 'head option, bodies : 'body list, foot : 'foot option}
  type ('caption, 'head, 'body, 'foot, 'column, 'support) scripted_sections =
    ('caption * 'support list, 'head * 'support list, 'body * 'support list,
     'foot * 'support list, 'column * 'support list) table_sections
  type ('term, 'description, 'support) scripted_group =
    ('term * 'support list, 'description * 'support list) description_group

  datatype caption_position = First | Last
  datatype heading_level = Level1 | Level2 | Level3 | Level4 | Level5 | Level6
  datatype media_source = MEDIA_SOURCE of media_source_attrs
  datatype track = TRACK of track_attrs

  type options_only = unit
  type scripts_only = unit
  type scripts_forbidden = unit

  datatype ('location, 'script_policy) metadata =
      TITLE of ('location * 'script_policy) title_attrs * string
    | Head_BASE of ('location * 'script_policy) base_attrs
    | Head_TEMPLATE of ('location * 'script_policy) template_attrs * template_content
    | META of 'location metadata_attrs
    | LINK of 'location resource_attrs
    | STYLE of 'location style_attrs * string
    | HEAD_NOSCRIPT of ('location * 'script_policy) title_attrs *
                       (unit, scripts_forbidden) metadata list
    | SCRIPT of 'script_policy script_attrs
    | INLINE_SCRIPT of 'script_policy inline_script_attrs * string
    | MODULE_SCRIPT of 'script_policy module_attrs
    | INLINE_MODULE of 'script_policy inline_module_attrs * string
    | IMPORT_MAP of 'script_policy script_data_attrs * string
    | SPECULATION_RULES of 'script_policy script_data_attrs * string
    | DATA_BLOCK of 'script_policy script_data_attrs * string * string

  and template_content =
      FLOW of (flow_content, flow_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) element list
    | ITEMS of (ordered_list, interactive_allowed, outside_form, outside_label,
                unit, unit, unit, unit) list_entry_in list
    | OPTIONS of (options_only, outside_form, outside_label, unit, unit, unit, unit) optgroup_or_option_in list
    | SELECT_PARTS of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) optgroup_or_option_in list
    | HEAD_PARTS of (unit, unit) metadata list
    | MIXED_PARTS of template_part list
    | DESCRIPTION_PARTS of description_part list
    | RUBY_PARTS of (ruby_content, ruby_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) element list
    | PICTURE_SOURCES of unit picture_child list
    | MEDIA_PARTS of media_source list * track list
    | SUMMARY_PART of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) summary_in
    | LEGEND_PART of (flow_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) legend_in
    | FIGCAPTION_PART of global_attrs *
        (flow_content, flow_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) element list
    | ROWS of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tr_in list
    | CELLS of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) th_or_td_in list
    | TABLE_PARTS of ((interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) caption_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) thead_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tbody_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tfoot_in, column) table_sections
    | TABLE_PARTS_WITH_SCRIPTS of script_support list *
                     ((interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) caption_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) thead_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tbody_in,
                      (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) tfoot_in,
                      column, script_support) scripted_sections

  and template_part =
      PART_METADATA of (unit, unit) metadata
    | PART_FLOW of (flow_content, flow_content, interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) element
  (* A template can supply just one side of a description group. *)
  and description_part =
      TERM of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) dt_in
    | DESCRIPTION of (interactive_allowed, outside_form, outside_label, unit, unit, unit, unit) dd_in
    | DESCRIPTION_SUPPORT of script_support
  and script_support =
      SUPPORT_SCRIPT of (scripts_only, unit) metadata
    | SUPPORT_TEMPLATE of (unit * unit) template_attrs * template_content
  and column =
      COL of col
    | COLGROUP of global_attrs * col list
    | COLGROUP_SPAN of col
    | COLGROUP_WITH_TEMPLATES of global_attrs * column_child list
  and column_child =
      GROUP_COL of col
    | GROUP_COL_TEMPLATE of (unit * unit) template_attrs * template_content
  and ('term, 'description) description_groups =
      BARE_GROUPS of ('term, 'description, script_support) scripted_group list
    | WRAPPED_GROUPS of (global_attrs * script_support list *
                         ('term, 'description, script_support) scripted_group * script_support list) list

  and 'position picture_child =
      SOURCE of 'position picture_source_attrs
    | PICTURE_SCRIPT of (scripts_only, unit) metadata
    | PICTURE_TEMPLATE of (unit * unit) template_attrs * template_content

  (* Ordinary nodes use the same category for blocks and headings.
     SUMMARY permits headings while excluding other block elements. *)
  and ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context,
       'region, 'dfn, 'progress, 'media) element =
      TEXT of string
    | SVG of SVGInternal.attrs *
             ('interactive_policy,
              (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context,
               'region, 'dfn, 'progress, 'media) element,
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context,
               'region, 'dfn, 'progress, 'media) element,
              (flow_content, flow_content, interactive_forbidden, 'form_context, 'label_context,
               'region, 'dfn, 'progress, 'media) element,
              (phrasing_content, phrasing_content, interactive_forbidden, 'form_context, 'label_context,
               'region, 'dfn, 'progress, 'media) element) SVGInternal.element_in list
    | MATH of math_attrs *
              ((flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context,
                'region, 'dfn, 'progress, 'media) element,
               (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context,
                'region, 'dfn, 'progress, 'media) element) MathMLInternal.expression_in list
    | IMG of 'interactive_policy img_attrs
    | PICTURE of global_attrs * unit picture_child list * 'interactive_policy img_attrs
    | PICTURE_WITH_SCRIPTS of global_attrs * unit picture_child list *
                              'interactive_policy img_attrs * scripts_only picture_child list
    | MAP of map_attrs *
             ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | AREA of area_attrs * string * shape
    | INERT_AREA of global_attrs * shape
    | BODY_META of meta_attrs
    | BODY_LINK of link_attrs
    | BODY_SCRIPT of (scripts_only, unit) metadata
    | NOSCRIPT of global_attrs *
                  ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | TIME of time_attrs * string
    | SPAN of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | CODE of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | B of global_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | I of global_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | EM of global_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | STRONG of global_attrs *
                (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SMALL of global_attrs *
               (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | S of global_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | CITE of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DFN of 'dfn definition_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, excluded, 'progress, 'media) element list
    | ABBR of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | VAR of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SAMP of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | KBD of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SUB of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SUP of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | U of global_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | MARK of global_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BDI of global_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | Q of quote_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DATA of data_attrs *
              (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BDO of bdo_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | TIME_WITH_CONTENT of dated_time_attrs *
                           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BR of global_attrs
    | WBR of global_attrs
    | RUBY of global_attrs *
              (ruby_content, ruby_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | RT of 'content_category ruby_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | RP of 'content_category ruby_attrs * string
    | INS of edit_attrs *
             ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DEL of edit_attrs *
             ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | A of 'interactive_policy anchor_attrs *
           ('content_category, 'heading_context, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BUTTON of 'interactive_policy button_attrs *
                (phrasing_content, phrasing_content, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | LABEL of ((interactive_allowed * outside_label) *
                ('interactive_policy * 'label_context)) label_attrs *
               (phrasing_content, phrasing_content, interactive_allowed, 'form_context, inside_label, 'region, 'dfn, 'progress, 'media) element list
    | INPUT of 'interactive_policy input_attrs
    | IMAGE_INPUT of 'interactive_policy image_input_attrs
    | SELECTEDCONTENT of (unit, interactive_forbidden * 'interactive_policy, optional) attributes
    | SLOT of slot_attrs *
              ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | TEMPLATE of (unit * unit) template_attrs * template_content
    | IFRAME of 'interactive_policy iframe_attrs
    | EMBED of 'interactive_policy embed_attrs
    | OBJECT of object_attrs *
                ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | CANVAS of canvas_attrs *
                ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | AUDIO of ('interactive_policy, 'media) audio_element_attrs * track list *
               ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, excluded) element list
    | AUDIO_WITH_SOURCES of ('interactive_policy, 'media) audio_sources_attrs *
          media_source list * track list *
          ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, excluded) element list
    | VIDEO of ('interactive_policy, 'media) video_element_attrs * track list *
               ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, excluded) element list
    | VIDEO_WITH_SOURCES of ('interactive_policy, 'media) video_sources_attrs *
          media_source list * track list *
          ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, excluded) element list
    | TEXTAREA of 'interactive_policy textarea_attrs * string
    | OUTPUT of output_attrs *
                (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | METER of meter_attrs *
               (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | PROGRESS of 'progress progress_element_attrs *
                  (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, excluded, 'media) element list
    | SELECT of 'interactive_policy select_attrs *
                (interactive_allowed, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | SELECT_WITH_BUTTON of 'interactive_policy select_attrs *
          ('form_context, 'label_context, 'region, 'dfn, 'progress, 'media) select_button_in *
          (interactive_allowed, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | DATALIST of global_attrs *
                  (options_only, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | DATALIST_WITH_CONTENT of global_attrs *
                               (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H1 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H2 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H3 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H4 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H5 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | H6 of ('content_category, 'heading_context) heading_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | HR of ('content_category, 'heading_context) block_element_attrs
    | HGROUP of ('content_category, 'heading_context) heading_attrs *
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_extra_in list *
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_in *
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_extra_in list
    | ADDRESS of ('content_category, 'heading_context) block_element_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SEARCH of ('content_category, 'heading_context) block_element_attrs *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | OL of (flow_content * 'content_category) ol_attrs *
            (ordered_list, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) list_entry_in list
    | MENU of ('content_category, 'heading_context) block_element_attrs *
              (unit, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) list_entry_in list
    | TABLE of ('content_category, 'heading_context) block_element_attrs *
               (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) caption_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) thead_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tbody_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tfoot_in, column) table_sections
    | TABLE_WITH_SCRIPTS of ('content_category, 'heading_context) block_element_attrs * script_support list *
               (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) caption_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) thead_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tbody_in,
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tfoot_in,
                column, script_support) scripted_sections
    | FORM of ((flow_content * outside_form) *
               ('content_category * 'form_context)) form_attrs *
              (flow_content, flow_content, 'interactive_policy, inside_form, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | FIELDSET of (flow_content * 'content_category) fieldset_attrs *
                  (flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) legend_in option *
                  (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DETAILS of ((flow_content * interactive_allowed) *
                  ('content_category * 'interactive_policy)) details_attrs *
                 ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) summary_in *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | P of ('content_category, 'heading_context) block_element_attrs *
           (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | PRE of ('content_category, 'heading_context) block_element_attrs *
             (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | UL of ('content_category, 'heading_context) block_element_attrs *
            (unit, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) list_entry_in list
    | DL of ('content_category, 'heading_context) block_element_attrs *
            (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in,
             ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in) description_group list
    | DL_WITH_SCRIPTS of ('content_category, 'heading_context) block_element_attrs * script_support list *
            (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in,
             ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in) description_groups
    | DL_WITH_DIVS of ('content_category, 'heading_context) block_element_attrs *
        (global_attrs * (('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in,
                         ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in) description_group) list
    | HEADER of ('content_category, 'region) region_attrs *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, excluded, 'dfn, 'progress, 'media) element list
    | NAV of ('content_category, 'heading_context) block_element_attrs *
             (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | MAIN of ('content_category, 'heading_context) block_element_attrs *
              (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | SECTION of ('content_category, 'heading_context) block_element_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | ASIDE of ('content_category, 'heading_context) block_element_attrs *
               (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | ARTICLE of ('content_category, 'heading_context) block_element_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | FOOTER of ('content_category, 'region) region_attrs *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, excluded, 'dfn, 'progress, 'media) element list
    | DIV of ('content_category, 'heading_context) block_element_attrs *
             (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DIALOG of ((flow_content * flow_content) * ('content_category * 'heading_context)) dialog_attrs *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | FIGURE of ('content_category, 'heading_context) block_element_attrs *
                ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) figcaption_in *
                (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | BLOCKQUOTE of ((flow_content * flow_content) * ('content_category * 'heading_context)) quotation_attrs *
                    (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | FRAGMENT of ('content_category, 'heading_context, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | RAW of ('content_category, 'interactive_policy, 'form_context,
              'region * 'dfn * 'progress * 'media) raw_markup_in
    | RAW_SVG of 'interactive_policy svg_markup
  and ('list_kind, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) list_entry_in =
      LI of 'list_kind li_attrs *
            (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | LIST_SCRIPT of (scripts_only, unit) metadata
    | LIST_TEMPLATE of (unit * unit) template_attrs * template_content
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dt_in =
      DT of global_attrs *
            (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | DT_FLOW of global_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) dd_in =
      DD of global_attrs *
            (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) figcaption_in =
      NoCaption
    | FIGCAPTION of caption_position * global_attrs *
                    (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_in =
      HEADING of heading_level * global_attrs *
                 (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) heading_extra_in =
      GROUP_P of global_attrs *
                 (phrasing_content, phrasing_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | GROUP_SCRIPT of (scripts_only, unit) metadata
    | GROUP_TEMPLATE of (unit * unit) template_attrs * template_content
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) caption_in =
      CAPTION of global_attrs *
                 (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) thead_in =
      THEAD of global_attrs * ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tr_in list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tbody_in =
      TBODY of global_attrs * ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tr_in list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tfoot_in =
      TFOOT of global_attrs * ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tr_in list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) tr_in =
      TR of global_attrs * ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) th_or_td_in list
    | ROW_SCRIPT of (scripts_only, unit) metadata
    | ROW_TEMPLATE of (unit * unit) template_attrs * template_content
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) th_or_td_in =
      TH of th_attrs *
            (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | TD of td_attrs *
            (flow_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | CELL_SCRIPT of (scripts_only, unit) metadata
    | CELL_TEMPLATE of (unit * unit) template_attrs * template_content
  and ('content_category, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) legend_in =
      LEGEND of global_attrs *
                ('content_category, 'content_category, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) summary_in =
      SUMMARY of global_attrs *
                 (phrasing_content, flow_content, 'interactive_policy, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('form_context, 'label_context, 'region, 'dfn, 'progress, 'media) select_button_in =
      SELECT_BUTTON of interactive_allowed button_attrs *
                       (phrasing_content, phrasing_content, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
  and ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in =
      OPTION of option_attrs *
                (flow_content, flow_content, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) element list
    | OPTGROUP of 'location optgroup_attrs *
                  ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | OPTGROUP_WITH_LEGEND of 'location legend_group_attrs *
                              (phrasing_content, interactive_forbidden, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) legend_in *
                              ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | SELECT_SCRIPT of (scripts_only, unit) metadata
    | SELECT_TEMPLATE of (unit * unit) template_attrs * template_content
    | SELECT_DIV of (unit, interactive_allowed * 'location, optional) attributes *
                    ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | SELECT_NOSCRIPT of (unit, interactive_allowed * 'location, optional) attributes *
                         ('location, 'form_context, 'label_context, 'region, 'dfn, 'progress, 'media) optgroup_or_option_in list
    | SELECT_HR of (unit, interactive_allowed * 'location, optional) attributes

  type ('caption, 'head, 'body, 'foot) table_data =
    ('caption, 'head, 'body, 'foot, column) table_sections

  type ('category, 'policy, 'form, 'label, 'region, 'dfn, 'progress, 'media) content_node =
    ('category, 'category, 'policy, 'form, 'label, 'region, 'dfn, 'progress, 'media) element

  (* Common annotations describe nodes outside all four excluded groups. *)
  type ('category, 'policy, 'form, 'label) node =
    ('category, 'policy, 'form, 'label, unit, unit, unit, unit) content_node
  type ('kind, 'policy, 'form, 'label) list_entry =
    ('kind, 'policy, 'form, 'label, unit, unit, unit, unit) list_entry_in
  type ('policy, 'form, 'label) dt =
    ('policy, 'form, 'label, unit, unit, unit, unit) dt_in
  type ('policy, 'form, 'label) dd =
    ('policy, 'form, 'label, unit, unit, unit, unit) dd_in
  type ('policy, 'form, 'label) figcaption =
    ('policy, 'form, 'label, unit, unit, unit, unit) figcaption_in
  type ('policy, 'form, 'label) heading =
    ('policy, 'form, 'label, unit, unit, unit, unit) heading_in
  type ('policy, 'form, 'label) heading_extra =
    ('policy, 'form, 'label, unit, unit, unit, unit) heading_extra_in
  type ('policy, 'form, 'label) caption =
    ('policy, 'form, 'label, unit, unit, unit, unit) caption_in
  type ('policy, 'form, 'label) thead =
    ('policy, 'form, 'label, unit, unit, unit, unit) thead_in
  type ('policy, 'form, 'label) tbody =
    ('policy, 'form, 'label, unit, unit, unit, unit) tbody_in
  type ('policy, 'form, 'label) tfoot =
    ('policy, 'form, 'label, unit, unit, unit, unit) tfoot_in
  type ('policy, 'form, 'label) tr =
    ('policy, 'form, 'label, unit, unit, unit, unit) tr_in
  type ('policy, 'form, 'label) th_or_td =
    ('policy, 'form, 'label, unit, unit, unit, unit) th_or_td_in
  type ('category, 'policy, 'form, 'label) legend =
    ('category, 'policy, 'form, 'label, unit, unit, unit, unit) legend_in
  type ('policy, 'form, 'label) summary =
    ('policy, 'form, 'label, unit, unit, unit, unit) summary_in
  type ('location, 'form, 'label) optgroup_or_option =
    ('location, 'form, 'label, unit, unit, unit, unit) optgroup_or_option_in

  type ('category, 'policy, 'form) content =
    ('category, 'policy, 'form, outside_label) node

  type head_content = (unit, unit) metadata
  type script = (scripts_only, unit) metadata
  type picture_source = unit picture_child

  type ('interactive_policy, 'form_context) flow_node =
    (flow_content, 'interactive_policy, 'form_context) content
  type ('interactive_policy, 'form_context) phrasing_node =
    (phrasing_content, 'interactive_policy, 'form_context) content

  type default_flow = (interactive_allowed, outside_form) flow_node
  type default_phrasing = (interactive_allowed, outside_form) phrasing_node
  type noninteractive_phrasing = (interactive_forbidden, outside_form) phrasing_node

  type ('interactive_policy, 'form_context) li =
    (unit, 'interactive_policy, 'form_context, outside_label) list_entry
  type list_item = (interactive_allowed, outside_form) li
  type ordered_list_item = (ordered_list, interactive_allowed, outside_form, outside_label) list_entry
  type term = (interactive_allowed, outside_form, outside_label) dt
  type definition = (interactive_allowed, outside_form, outside_label) dd

  datatype head = HEAD of global_attrs * head_content list
  datatype body = BODY of body_attrs * default_flow list
  datatype html = HTML of global_attrs * head * body

  fun rawString s = s
  fun svgString s = s
  val globalAttributes = toList
  fun withType kind attrs = ("type", kind) :: toList attrs
  fun headAttributes (TITLE (attrs, _)) = toList attrs
    | headAttributes (Head_BASE attrs) = toList attrs
    | headAttributes (Head_TEMPLATE (attrs, _)) = toList attrs
    | headAttributes (META attrs) = toList attrs
    | headAttributes (LINK attrs) = toList attrs
    | headAttributes (STYLE (attrs, _)) = toList attrs
    | headAttributes (HEAD_NOSCRIPT (attrs, _)) = toList attrs
    | headAttributes (SCRIPT attrs) = toList attrs
    | headAttributes (INLINE_SCRIPT (attrs, _)) = toList attrs
    | headAttributes (MODULE_SCRIPT attrs) = withType "module" attrs
    | headAttributes (INLINE_MODULE (attrs, _)) = withType "module" attrs
    | headAttributes (IMPORT_MAP (attrs, _)) = withType "importmap" attrs
    | headAttributes (SPECULATION_RULES (attrs, _)) = withType "speculationrules" attrs
    | headAttributes (DATA_BLOCK (attrs, mime, _)) = withType (HTMLCheck.dataType mime) attrs

  fun shapeAttributes shape =
    let
      fun coordinate n =
        let val text = Int.toString n
        in if n < 0 then "-" ^ String.extract (text, 1, NONE) else text end
      fun coords kind numbers =
        [("shape", kind), ("coords", String.concatWith "," (map coordinate numbers))]
    in
      case shape of
        Default => [("shape", "default")]
      | Rect (left, top, right, bottom) => coords "rect" [left, top, right, bottom]
      | Circle (x, y, radius) => coords "circle" [x, y, radius]
      | Polygon points => coords "poly" (List.concat (map (fn (x, y) => [x, y]) points))
    end

  fun attributes (H1 (attrs, _)) = toList attrs
    | attributes (H2 (attrs, _)) = toList attrs
    | attributes (H3 (attrs, _)) = toList attrs
    | attributes (H4 (attrs, _)) = toList attrs
    | attributes (H5 (attrs, _)) = toList attrs
    | attributes (H6 (attrs, _)) = toList attrs
    | attributes (HR attrs) = toList attrs
    | attributes (HGROUP (attrs, _, _, _)) = toList attrs
    | attributes (ADDRESS (attrs, _)) = toList attrs
    | attributes (SEARCH (attrs, _)) = toList attrs
    | attributes (OL (attrs, _)) = toList attrs
    | attributes (MENU (attrs, _)) = toList attrs
    | attributes (TABLE (attrs, _)) = toList attrs
    | attributes (TABLE_WITH_SCRIPTS (attrs, _, _)) = toList attrs
    | attributes (FORM (attrs, _)) = toList attrs
    | attributes (FIELDSET (attrs, _, _)) = toList attrs
    | attributes (DETAILS (attrs, _, _)) = toList attrs
    | attributes (SLOT (attrs, _)) = toList attrs
    | attributes (TEMPLATE (attrs, _)) = toList attrs
    | attributes (IFRAME attrs) = toList attrs
    | attributes (EMBED attrs) = toList attrs
    | attributes (OBJECT (attrs, _)) = toList attrs
    | attributes (CANVAS (attrs, _)) = toList attrs
    | attributes (AUDIO (attrs, _, _)) = toList attrs
    | attributes (AUDIO_WITH_SOURCES (attrs, _, _, _)) = toList attrs
    | attributes (VIDEO (attrs, _, _)) = toList attrs
    | attributes (VIDEO_WITH_SOURCES (attrs, _, _, _)) = toList attrs
    | attributes (TEXTAREA (attrs, _)) = toList attrs
    | attributes (OUTPUT (attrs, _)) = toList attrs
    | attributes (METER (attrs, _)) = toList attrs
    | attributes (PROGRESS (attrs, _)) = toList attrs
    | attributes (SELECT (attrs, _)) = toList attrs
    | attributes (SELECT_WITH_BUTTON (attrs, _, _)) = toList attrs
    | attributes (DATALIST (attrs, _)) = toList attrs
    | attributes (DATALIST_WITH_CONTENT (attrs, _)) = toList attrs
    | attributes (P (attrs, _)) = toList attrs
    | attributes (PRE (attrs, _)) = toList attrs
    | attributes (UL (attrs, _)) = toList attrs
    | attributes (DL (attrs, _)) = toList attrs
    | attributes (DL_WITH_SCRIPTS (attrs, _, _)) = toList attrs
    | attributes (DL_WITH_DIVS (attrs, _)) = toList attrs
    | attributes (HEADER (attrs, _)) = toList attrs
    | attributes (NAV (attrs, _)) = toList attrs
    | attributes (MAIN (attrs, _)) = toList attrs
    | attributes (SECTION (attrs, _)) = toList attrs
    | attributes (ASIDE (attrs, _)) = toList attrs
    | attributes (ARTICLE (attrs, _)) = toList attrs
    | attributes (FOOTER (attrs, _)) = toList attrs
    | attributes (DIV (attrs, _)) = toList attrs
    | attributes (DIALOG (attrs, _)) = toList attrs
    | attributes (FIGURE (attrs, _, _)) = toList attrs
    | attributes (BLOCKQUOTE (attrs, _)) = toList attrs
    | attributes (TEXT _) = []
    | attributes (MATH (attrs, _)) = toList attrs
    | attributes (IMG attrs) = toList attrs
    | attributes (PICTURE (attrs, _, _)) = toList attrs
    | attributes (PICTURE_WITH_SCRIPTS (attrs, _, _, _)) = toList attrs
    | attributes (MAP (attrs, _)) = toList attrs
    | attributes (AREA (attrs, text, shape)) =
        toList attrs @ [("alt", text)] @ shapeAttributes shape
    | attributes (INERT_AREA (attrs, shape)) = toList attrs @ shapeAttributes shape
    | attributes (BODY_META attrs) = toList attrs
    | attributes (BODY_LINK attrs) = toList attrs
    | attributes (BODY_SCRIPT script) = headAttributes script
    | attributes (NOSCRIPT (attrs, _)) = toList attrs
    | attributes (TIME (attrs, _)) = toList attrs
    | attributes (SPAN (attrs, _)) = toList attrs
    | attributes (CODE (attrs, _)) = toList attrs
    | attributes (B (attrs, _)) = toList attrs
    | attributes (I (attrs, _)) = toList attrs
    | attributes (EM (attrs, _)) = toList attrs
    | attributes (STRONG (attrs, _)) = toList attrs
    | attributes (SMALL (attrs, _)) = toList attrs
    | attributes (S (attrs, _)) = toList attrs
    | attributes (CITE (attrs, _)) = toList attrs
    | attributes (DFN (attrs, _)) = toList attrs
    | attributes (ABBR (attrs, _)) = toList attrs
    | attributes (VAR (attrs, _)) = toList attrs
    | attributes (SAMP (attrs, _)) = toList attrs
    | attributes (KBD (attrs, _)) = toList attrs
    | attributes (SUB (attrs, _)) = toList attrs
    | attributes (SUP (attrs, _)) = toList attrs
    | attributes (U (attrs, _)) = toList attrs
    | attributes (MARK (attrs, _)) = toList attrs
    | attributes (BDI (attrs, _)) = toList attrs
    | attributes (Q (attrs, _)) = toList attrs
    | attributes (DATA (attrs, _)) = toList attrs
    | attributes (BDO (attrs, _)) = toList attrs
    | attributes (TIME_WITH_CONTENT (attrs, _)) = toList attrs
    | attributes (RUBY (attrs, _)) = toList attrs
    | attributes (RT (attrs, _)) = toList attrs
    | attributes (RP (attrs, _)) = toList attrs
    | attributes (INS (attrs, _)) = toList attrs
    | attributes (DEL (attrs, _)) = toList attrs
    | attributes (BR attrs) = toList attrs
    | attributes (WBR attrs) = toList attrs
    | attributes (A (attrs, _)) = toList attrs
    | attributes (BUTTON (attrs, _)) = toList attrs
    | attributes (LABEL (attrs, _)) = toList attrs
    | attributes (INPUT attrs) = toList attrs
    | attributes (IMAGE_INPUT attrs) = ("type", "image") :: toList attrs
    | attributes (SELECTEDCONTENT attrs) = toList attrs
    | attributes (FRAGMENT _) = []
    | attributes (RAW _) = []
    | attributes (SVG (attrs, _)) = SVGInternal.Attr.toList attrs
    | attributes (RAW_SVG _) = []

  fun descriptionPair (term, description) =
    {terms=(term, []), descriptions=(description, [])}

  val toHtmlNode = RAW
  val svgIcon = RAW_SVG
  val nothing = FRAGMENT []
  val fragment = FRAGMENT
end
