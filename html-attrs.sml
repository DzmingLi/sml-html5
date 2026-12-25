signature HTML_ATTRIBUTES =
sig
  (* The tag chooses the allowed attribute names. Placement constrains
     where a constructed element can appear. The remaining parameters
     track which slots change when two sets of attributes are combined. *)
  type ('tag, 'placement, 'free, 'used, 'before, 'after) attrs

  (* Attribute lists are a read-only view. Only the setters and % can
     construct the abstract attribute sets accepted by HTML. *)
  val toList : ('tag, 'placement, 'free, 'used, 'before, 'after) attrs
               -> (string * string) list
  val noAttrs : ('tag, 'placement * 'placement, 'free, 'used, 'state, 'state) attrs

  type interactive_allowed
  type href and rel and hreflang and mime
  type src and alt and width and height and defer and async and no_module
  type name and content_value and placeholder and datetime and label_for
  type srcset and sizes and media and target and download and ping
  type data_value and citation
  type integrity and blocking and use_map and is_map and controls
  type ordered_list and item_value
  type list_start and reversed and is_open and span
  type col_span and row_span and abbr and headers
  type action and no_validate and enc_type and disabled
  type is_required and multiple and rows
  type submitter and 'kind form_owner
  type form_id = unit form_owner
  type image_srcset and image_sizes and as_resource and closed_by and body_tag
  type cols and read_only and min_length and max_length
  type wrap and output_for and select_size and label
  type selected and list_id and input_kind and input_value and max_value
  type min_value and low and high and optimum
  type poster and loop and muted and autoplay
  type plays_inline and src_lang and default_track and srcdoc
  type sandbox and allow and allow_fullscreen and object_data
  type frame_name
  type is_checked and accept and step and pattern and input_size and input_name
  type alpha
  type alt_text and math_namespace and display_style
  datatype math_display = Inline | Block
  datatype color_space = LimitedSRGB | DisplayP3
  datatype form_method = Get | Post | Dialog
  datatype list_type = Decimal | LowerAlpha | UpperAlpha | LowerRoman | UpperRoman
  datatype cell_scope = Row | Col | RowGroup | ColGroup
  datatype track_kind = Subtitles | Captions | Descriptions | Chapters | Metadata
  datatype preload_mode = NoPreload | PreloadMetadata | PreloadAuto
  datatype shadow_mode = OpenShadow | ClosedShadow
  datatype button_type = Button | Submit | Reset

  (* The second requirement slot carries one independent entry per input
     format. An input type can change just its own entry. All other entries
     must pass through unchanged. Text is the default when type is omitted. *)
  type ('number, 'date, 'month, 'week, 'time, 'local_time, 'color) formats =
    {number : 'number, date : 'date, month : 'month, week : 'week,
     time : 'time, localTime : 'local_time, color : 'color}
  (* Fields available on an implicit Text input use the ordinary duplicate
     check. An explicit type reserves the slots it disallows. For example,
     Password reserves listId while Email leaves it available. *)
  type ('auto, 'hint, 'list, 'required, 'readonly, 'min, 'max, 'pattern, 'size, 'text) text_fields =
    {autocomplete : 'auto, placeholder : 'hint, list : 'list, required : 'required,
     readOnly : 'readonly, minLength : 'min, maxLength : 'max, pattern : 'pattern,
     size : 'size, text : 'text}

  (* The remaining fields require an explicit type. Each setter swaps a
     pair next to the value formats. Only an input type that admits
     that field can absorb the swap. The two color fields are independent. *)
  type ('checked, 'multiple, 'step, 'accept, 'color) input_options =
    {checked : 'checked, multiple : 'multiple, step : 'step, accept : 'accept, color : 'color}

  type ('before, 'after, 'free, 'used, 'fields_in, 'fields_out, 'options_in, 'options_out) input_type
  val Text :
    ('formats, 'formats, 'free, 'used,
     'fields, 'fields, 'options, 'options) input_type
  val Search :
    ('formats, 'formats, 'free, 'used,
     'fields, 'fields, 'options, 'options) input_type
  val Tel :
    ('formats, 'formats, 'free, 'used,
     'fields, 'fields, 'options, 'options) input_type
  val Url :
    ('formats, 'formats, 'free, 'used,
     'fields, 'fields, 'options, 'options) input_type
  val Password :
    ('formats, 'formats, 'free, 'used,
     ('auto, 'hint, 'free, 'required, 'readonly, 'min, 'max, 'pattern, 'size, 'text) text_fields,
     ('auto, 'hint, 'used, 'required, 'readonly, 'min, 'max, 'pattern, 'size, 'text) text_fields, 'options, 'options) input_type
  val Email :
    ('formats, 'formats, 'free, 'used,
     'fields, 'fields,
     ('checked_flag, 'multiple_in, 'step_flag, 'accept_flag, 'color_flag) input_options,
     ('checked_flag, 'multiple_out, 'step_flag, 'accept_flag, 'color_flag) input_options) input_type
  val Hidden :
    ('formats, 'formats, 'free, 'used,
     ('auto, 'free, 'free, 'free, 'free, 'free, 'free, 'free, 'free, 'text) text_fields,
     ('auto, 'used, 'used, 'used, 'used, 'used, 'used, 'used, 'used, 'text) text_fields, 'options, 'options) input_type
  val Checkbox :
    ('formats, 'formats, 'free, 'used,
     ('free, 'free, 'free, 'required, 'free, 'free, 'free, 'free, 'free, 'text) text_fields,
     ('used, 'used, 'used, 'required, 'used, 'used, 'used, 'used, 'used, 'text) text_fields,
     ('checked_in, 'multiple_flag, 'step_flag, 'accept_flag, 'color_flag) input_options,
     ('checked_out, 'multiple_flag, 'step_flag, 'accept_flag, 'color_flag) input_options) input_type
  val Radio :
    ('formats, 'formats, 'free, 'used,
     ('free, 'free, 'free, 'required, 'free, 'free, 'free, 'free, 'free, 'text) text_fields,
     ('used, 'used, 'used, 'required, 'used, 'used, 'used, 'used, 'used, 'text) text_fields,
     (('checked_in * 'switch), 'multiple_flag, 'step_flag, 'accept_flag, 'color_flag) input_options,
     (('checked_out * 'switch), 'multiple_flag, 'step_flag, 'accept_flag, 'color_flag) input_options) input_type
  val File :
    ('formats, 'formats, 'free, 'used,
     ('free, 'free, 'free, 'required, 'free, 'free, 'free, 'free, 'free, 'free) text_fields,
     ('used, 'used, 'used, 'required, 'used, 'used, 'used, 'used, 'used, 'used) text_fields,
     ('checked_flag, 'multiple_in, 'step_flag, 'accept_in, 'color_flag) input_options,
     ('checked_flag, 'multiple_out, 'step_flag, 'accept_out, 'color_flag) input_options) input_type
  val SubmitInput :
    ('formats, 'formats, 'free, 'used,
     ('free, 'free, 'free, 'free, 'free, 'free, 'free, 'free, 'free, 'text) text_fields,
     ('used, 'used, 'used, 'used, 'used, 'used, 'used, 'used, 'used, 'text) text_fields, 'options, 'options) input_type
  val ResetInput :
    ('formats, 'formats, 'free, 'used,
     ('free, 'free, 'free, 'free, 'free, 'free, 'free, 'free, 'free, 'text) text_fields,
     ('used, 'used, 'used, 'used, 'used, 'used, 'used, 'used, 'used, 'text) text_fields, 'options, 'options) input_type
  val ButtonInput :
    ('formats, 'formats, 'free, 'used,
     ('free, 'free, 'free, 'free, 'free, 'free, 'free, 'free, 'free, 'text) text_fields,
     ('used, 'used, 'used, 'used, 'used, 'used, 'used, 'used, 'used, 'text) text_fields, 'options, 'options) input_type
  val Number :
    (('from, 'date, 'month, 'week, 'time, 'local_time, 'color) formats,
     ('to, 'date, 'month, 'week, 'time, 'local_time, 'color) formats, 'free, 'used,
     ('auto, 'hint, 'list, 'required, 'readonly, 'free, 'free, 'free, 'free, 'free) text_fields,
     ('auto, 'hint, 'list, 'required, 'readonly, 'used, 'used, 'used, 'used, 'used) text_fields,
     ('checked_flag, 'multiple_flag, 'step_in, 'accept_flag, 'color_flag) input_options,
     ('checked_flag, 'multiple_flag, 'step_out, 'accept_flag, 'color_flag) input_options) input_type
  val Range :
    (('from, 'date, 'month, 'week, 'time, 'local_time, 'color) formats,
     ('to, 'date, 'month, 'week, 'time, 'local_time, 'color) formats, 'free, 'used,
     ('auto, 'free, 'list, 'free, 'free, 'free, 'free, 'free, 'free, 'free) text_fields,
     ('auto, 'used, 'list, 'used, 'used, 'used, 'used, 'used, 'used, 'used) text_fields,
     ('checked_flag, 'multiple_flag, 'step_in, 'accept_flag, 'color_flag) input_options,
     ('checked_flag, 'multiple_flag, 'step_out, 'accept_flag, 'color_flag) input_options) input_type
  val Date :
    (('number, 'from, 'month, 'week, 'time, 'local_time, 'color) formats,
     ('number, 'to, 'month, 'week, 'time, 'local_time, 'color) formats, 'free, 'used,
     ('auto, 'free, 'list, 'required, 'readonly, 'free, 'free, 'free, 'free, 'free) text_fields,
     ('auto, 'used, 'list, 'required, 'readonly, 'used, 'used, 'used, 'used, 'used) text_fields,
     ('checked_flag, 'multiple_flag, 'step_in, 'accept_flag, 'color_flag) input_options,
     ('checked_flag, 'multiple_flag, 'step_out, 'accept_flag, 'color_flag) input_options) input_type
  val Month :
    (('number, 'date, 'from, 'week, 'time, 'local_time, 'color) formats,
     ('number, 'date, 'to, 'week, 'time, 'local_time, 'color) formats, 'free, 'used,
     ('auto, 'free, 'list, 'required, 'readonly, 'free, 'free, 'free, 'free, 'free) text_fields,
     ('auto, 'used, 'list, 'required, 'readonly, 'used, 'used, 'used, 'used, 'used) text_fields,
     ('checked_flag, 'multiple_flag, 'step_in, 'accept_flag, 'color_flag) input_options,
     ('checked_flag, 'multiple_flag, 'step_out, 'accept_flag, 'color_flag) input_options) input_type
  val Week :
    (('number, 'date, 'month, 'from, 'time, 'local_time, 'color) formats,
     ('number, 'date, 'month, 'to, 'time, 'local_time, 'color) formats, 'free, 'used,
     ('auto, 'free, 'list, 'required, 'readonly, 'free, 'free, 'free, 'free, 'free) text_fields,
     ('auto, 'used, 'list, 'required, 'readonly, 'used, 'used, 'used, 'used, 'used) text_fields,
     ('checked_flag, 'multiple_flag, 'step_in, 'accept_flag, 'color_flag) input_options,
     ('checked_flag, 'multiple_flag, 'step_out, 'accept_flag, 'color_flag) input_options) input_type
  val Time :
    (('number, 'date, 'month, 'week, 'from, 'local_time, 'color) formats,
     ('number, 'date, 'month, 'week, 'to, 'local_time, 'color) formats, 'free, 'used,
     ('auto, 'free, 'list, 'required, 'readonly, 'free, 'free, 'free, 'free, 'free) text_fields,
     ('auto, 'used, 'list, 'required, 'readonly, 'used, 'used, 'used, 'used, 'used) text_fields,
     ('checked_flag, 'multiple_flag, 'step_in, 'accept_flag, 'color_flag) input_options,
     ('checked_flag, 'multiple_flag, 'step_out, 'accept_flag, 'color_flag) input_options) input_type
  val DateTimeLocal :
    (('number, 'date, 'month, 'week, 'time, 'from, 'color) formats,
     ('number, 'date, 'month, 'week, 'time, 'to, 'color) formats, 'free, 'used,
     ('auto, 'free, 'list, 'required, 'readonly, 'free, 'free, 'free, 'free, 'free) text_fields,
     ('auto, 'used, 'list, 'required, 'readonly, 'used, 'used, 'used, 'used, 'used) text_fields,
     ('checked_flag, 'multiple_flag, 'step_in, 'accept_flag, 'color_flag) input_options,
     ('checked_flag, 'multiple_flag, 'step_out, 'accept_flag, 'color_flag) input_options) input_type
  val Color :
    (('number, 'date, 'month, 'week, 'time, 'local_time, 'from) formats,
     ('number, 'date, 'month, 'week, 'time, 'local_time, 'to) formats, 'free, 'used,
     ('auto, 'free, 'list, 'free, 'free, 'free, 'free, 'free, 'free, 'free) text_fields,
     ('auto, 'used, 'list, 'used, 'used, 'used, 'used, 'used, 'used, 'used) text_fields,
     ('checked_flag, 'multiple_flag, 'step_flag, 'accept_flag, 'color_in) input_options,
     ('checked_flag, 'multiple_flag, 'step_flag, 'accept_flag, 'color_out) input_options) input_type

  (* The setter supplies 'from and 'to for the selected format. Only a
     bounded format can provide min and max. *)
  type bounded
  type unbounded
  type ('before, 'after, 'from, 'to, 'free, 'used, 'text_in, 'text_out, 'bounds) input_data
  type ('before, 'after, 'from, 'to, 'free, 'used, 'text, 'bounds) formatted_data =
    ('before, 'after, 'from, 'to, 'free, 'used, 'text, 'text, 'bounds) input_data
  structure Input : sig
    val text : string ->
      ('formats, 'formats, 'from, 'to, 'free, 'used, 'free, 'used, unbounded) input_data
    val number : real ->
      (('from, 'date, 'month, 'week, 'time, 'local_time, 'color) formats,
       ('to, 'date, 'month, 'week, 'time, 'local_time, 'color) formats,
       'from, 'to, 'free, 'used, 'text, bounded) formatted_data
    val integer : int ->
      (('from, 'date, 'month, 'week, 'time, 'local_time, 'color) formats,
       ('to, 'date, 'month, 'week, 'time, 'local_time, 'color) formats,
       'from, 'to, 'free, 'used, 'text, bounded) formatted_data
    val date : Calendar.Date.t ->
      (('number, 'from, 'month, 'week, 'time, 'local_time, 'color) formats,
       ('number, 'to, 'month, 'week, 'time, 'local_time, 'color) formats,
       'from, 'to, 'free, 'used, 'text, bounded) formatted_data
    val month : Calendar.Date.yearMonth ->
      (('number, 'date, 'from, 'week, 'time, 'local_time, 'color) formats,
       ('number, 'date, 'to, 'week, 'time, 'local_time, 'color) formats,
       'from, 'to, 'free, 'used, 'text, bounded) formatted_data
    (* The ISO week containing the given day, including its ISO week year. *)
    val week : Calendar.Date.t ->
      (('number, 'date, 'month, 'from, 'time, 'local_time, 'color) formats,
       ('number, 'date, 'month, 'to, 'time, 'local_time, 'color) formats,
       'from, 'to, 'free, 'used, 'text, bounded) formatted_data
    val time : Calendar.TimeOfDay.t ->
      (('number, 'date, 'month, 'week, 'from, 'local_time, 'color) formats,
       ('number, 'date, 'month, 'week, 'to, 'local_time, 'color) formats,
       'from, 'to, 'free, 'used, 'text, bounded) formatted_data
    val dateTimeLocal : Calendar.Time.localTime ->
      (('number, 'date, 'month, 'week, 'time, 'from, 'color) formats,
       ('number, 'date, 'month, 'week, 'time, 'to, 'color) formats,
       'from, 'to, 'free, 'used, 'text, bounded) formatted_data
    val rgb : Word8.word * Word8.word * Word8.word ->
      (('number, 'date, 'month, 'week, 'time, 'local_time, 'from) formats,
       ('number, 'date, 'month, 'week, 'time, 'local_time, 'to) formats,
       'from, 'to, 'free, 'used, 'text, unbounded) formatted_data
    val cssColor : string ->
      (('number, 'date, 'month, 'week, 'time, 'local_time, 'from) formats,
       ('number, 'date, 'month, 'week, 'time, 'local_time, 'to) formats,
       'from, 'to, 'free, 'used, 'text, unbounded) formatted_data
  end

  datatype autocomplete = On | Off
  datatype cross_origin = Anonymous | UseCredentials
  datatype referrer_policy =
      DefaultReferrer | NoReferrer | NoReferrerWhenDowngrade | Origin
    | OriginWhenCrossOrigin | SameOrigin | StrictOrigin | StrictOriginWhenCrossOrigin | UnsafeUrl
  datatype fetch_priority = High | Low | AutoPriority
  datatype decoding = Sync | Async | Auto
  datatype loading = Eager | Lazy
  datatype direction = Ltr | Rtl | AutoDirection

  (* Global attributes are grouped so that each setter only has to spell
     out the slots in its own group. Read the signature of class first. *)
  type ('before, 'after, 'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs =
    ('tag, 'placement * 'placement, 'free, 'used,
     ('before * 'labels * 'states) * 'specific,
     ('after * 'labels * 'states) * 'specific) attrs
  type ('before, 'after, 'free, 'used, 'common, 'states, 'specific, 'tag, 'placement) aria_labels =
    ('tag, 'placement * 'placement, 'free, 'used,
     ('common * 'before * 'states) * 'specific,
     ('common * 'after * 'states) * 'specific) attrs
  type ('before, 'after, 'free, 'used, 'common, 'labels, 'specific, 'tag, 'placement) aria_states =
    ('tag, 'placement * 'placement, 'free, 'used,
     ('common * 'labels * 'before) * 'specific,
     ('common * 'labels * 'after) * 'specific) attrs

  (* The first four slots cover common element-specific attributes.
     Extra slots are grouped by purpose. The two requirement checks are
     independent of these slots so either src or srcset can satisfy the
     image source check without preventing the other from being set. *)
  type ('names, 'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
        'first_in, 'second_check, 'first_out) first_attr =
    ('names, 'placement * 'placement, 'free, 'used,
     'globals * (('free * 'second * 'third * 'fourth) * 'extra * ('first_in * 'second_check)),
     'globals * (('used * 'second * 'third * 'fourth) * 'extra * ('first_out * 'second_check))) attrs
  type ('names, 'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
        'first_check, 'second_in, 'second_out) second_attr =
    ('names, 'placement * 'placement, 'free, 'used,
     'globals * (('first * 'free * 'third * 'fourth) * 'extra * ('first_check * 'second_in)),
     'globals * (('first * 'used * 'third * 'fourth) * 'extra * ('first_check * 'second_out))) attrs
  type ('names, 'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
        'requirements) third_attr =
    ('names, 'placement * 'placement, 'free, 'used,
     'globals * (('first * 'second * 'free * 'fourth) * 'extra * 'requirements),
     'globals * (('first * 'second * 'used * 'fourth) * 'extra * 'requirements)) attrs
  type ('names, 'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
        'requirements) fourth_attr =
    ('names, 'placement * 'placement, 'free, 'used,
     'globals * (('first * 'second * 'third * 'free) * 'extra * 'requirements),
     'globals * (('first * 'second * 'third * 'used) * 'extra * 'requirements)) attrs

  (* A setter changes just its own slot from 'free to 'used. Read the two
     rows in each signature as the state before and after the change. The
     repeated variables keep all other attributes exactly as they were. *)
  val class : string ->
    ('free * 'id * 'title * 'hidden * 'lang * 'nonce * 'direction * 'slot,
     'used * 'id * 'title * 'hidden * 'lang * 'nonce * 'direction * 'slot,
     'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs
  val id : string ->
    ('class * 'free * 'title * 'hidden * 'lang * 'nonce * 'direction * 'slot,
     'class * 'used * 'title * 'hidden * 'lang * 'nonce * 'direction * 'slot,
     'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs
  val title : string ->
    ('class * 'id * 'free * 'hidden * 'lang * 'nonce * 'direction * 'slot,
     'class * 'id * 'used * 'hidden * 'lang * 'nonce * 'direction * 'slot,
     'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs
  val hidden :
    ('class * 'id * 'title * 'free * 'lang * 'nonce * 'direction * 'slot,
     'class * 'id * 'title * 'used * 'lang * 'nonce * 'direction * 'slot,
     'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs
  val lang : string ->
    ('class * 'id * 'title * 'hidden * 'free * 'nonce * 'direction * 'slot,
     'class * 'id * 'title * 'hidden * 'used * 'nonce * 'direction * 'slot,
     'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs

  val nonce : string ->
    ('class * 'id * 'title * 'hidden * 'lang * 'free * 'direction * 'slot,
     'class * 'id * 'title * 'hidden * 'lang * 'used * 'direction * 'slot,
     'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs

  (* The second component records whether BDO received its required dir. *)
  val dir : direction ->
    ('class * 'id * 'title * 'hidden * 'lang * 'nonce * ('free * 'dir_in) * 'slot,
     'class * 'id * 'title * 'hidden * 'lang * 'nonce * ('used * 'dir_out) * 'slot,
     'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs

  val slot : string ->
    ('class * 'id * 'title * 'hidden * 'lang * 'nonce * 'direction * 'free,
     'class * 'id * 'title * 'hidden * 'lang * 'nonce * 'direction * 'used,
     'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs

  val role : string ->
    ('free * 'ariaLabel * 'ariaLabelledBy * 'ariaCurrent,
     'used * 'ariaLabel * 'ariaLabelledBy * 'ariaCurrent,
     'free, 'used, 'common, 'states, 'specific, 'tag, 'placement) aria_labels
  val ariaLabel : string ->
    ('role * 'free * 'ariaLabelledBy * 'ariaCurrent,
     'role * 'used * 'ariaLabelledBy * 'ariaCurrent,
     'free, 'used, 'common, 'states, 'specific, 'tag, 'placement) aria_labels
  val ariaLabelledBy : string ->
    ('role * 'ariaLabel * 'free * 'ariaCurrent,
     'role * 'ariaLabel * 'used * 'ariaCurrent,
     'free, 'used, 'common, 'states, 'specific, 'tag, 'placement) aria_labels
  val ariaCurrent : string ->
    ('role * 'ariaLabel * 'ariaLabelledBy * 'free,
     'role * 'ariaLabel * 'ariaLabelledBy * 'used,
     'free, 'used, 'common, 'states, 'specific, 'tag, 'placement) aria_labels

  val ariaControls : string ->
    ('free * 'ariaHasPopup * 'ariaLive * 'autofocus * 'tabIndex,
     'used * 'ariaHasPopup * 'ariaLive * 'autofocus * 'tabIndex,
     'free, 'used, 'common, 'labels, 'specific, 'tag, 'placement) aria_states
  val ariaHasPopup : string ->
    ('ariaControls * 'free * 'ariaLive * 'autofocus * 'tabIndex,
     'ariaControls * 'used * 'ariaLive * 'autofocus * 'tabIndex,
     'free, 'used, 'common, 'labels, 'specific, 'tag, 'placement) aria_states
  val ariaLive : string ->
    ('ariaControls * 'ariaHasPopup * 'free * 'autofocus * 'tabIndex,
     'ariaControls * 'ariaHasPopup * 'used * 'autofocus * 'tabIndex,
     'free, 'used, 'common, 'labels, 'specific, 'tag, 'placement) aria_states
  val autofocus :
    ('ariaControls * 'ariaHasPopup * 'ariaLive * 'free * 'tabIndex,
     'ariaControls * 'ariaHasPopup * 'ariaLive * 'used * 'tabIndex,
     'free, 'used, 'common, 'labels, 'specific, 'tag, 'placement) aria_states

  val tabIndex : int ->
    ('ariaControls * 'ariaHasPopup * 'ariaLive * 'autofocus * 'free,
     'ariaControls * 'ariaHasPopup * 'ariaLive * 'autofocus * 'used,
     'free, 'used, 'common, 'labels, 'specific, 'tag, 'placement) aria_states

  (* An additional attribute may restrict the tag but cannot satisfy a
     required slot. Composition also checks the names of dynamic fields. *)
  type ('tag, 'placement, 'free, 'used, 'state) additional =
    ('tag, 'placement * 'placement, 'free, 'used, 'state, 'state) attrs
  val accessKey : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val autoCapitalize : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val autoCorrect : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val contentEditable : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val customElementRegistry : ('tag, 'placement, 'free, 'used, 'state) additional
  val draggable : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val enterKeyHint : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val headingOffset : int -> ('tag, 'placement, 'free, 'used, 'state) additional
  val headingReset : ('tag, 'placement, 'free, 'used, 'state) additional
  val inert : ('tag, 'placement, 'free, 'used, 'state) additional
  val inputMode : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val is : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val itemId : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val itemProp : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val itemRef : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val itemScope : ('tag, 'placement, 'free, 'used, 'state) additional
  val itemType : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val popover : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val style : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val spellCheck : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val translate : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val writingSuggestions : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val ariaExpanded : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val ariaHidden : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val ariaDisabled : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val ariaSelected : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val ariaDescribedBy : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val ariaPressed : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val ariaChecked : string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val ariaRequired : bool -> ('tag, 'placement, 'free, 'used, 'state) additional
  val dataAttr : string -> string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val aria : string -> string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val on : string -> string -> ('tag, 'placement, 'free, 'used, 'state) additional
  val bodyEvent : string -> string -> (body_tag, 'placement, 'free, 'used, 'state) additional

  (* Element-specific attributes that leave required slots unchanged. *)
  val shadowRootDelegatesFocus : ((shadow_mode * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val shadowRootSerializable : ((shadow_mode * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val shadowRootClonable : ((shadow_mode * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val shadowRootCustomElementRegistry : ((shadow_mode * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val shadowRootSlotAssignment : string -> ((shadow_mode * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val templateFor : string -> ((shadow_mode * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val formRel : string -> (('a * action * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val acceptCharset : string -> (('a * action * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val command : string -> (('a * button_type * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val commandFor : string -> (('a * button_type * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val formAction : string -> ('base * ('sources * 'request * ('a * submitter form_owner * 'c * 'd * 'e)), 'placement, 'free, 'used, 'state) additional
  val formEncType : string -> ('base * ('sources * 'request * ('a * submitter form_owner * 'c * 'd * 'e)), 'placement, 'free, 'used, 'state) additional
  val formMethod : form_method -> ('base * ('sources * 'request * ('a * submitter form_owner * 'c * 'd * 'e)), 'placement, 'free, 'used, 'state) additional
  val formNoValidate : ('base * ('sources * 'request * ('a * submitter form_owner * 'c * 'd * 'e)), 'placement, 'free, 'used, 'state) additional
  val formTarget : string -> ('base * ('sources * 'request * ('a * submitter form_owner * 'c * 'd * 'e)), 'placement, 'free, 'used, 'state) additional
  val popoverTarget : string -> ('base * ('sources * 'request * ('a * submitter form_owner * 'c * 'd * 'e)), 'placement, 'free, 'used, 'state) additional
  val popoverTargetAction : string -> ('base * ('sources * 'request * ('a * submitter form_owner * 'c * 'd * 'e)), 'placement, 'free, 'used, 'state) additional
  val dirName : string -> (('a * 'b * autocomplete * placeholder) * 'options, 'placement, 'free, 'used, 'state) additional
  val linkColor : string -> (('a * rel * 'c * as_resource) * 'options, 'placement, 'free, 'used, 'state) additional
  val linkDisabled : (('a * rel * 'c * as_resource) * 'options, 'placement, 'free, 'used, 'state) additional
  val linkSizes : string -> (('a * rel * 'c * as_resource) * 'options, 'placement, 'free, 'used, 'state) additional
  val mathColor : string -> ((math_display * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val mathBackground : string -> ((math_display * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val mathSize : string -> ((math_display * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val scriptLevel : string -> ((math_display * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val intent : string -> ((math_display * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional
  val arg : string -> ((math_display * 'b * 'c * 'd) * 'options, 'placement, 'free, 'used, 'state) additional

  (* The first slot is href on a link and src on an image. The tag chooses
     the allowed name. The other three names remain unchanged. *)
  val href : string ->
    ((href * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val src : string ->
    ((src * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val name : string ->
    ((name * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val value : string ->
    ((data_value * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val datetime : string ->
    ((datetime * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val labelFor : string ->
    ((label_for * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr

  val cite : string ->
    (('first_name * citation * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val rel : string ->
    (('first_name * rel * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val alt : string ->
    (('first_name * alt * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val content : string ->
    (('first_name * content_value * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val defer :
    (('first_name * defer * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val buttonType : button_type ->
    (('first_name * button_type * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val inputType :
    ('before, 'after, 'free, 'used,
     ('auto_in, 'hint_in, 'list_in, 'required_in, 'readonly_in, 'min_in, 'max_in, 'pattern_in, 'size_in, 'text_in) text_fields,
     ('auto_out, 'hint_out, 'list_out, 'required_out, 'readonly_out, 'min_out, 'max_out, 'pattern_out, 'size_out, 'text_out) text_fields,
     'options_in, 'options_out) input_type ->
    (('first_name * input_kind * 'third_name * 'fourth_name) * 'extra_names,
     'placement * 'placement, 'free, 'used,
     'globals * (('name * 'free * 'auto_in * 'hint_in) *
        (('list_in * 'disabled * 'required_in * 'value) *
         ('multiple * 'readonly_in * 'min_in * 'max_in) *
         ('checked * 'form * 'lower * 'upper *
          (('step * 'accept * 'pattern_in * 'size_in * 'alpha * 'space) * 'text_in))) *
        ('check * ('options_in * 'before))),
     'globals * (('name * 'used * 'auto_out * 'hint_out) *
        (('list_out * 'disabled * 'required_out * 'value) *
         ('multiple * 'readonly_out * 'min_out * 'max_out) *
         ('checked * 'form * 'lower * 'upper *
          (('step * 'accept * 'pattern_out * 'size_out * 'alpha * 'space) * 'text_out))) *
        ('check * ('options_out * 'after)))) attrs

  val hreflang : string ->
    (('first_name * 'second_name * hreflang * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
     'requirements) third_attr
  val async :
    (('first_name * 'second_name * async * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
     'requirements) third_attr
  val width : int ->
    (('first_name * 'second_name * width * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
     'requirements) third_attr
  val autocomplete : autocomplete ->
    (('first_name * 'second_name * autocomplete * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
     'requirements) third_attr

  val noModule :
    (('first_name * 'second_name * 'third_name * no_module) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
     'requirements) fourth_attr
  val height : int ->
    (('first_name * 'second_name * 'third_name * height) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
     'requirements) fourth_attr
  val placeholder : string ->
    (('first_name * 'second_name * 'third_name * placeholder) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
     'requirements) fourth_attr

  (* Only the outer math element shares the HTML attribute interface. *)
  val display : math_display ->
    ((math_display * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val altText : string ->
    (('first_name * alt_text * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val mathNamespace :
    (('first_name * 'second_name * math_namespace * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
     'requirements) third_attr
  val displayStyle : bool ->
    (('first_name * 'second_name * 'third_name * display_style) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
     'requirements) fourth_attr

  (* A charset declaration occupies both metadata slots. *)
  val httpEquiv : string ->
    ((name * content_value * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val metaItemProp : string ->
    ((name * content_value * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val linkItemProp : string ->
    (('first_name * rel * 'third_name * as_resource) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val utf8 :
    ((name * content_value * unit * unit) * 'extra_names, 'placement * 'placement, 'free, 'used,
     'globals * (('free * 'free * 'third * 'fourth) * 'extra * ('name_in * 'content_in)),
     'globals * (('used * 'used * 'third * 'fourth) * 'extra * ('name_out * 'content_out))) attrs

  (* Image sources, media conditions and MIME types. *)
  val srcset : string ->
    (('base * ((srcset * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * ('source_free *
       'other_check)),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * ('source_used *
       'other_check))) attrs
  val sizes : string ->
    (('base * (('srcset_name * sizes * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'free * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'used * 'media * 'mime) * 'request * 'options) * 'requirements))
       attrs
  val media : string ->
    (('base * (('srcset_name * 'sizes_name * media * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'sizes * 'free * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'sizes * 'used * 'mime) * 'request * 'options) * 'requirements))
       attrs
  val mimeType : string ->
    (('base * (('srcset_name * 'sizes_name * 'media_name * mime) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'sizes * 'media * 'free) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'sizes * 'media * 'used) * 'request * 'options) * 'requirements))
       attrs

  val imageSrcset : string ->
    (('base * ((image_srcset * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * ('source_free *
       'other_check)),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * ('source_used *
       'other_check))) attrs
  val imageSizes : string ->
    (('base * (('srcset_name * image_sizes * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'free * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'used * 'media * 'mime) * 'request * 'options) * 'requirements))
       attrs
  val asResource : string ->
    (('first_name * 'second_name * 'third_name * as_resource) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
     'requirements) fourth_attr
  val closedBy : string ->
    ((closed_by * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr

  (* Resource fetching. *)
  val crossOrigin : cross_origin ->
    (('base * ('sources_names * (cross_origin * 'referrer_name * 'priority_name * 'integrity_name) *
       'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('free * 'referrer * 'priority * 'integrity) * 'options) *
       'requirements),
     'globals * ('core * ('sources * ('used * 'referrer * 'priority * 'integrity) * 'options) *
       'requirements)) attrs
  val referrerPolicy : referrer_policy ->
    (('base * ('sources_names * ('crossOrigin_name * referrer_policy * 'priority_name * 'integrity_name) *
       'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('crossOrigin * 'free * 'priority * 'integrity) * 'options) *
       'requirements),
     'globals * ('core * ('sources * ('crossOrigin * 'used * 'priority * 'integrity) * 'options) *
       'requirements)) attrs
  val fetchPriority : fetch_priority ->
    (('base * ('sources_names * ('crossOrigin_name * 'referrer_name * fetch_priority * 'integrity_name) *
       'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('crossOrigin * 'referrer * 'free * 'integrity) * 'options) *
       'requirements),
     'globals * ('core * ('sources * ('crossOrigin * 'referrer * 'used * 'integrity) * 'options) *
       'requirements)) attrs
  val integrity : string ->
    (('base * ('sources_names * ('crossOrigin_name * 'referrer_name * 'priority_name * integrity) *
       'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('crossOrigin * 'referrer * 'priority * 'free) * 'options) *
       'requirements),
     'globals * ('core * ('sources * ('crossOrigin * 'referrer * 'priority * 'used) * 'options) *
       'requirements)) attrs

  (* Image behavior. Controls and client-side maps make an image interactive. *)
  val loading : loading ->
    (('base * ('sources_names * 'request_names * (loading * 'decoding_name * 'useMap_name * 'isMap_name *
       'controls_name))),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('free * 'decoding * 'useMap * 'isMap * 'controls)) *
       'requirements),
     'globals * ('core * ('sources * 'request * ('used * 'decoding * 'useMap * 'isMap * 'controls)) *
       'requirements)) attrs
  val decoding : decoding ->
    (('base * ('sources_names * 'request_names * ('loading_name * decoding * 'useMap_name * 'isMap_name *
       'controls_name))),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('loading * 'free * 'useMap * 'isMap * 'controls)) *
       'requirements),
     'globals * ('core * ('sources * 'request * ('loading * 'used * 'useMap * 'isMap * 'controls)) *
       'requirements)) attrs
  val useMap : string ->
    (('base * ('sources_names * 'request_names * ('loading_name * 'decoding_name * use_map * 'isMap_name *
       'controls_name))),
     (interactive_allowed * unit) * (interactive_allowed * unit), 'free, 'used,
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'free * 'isMap * 'controls)) *
       'requirements),
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'used * 'isMap * 'controls)) *
       'requirements)) attrs
  val isMap :
    (('base * ('sources_names * 'request_names * ('loading_name * 'decoding_name * 'useMap_name * is_map *
       'controls_name))),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'useMap * 'free * 'controls)) *
       'requirements),
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'useMap * 'used * 'controls)) *
       'requirements)) attrs
  (* A media element needs both permission for controls and an outer
     media context. Images use the same placement for controls and useMap. *)
  val controls :
    (('base * ('sources_names * 'request_names * ('loading_name * 'decoding_name * 'useMap_name *
       'isMap_name * controls))),
     (interactive_allowed * unit) * (interactive_allowed * unit), 'free, 'used,
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'useMap * 'isMap *
       (('free * 'accept * 'pattern * 'inputSize * 'alpha * 'colorSpace) * 'text))) * 'requirements),
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'useMap * 'isMap *
       (('used * 'accept * 'pattern * 'inputSize * 'alpha * 'colorSpace) * 'text))) * 'requirements)) attrs

  (* These attributes reuse positions that are free on links or scripts. *)
  val target : string ->
    (('base * ((target * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements))
       attrs
  val download : string ->
    (('base * (('srcset_name * download * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'free * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'used * 'media * 'mime) * 'request * 'options) * 'requirements))
       attrs
  val ping : string ->
    (('base * (('srcset_name * 'sizes_name * ping * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'sizes * 'free * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'sizes * 'used * 'mime) * 'request * 'options) * 'requirements))
       attrs
  val blockingRender :
    (('base * ('sources_names * 'request_names * (blocking * 'decoding_name * 'useMap_name * 'isMap_name *
       'controls_name))),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('free * 'decoding * 'useMap * 'isMap * 'controls)) *
       'requirements),
     'globals * ('core * ('sources * 'request * ('used * 'decoding * 'useMap * 'isMap * 'controls)) *
       'requirements)) attrs

  (* Lists, tables, forms, and embedded content. *)
  val start : int ->
    ((list_start * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  (* Only OL admits items carrying an explicit ordinal. *)
  val itemValue : int ->
    ((item_value * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, ordered_list, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val reversed :
    (('first_name * reversed * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val listType : list_type ->
    (('first_name * 'second_name * list_type * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
     'requirements) third_attr
  val isOpen :
    (('first_name * is_open * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val shadowRootMode : shadow_mode ->
    ((shadow_mode * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val span : int ->
    ((span * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val colSpan : int ->
    ((col_span * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val rowSpan : int ->
    (('first_name * row_span * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val scope : cell_scope ->
    (('first_name * 'second_name * cell_scope * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
     'requirements) third_attr
  val abbr : string ->
    (('first_name * 'second_name * 'third_name * abbr) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
     'requirements) fourth_attr
  val headers : string ->
    (('base * ((headers * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val action : string ->
    (('first_name * action * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val method : form_method ->
    (('first_name * 'second_name * 'third_name * form_method) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
     'requirements) fourth_attr
  val noValidate :
    (('base * (('srcset_name * no_validate * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'free * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'used * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val encType : string ->
    (('base * (('srcset_name * 'sizes_name * enc_type * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'sizes * 'free * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'sizes * 'used * 'mime) * 'request * 'options) * 'requirements)) attrs
  val disabled :
    (('base * (('srcset_name * disabled * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'free * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'used * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val required :
    (('base * (('srcset_name * 'sizes_name * is_required * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'sizes * 'free * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'sizes * 'used * 'mime) * 'request * 'options) * 'requirements)) attrs
  val formId : string ->
    (('base * ('sources_names * 'request_names * ('loading_name * 'kind form_owner * 'useMap_name * 'isMap_name * 'controls_name))),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('loading * 'free * 'useMap * 'isMap * 'controls)) * 'requirements),
     'globals * ('core * ('sources * 'request * ('loading * 'used * 'useMap * 'isMap * 'controls)) * 'requirements)) attrs
  val multiple :
    (('base * ('sources_names * (multiple * 'referrer_name * 'priority_name * 'integrity_name) * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('free * 'referrer * 'priority * 'integrity) * 'options) *
       ('check * (('checked_flag, ('left * 'right), 'step_flag, 'accept_flag, 'color_flag) input_options * 'formats))),
     'globals * ('core * ('sources * ('used * 'referrer * 'priority * 'integrity) * 'options) *
       ('check * (('checked_flag, ('right * 'left), 'step_flag, 'accept_flag, 'color_flag) input_options * 'formats)))) attrs
  val rows : int ->
    (('base * ((rows * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val cols : int ->
    (('base * ('sources_names * (cols * 'referrer_name * 'priority_name * 'integrity_name) * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('free * 'referrer * 'priority * 'integrity) * 'options) * 'requirements),
     'globals * ('core * ('sources * ('used * 'referrer * 'priority * 'integrity) * 'options) * 'requirements)) attrs
  val readOnly :
    (('base * ('sources_names * ('crossOrigin_name * read_only * 'priority_name * 'integrity_name) * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('crossOrigin * 'free * 'priority * 'integrity) * 'options) * 'requirements),
     'globals * ('core * ('sources * ('crossOrigin * 'used * 'priority * 'integrity) * 'options) * 'requirements)) attrs
  val minLength : int ->
    (('base * ('sources_names * ('crossOrigin_name * 'referrer_name * min_length * 'integrity_name) * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('crossOrigin * 'referrer * 'free * 'integrity) * 'options) * 'requirements),
     'globals * ('core * ('sources * ('crossOrigin * 'referrer * 'used * 'integrity) * 'options) * 'requirements)) attrs
  val maxLength : int ->
    (('base * ('sources_names * ('crossOrigin_name * 'referrer_name * 'priority_name * max_length) * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('crossOrigin * 'referrer * 'priority * 'free) * 'options) * 'requirements),
     'globals * ('core * ('sources * ('crossOrigin * 'referrer * 'priority * 'used) * 'options) * 'requirements)) attrs
  val wrap : string ->
    (('base * ('sources_names * 'request_names * (wrap * 'decoding_name * 'useMap_name * 'isMap_name * 'controls_name))),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('free * 'decoding * 'useMap * 'isMap * 'controls)) * 'requirements),
     'globals * ('core * ('sources * 'request * ('used * 'decoding * 'useMap * 'isMap * 'controls)) * 'requirements)) attrs
  val outputFor : string ->
    (('first_name * output_for * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val selectSize : int ->
    (('base * ((select_size * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val label : string ->
    (('first_name * label * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val selected :
    (('base * ((selected * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val listId : string ->
    (('base * ((list_id * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  (* Each format has three pairs, one each for value, min and max. Each
     setter swaps its own pair. INPUT requires the same closed_format on
     both ends, so only a matching inputType can absorb the swap. It may
     occur on either side. The usual duplicate checks prevent two swaps
     of the same pair from cancelling. *)
  val inputValue :
    ('before, 'after, ('left * 'right) * 'min * 'max, ('right * 'left) * 'min * 'max,
     'free, 'used, 'text_in, 'text_out, 'bounds) input_data ->
    (('base * (('srcset_name * 'sizes_name * 'media_name * input_value) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'sizes * 'media * 'free) * 'request *
        ('checked * 'form * 'min_slot * 'max_slot * ('controls * 'text_in))) * ('check * ('options * 'before))),
     'globals * ('core * (('srcset * 'sizes * 'media * 'used) * 'request *
        ('checked * 'form * 'min_slot * 'max_slot * ('controls * 'text_out))) * ('check * ('options * 'after)))) attrs
  (* The two halves of the checkable flag control checked and switch.
     Checkbox accepts both transitions. Radio preserves the switch half. *)
  val switch :
    ((('a * input_kind * 'c * 'd) * 'options), 'placement * 'placement, 'free, 'used,
     'globals * ('core * 'extra *
       ('check * ((('checked * ('left * 'right)), 'multiple, 'step, 'accept, 'color) input_options * 'formats))),
     'globals * ('core * 'extra *
       ('check * ((('checked * ('right * 'left)), 'multiple, 'step, 'accept, 'color) input_options * 'formats)))) attrs
  val checked :
    (('base * ('sources_names * 'request_names * (is_checked * 'decoding_name * 'useMap_name * 'isMap_name * 'controls_name))),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('free * 'decoding * 'useMap * 'isMap * 'controls)) *
       ('check * (((('left * 'right) * 'switch), 'multiple_flag, 'step_flag, 'accept_flag, 'color_flag) input_options * 'formats))),
     'globals * ('core * ('sources * 'request * ('used * 'decoding * 'useMap * 'isMap * 'controls)) *
       ('check * (((('right * 'left) * 'switch), 'multiple_flag, 'step_flag, 'accept_flag, 'color_flag) input_options * 'formats)))) attrs
  val min :
    ('before, 'after, 'value * ('left * 'right) * 'upper, 'value * ('right * 'left) * 'upper,
     'free, 'used, 'text, bounded) formatted_data ->
    (('base * ('sources_names * 'request_names * ('loading_name * 'decoding_name * min_value * 'isMap_name *
       'controls_name))),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'free * 'isMap * 'controls)) *
       ('check * ('options * 'before))),
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'used * 'isMap * 'controls)) *
       ('check * ('options * 'after)))) attrs
  val max :
    ('before, 'after, 'value * 'lower * ('left * 'right), 'value * 'lower * ('right * 'left),
     'free, 'used, 'text, bounded) formatted_data ->
    (('base * ('sources_names * 'request_names * ('loading_name * 'decoding_name * 'useMap_name * max_value *
       'controls_name))),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'useMap * 'free * 'controls)) *
       ('check * ('options * 'before))),
     'globals * ('core * ('sources * 'request * ('loading * 'decoding * 'useMap * 'used * 'controls)) *
       ('check * ('options * 'after)))) attrs
  val inputName : string ->
    (('base * ('sources_names * (input_name * 'referrer_name * 'priority_name * 'integrity_name) * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('free * 'referrer * 'priority * 'integrity) * 'options) * 'requirements),
     'globals * ('core * ('sources * ('used * 'referrer * 'priority * 'integrity) * 'options) * 'requirements)) attrs
  (* INPUT uses the last group for control-specific fields. *)
  type ('names, 'before, 'after, 'free, 'used, 'placement, 'globals, 'core,
        'sources, 'request, 'loading, 'form, 'min, 'max, 'checks_in, 'checks_out, 'text) input_field =
    ('names, 'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * 'request * ('loading * 'form * 'min * 'max * ('before * 'text))) * 'checks_in),
     'globals * ('core * ('sources * 'request * ('loading * 'form * 'min * 'max * ('after * 'text))) * 'checks_out)) attrs
  val step : string ->
    (('base * ('sources_names * 'request_names *
       ('checked_name * 'form_name * 'min_name * 'max_name *
        (step * 'accept_name * 'pattern_name * 'input_size_name * 'alpha_name * 'color_space_name)))),
     ('free * 'accept * 'pattern * 'input_size * 'alpha * 'color_space),
     ('used * 'accept * 'pattern * 'input_size * 'alpha * 'color_space),
     'free, 'used, 'placement, 'globals, 'core, 'sources, 'request, 'loading, 'form, 'min, 'max,
     ('check * (('checked_flag, 'multiple_flag, ('left * 'right), 'accept_flag, 'color_flag) input_options * 'formats)),
     ('check * (('checked_flag, 'multiple_flag, ('right * 'left), 'accept_flag, 'color_flag) input_options * 'formats)), 'text) input_field
  val accept : string ->
    (('base * ('sources_names * 'request_names *
       ('checked_name * 'form_name * 'min_name * 'max_name *
        ('step_name * accept * 'pattern_name * 'input_size_name * 'alpha_name * 'color_space_name)))),
     ('step * 'free * 'pattern * 'input_size * 'alpha * 'color_space),
     ('step * 'used * 'pattern * 'input_size * 'alpha * 'color_space),
     'free, 'used, 'placement, 'globals, 'core, 'sources, 'request, 'loading, 'form, 'min, 'max,
     ('check * (('checked_flag, 'multiple_flag, 'step_flag, ('left * 'right), 'color_flag) input_options * 'formats)),
     ('check * (('checked_flag, 'multiple_flag, 'step_flag, ('right * 'left), 'color_flag) input_options * 'formats)), 'text) input_field
  val pattern : string ->
    (('base * ('sources_names * 'request_names *
       ('checked_name * 'form_name * 'min_name * 'max_name *
        ('step_name * 'accept_name * pattern * 'input_size_name * 'alpha_name * 'color_space_name)))),
     ('step * 'accept * 'free * 'input_size * 'alpha * 'color_space),
     ('step * 'accept * 'used * 'input_size * 'alpha * 'color_space),
     'free, 'used, 'placement, 'globals, 'core, 'sources, 'request, 'loading, 'form, 'min, 'max,
     'pass, 'pass, 'text) input_field
  val inputSize : int ->
    (('base * ('sources_names * 'request_names *
       ('checked_name * 'form_name * 'min_name * 'max_name *
        ('step_name * 'accept_name * 'pattern_name * input_size * 'alpha_name * 'color_space_name)))),
     ('step * 'accept * 'pattern * 'free * 'alpha * 'color_space),
     ('step * 'accept * 'pattern * 'used * 'alpha * 'color_space),
     'free, 'used, 'placement, 'globals, 'core, 'sources, 'request, 'loading, 'form, 'min, 'max,
     'pass, 'pass, 'text) input_field
  val alpha :
    (('base * ('sources_names * 'request_names *
       ('checked_name * 'form_name * 'min_name * 'max_name *
        ('step_name * 'accept_name * 'pattern_name * 'input_size_name * alpha * 'color_space_name)))),
     ('step * 'accept * 'pattern * 'input_size * 'free * 'color_space),
     ('step * 'accept * 'pattern * 'input_size * 'used * 'color_space),
     'free, 'used, 'placement, 'globals, 'core, 'sources, 'request, 'loading, 'form, 'min, 'max,
     ('check * (('checked_flag, 'multiple_flag, 'step_flag, 'accept_flag, (('left * 'right) * 'space_flag)) input_options * 'formats)),
     ('check * (('checked_flag, 'multiple_flag, 'step_flag, 'accept_flag, (('right * 'left) * 'space_flag)) input_options * 'formats)), 'text) input_field
  val colorSpace : color_space ->
    (('base * ('sources_names * 'request_names *
       ('checked_name * 'form_name * 'min_name * 'max_name *
        ('step_name * 'accept_name * 'pattern_name * 'input_size_name * 'alpha_name * color_space)))),
     ('step * 'accept * 'pattern * 'input_size * 'alpha * 'free),
     ('step * 'accept * 'pattern * 'input_size * 'alpha * 'used),
     'free, 'used, 'placement, 'globals, 'core, 'sources, 'request, 'loading, 'form, 'min, 'max,
     ('check * (('checked_flag, 'multiple_flag, 'step_flag, 'accept_flag, ('alpha_flag * ('left * 'right))) input_options * 'formats)),
     ('check * (('checked_flag, 'multiple_flag, 'step_flag, 'accept_flag, ('alpha_flag * ('right * 'left))) input_options * 'formats)), 'text) input_field
  val low : string ->
    (('first_name * 'second_name * 'third_name * low) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
     'requirements) fourth_attr
  val high : string ->
    (('base * ((high * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val optimum : string ->
    (('base * (('srcset_name * optimum * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'free * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'used * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val poster : string ->
    (('first_name * poster * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val preload : preload_mode ->
    (('base * ((preload_mode * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val loop :
    (('base * (('srcset_name * loop * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'free * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'used * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val muted :
    (('base * (('srcset_name * 'sizes_name * muted * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'sizes * 'free * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'sizes * 'used * 'mime) * 'request * 'options) * 'requirements)) attrs
  val autoplay :
    (('base * (('srcset_name * 'sizes_name * 'media_name * autoplay) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'sizes * 'media * 'free) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'sizes * 'media * 'used) * 'request * 'options) * 'requirements)) attrs
  val playsInline :
    (('base * ('sources_names * ('crossOrigin_name * plays_inline * 'priority_name * 'integrity_name) * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('crossOrigin * 'free * 'priority * 'integrity) * 'options) * 'requirements),
     'globals * ('core * ('sources * ('crossOrigin * 'used * 'priority * 'integrity) * 'options) * 'requirements)) attrs
  val srcLang : string ->
    (('first_name * 'second_name * src_lang * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
     'requirements) third_attr
  val kind : track_kind ->
    (('first_name * 'second_name * 'third_name * track_kind) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
     'requirements) fourth_attr
  val defaultTrack :
    (('base * ((default_track * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val srcdoc : string ->
    (('first_name * srcdoc * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
     'first_check, 'second_in, 'second_out) second_attr
  val sandbox : string ->
    (('base * ((sandbox * 'sizes_name * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('free * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('used * 'sizes * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val allow : string ->
    (('base * (('srcset_name * allow * 'media_name * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'free * 'media * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'used * 'media * 'mime) * 'request * 'options) * 'requirements)) attrs
  val allowFullscreen :
    (('base * (('srcset_name * 'sizes_name * allow_fullscreen * 'mime_name) * 'request_names * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * (('srcset * 'sizes * 'free * 'mime) * 'request * 'options) * 'requirements),
     'globals * ('core * (('srcset * 'sizes * 'used * 'mime) * 'request * 'options) * 'requirements)) attrs
  val data : string ->
    ((object_data * 'second_name * 'third_name * 'fourth_name) * 'extra_names,
     'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
     'first_in, 'second_check, 'first_out) first_attr
  val frameName : string ->
    (('base * ('sources_names * (frame_name * 'referrer_name * 'priority_name * 'integrity_name) * 'options_names)),
     'placement * 'placement, 'free, 'used,
     'globals * ('core * ('sources * ('free * 'referrer * 'priority * 'integrity) * 'options) * 'requirements),
     'globals * ('core * ('sources * ('used * 'referrer * 'priority * 'integrity) * 'options) * 'requirements)) attrs

  (* % connects the output of the left operand to the input of the right.
     A temporary free/used marker on each slot catches duplicates, even if
     the final element makes that attribute optional. The result drops only
     these markers, keeping the outer state for the next use of %.

     For class "one" % id "x" % class "two", the first class changes
     its marker from unused to unit. The id setter passes unit through.
     The second class needs unused, which cannot match unit. *)
  type unused
  type 'state entering = 'state * unused
  val % :
    ('tag, 'placement, 'free * unused, 'used * unit,
       (('class_in entering * 'id_in entering * 'title_in entering * 'hidden_in entering * 'lang_in
           entering * 'nonce_in entering * ('dir_in entering * 'dir_required_in) * 'slot_in entering) *
        ('role_in entering * 'ariaLabel_in entering * 'ariaLabelledBy_in entering * 'ariaCurrent_in
           entering) *
        ('ariaControls_in entering * 'ariaHasPopup_in entering * 'ariaLive_in entering * 'autofocus_in
           entering * 'tabIndex_in entering)) *
       (('first_in entering * 'second_in entering * 'third_in entering * 'fourth_in entering) *
        (('srcset_in entering * 'sizes_in entering * 'media_in entering * 'mime_in entering) *
        ('crossOrigin_in entering * 'referrer_in entering * 'priority_in entering * 'integrity_in
           entering) *
        ('loading_in entering * 'decoding_in entering * 'useMap_in entering * 'isMap_in entering *
           (('controls_in entering * 'accept_in entering *
            'pattern_in entering * 'inputSize_in entering *
            'alpha_in entering * 'colorSpace_in entering) * 'text_in entering))) *
        'requirements_in), 'between) attrs *
    ('tag, 'placement, 'free * unused, 'used * unit,
       'between,
       ((('class_out * 'class_check) * ('id_out * 'id_check) * ('title_out * 'title_check) *
           ('hidden_out * 'hidden_check) * ('lang_out * 'lang_check) * ('nonce_out * 'nonce_check) *
           (('dir_out * 'dir_check) * 'dir_required_out) * ('slot_out * 'slot_check)) *
        (('role_out * 'role_check) * ('ariaLabel_out * 'ariaLabel_check) * ('ariaLabelledBy_out *
           'ariaLabelledBy_check) * ('ariaCurrent_out * 'ariaCurrent_check)) *
        (('ariaControls_out * 'ariaControls_check) * ('ariaHasPopup_out * 'ariaHasPopup_check) *
           ('ariaLive_out * 'ariaLive_check) * ('autofocus_out * 'autofocus_check) *
           ('tabIndex_out * 'tabIndex_check))) *
       ((('first_out * 'first_check) * ('second_out * 'second_check) * ('third_out * 'third_check) *
           ('fourth_out * 'fourth_check)) *
        ((('srcset_out * 'srcset_check) * ('sizes_out * 'sizes_check) * ('media_out * 'media_check) *
           ('mime_out * 'mime_check)) *
        (('crossOrigin_out * 'crossOrigin_check) * ('referrer_out * 'referrer_check) * ('priority_out *
           'priority_check) * ('integrity_out * 'integrity_check)) *
        (('loading_out * 'loading_check) * ('decoding_out * 'decoding_check) * ('useMap_out *
           'useMap_check) * ('isMap_out * 'isMap_check) * ((('controls_out * 'controls_check) *
            ('accept_out * 'accept_check) * ('pattern_out * 'pattern_check) *
            ('inputSize_out * 'inputSize_check) * ('alpha_out * 'alpha_check) *
            ('colorSpace_out * 'colorSpace_check)) * ('text_out * 'text_check)))) *
        'requirements_out)) attrs ->
    ('tag, 'placement, 'free, 'used,
       (('class_in * 'id_in * 'title_in * 'hidden_in * 'lang_in * 'nonce_in *
          ('dir_in * 'dir_required_in) * 'slot_in) *
        ('role_in * 'ariaLabel_in * 'ariaLabelledBy_in * 'ariaCurrent_in) *
        ('ariaControls_in * 'ariaHasPopup_in * 'ariaLive_in * 'autofocus_in * 'tabIndex_in)) *
       (('first_in * 'second_in * 'third_in * 'fourth_in) *
        (('srcset_in * 'sizes_in * 'media_in * 'mime_in) *
        ('crossOrigin_in * 'referrer_in * 'priority_in * 'integrity_in) *
        ('loading_in * 'decoding_in * 'useMap_in * 'isMap_in *
          (('controls_in * 'accept_in * 'pattern_in * 'inputSize_in * 'alpha_in * 'colorSpace_in) * 'text_in))) *
        'requirements_in),
       (('class_out * 'id_out * 'title_out * 'hidden_out * 'lang_out * 'nonce_out *
          ('dir_out * 'dir_required_out) * 'slot_out) *
        ('role_out * 'ariaLabel_out * 'ariaLabelledBy_out * 'ariaCurrent_out) *
        ('ariaControls_out * 'ariaHasPopup_out * 'ariaLive_out * 'autofocus_out * 'tabIndex_out)) *
       (('first_out * 'second_out * 'third_out * 'fourth_out) *
        (('srcset_out * 'sizes_out * 'media_out * 'mime_out) *
        ('crossOrigin_out * 'referrer_out * 'priority_out * 'integrity_out) *
        ('loading_out * 'decoding_out * 'useMap_out * 'isMap_out *
          (('controls_out * 'accept_out * 'pattern_out * 'inputSize_out * 'alpha_out * 'colorSpace_out) * 'text_out))) *
        'requirements_out)) attrs

  (* A required check must change from unit to required. Only the
     corresponding setters can make that change. *)
  type required
  type optional = unit * unit
  type four_slots = unit * unit * unit * unit
  type 'direction global_slots =
    (unit * unit * unit * unit * unit * unit * (unit * 'direction) * unit) * four_slots *
    (unit * unit * unit * unit * unit)
  type globals = unit global_slots
  type control_slots = (unit * unit * unit * unit * unit * unit) * unit
  type extras = four_slots * four_slots * (unit * unit * unit * unit * control_slots)
  type 'checks slots = globals * (four_slots * extras * 'checks)
  type ('tag, 'placement, 'checks) attributes =
    ('tag, 'placement, unit, unit, optional slots, 'checks slots) attrs

  type 'base basic = 'base * unit
  type global_attrs = (unit, unit * unit, optional) attributes
  type math_attrs = ((math_display * alt_text * math_namespace * display_style) basic,
                     unit * unit, optional) attributes
  type time_attrs = ((datetime * unit * unit * unit) basic, unit * unit, optional) attributes
  type dated_time_attrs = ((datetime * unit * unit * unit) basic, unit * unit, required * unit) attributes
  type data_attrs = ((data_value * unit * unit * unit) basic, unit * unit, required * unit) attributes
  type 'placement quotation_attrs = ((unit * citation * unit * unit) basic, 'placement, optional) attributes
  type quote_attrs = (unit * unit) quotation_attrs
  type edit_attrs = ((datetime * citation * unit * unit) basic, unit * unit, optional) attributes
  type bdo_attrs = (unit, unit * unit, unit, unit, optional slots,
                    required global_slots * (four_slots * extras * optional)) attrs
  type 'location base_attrs =
    (((href * unit * unit * unit) *
     ((target * unit * unit * unit) * unit * unit)),
     (unit * unit) * 'location, optional) attributes
  type 'location template_attrs =
    ((shadow_mode * unit * unit * unit) basic,
     (unit * unit) * 'location, optional) attributes
  type slot_attrs =
    ((name * unit * unit * unit) basic,
     unit * unit, optional) attributes
  type 'list_kind li_attrs =
    ((item_value * unit * unit * unit) basic, 'list_kind * 'list_kind, optional) attributes
  type 'placement ol_attrs =
    ((list_start * reversed * list_type * unit) basic,
     'placement, optional) attributes
  type 'placement form_attrs =
    (((name * action * autocomplete * form_method) *
     ((target * no_validate * enc_type * unit) * unit * unit)),
     'placement, optional) attributes
  type 'placement fieldset_attrs =
    (((name * unit * unit * unit) *
     ((unit * disabled * unit * unit) * unit * (unit * form_id * unit * unit * unit))),
     'placement, optional) attributes
  type body_attrs = (body_tag, unit * unit, optional) attributes
  type 'placement dialog_attrs = ((closed_by * is_open * unit * unit) basic, 'placement, optional) attributes
  type 'placement details_attrs =
    ((name * is_open * unit * unit) basic,
     'placement, optional) attributes
  type col_attrs =
    ((span * unit * unit * unit) basic,
     unit * unit, optional) attributes
  type td_attrs =
    (((col_span * row_span * unit * unit) *
     ((headers * unit * unit * unit) * unit * unit)),
     unit * unit, optional) attributes
  type th_attrs =
    (((col_span * row_span * cell_scope * abbr) *
     ((headers * unit * unit * unit) * unit * unit)),
     unit * unit, optional) attributes
  type 'interactive_policy textarea_attrs =
    (((name * unit * autocomplete * placeholder) *
     ((rows * disabled * is_required * unit) * (cols * read_only * min_length * max_length) * (wrap * form_id * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, optional) attributes
  type output_attrs =
    (((name * output_for * unit * unit) *
     (unit * unit * (unit * form_id * unit * unit * unit))),
     unit * unit, optional) attributes
  type input_options_closed =
    ((unit * required) * (unit * required), unit * required, unit * required, unit * required,
     (unit * required) * (unit * required)) input_options
  type select_options =
    (unit * required, unit * unit, unit * required, unit * required,
     (unit * required) * (unit * required)) input_options
  type 'interactive_policy select_attrs =
    (((name * unit * autocomplete * unit) *
     ((select_size * disabled * is_required * unit) * (multiple * unit * unit * unit) * (unit * form_id * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, unit, unit,
     (unit * (select_options * unit)) slots, (unit * (select_options * unit)) slots) attrs
  type option_attrs =
    (((data_value * label * unit * unit) *
     ((selected * disabled * unit * unit) * unit * unit)),
     unit * unit, optional) attributes
  type ('location, 'label) group_attrs =
    (((unit * label * unit * unit) *
     ((unit * disabled * unit * unit) * unit * unit)),
     interactive_allowed * 'location, unit * 'label) attributes
  type 'location optgroup_attrs = ('location, required) group_attrs
  type 'location legend_group_attrs = ('location, unit) group_attrs

  (* Swapping a pair of identical types is always allowed. METER and
     PROGRESS use this property to accept numbers without inputType. *)
  type closed_format = (unit * required) * (unit * required) * (unit * required)
  type input_formats =
    (closed_format, closed_format, closed_format, closed_format,
     closed_format, closed_format, closed_format) formats
  type gauge_formats =
    ((unit * unit) * (unit * unit) * (unit * unit), closed_format, closed_format,
     closed_format, closed_format, closed_format, closed_format) formats
  type meter_attrs =
    (((data_value * unit * unit * low) *
     ((high * optimum * unit * unit) * unit * (unit * unit * min_value * max_value * unit))),
     unit * unit, unit, unit, (unit * (unit * gauge_formats)) slots, (required * (unit * gauge_formats)) slots) attrs
  type 'context progress_element_attrs =
    (((data_value * unit * unit * unit) *
     (unit * unit * (unit * unit * unit * max_value * unit))),
     unit * 'context, unit, unit, (unit * (unit * gauge_formats)) slots, (unit * (unit * gauge_formats)) slots) attrs
  type progress_attrs = unit progress_element_attrs
  type ('interactive_policy, 'context, 'source) audio_attributes =
    ((('source * unit * unit * unit) *
     ((preload_mode * loop * muted * autoplay) * (cross_origin * unit * unit * unit) * (loading * unit * unit * unit * controls))),
     ('interactive_policy * unit) * ('interactive_policy * 'context), optional) attributes
  type ('policy, 'context) audio_element_attrs = ('policy, 'context, src) audio_attributes
  type ('policy, 'context) audio_sources_attrs = ('policy, 'context, unit) audio_attributes
  type 'interactive_policy audio_attrs = ('interactive_policy, unit) audio_element_attrs
  type ('interactive_policy, 'context, 'source) video_attributes =
    ((('source * poster * width * height) *
     ((preload_mode * loop * muted * autoplay) * (cross_origin * plays_inline * unit * unit) * (loading * unit * unit * unit * controls))),
     ('interactive_policy * unit) * ('interactive_policy * 'context), optional) attributes
  type ('policy, 'context) video_element_attrs = ('policy, 'context, src) video_attributes
  type ('policy, 'context) video_sources_attrs = ('policy, 'context, unit) video_attributes
  type 'interactive_policy video_attrs = ('interactive_policy, unit) video_element_attrs
  type media_source_attrs =
    (((src * unit * unit * unit) *
     ((unit * unit * media * mime) * unit * unit)),
     unit * unit, required * unit) attributes
  type track_attrs =
    (((src * label * src_lang * track_kind) *
     ((default_track * unit * unit * unit) * unit * unit)),
     unit * unit, required * unit) attributes
  type 'interactive_policy iframe_attrs =
    (((src * srcdoc * width * height) *
     ((sandbox * allow * allow_fullscreen * unit) * (frame_name * referrer_policy * unit * unit) * (loading * unit * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, optional) attributes
  type 'interactive_policy embed_attrs =
    (((src * unit * width * height) *
     ((unit * unit * unit * mime) * unit * unit)),
     interactive_allowed * 'interactive_policy, optional) attributes
  type object_attrs =
    (((object_data * unit * width * height) *
     ((unit * unit * unit * mime) * (frame_name * unit * unit * unit) * (unit * form_id * unit * unit * unit))),
     unit * unit, required * unit) attributes
  type canvas_attrs =
    ((unit * unit * width * height) basic,
     unit * unit, optional) attributes
  type map_attrs = ((name * unit * unit * unit) basic, unit * unit, required * unit) attributes

  type link_names = (href * rel * hreflang * unit) *
                    ((target * download * ping * mime) * (unit * referrer_policy * unit * unit) * unit)
  type 'interactive_policy anchor_attrs =
    (link_names, interactive_allowed * 'interactive_policy, optional) attributes
  type 'interactive_policy button_attrs =
    (((name * button_type * unit * unit) *
     ((unit * disabled * unit * input_value) * unit * (unit * submitter form_owner * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, unit, unit,
     (unit * (unit * unit)) slots, (unit * (unit * unit)) slots) attrs
  type 'placement label_attrs =
    ((label_for * unit * unit * unit) basic, 'placement, optional) attributes
  type 'interactive_policy input_attrs =
    (((name * input_kind * autocomplete * placeholder) *
     ((list_id * disabled * is_required * input_value) * (multiple * read_only * min_length * max_length) *
      (is_checked * submitter form_owner * min_value * max_value * (step * accept * pattern * input_size * alpha * color_space)))),
     interactive_allowed * 'interactive_policy, unit, unit,
     (unit * (input_options_closed * input_formats)) slots, (unit * (input_options_closed * input_formats)) slots) attrs
  type 'interactive_policy image_input_attrs =
    (((src * alt * width * height) *
     ((unit * disabled * unit * unit) * (input_name * unit * unit * unit) * (unit * submitter form_owner * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, required * required) attributes
  type area_attrs = (link_names, unit * unit, required * unit) attributes
  type 'location title_attrs = (unit, (unit * unit) * 'location, optional) attributes
  type 'location metadata_attrs =
    ((name * content_value * unit * unit) * ((unit * unit * media * unit) * unit * unit),
     unit * 'location, required * required) attributes
  type 'location resource_attrs =
    ((href * rel * hreflang * as_resource) *
     ((image_srcset * image_sizes * media * mime) * (cross_origin * referrer_policy * fetch_priority * integrity) *
      (blocking * unit * unit * unit * unit)),
     unit * 'location, required * required) attributes
  type meta_attrs = unit metadata_attrs
  type link_attrs = unit resource_attrs

  type 'interactive_policy img_attrs =
    ((src * alt * width * height) *
     ((srcset * sizes * unit * unit) * (cross_origin * referrer_policy * fetch_priority * unit) *
      (loading * decoding * use_map * is_map * controls)),
     ('interactive_policy * unit) * ('interactive_policy * unit), required * required) attributes
  type image_attrs = interactive_allowed img_attrs
  type 'position picture_source_attrs =
    ((unit * unit * width * height) * ((srcset * sizes * media * mime) * unit * unit),
     unit * 'position, required * unit) attributes
  type source_attrs = unit picture_source_attrs

  type external_options =
    unit * (cross_origin * referrer_policy * fetch_priority * integrity) *
    (blocking * unit * unit * unit * unit)
  type inline_options = unit * (cross_origin * referrer_policy * unit * unit) * unit
  type 'script_policy script_data_attrs = (unit, unit * 'script_policy, optional) attributes
  type 'script_policy script_attrs =
    ((src * defer * async * no_module) * external_options, unit * 'script_policy, required * unit) attributes
  type 'script_policy module_attrs =
    ((src * unit * async * unit) * external_options, unit * 'script_policy, required * unit) attributes
  type 'script_policy inline_script_attrs =
    ((unit * unit * unit * no_module) * inline_options, unit * 'script_policy, optional) attributes
  type 'script_policy inline_module_attrs =
    ((unit * unit * async * unit) * inline_options, unit * 'script_policy, optional) attributes
  type 'location style_attrs =
    (unit * ((unit * unit * media * unit) * unit * (blocking * unit * unit * unit * unit)),
     unit * 'location, optional) attributes
end

(* A single opaque boundary gives the public setters and the private parser
   the same attribute types. No operation wraps an unchecked list. *)
structure HTMLAttrsInternal :> sig
  include HTML_ATTRIBUTES
  structure Read : sig
    type fields = (string * string) list
    val body : fields -> body_attrs
    val dialog : fields -> ('place * 'place) dialog_attrs
    val globals : fields -> (unit, 'place * 'place, optional) attributes
    val math : fields -> math_attrs
    val time : fields -> time_attrs
    val datedTime : fields -> dated_time_attrs
    val data : fields -> data_attrs
    val quote : fields -> ('place * 'place) quotation_attrs
    val edit : fields -> edit_attrs
    val bdo : fields -> bdo_attrs
    val map : fields -> map_attrs
    val base : fields -> (unit * unit) base_attrs
    val templateAttrs : fields -> (unit * unit) template_attrs
    val slot : fields -> slot_attrs
    val li : fields -> unit li_attrs
    val orderedItem : fields -> ordered_list li_attrs
    val ol : fields -> ('place * 'place) ol_attrs
    val form : fields -> ('place * 'place) form_attrs
    val fieldset : fields -> ('place * 'place) fieldset_attrs
    val details : fields -> ('place * 'place) details_attrs
    val col : fields -> col_attrs
    val td : fields -> td_attrs
    val th : fields -> th_attrs
    val textarea : fields -> interactive_allowed textarea_attrs
    val output : fields -> output_attrs
    val select : fields -> interactive_allowed select_attrs
    val option : fields -> option_attrs
    val optgroup : fields -> interactive_allowed optgroup_attrs
    val legendGroup : fields -> interactive_allowed legend_group_attrs
    val meter : fields -> meter_attrs
    val progress : fields -> progress_attrs
    val audio : fields -> interactive_allowed audio_attrs
    val passiveAudio : fields -> 'policy audio_attrs
    val video : fields -> interactive_allowed video_attrs
    val passiveVideo : fields -> 'policy video_attrs
    val withoutSrc :
      (((src * 'second * 'third * 'fourth) * 'extra), 'placement, 'checks) attributes ->
      (((unit * 'second * 'third * 'fourth) * 'extra), 'placement, 'checks) attributes
    val mediaSource : fields -> media_source_attrs
    val track : fields -> track_attrs
    val iframe : fields -> interactive_allowed iframe_attrs
    val embed : fields -> interactive_allowed embed_attrs
    val object : fields -> object_attrs
    val canvas : fields -> canvas_attrs
    val area : fields -> area_attrs
    val anchor : fields -> interactive_allowed anchor_attrs
    val button : fields -> interactive_allowed button_attrs
    val label : fields -> ('place * 'place) label_attrs
    val input : fields -> interactive_allowed input_attrs
    val imageInput : fields -> interactive_allowed image_input_attrs
    val image : fields -> image_attrs
    val passiveImage : fields -> 'policy img_attrs
    val source : fields -> source_attrs
    val meta : fields -> meta_attrs
    val link : fields -> link_attrs
    val style : fields -> unit style_attrs
    val script : fields -> unit script_attrs
    val inlineScript : fields -> unit inline_script_attrs
    val moduleScript : fields -> unit module_attrs
    val inlineModule : fields -> unit inline_module_attrs
  end
end =
struct
  type attribute_list = (string * string) list
  type ('tag, 'placement, 'free, 'used, 'state) additional = attribute_list
  type ('tag, 'placement, 'free, 'used, 'before, 'after) attrs = attribute_list
  fun toList attrs = attrs
  val noAttrs = []
  fun % (left, right) =
    (List.app (fn (key, _) => HTMLCheck.require (not (HTMLCheck.has right key))
                                               ("Duplicate attribute " ^ key)) left;
     left @ right)
  type unused = unit
  type 'state entering = 'state * unused
  type required = unit
  type interactive_allowed = unit
  type href = unit and rel = unit and hreflang = unit and mime = unit
  type src = unit and alt = unit and width = unit and height = unit and defer = unit and async = unit and no_module = unit
  type name = unit and content_value = unit and placeholder = unit and datetime = unit and label_for = unit
  type srcset = unit and sizes = unit and media = unit and target = unit and download = unit and ping = unit
  type data_value = unit and citation = unit
  type integrity = unit and blocking = unit and use_map = unit and is_map = unit and controls = unit
  type ordered_list = unit and item_value = unit
  type list_start = unit and reversed = unit and is_open = unit and span = unit
  type col_span = unit and row_span = unit and abbr = unit and headers = unit
  type action = unit and no_validate = unit and enc_type = unit and disabled = unit
  type is_required = unit and multiple = unit and rows = unit
  type submitter = unit and 'kind form_owner = unit
  type form_id = unit form_owner
  type image_srcset = unit and image_sizes = unit and as_resource = unit and closed_by = unit and body_tag = unit
  type cols = unit and read_only = unit and min_length = unit and max_length = unit
  type wrap = unit and output_for = unit and select_size = unit and label = unit
  type selected = unit and list_id = unit and input_kind = unit and input_value = unit and max_value = unit
  type min_value = unit and low = unit and high = unit and optimum = unit
  type poster = unit and loop = unit and muted = unit and autoplay = unit
  type plays_inline = unit and src_lang = unit and default_track = unit and srcdoc = unit
  type sandbox = unit and allow = unit and allow_fullscreen = unit and object_data = unit
  type frame_name = unit
  type is_checked = unit and accept = unit and step = unit and pattern = unit and input_size = unit and input_name = unit
  type alpha = unit
  type alt_text = unit and math_namespace = unit and display_style = unit
  datatype math_display = Inline | Block
  datatype color_space = LimitedSRGB | DisplayP3
  datatype form_method = Get | Post | Dialog
  datatype list_type = Decimal | LowerAlpha | UpperAlpha | LowerRoman | UpperRoman
  datatype cell_scope = Row | Col | RowGroup | ColGroup
  datatype track_kind = Subtitles | Captions | Descriptions | Chapters | Metadata
  datatype preload_mode = NoPreload | PreloadMetadata | PreloadAuto
  datatype shadow_mode = OpenShadow | ClosedShadow
  datatype button_type = Button | Submit | Reset

  type ('number, 'date, 'month, 'week, 'time, 'local_time, 'color) formats =
    {number : 'number, date : 'date, month : 'month, week : 'week,
     time : 'time, localTime : 'local_time, color : 'color}
  type ('auto, 'hint, 'list, 'required, 'readonly, 'min, 'max, 'pattern, 'size, 'text) text_fields =
    {autocomplete : 'auto, placeholder : 'hint, list : 'list, required : 'required,
     readOnly : 'readonly, minLength : 'min, maxLength : 'max, pattern : 'pattern,
     size : 'size, text : 'text}

  type ('checked, 'multiple, 'step, 'accept, 'color) input_options =
    {checked : 'checked, multiple : 'multiple, step : 'step, accept : 'accept, color : 'color}

  type ('before, 'after, 'free, 'used, 'fields_in, 'fields_out, 'options_in, 'options_out) input_type = string
  type bounded = unit
  type unbounded = unit
  type ('before, 'after, 'from, 'to, 'free, 'used, 'text_in, 'text_out, 'bounds) input_data = string
  type ('before, 'after, 'from, 'to, 'free, 'used, 'text, 'bounds) formatted_data = string

  structure Input =
  struct
    fun text s = s
    fun cssColor s = s

    (* Calendar checks the fields. HTML additionally excludes year zero
       and leap seconds. Parsed attributes never pass through these setters. *)
    fun requireYear year =
      HTMLCheck.require (year > 0) "HTML dates require a positive year"

    fun formatDate d =
      (requireYear (Calendar.Date.year d); Calendar.Date.toString d)
    val date = formatDate
    val month = formatDate

    fun week d =
      let
        val (number, year) = Calendar.Date.weekNumberAndYear d
        fun pad width n = StringCvt.padLeft #"0" width (Int.toString n)
      in
        requireYear year;
        pad 4 year ^ "-W" ^ pad 2 number
      end

    fun time t =
      case Calendar.TimeOfDay.second t of
        0 => String.substring (Calendar.TimeOfDay.toString t, 0, 5)
      | 60 => raise HTMLCheck.InvalidHTML "HTML times cannot represent leap seconds"
      | _ => Calendar.TimeOfDay.toString t

    fun dateTimeLocal {date = d, time = t} = date d ^ "T" ^ time t

    fun htmlSign s = String.map (fn #"~" => #"-" | c => c) s
    fun integer n = htmlSign (Int.toString n)
    fun number n = htmlSign (Real.toString n)
    fun rgb (red, green, blue) =
      let fun hex channel = StringCvt.padLeft #"0" 2 (Word8.toString channel)
      in "#" ^ hex red ^ hex green ^ hex blue end
  end

  val Hidden = "hidden"
  val Text = "text"
  val Search = "search"
  val Tel = "tel"
  val Url = "url"
  val Email = "email"
  val Password = "password"
  val Checkbox = "checkbox"
  val Radio = "radio"
  val SubmitInput = "submit"
  val ResetInput = "reset"
  val ButtonInput = "button"
  val File = "file"
  val Number = "number"
  val Range = "range"
  val Date = "date"
  val Month = "month"
  val Week = "week"
  val Time = "time"
  val DateTimeLocal = "datetime-local"
  val Color = "color"

  datatype autocomplete = On | Off
  datatype cross_origin = Anonymous | UseCredentials
  datatype referrer_policy =
      DefaultReferrer | NoReferrer | NoReferrerWhenDowngrade | Origin
    | OriginWhenCrossOrigin | SameOrigin | StrictOrigin | StrictOriginWhenCrossOrigin | UnsafeUrl
  datatype fetch_priority = High | Low | AutoPriority
  datatype decoding = Sync | Async | Auto
  datatype loading = Eager | Lazy
  datatype direction = Ltr | Rtl | AutoDirection
  type ('before, 'after, 'free, 'used, 'labels, 'states, 'specific, 'tag, 'placement) common_attrs = attribute_list
  type ('before, 'after, 'free, 'used, 'common, 'states, 'specific, 'tag, 'placement) aria_labels = attribute_list
  type ('before, 'after, 'free, 'used, 'common, 'labels, 'specific, 'tag, 'placement) aria_states = attribute_list

  type ('names, 'free, 'used, 'placement, 'globals, 'extra, 'second, 'third, 'fourth,
        'first_in, 'second_check, 'first_out) first_attr = attribute_list
  type ('names, 'free, 'used, 'placement, 'globals, 'extra, 'first, 'third, 'fourth,
        'first_check, 'second_in, 'second_out) second_attr = attribute_list
  type ('names, 'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'fourth,
        'requirements) third_attr = attribute_list
  type ('names, 'free, 'used, 'placement, 'globals, 'extra, 'first, 'second, 'third,
        'requirements) fourth_attr = attribute_list
  type ('names, 'before, 'after, 'free, 'used, 'placement, 'globals, 'core,
        'sources, 'request, 'loading, 'form, 'min, 'max, 'checks_in, 'checks_out, 'text) input_field = attribute_list

  type optional = unit * unit
  type four_slots = unit * unit * unit * unit
  type 'direction global_slots =
    (unit * unit * unit * unit * unit * unit * (unit * 'direction) * unit) * four_slots *
    (unit * unit * unit * unit * unit)
  type globals = unit global_slots
  type control_slots = (unit * unit * unit * unit * unit * unit) * unit
  type extras = four_slots * four_slots * (unit * unit * unit * unit * control_slots)
  type 'checks slots = globals * (four_slots * extras * 'checks)
  type ('tag, 'placement, 'checks) attributes =
    ('tag, 'placement, unit, unit, optional slots, 'checks slots) attrs

  type 'base basic = 'base * unit
  type global_attrs = (unit, unit * unit, optional) attributes
  type math_attrs = ((math_display * alt_text * math_namespace * display_style) basic,
                     unit * unit, optional) attributes
  type time_attrs = ((datetime * unit * unit * unit) basic, unit * unit, optional) attributes
  type dated_time_attrs = ((datetime * unit * unit * unit) basic, unit * unit, required * unit) attributes
  type data_attrs = ((data_value * unit * unit * unit) basic, unit * unit, required * unit) attributes
  type 'placement quotation_attrs = ((unit * citation * unit * unit) basic, 'placement, optional) attributes
  type quote_attrs = (unit * unit) quotation_attrs
  type edit_attrs = ((datetime * citation * unit * unit) basic, unit * unit, optional) attributes
  type bdo_attrs = (unit, unit * unit, unit, unit, optional slots,
                    required global_slots * (four_slots * extras * optional)) attrs
  type 'location base_attrs =
    (((href * unit * unit * unit) *
     ((target * unit * unit * unit) * unit * unit)),
     (unit * unit) * 'location, optional) attributes
  type 'location template_attrs =
    ((shadow_mode * unit * unit * unit) basic,
     (unit * unit) * 'location, optional) attributes
  type slot_attrs =
    ((name * unit * unit * unit) basic,
     unit * unit, optional) attributes
  type 'list_kind li_attrs =
    ((item_value * unit * unit * unit) basic, 'list_kind * 'list_kind, optional) attributes
  type 'placement ol_attrs =
    ((list_start * reversed * list_type * unit) basic,
     'placement, optional) attributes
  type 'placement form_attrs =
    (((name * action * autocomplete * form_method) *
     ((target * no_validate * enc_type * unit) * unit * unit)),
     'placement, optional) attributes
  type 'placement fieldset_attrs =
    (((name * unit * unit * unit) *
     ((unit * disabled * unit * unit) * unit * (unit * form_id * unit * unit * unit))),
     'placement, optional) attributes
  type body_attrs = (body_tag, unit * unit, optional) attributes
  type 'placement dialog_attrs = ((closed_by * is_open * unit * unit) basic, 'placement, optional) attributes
  type 'placement details_attrs =
    ((name * is_open * unit * unit) basic,
     'placement, optional) attributes
  type col_attrs =
    ((span * unit * unit * unit) basic,
     unit * unit, optional) attributes
  type td_attrs =
    (((col_span * row_span * unit * unit) *
     ((headers * unit * unit * unit) * unit * unit)),
     unit * unit, optional) attributes
  type th_attrs =
    (((col_span * row_span * cell_scope * abbr) *
     ((headers * unit * unit * unit) * unit * unit)),
     unit * unit, optional) attributes
  type 'interactive_policy textarea_attrs =
    (((name * unit * autocomplete * placeholder) *
     ((rows * disabled * is_required * unit) * (cols * read_only * min_length * max_length) * (wrap * form_id * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, optional) attributes
  type output_attrs =
    (((name * output_for * unit * unit) *
     (unit * unit * (unit * form_id * unit * unit * unit))),
     unit * unit, optional) attributes
  type input_options_closed =
    ((unit * required) * (unit * required), unit * required, unit * required, unit * required,
     (unit * required) * (unit * required)) input_options
  type select_options =
    (unit * required, unit * unit, unit * required, unit * required,
     (unit * required) * (unit * required)) input_options
  type 'interactive_policy select_attrs =
    (((name * unit * autocomplete * unit) *
     ((select_size * disabled * is_required * unit) * (multiple * unit * unit * unit) * (unit * form_id * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, unit, unit,
     (unit * (select_options * unit)) slots, (unit * (select_options * unit)) slots) attrs
  type option_attrs =
    (((data_value * label * unit * unit) *
     ((selected * disabled * unit * unit) * unit * unit)),
     unit * unit, optional) attributes
  type ('location, 'label) group_attrs =
    (((unit * label * unit * unit) *
     ((unit * disabled * unit * unit) * unit * unit)),
     interactive_allowed * 'location, unit * 'label) attributes
  type 'location optgroup_attrs = ('location, required) group_attrs
  type 'location legend_group_attrs = ('location, unit) group_attrs
  type closed_format = (unit * required) * (unit * required) * (unit * required)
  type input_formats =
    (closed_format, closed_format, closed_format, closed_format,
     closed_format, closed_format, closed_format) formats
  type gauge_formats =
    ((unit * unit) * (unit * unit) * (unit * unit), closed_format, closed_format,
     closed_format, closed_format, closed_format, closed_format) formats
  type meter_attrs =
    (((data_value * unit * unit * low) *
     ((high * optimum * unit * unit) * unit * (unit * unit * min_value * max_value * unit))),
     unit * unit, unit, unit, (unit * (unit * gauge_formats)) slots, (required * (unit * gauge_formats)) slots) attrs
  type 'context progress_element_attrs =
    (((data_value * unit * unit * unit) *
     (unit * unit * (unit * unit * unit * max_value * unit))),
     unit * 'context, unit, unit, (unit * (unit * gauge_formats)) slots, (unit * (unit * gauge_formats)) slots) attrs
  type progress_attrs = unit progress_element_attrs
  type ('interactive_policy, 'context, 'source) audio_attributes =
    ((('source * unit * unit * unit) *
     ((preload_mode * loop * muted * autoplay) * (cross_origin * unit * unit * unit) * (loading * unit * unit * unit * controls))),
     ('interactive_policy * unit) * ('interactive_policy * 'context), optional) attributes
  type ('policy, 'context) audio_element_attrs = ('policy, 'context, src) audio_attributes
  type ('policy, 'context) audio_sources_attrs = ('policy, 'context, unit) audio_attributes
  type 'interactive_policy audio_attrs = ('interactive_policy, unit) audio_element_attrs
  type ('interactive_policy, 'context, 'source) video_attributes =
    ((('source * poster * width * height) *
     ((preload_mode * loop * muted * autoplay) * (cross_origin * plays_inline * unit * unit) * (loading * unit * unit * unit * controls))),
     ('interactive_policy * unit) * ('interactive_policy * 'context), optional) attributes
  type ('policy, 'context) video_element_attrs = ('policy, 'context, src) video_attributes
  type ('policy, 'context) video_sources_attrs = ('policy, 'context, unit) video_attributes
  type 'interactive_policy video_attrs = ('interactive_policy, unit) video_element_attrs
  type media_source_attrs =
    (((src * unit * unit * unit) *
     ((unit * unit * media * mime) * unit * unit)),
     unit * unit, required * unit) attributes
  type track_attrs =
    (((src * label * src_lang * track_kind) *
     ((default_track * unit * unit * unit) * unit * unit)),
     unit * unit, required * unit) attributes
  type 'interactive_policy iframe_attrs =
    (((src * srcdoc * width * height) *
     ((sandbox * allow * allow_fullscreen * unit) * (frame_name * referrer_policy * unit * unit) * (loading * unit * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, optional) attributes
  type 'interactive_policy embed_attrs =
    (((src * unit * width * height) *
     ((unit * unit * unit * mime) * unit * unit)),
     interactive_allowed * 'interactive_policy, optional) attributes
  type object_attrs =
    (((object_data * unit * width * height) *
     ((unit * unit * unit * mime) * (frame_name * unit * unit * unit) * (unit * form_id * unit * unit * unit))),
     unit * unit, required * unit) attributes
  type canvas_attrs =
    ((unit * unit * width * height) basic,
     unit * unit, optional) attributes
  type map_attrs = ((name * unit * unit * unit) basic, unit * unit, required * unit) attributes

  type link_names = (href * rel * hreflang * unit) *
                    ((target * download * ping * mime) * (unit * referrer_policy * unit * unit) * unit)
  type 'interactive_policy anchor_attrs =
    (link_names, interactive_allowed * 'interactive_policy, optional) attributes
  type 'interactive_policy button_attrs =
    (((name * button_type * unit * unit) *
     ((unit * disabled * unit * input_value) * unit * (unit * submitter form_owner * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, unit, unit,
     (unit * (unit * unit)) slots, (unit * (unit * unit)) slots) attrs
  type 'placement label_attrs =
    ((label_for * unit * unit * unit) basic, 'placement, optional) attributes
  type 'interactive_policy input_attrs =
    (((name * input_kind * autocomplete * placeholder) *
     ((list_id * disabled * is_required * input_value) * (multiple * read_only * min_length * max_length) *
      (is_checked * submitter form_owner * min_value * max_value * (step * accept * pattern * input_size * alpha * color_space)))),
     interactive_allowed * 'interactive_policy, unit, unit,
     (unit * (input_options_closed * input_formats)) slots, (unit * (input_options_closed * input_formats)) slots) attrs
  type 'interactive_policy image_input_attrs =
    (((src * alt * width * height) *
     ((unit * disabled * unit * unit) * (input_name * unit * unit * unit) * (unit * submitter form_owner * unit * unit * unit))),
     interactive_allowed * 'interactive_policy, required * required) attributes
  type area_attrs = (link_names, unit * unit, required * unit) attributes
  type 'location title_attrs = (unit, (unit * unit) * 'location, optional) attributes
  type 'location metadata_attrs =
    ((name * content_value * unit * unit) * ((unit * unit * media * unit) * unit * unit),
     unit * 'location, required * required) attributes
  type 'location resource_attrs =
    ((href * rel * hreflang * as_resource) *
     ((image_srcset * image_sizes * media * mime) * (cross_origin * referrer_policy * fetch_priority * integrity) *
      (blocking * unit * unit * unit * unit)),
     unit * 'location, required * required) attributes
  type meta_attrs = unit metadata_attrs
  type link_attrs = unit resource_attrs

  type 'interactive_policy img_attrs =
    ((src * alt * width * height) *
     ((srcset * sizes * unit * unit) * (cross_origin * referrer_policy * fetch_priority * unit) *
      (loading * decoding * use_map * is_map * controls)),
     ('interactive_policy * unit) * ('interactive_policy * unit), required * required) attributes
  type image_attrs = interactive_allowed img_attrs
  type 'position picture_source_attrs =
    ((unit * unit * width * height) * ((srcset * sizes * media * mime) * unit * unit),
     unit * 'position, required * unit) attributes
  type source_attrs = unit picture_source_attrs

  type external_options =
    unit * (cross_origin * referrer_policy * fetch_priority * integrity) *
    (blocking * unit * unit * unit * unit)
  type inline_options = unit * (cross_origin * referrer_policy * unit * unit) * unit
  type 'script_policy script_data_attrs = (unit, unit * 'script_policy, optional) attributes
  type 'script_policy script_attrs =
    ((src * defer * async * no_module) * external_options, unit * 'script_policy, required * unit) attributes
  type 'script_policy module_attrs =
    ((src * unit * async * unit) * external_options, unit * 'script_policy, required * unit) attributes
  type 'script_policy inline_script_attrs =
    ((unit * unit * unit * no_module) * inline_options, unit * 'script_policy, optional) attributes
  type 'script_policy inline_module_attrs =
    ((unit * unit * async * unit) * inline_options, unit * 'script_policy, optional) attributes
  type 'location style_attrs =
    (unit * ((unit * unit * media * unit) * unit * (blocking * unit * unit * unit * unit)),
     unit * 'location, optional) attributes

  fun attr key value : attribute_list = [(key, value)]
  val class = attr "class"
  val id = attr "id"
  val title = attr "title"
  val hidden = attr "hidden" ""
  val lang = attr "lang"
  val nonce = attr "nonce"
  val slot = attr "slot"
  fun dir direction = attr "dir"
    (case direction of Ltr => "ltr" | Rtl => "rtl" | AutoDirection => "auto")
  val role = attr "role"
  val ariaLabel = attr "aria-label"
  val ariaLabelledBy = attr "aria-labelledby"
  val ariaCurrent = attr "aria-current"
  val ariaControls = attr "aria-controls"
  val ariaHasPopup = attr "aria-haspopup"
  val ariaLive = attr "aria-live"
  val autofocus = attr "autofocus" ""

  fun display Inline = attr "display" "inline"
    | display Block = attr "display" "block"
  val altText = attr "alttext"
  val mathNamespace = attr "xmlns" "http://www.w3.org/1998/Math/MathML"
  fun displayStyle flag = attr "displaystyle" (Bool.toString flag)

  val href = attr "href"
  val rel = attr "rel"
  val hreflang = attr "hreflang"
  val mimeType = attr "type"
  val src = attr "src"
  val alt = attr "alt"
  fun integer key n = attr key (Input.integer n)
  val width = integer "width"
  val height = integer "height"
  val defer = attr "defer" ""
  val async = attr "async" ""
  val noModule = attr "nomodule" ""
  val blockingRender = attr "blocking" "render"
  val srcset = attr "srcset"
  val sizes = attr "sizes"
  val media = attr "media"
  val useMap = attr "usemap"
  val isMap = attr "ismap" ""
  val controls = attr "controls" ""
  val target = attr "target"
  val download = attr "download"
  val ping = attr "ping"
  val integrity = attr "integrity"
  fun crossOrigin mode = attr "crossorigin"
    (case mode of Anonymous => "anonymous" | UseCredentials => "use-credentials")
  fun referrerPolicy policy = attr "referrerpolicy"
    (case policy of
       DefaultReferrer => ""
     | NoReferrer => "no-referrer"
     | NoReferrerWhenDowngrade => "no-referrer-when-downgrade"
     | Origin => "origin"
     | OriginWhenCrossOrigin => "origin-when-cross-origin"
     | SameOrigin => "same-origin"
     | StrictOrigin => "strict-origin"
     | StrictOriginWhenCrossOrigin => "strict-origin-when-cross-origin"
     | UnsafeUrl => "unsafe-url")
  fun fetchPriority priority = attr "fetchpriority"
    (case priority of High => "high" | Low => "low" | AutoPriority => "auto")
  fun decoding hint = attr "decoding"
    (case hint of Sync => "sync" | Async => "async" | Auto => "auto")
  fun loading mode = attr "loading" (case mode of Eager => "eager" | Lazy => "lazy")
  val name = attr "name"
  val content = attr "content"
  val utf8 = attr "charset" "utf-8"
  fun buttonType kind =
    attr "type" (case kind of Button => "button" | Submit => "submit" | Reset => "reset")
  val inputType = attr "type"
  fun autocomplete setting = attr "autocomplete" (case setting of On => "on" | Off => "off")
  val placeholder = attr "placeholder"
  val value = attr "value"
  val cite = attr "cite"
  val datetime = attr "datetime"
  val labelFor = attr "for"
  val start = integer "start"
  val itemValue = integer "value"
  val reversed = attr "reversed" ""
  fun listType v = attr "type"
    (case v of Decimal => "1" | LowerAlpha => "a" | UpperAlpha => "A" | LowerRoman => "i" | UpperRoman => "I")
  val isOpen = attr "open" ""
  fun shadowRootMode v = attr "shadowrootmode"
    (case v of OpenShadow => "open" | ClosedShadow => "closed")
  val span = integer "span"
  val colSpan = integer "colspan"
  val rowSpan = integer "rowspan"
  fun scope v = attr "scope"
    (case v of Row => "row" | Col => "col" | RowGroup => "rowgroup" | ColGroup => "colgroup")
  val abbr = attr "abbr"
  val headers = attr "headers"
  val action = attr "action"
  fun methodAttr key v = attr key
    (case v of Get => "get" | Post => "post" | Dialog => "dialog")
  val method = methodAttr "method"
  val noValidate = attr "novalidate" ""
  val encType = attr "enctype"
  val disabled = attr "disabled" ""
  val required = attr "required" ""
  val formId = attr "form"
  val multiple = attr "multiple" ""
  val rows = integer "rows"
  val cols = integer "cols"
  val readOnly = attr "readonly" ""
  val minLength = integer "minlength"
  val maxLength = integer "maxlength"
  val wrap = attr "wrap"
  val outputFor = attr "for"
  val selectSize = integer "size"
  val label = attr "label"
  val selected = attr "selected" ""
  val listId = attr "list"
  val inputValue = attr "value"
  val inputName = attr "name"
  val checked = attr "checked" ""
  val pattern = attr "pattern"
  val step = attr "step"
  val accept = attr "accept"
  val inputSize = integer "size"
  val alpha = attr "alpha" ""
  fun colorSpace space =
    attr "colorspace" (case space of LimitedSRGB => "limited-srgb" | DisplayP3 => "display-p3")
  val max = attr "max"
  val min = attr "min"
  val low = attr "low"
  val high = attr "high"
  val optimum = attr "optimum"
  val poster = attr "poster"
  fun preload v = attr "preload"
    (case v of NoPreload => "none" | PreloadMetadata => "metadata" | PreloadAuto => "auto")
  val loop = attr "loop" ""
  val muted = attr "muted" ""
  val autoplay = attr "autoplay" ""
  val playsInline = attr "playsinline" ""
  val srcLang = attr "srclang"
  fun kind v = attr "kind"
    (case v of Subtitles => "subtitles" | Captions => "captions" | Descriptions => "descriptions" | Chapters => "chapters" | Metadata => "metadata")
  val defaultTrack = attr "default" ""
  val srcdoc = attr "srcdoc"
  val sandbox = attr "sandbox"
  val allow = attr "allow"
  val allowFullscreen = attr "allowfullscreen" ""
  val data = attr "data"
  val frameName = attr "name"

  val tabIndex = integer "tabindex"
  val closedBy = attr "closedby"
  val httpEquiv = attr "http-equiv"
  val metaItemProp = attr "itemprop"
  val linkItemProp = attr "itemprop"
  val imageSrcset = attr "imagesrcset"
  val imageSizes = attr "imagesizes"
  val asResource = attr "as"
  val accessKey = attr "accesskey"
  val autoCapitalize = attr "autocapitalize"
  fun autoCorrect b = attr "autocorrect" (if b then "on" else "off")
  val contentEditable = attr "contenteditable"
  val customElementRegistry = attr "customelementregistry" ""
  fun draggable b = attr "draggable" (Bool.toString b)
  val enterKeyHint = attr "enterkeyhint"
  val headingOffset = integer "headingoffset"
  val headingReset = attr "headingreset" ""
  val inert = attr "inert" ""
  val inputMode = attr "inputmode"
  val is = attr "is"
  val itemId = attr "itemid"
  val itemProp = attr "itemprop"
  val itemRef = attr "itemref"
  val itemScope = attr "itemscope" ""
  val itemType = attr "itemtype"
  val popover = attr "popover"
  val style = attr "style"
  fun spellCheck b = attr "spellcheck" (Bool.toString b)
  fun translate b = attr "translate" (if b then "yes" else "no")
  fun writingSuggestions b = attr "writingsuggestions" (Bool.toString b)
  fun ariaExpanded b = attr "aria-expanded" (Bool.toString b)
  fun ariaHidden b = attr "aria-hidden" (Bool.toString b)
  fun ariaDisabled b = attr "aria-disabled" (Bool.toString b)
  fun ariaSelected b = attr "aria-selected" (Bool.toString b)
  val ariaDescribedBy = attr "aria-describedby"
  val ariaPressed = attr "aria-pressed"
  val ariaChecked = attr "aria-checked"
  fun ariaRequired b = attr "aria-required" (Bool.toString b)
  val shadowRootDelegatesFocus = attr "shadowrootdelegatesfocus" ""
  val shadowRootSerializable = attr "shadowrootserializable" ""
  val shadowRootClonable = attr "shadowrootclonable" ""
  val shadowRootCustomElementRegistry = attr "shadowrootcustomelementregistry" ""
  val shadowRootSlotAssignment = attr "shadowrootslotassignment"
  val templateFor = attr "for"
  val formRel = attr "rel"
  val acceptCharset = attr "accept-charset"
  val command = attr "command"
  val commandFor = attr "commandfor"
  val formAction = attr "formaction"
  val formEncType = attr "formenctype"
  val formMethod = methodAttr "formmethod"
  val formNoValidate = attr "formnovalidate" ""
  val formTarget = attr "formtarget"
  val popoverTarget = attr "popovertarget"
  val popoverTargetAction = attr "popovertargetaction"
  val dirName = attr "dirname"
  val switch = attr "switch" ""
  val linkColor = attr "color"
  val linkDisabled = attr "disabled" ""
  val linkSizes = attr "sizes"
  val mathColor = attr "mathcolor"
  val mathBackground = attr "mathbackground"
  val mathSize = attr "mathsize"
  val scriptLevel = attr "scriptlevel"
  val intent = attr "intent"
  val arg = attr "arg"

  fun custom prefix suffix =
    if HTMLCheck.customName suffix then attr (prefix ^ suffix)
    else raise HTMLCheck.InvalidHTML ("Invalid " ^ prefix ^ " attribute")
  val dataAttr = custom "data-"
  val aria = custom "aria-"

  (* https://html.spec.whatwg.org/multipage/indices.html#ix-event-handlers *)
  val globalEvents =
    ["onauxclick", "onbeforeinput", "onbeforematch", "onbeforetoggle", "onblur", "oncancel",
     "oncanplay", "oncanplaythrough", "onchange", "onclick", "onclose", "oncommand", "oncontextlost",
     "oncontextmenu", "oncontextrestored", "oncopy", "oncuechange", "oncut", "ondblclick", "ondrag",
     "ondragend", "ondragenter", "ondragleave", "ondragover", "ondragstart", "ondrop",
     "ondurationchange", "onemptied", "onended", "onerror", "onfocus", "onformdata", "oninput",
     "oninvalid", "onkeydown", "onkeypress", "onkeyup", "onload", "onloadeddata", "onloadedmetadata",
     "onloadstart", "onmousedown", "onmouseenter", "onmouseleave", "onmousemove", "onmouseout",
     "onmouseover", "onmouseup", "onpaste", "onpause", "onplay", "onplaying", "onprogress",
     "onratechange", "onreset", "onresize", "onscroll", "onscrollend", "onsecuritypolicyviolation",
     "onseeked", "onseeking", "onselect", "onslotchange", "onstalled", "onsubmit", "onsuspend",
     "ontimeupdate", "ontoggle", "onvolumechange", "onwaiting", "onwheel"]
  val bodyEvents =
    ["onafterprint", "onbeforeprint", "onbeforeunload", "onhashchange", "onlanguagechange",
     "onmessage", "onmessageerror", "onoffline", "ononline", "onpagehide", "onpagereveal",
     "onpageshow", "onpageswap", "onpopstate", "onrejectionhandled", "onstorage",
     "onunhandledrejection", "onunload"]
  fun event names suffix =
    let val key = "on" ^ suffix
    in if List.exists (fn name => name = key) names then attr key
       else raise HTMLCheck.InvalidHTML ("Unknown event " ^ suffix)
    end
  val on = event globalEvents
  val bodyEvent = event bodyEvents

  (* Parsing must establish the same attribute slots as the public
     constructors. A slot can contain a value the browser will ignore. *)
  structure Read =
  struct
    type fields = attribute_list
    val require = HTMLCheck.require
    val has = HTMLCheck.has
    fun read required fields =
      (List.app (fn key => require (has fields key) ("Missing " ^ key)) required;
       fields)

    val globals = read []
    val body = read []
    val dialog = read []
    val math = read []
    val base = read []
    val templateAttrs = read []
    val slot = read []
    val li = read []
    val orderedItem = read []
    val ol = read []
    val form = read []
    val fieldset = read []
    val details = read []
    val col = read []
    val td = read []
    val th = read []
    val textarea = read []
    val output = read []
    val select = read []
    val option = read []
    val optgroup = read ["label"]
    val legendGroup = read []
    val meter = read ["value"]
    val progress = read []
    val audio = read []
    fun passiveAudio fields =
      (require (not (has fields "controls")) "Interactive audio"; audio fields)
    val video = read []
    fun passiveVideo fields =
      (require (not (has fields "controls")) "Interactive video"; video fields)
    fun withoutSrc attrs =
      (require (not (has attrs "src")) "A media element with src cannot contain source";
       attrs)
    val mediaSource = read ["src"]
    val track = read ["src"]
    val iframe = read []
    val embed = read []
    val object = read ["data"]
    val canvas = read []
    val time = read []
    val datedTime = read ["datetime"]
    val data = read ["value"]
    val quote = read []
    val edit = read []
    val bdo = read ["dir"]
    val map = read ["name"]
    val anchor = read []
    val area = read ["href"]
    val label = read []
    val button = read []
    val input = read []
    val imageInput = read ["src","alt"]
    fun image fields =
      (require (has fields "src" orelse has fields "srcset") "Missing image source";
       read ["alt"] fields)
    fun passiveImage fields =
      (require (not (has fields "usemap" orelse has fields "controls")) "Interactive image";
       image fields)
    val source = read ["srcset"]
    val meta = read []
    val link = read []
    val style = read []
    val script = read ["src"]
    val inlineScript = read []
    val moduleScript = read ["src"]
    val inlineModule = read []
  end
end

structure HTMLAttrs : HTML_ATTRIBUTES = HTMLAttrsInternal
