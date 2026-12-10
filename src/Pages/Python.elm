module Pages.Python exposing (Model, Msg, page)

{-| The Python page became part of Software: send old links there.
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
                    { path = Route.Path.Software, query = Dict.empty, hash = Just "python" }
                )
        , update = \_ model -> ( model, Effect.none )
        , subscriptions = \_ -> Sub.none
        , view = \_ -> { title = "Software", body = [] }
        }
