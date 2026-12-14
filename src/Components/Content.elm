module Components.Content exposing
    ( Book
    , Project
    , books
    , featured
    , gameCard
    , games
    , languages
    , projectCard
    , software
    , viewBook
    )

{-| What the site lists: books, software, and games. Home shows the books
and `featured` (sql-er and the games); the Books and Software pages show
all of the books and software. A
project's `featured` flag is no longer shown anywhere (Home's Software
section was removed 2026-12-11).
-}

import Html exposing (Html)
import Html.Attributes exposing (alt, attribute, class, href, src, target)



-- BOOKS


type alias Book =
    { title : String
    , url : String
    , cover : String
    , publisher : String
    , short : String
    , long : String
    , code : String
    , buy : String
    }


books : List Book
books =
    [ { title = "Command-Line Rust"
      , url = "https://www.oreilly.com/library/view/command-line-rust/9781098109424/"
      , cover = "/img/clr.jpg"
      , publisher = "O'Reilly, 2024"
      , short = "Learn Rust by rewriting common Unix command-line programs."
      , long = "A beginner book for Rust where the reader reimplements common Unix command-line programs."
      , code = "https://github.com/kyclark/command-line-rust"
      , buy = "https://www.amazon.com/Command-Line-Rust-Project-Based-Primer-Writing/dp/1098109430"
      }
    , { title = "Mastering Python for Bioinformatics"
      , url = "https://py4bfx.com/"
      , cover = "/img/biofx_python.jpg"
      , publisher = "O'Reilly, 2021"
      , short = "Small functions, tests and types, through Rosalind challenges."
      , long = "An intermediate text that stresses how to write Python using small functions, tests, and types by creating solutions to problems from the rosalind.info bioinformatics challenges."
      , code = "https://github.com/kyclark/biofx_python"
      , buy = "https://www.amazon.com/Mastering-Python-Bioinformatics-Documented-Computing-ebook/dp/B0949QP5VJ"
      }
    , { title = "Tiny Python Projects"
      , url = "https://tinypythonprojects.com/"
      , cover = "/img/tpp-cover.jpg"
      , publisher = "Manning, 2020"
      , short = "Short command-line programs that must pass a provided test suite."
      , long = "An introductory textbook for Python where the reader writes short, command-line programs that must satisfy a provided test suite."
      , code = "https://github.com/kyclark/tiny_python_projects"
      , buy = "https://www.amazon.com/Tiny-Python-Projects-testing-puzzles-ebook/dp/B09781TPXB"
      }
    ]


{-| A book; `large` shows the bigger cover and the longer description
-}
viewBook : Bool -> Book -> Html msg
viewBook large book =
    Html.article
        [ class
            (if large then
                "book large"

             else
                "book"
            )
        ]
        [ Html.img [ src book.cover, alt (book.title ++ " cover") ] []
        , Html.div []
            [ Html.h3 [] [ Html.a [ href book.url ] [ Html.text book.title ] ]
            , Html.span [ class "meta" ] [ Html.text book.publisher ]
            , Html.p [ class "desc" ]
                [ Html.text
                    (if large then
                        book.long

                     else
                        book.short
                    )
                ]
            , Html.span [ class "desc" ]
                [ Html.a [ href book.buy ] [ Html.text "Buy" ]
                , Html.text " · "
                , Html.a [ href book.code ] [ Html.text "Code on GitHub" ]
                ]
            ]
        ]



-- SOFTWARE


type alias Project =
    { name : String
    , url : String
    , language : String
    , description : String
    , featured : Bool
    }


languages : List ( String, String )
languages =
    [ ( "rust", "Rust" ), ( "python", "Python" ), ( "elm", "Elm" ), ( "perl", "Perl" ) ]


software : List Project
software =
    [ { name = "Sufr"
      , url = "https://github.com/TravisWheelerLab/sufr"
      , language = "rust"
      , description = "Fast, parallel construction and searching of suffix arrays, fully sorted or partially sorted by maximum query length or spaced seeds."
      , featured = True
      }
    , { name = "SCULU"
      , url = "https://github.com/TravisWheelerLab/sculu-rs"
      , language = "rust"
      , description = "A workflow that repeatedly merges protein subfamilies to create reliably distinctive consensus sequences."
      , featured = True
      }
    , { name = "Tallyman"
      , url = "https://github.com/TravisWheelerLab/tallyman"
      , language = "rust"
      , description = "Extremely fast counting of sequences for NEAR (neural embeddings for amino acid relationships)."
      , featured = False
      }
    , { name = "seqr"
      , url = "https://github.com/kyclark/seqr"
      , language = "rust"
      , description = "A FASTA/FASTQ toolkit: count, headers, stats (N50, quartiles, GC%), length and ID filters, and regex search of headers, sequences, or qualities, on both strands and with IUPAC codes."
      , featured = False
      }
    , { name = "Command-Line Rust"
      , url = "https://github.com/kyclark/command-line-rust"
      , language = "rust"
      , description = "Rust rewrites of common BSD/GNU Unix command-line utilities, from the book."
      , featured = False
      }
    , { name = "dxrs"
      , url = "https://github.com/kyclark/dxrs"
      , language = "rust"
      , description = "A Rust rewrite of dxpy, the DNAnexus command-line tool."
      , featured = True
      }
    , { name = "sql-er"
      , url = "https://kyclark.github.io/sql-er/"
      , language = "rust"
      , description = "Draws entity-relationship diagrams from SQL DDL. A command-line tool, and a web page that runs it in the browser."
      , featured = False
      }
    , { name = "Clinical Trials loader"
      , url = "https://github.com/kyclark/ctloader"
      , language = "rust"
      , description = "Parses the XML from ClinicalTrials.gov and loads it into a PostgreSQL database."
      , featured = False
      }
    , { name = "Crates on crates.io"
      , url = "https://crates.io/users/kyclark"
      , language = "rust"
      , description = "Everything published to crates.io."
      , featured = False
      }
    , { name = "Mastering Python for Bioinformatics"
      , url = "https://github.com/kyclark/biofx_python"
      , language = "python"
      , description = "Code, data, and tests for the example programs from the book (O'Reilly, 2021)."
      , featured = False
      }
    , { name = "Tiny Python Projects"
      , url = "https://github.com/kyclark/tiny_python_projects"
      , language = "python"
      , description = "Code, data, and tests for the example programs from the book (Manning, 2020)."
      , featured = False
      }
    , { name = "Packages on PyPI"
      , url = "https://pypi.org/user/kyclark/"
      , language = "python"
      , description = "Everything published to PyPI."
      , featured = False
      }
    , { name = "MDRepo"
      , url = "https://mdrepo.org"
      , language = "elm"
      , description = "An Elm rewrite of the React front end."
      , featured = False
      }
    , { name = "DNAnexus App Editor"
      , url = "https://github.com/kyclark/dxapp-editor"
      , language = "elm"
      , description = "A form-based editor that correctly generates the complex JSON document describing a DNAnexus app."
      , featured = False
      }
    , { name = "Tiny Elm Projects"
      , url = "https://github.com/kyclark/tiny_elm_projects"
      , language = "elm"
      , description = "Elm project ideas for an instructional book in the style of Tiny Python Projects."
      , featured = False
      }
    , { name = "iMicrobe.us"
      , url = "https://doi.org/10.1093/gigascience/giz083"
      , language = "elm"
      , description = "Successor of the CAMERA project for environmental and metagenomic datasets (Elm, NodeJS, MySQL), with the CyVerse Data Store and HPC pipelines at TACC."
      , featured = False
      }
    , { name = "SQL::Translator"
      , url = "https://metacpan.org/pod/SQL::Translator"
      , language = "perl"
      , description = "Translates SQL schemas between dialects and into documentation and ER diagrams. Started in the early 2000s while developing CMap for Oracle, MySQL, PostgreSQL, and SQLite; managed for many years before transferring ownership."
      , featured = True
      }
    , { name = "CMap"
      , url = "https://pmc.ncbi.nlm.nih.gov/articles/PMC2773250/"
      , language = "perl"
      , description = "CMap 1.01: a comparative mapping application for the Internet. Source on SourceForge (gmod/cmap)."
      , featured = False
      }
    , { name = "Modules on CPAN"
      , url = "https://metacpan.org/author/KCLARK"
      , language = "perl"
      , description = "Everything published to CPAN."
      , featured = False
      }
    ]


languageName : String -> String
languageName key =
    languages
        |> List.filter (\( k, _ ) -> k == key)
        |> List.head
        |> Maybe.map Tuple.second
        |> Maybe.withDefault key


{-| A project's card. A link to another GitHub Pages site on this domain
(e.g. sql-er's page) needs `target "_self"`, as in `gameCard`.
-}
projectCard : Project -> Html msg
projectCard p =
    Html.a
        ([ class "card", href p.url ]
            ++ (if String.startsWith "https://kyclark.github.io/" p.url then
                    [ target "_self" ]

                else
                    []
               )
        )
        [ Html.div [ class "card-top" ]
            [ Html.b [] [ Html.text p.name ]
            , Html.span [ class "tag" ] [ Html.text (languageName p.language) ]
            ]
        , Html.span [ class "desc" ] [ Html.text p.description ]
        ]



-- GAMES


{-| A game's card. wordr and camr are separate GitHub Pages sites on this
domain: `target "_self"` makes the browser load them, instead of the Elm
router looking for a page of its own. Frogs is a page of this site.
-}
gameCard : { name : String, url : String, description : String, mark : Html msg, external : Bool } -> Html msg
gameCard g =
    Html.a
        ([ class "card", href g.url ]
            ++ (if g.external then
                    [ target "_self" ]

                else
                    []
               )
        )
        [ g.mark
        , Html.b [] [ Html.text g.name ]
        , Html.span [ class "desc" ] [ Html.text g.description ]
        ]


{-| What Home highlights: sql-er's web page, then the games
-}
featured : List (Html msg)
featured =
    gameCard
        { name = "sql-er"
        , url = "https://kyclark.github.io/sql-er/"
        , description = "Paste SQL CREATE TABLE statements and get an entity-relationship diagram, drawn in your browser. Also a command-line tool."
        , mark =
            Html.div [ class "mark", attribute "aria-hidden" "true" ]
                [ tile "#0B6BCB" "5px", tile "#D5D8DD" "13px", tile "#0B6BCB" "5px" ]
        , external = True
        }
        :: games


{-| The games, with a small mark drawn for each
-}
games : List (Html msg)
games =
    [ gameCard
        { name = "wordr"
        , url = "https://kyclark.github.io/wordr/"
        , description = "Guess the word: a daily word and unlimited practice, four to seven letters. Add it to an iPhone's home screen to keep it with your apps."
        , mark =
            Html.div [ class "mark", attribute "aria-hidden" "true" ]
                [ tile "#3A43A8" "5px", tile "#F0B429" "13px", tile "#E6E8EC" "5px", tile "#3A43A8" "5px" ]
        , external = True
        }
    , gameCard
        { name = "camr"
        , url = "https://kyclark.github.io/camr/"
        , description = "Build a shape that, turned on an axle, traces the wave you are given. Explore shapes, hear their waves, or play the levels."
        , mark =
            Html.div [ class "mark", attribute "aria-hidden" "true" ]
                [ tile "#FF4F00" "13px", tile "#D6D8DC" "13px", tile "#FF4F00" "5px" ]
        , external = True
        }
    , gameCard
        { name = "Frogs"
        , url = "/frogs"
        , description = "Swap the two rows of frogs in the fewest jumps. Written in Elm."
        , mark =
            Html.div [ class "mark", attribute "aria-hidden" "true" ]
                [ tile "#5DAA3C" "13px", tile "#5DAA3C" "13px", tile "#FFFFFF; box-shadow: inset 0 0 0 2px #16181D" "13px", tile "#5DAA3C" "13px", tile "#5DAA3C" "13px" ]
        , external = False
        }
    ]


tile : String -> String -> Html msg
tile color radius =
    Html.i [ attribute "style" ("background: " ++ color ++ "; border-radius: " ++ radius) ] []
