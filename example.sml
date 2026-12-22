open HTML5

fun date () = TIME [("datetime", "2025-03-24")] "March 24"
val heading : flow = mkH1 [] "Notes & essays"
val news = P [] [PCDATA "Updated ", A [("href", "#posts")] [date ()]]
val post : flow = A [("href", "/jingmen/")]
  [mkH2 [] "A weekend in Jingmen", mkP [] "A trip with friends."]
val posts = UL [("id", "posts")]
  [LI [] [date (), post]]

val page = document "en"
  [META [("charset", "utf-8")], TITLE [] "Notes"]
  [MAIN [] [heading, news, posts]]

val () = print page
