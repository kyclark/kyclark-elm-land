module Pages.Books exposing (page)

import Components.Content as Content
import Components.Header
import Html
import Html.Attributes exposing (class)
import Route.Path
import View exposing (View)


page : View msg
page =
    Components.Header.view
        { title = "Books"
        , current = Route.Path.Books
        , body =
            [ Html.section [ class "page-head" ]
                [ Html.h1 [] [ Html.text "Books" ]
                , Html.p [] [ Html.text "Each book is built around small programs and the tests they must pass. The code for every one is on GitHub." ]
                ]
            , Html.div [ class "books" ] (List.map (Content.viewBook True) Content.books)
            ]
        }
