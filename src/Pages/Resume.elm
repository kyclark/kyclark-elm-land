module Pages.Resume exposing (page)

import Components.Header
import Html exposing (Html)
import Html.Attributes exposing (attribute, class, href)
import Route.Path
import View exposing (View)


page : View msg
page =
    Components.Header.view
        { title = "Resume"
        , current = Route.Path.Resume
        , body =
            [ Html.section [ class "page-head" ]
                [ Html.h1 [] [ Html.text "Resume" ]
                , Html.p []
                    [ Html.text
                        """Innovative software engineer with expertise in
                        industry, academia, and research. Highly skilled in the
                        entire software lifecycle, including design,
                        documentation, execution, testing, release, and
                        iteration. Strong experience in mentoring new
                        developers, providing instruction, and maximizing
                        system capabilities."""
                    ]
                , Html.div [ class "actions" ]
                    [ Html.a [ class "btn", href "mailto:kyclark@gmail.com" ] [ Html.text "Email" ]
                    , Html.a [ class "btn", href "https://github.com/kyclark" ] [ Html.text "GitHub" ]
                    , Html.a [ class "btn", href "https://orcid.org/0000-0001-9961-144X" ] [ Html.text "Publications (ORCID)" ]
                    ]
                ]
            , facts
            , experience
            , education
            ]
        }


facts : Html msg
facts =
    Html.section [ class "facts", attribute "aria-label" "Skills" ]
        [ fact "Skills" "Bioinformatics, data engineering, web development, APIs, analysis pipelines, testing/TDD"
        , fact "Languages and technologies" "Python, Rust, Elm, Perl, bash, WDL, OpenAPI/Swagger, Docker"
        , fact "Databases" "PostgreSQL, MySQL, SQLite, MongoDB"
        ]


fact : String -> String -> Html msg
fact label value =
    Html.div [ class "card" ]
        [ Html.span [ class "label" ] [ Html.text label ]
        , Html.span [] [ Html.text value ]
        ]


link : String -> String -> Html msg
link url label =
    Html.a [ href url ] [ Html.text label ]


job :
    { when : String, role : String, at : String, points : List (List (Html msg)) }
    -> Html msg
job j =
    Html.article [ class "job" ]
        [ Html.div [ class "when" ] [ Html.text j.when ]
        , Html.div [ class "what" ]
            [ Html.h3 [] [ Html.text j.role ]
            , Html.div [ class "where" ] [ Html.text j.at ]
            , Html.ul [] (List.map (Html.li []) j.points)
            ]
        ]


experience : Html msg
experience =
    Html.section [ class "section" ]
        [ Html.h2 [] [ Html.text "Experience" ]
        , Html.div []
            [ job
                { when = "June 2024 to present"
                , role = "Sr. Scientific Developer"
                , at = "University of Arizona · Lab of Dr. Travis Wheeler, College of Pharmacy"
                , points =
                    [ [ link "https://github.com/TravisWheelerLab/sufr" "Sufr"
                      , Html.text ": Rust program for fast, parallel construction and searching of suffix arrays, including support for fully sorted suffixes or partially sorted via maximum query length or spaced seeds. Published on "
                      , link "https://crates.io/crates/sufr" "crates.io"
                      , Html.text " (21,000+ downloads)."
                      ]
                    , [ link "https://github.com/TravisWheelerLab/sculu" "SCULU"
                      , Html.text ": Rust reimplementation of Subfamily Clustering Using Label Uncertainty, extended from DNA to proteins, that repeatedly merges subfamilies to create reliably distinctive consensus sequences. Also wrote a "
                      , link "https://github.com/TravisWheelerLab/sculu-nf" "Nextflow version"
                      , Html.text " to run it on distributed systems."
                      ]
                    , [ link "https://github.com/TravisWheelerLab/tallyman" "Tallyman"
                      , Html.text ": Rust program for extremely fast counting of sequences for "
                      , link "https://github.com/TravisWheelerLab/NEAR" "NEAR"
                      , Html.text " (neural embeddings for amino acid relationships)."
                      ]
                    , [ link "https://hvpcapture.org" "hvpcapture.org"
                      , Html.text ": Built a site to browse and search the targets of the Human Virome Program hybrid capture panel: a Rust loader into SQLite, a read-only JSON API (axum), and an Elm Land front end."
                      ]
                    , [ link "https://mdrepo.org" "MDRepo.org"
                      , Html.text ": Initiated Elm rewrite of React user interface; updated Django backend and file processing."
                      ]
                    , [ link "https://github.com/TravisWheelerLab/face" "face"
                      , Html.text ": Python extension written in Rust (maturin) for processing FAISS hits."
                      ]
                    , [ Html.text "Smaller Rust tools for the lab, including "
                      , link "https://github.com/TravisWheelerLab/stk2fasta" "stk2fasta"
                      , Html.text " (split Stockholm alignments into FASTA) and "
                      , link "https://github.com/kyclark/seqr" "seqr"
                      , Html.text " (a FASTA/FASTQ toolkit)."
                      ]
                    , [ Html.text "Co-author of "
                      , Html.i [] [ Html.text "Alternatively Spliced Dual-Coding Regions Contribute to the Human Gene Regulatory Program" ]
                      , Html.text " (2026)."
                      ]
                    , [ Html.text "Created weekly meetings to teach coding best practices and testing to students and junior developers." ]
                    ]
                }
            , job
                { when = "January 2022 to March 2024"
                , role = "Sr. Solutions Engineer"
                , at = "DNAnexus"
                , points =
                    [ [ Html.text "Pre- and post-sales development of custom cloud-based workflow solutions for customers using bash, Python, and WDL/dxCompiler. Worked with dozens of clients in clinical diagnostics, pharma, and research to create new or translate existing on-premises/HPC/DIY-AWS workflows into reliable and performant DNAnexus pipelines." ]
                    , [ Html.text "Provided new customer training and onboarding with DNAnexus Academy, revising existing materials and creating new ones as needed." ]
                    , [ Html.text "Led the effort to improve training materials and create a public collection of tutorials at "
                      , link "http://academy.dnanexus.com" "DNAnexus Academy"
                      , Html.text "."
                      ]
                    , [ Html.text "Created "
                      , link "https://github.com/kyclark/dxrs" "dxrs"
                      , Html.text ", a Rust rewrite of the Python command-line tool "
                      , link "https://pypi.org/project/dxpy" "dxpy"
                      , Html.text "."
                      ]
                    ]
                }
            , job
                { when = "Fall 2021"
                , role = "Adjunct Lecturer"
                , at = "University of Arizona · Biosystems Engineering Department"
                , points =
                    [ [ Html.text "Created introductory programming material (published as "
                      , Html.a [ Route.Path.href Route.Path.Books ] [ Html.text "Tiny Python Projects" ]
                      , Html.text ") and led classroom instruction for undergraduate and graduate students."
                      ]
                    ]
                }
            , job
                { when = "August 2020 to December 2021"
                , role = "Data Engineer"
                , at = "The Critical Path Institute"
                , points =
                    [ [ Html.text "Data ingestion tasks for the Rare Disease Clinical Outcome Assessment Consortium, including ETL operations for wearable sensor data." ]
                    , [ Html.text "Created and built a custom, local mirror of the "
                      , link "http://ClinicalTrials.gov" "ClinicalTrials.gov"
                      , Html.text " database in PostgreSQL for C-Path scientists to track and save clinical trials of interest, through a custom website/API written with Rust ("
                      , link "https://github.com/kyclark/ctloader" "ctloader"
                      , Html.text ") and Elm/Python/FastAPI ("
                      , link "https://github.com/kyclark/ctweb" "ctweb"
                      , Html.text ")."
                      ]
                    ]
                }
            , job
                { when = "June 2014 to July 2020"
                , role = "Sr. Scientific Developer"
                , at = "University of Arizona · Lab of Dr. Bonnie Hurwitz, Biosystems Engineering Department"
                , points =
                    [ [ Html.text "Created "
                      , link "https://doi.org/10.1093/gigascience/giz083" "iMicrobe.us"
                      , Html.text " for research of environmental/metagenomic datasets using Elm, NodeJS, MySQL. Required reverse engineering and web scraping of the "
                      , link "https://en.wikipedia.org/wiki/Community_Cyberinfrastructure_for_Advanced_Microbial_Ecology_Research_and_Analysis" "CAMERA"
                      , Html.text " website, database design and loading, and data transfer to save data before the loss of CAMERA funding. Created a web interface to access cloud-based data storage, remotely execute dozens of HPC pipelines at the "
                      , link "https://tacc.utexas.edu/" "Texas Advanced Computing Center"
                      , Html.text " via "
                      , link "http://cyverse.org" "CyVerse"
                      , Html.text ", and retrieve analysis results."
                      ]
                    , [ Html.text "Tool development and data analysis for research projects, papers, and collaborations." ]
                    , [ Html.text "Mentoring of students and junior developers, lab presentations." ]
                    ]
                }
            , job
                { when = "May 2001 to May 2014"
                , role = "Bioinformatics Manager II"
                , at = "Cold Spring Harbor Laboratory · Lab of Drs. Lincoln Stein and Doreen Ware"
                , points =
                    [ [ Html.text "Project manager for "
                      , link "http://gramene.org" "Gramene"
                      , Html.text ", a comparative genomics resource for plants, with tasks ranging from database design and loading to front- and back-end web development. Designed and implemented a novel, comprehensive full-text site search."
                      ]
                    , [ Html.text "Led development of "
                      , link "https://doi.org/10.1093/bioinformatics/btp458" "CMap"
                      , Html.text ", a web-based tool for visual comparison of genomic maps."
                      ]
                    , [ Html.text "Created the novel CPAN module "
                      , link "https://metacpan.org/pod/SQL::Translator" "SQL::Translator"
                      , Html.text " and led its open-source development team, for conversion of SQL schema DDL (data definition language) from one dialect to another (e.g., Oracle to PostgreSQL) or to other formats such as documentation, entity-relationship diagrams, and automatic code generation."
                      ]
                    ]
                }
            , Html.p [ class "job" ]
                [ Html.text "Prior experience at Boston.com/New York Times Digital, Cadence Network, Computer People, Thorsoft, and Bio-Synthesis." ]
            ]
        ]


education : Html msg
education =
    Html.section [ class "section" ]
        [ Html.h2 [] [ Html.text "Education" ]
        , Html.div [ class "grid two" ]
            [ Html.div [ class "card" ]
                [ Html.b [] [ Html.text "MS in Biosystems Engineering" ]
                , Html.span [ class "desc" ] [ Html.text "University of Arizona (Tucson, AZ) · GPA 4.0" ]
                ]
            , Html.div [ class "card" ]
                [ Html.b [] [ Html.text "BA in English Literature, minor in music" ]
                , Html.span [ class "desc" ] [ Html.text "University of North Texas (Denton, TX) · GPA 3.9" ]
                ]
            ]
        ]
