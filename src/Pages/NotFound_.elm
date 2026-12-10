module Pages.NotFound_ exposing (page)

import Components.Header
import Html
import Html.Attributes exposing (class)
import Route.Path
import View exposing (View)


page : View msg
page =
    Components.Header.view
        { title = "Not found"
        , current = Route.Path.NotFound_
        , body =
            [ Html.section [ class "page-head" ]
                [ Html.h1 [] [ Html.text "Page not found" ]
                , Html.p [] [ Html.text "There is nothing at this address. The menu above has everything on the site." ]
                , Html.div [ class "actions" ]
                    [ Html.a [ class "btn primary", Route.Path.href Route.Path.Home_ ] [ Html.text "Home" ] ]
                ]
            ]
        }
