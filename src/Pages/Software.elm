module Pages.Software exposing (Model, Msg, page)

{-| All software, with chips to show one language. The language is the
URL's hash (/software#rust), so each view has its own link, and the old
/rust, /python, /elm and /perl pages send people here.
-}

import Components.Content as Content
import Components.Header
import Dict
import Effect
import Html exposing (Html)
import Html.Attributes exposing (attribute, class)
import Page exposing (Page)
import Route exposing (Route)
import Route.Path
import Shared
import View exposing (View)


type alias Model =
    ()


type alias Msg =
    ()


page : Shared.Model -> Route () -> Page Model Msg
page _ route =
    -- Page.new, not Page.sandbox: Elm Land takes any page using
    -- Page.sandbox for one without Shared.Model and Route arguments
    Page.new
        { init = \_ -> ( (), Effect.none )
        , update = \_ model -> ( model, Effect.none )
        , subscriptions = \_ -> Sub.none
        , view = \_ -> viewSoftware (chosen route)
        }


{-| The language in the hash, if it is one we list
-}
chosen : Route () -> Maybe String
chosen route =
    route.hash
        |> Maybe.andThen
            (\h ->
                if List.any (\( k, _ ) -> k == h) Content.languages then
                    Just h

                else
                    Nothing
            )


viewSoftware : Maybe String -> View Msg
viewSoftware language =
    let
        shown =
            case language of
                Just l ->
                    List.filter (\p -> p.language == l) Content.software

                Nothing ->
                    Content.software

        chip ( key, label ) =
            Html.a
                [ class "chip"
                , Route.href { path = Route.Path.Software, query = Dict.empty, hash = key }
                , attribute "aria-current"
                    (if key == language then
                        "true"

                     else
                        "false"
                    )
                ]
                [ Html.text label ]
    in
    Components.Header.view
        { title = "Software"
        , current = Route.Path.Software
        , body =
            [ Html.section [ class "page-head" ]
                [ Html.h1 [] [ Html.text "Software" ]
                , Html.p [] [ Html.text "Tools, libraries, and the code from the books, by language." ]
                ]
            , Html.nav [ class "chips", attribute "aria-label" "Language" ]
                (chip ( Nothing, "All" )
                    :: List.map (\( k, label ) -> chip ( Just k, label )) Content.languages
                )
            , Html.div [ class "grid two", Html.Attributes.style "margin-top" "24px" ]
                (List.map Content.projectCard shown)
            ]
        }
