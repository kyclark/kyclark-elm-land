module Components.Header exposing (view)

{-| The frame of every page: the header with the main menu, the page's
content, and the footer. Styles are in static/site.css.
-}

import Html exposing (Html)
import Html.Attributes exposing (alt, attribute, class, href, src)
import Route.Path exposing (Path)
import View exposing (View)


view :
    { title : String
    , current : Path
    , body : List (Html msg)
    }
    -> View msg
view props =
    { title =
        if props.current == Route.Path.Home_ then
            "Ken Youens-Clark"

        else
            props.title ++ " · Ken Youens-Clark"
    , body =
        [ Html.header [ class "bar" ]
            [ Html.div [ class "wrap" ]
                [ Html.a [ class "brand", Route.Path.href Route.Path.Home_ ]
                    [ Html.img [ src "/img/logo.png", alt "" ] []
                    , Html.text "Ken Youens-Clark"
                    ]
                , Html.nav [ class "nav", attribute "aria-label" "Main" ]
                    (List.map (navLink props.current) menu)
                ]
            ]
        , Html.main_ [ class "wrap" ] props.body
        , Html.footer [ class "foot" ]
            [ Html.div [ class "wrap" ]
                [ Html.span [] [ Html.text "Ken Youens-Clark" ]
                , Html.nav [ attribute "aria-label" "Elsewhere" ]
                    [ Html.a [ href "https://github.com/kyclark" ] [ Html.text "GitHub" ]
                    , Html.a [ href "https://crates.io/users/kyclark" ] [ Html.text "crates.io" ]
                    , Html.a [ href "https://orcid.org/0000-0001-9961-144X" ] [ Html.text "ORCID" ]
                    , Html.a [ href "mailto:kyclark@gmail.com" ] [ Html.text "Email" ]
                    ]
                ]
            ]
        ]
    }


menu : List ( Path, String )
menu =
    [ ( Route.Path.Home_, "Home" )
    , ( Route.Path.Resume, "Resume" )
    , ( Route.Path.Software, "Software" )
    , ( Route.Path.Books, "Books" )
    , ( Route.Path.Games, "Games" )
    ]


navLink : Path -> ( Path, String ) -> Html msg
navLink current ( path, label ) =
    let
        here =
            path == current || (path == Route.Path.Games && current == Route.Path.Frogs)
    in
    Html.a
        (Route.Path.href path
            :: (if here then
                    [ attribute "aria-current" "page" ]

                else
                    []
               )
        )
        [ Html.text label ]
