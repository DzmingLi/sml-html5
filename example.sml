val page =
  let
    open HTML HTMLAttrs
    infix 6 %

    fun date () = TIME (datetime "2025-03-24", "March 24")
    val heading : default_flow = H1 (noAttrs, [TEXT "Notes & essays"])
    val news = P (noAttrs, [TEXT "Updated ", A (href "#posts", [date ()])])

    (* Reuse the heading of a standalone post one level down in a list. *)
    fun asSubheading (H1 args) = H2 args
      | asSubheading node = node

    val post : default_flow = A (class "entry" % href "/jingmen/",
      [asSubheading (H1 (noAttrs, [TEXT "A weekend in Jingmen"])),
       P (noAttrs, [TEXT "A trip with friends."])])
    val posts = UL (id "posts",
      [LI (noAttrs, [date (), post])])
  in
    HTMLPrint.document "en"
      [META utf8, TITLE (noAttrs, "Notes")]
      [MAIN (noAttrs, [heading, news, posts])]
  end

val () = print page
