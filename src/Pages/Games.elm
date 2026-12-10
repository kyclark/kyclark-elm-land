module Pages.Games exposing (page)

import Components.Content as Content
import Components.Header
import Html
import Html.Attributes exposing (class)
import Route.Path
import View exposing (View)


page : View msg
page =
    Components.Header.view
        { title = "Games"
        , current = Route.Path.Games
        , body =
            [ Html.section [ class "page-head" ]
                [ Html.h1 [] [ Html.text "Games" ]
                , Html.p [] [ Html.text "Wordr and camr are written in Rust and compiled to WebAssembly; Frogs is written in Elm. All of them play in any browser, phones included." ]
                ]
            , Html.div [ class "grid" ] Content.games
            ]
        }
