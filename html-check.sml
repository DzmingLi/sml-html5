(* Shared representation and raw text checks. Parsed attribute values
   pass through without applying the typed input constructors. *)
signature HTML_CHECK =
sig
  type attributes = (string * string) list
  exception InvalidHTML of string
  val require : bool -> string -> unit
  val find : attributes -> string -> string option
  val has : attributes -> string -> bool
  val customName : string -> bool
  val customAttribute : string -> bool
  val rawText : string -> string -> string
  val javascript : string -> bool
  val dataType : string -> string
end

structure HTMLCheck :> HTML_CHECK =
struct
  type attributes = (string * string) list
  exception InvalidHTML of string
  fun require ok message = if ok then () else raise InvalidHTML message

  val space = Char.contains " \t\n\r\f"
  val lower = String.map Char.toLower
  fun trim s =
    Substring.string (Substring.dropr space (Substring.dropl space (Substring.full s)))
  fun find (attrs : attributes) key =
    Option.map #2 (List.find (fn (name, _) => name = key) attrs)
  fun has attrs key = Option.isSome (find attrs key)

  (* Attribute names are written verbatim. Keep generated data-* and
     aria-* suffixes within the name alphabet accepted by the lexer. *)
  fun customName s =
    size s > 0 andalso CharVector.all
      (fn c => Char.isLower c orelse Char.isDigit c orelse Char.contains "-_.:" c) s
  fun customAttribute key =
    (String.isPrefix "data-" key orelse String.isPrefix "aria-" key) andalso
    customName (String.extract (key, 5, NONE))

  (* Script data is raw text. Entity escaping would change the program.
     Refuse early closing tags and the legacy double-escaped tokenizer state
     instead of silently rewriting JavaScript, JSON, or CSS. *)
  fun rawText tag text =
    let
      val data = lower text
      fun starts i token = Substring.isPrefix token (Substring.extract (data, i, NONE))
      fun tagAt i prefix =
        let val next = i + size prefix
        in next < size data andalso starts i prefix andalso
           (space (String.sub (data, next)) orelse Char.contains "/>" (String.sub (data, next)))
        end
      val closing = "</" ^ tag
      fun scan i comment =
        if i = size data then ()
        else if String.sub (data, i) = #"\000" then raise InvalidHTML "NUL in raw text"
        else if String.sub (data, i) = #"<" andalso tagAt i closing then
          raise InvalidHTML ("Unexpected closing tag in " ^ tag)
        else if tag = "script" andalso comment andalso tagAt i "<script" then
          raise InvalidHTML "Nested script opener inside an HTML comment"
        else if tag = "script" andalso not comment andalso starts i "<!--" then scan (i+4) true
        else if comment andalso starts i "-->" then scan (i+3) false
        else scan (i+1) comment
    in scan 0 false; text end

  (* Modern standard JavaScript type; an omitted type is classic JavaScript. *)
  fun javascript mime =
    let val kind = lower (trim mime)
    in kind = "" orelse kind = "text/javascript" end

  fun dataType mime =
    let val kind = lower (trim mime)
    in require (not (javascript kind) andalso kind <> "module" andalso
                kind <> "importmap" andalso kind <> "speculationrules")
               "DATA_BLOCK would change script kind";
       mime
    end
end
