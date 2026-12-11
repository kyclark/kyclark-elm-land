module Pages.Home_ exposing (page)

import Components.Content as Content
import Components.Header
import Html exposing (Html)
import Html.Attributes exposing (class, href, id)
import Route.Path
import View exposing (View)


page : View msg
page =
    Components.Header.view
        { title = "Home"
        , current = Route.Path.Home_
        , body = [ hero, books, software, featured ]
        }


hero : Html msg
hero =
    Html.section [ class "hero" ]
        [ Html.h1 [] [ Html.text "Ken Youens-Clark" ]
        , Html.p [ class "lead" ]
            [ Html.text
                """Software engineer and author. Senior Scientific Developer
                in the lab of Dr. Travis Wheeler at the University of Arizona,
                writing fast Rust tools for bioinformatics, and teaching
                developers to test their code."""
            ]
        , Html.div [ class "actions" ]
            [ Html.a [ class "btn primary", Route.Path.href Route.Path.Resume ] [ Html.text "Resume" ]
            , Html.a [ class "btn", href "https://github.com/kyclark" ] [ Html.text "GitHub" ]
            , Html.a [ class "btn", href "https://orcid.org/0000-0001-9961-144X" ] [ Html.text "Publications" ]
            , Html.a [ class "btn", href "mailto:kyclark@gmail.com" ] [ Html.text "Email" ]
            ]
        ]


section : String -> String -> Route.Path.Path -> String -> List (Html msg) -> Html msg
section anchor title more moreLabel content =
    Html.section [ class "section", id anchor ]
        [ Html.div [ class "section-head" ]
            [ Html.h2 [] [ Html.text title ]
            , Html.a [ class "more", Route.Path.href more ] [ Html.text moreLabel ]
            ]
        , Html.div [] content
        ]


books : Html msg
books =
    section "books"
        "Books"
        Route.Path.Books
        "All about the books"
        [ Html.div [ class "books" ] (List.map (Content.viewBook False) Content.books) ]


software : Html msg
software =
    section "software"
        "Software"
        Route.Path.Software
        "All software, by language"
        [ Html.div [ class "grid two" ]
            (Content.software
                |> List.filter .featured
                |> List.map Content.projectCard
            )
        ]


featured : Html msg
featured =
    section "featured"
        "Featured"
        Route.Path.Games
        "All games"
        [ Html.div [ class "grid two" ] Content.featured ]
