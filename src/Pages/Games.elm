module Pages.Games exposing (Model, Msg, page)

{-| The Games page was removed (2026-12-11); the games are in Home's
Featured section. camr and wordr link here ("More games"), so send old
links to Home.
-}

import Dict
import Effect
import Page exposing (Page)
import Route exposing (Route)
import Route.Path
import Shared


type alias Model =
    ()


type alias Msg =
    ()


page : Shared.Model -> Route () -> Page Model Msg
page _ _ =
    Page.new
        { init =
            \_ ->
                ( ()
                , Effect.replaceRoute
                    { path = Route.Path.Home_, query = Dict.empty, hash = Nothing }
                )
        , update = \_ model -> ( model, Effect.none )
        , subscriptions = \_ -> Sub.none
        , view = \_ -> { title = "Home", body = [] }
        }
