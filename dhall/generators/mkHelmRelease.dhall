-- Generate a Flux HelmRelease
let JSON =
      https://prelude.dhall-lang.org/v23.1.0/JSON/package.dhall
        sha256:5f98b7722fd13509ef448b075e02b9ff98312ae7a406cf53ed25012dbc9990ac

let HelmSource = ../types/HelmSource.dhall

let ValuesFrom = { kind : Text, name : Text, valuesKey : Optional Text }

let HelmReleaseConfig =
      { name : Text
      , namespace : Text
      , chart : Text
      , version : Optional Text
      , sourceRef : { kind : Text, name : Text, namespace : Text }
      , interval : Text
      , valuesFrom : Optional (List ValuesFrom)
      , values : Optional JSON.Type
      }

let mkHelmRelease =
      \(config : HelmReleaseConfig) ->
        { apiVersion = "helm.toolkit.fluxcd.io/v2"
        , kind = "HelmRelease"
        , metadata = { name = config.name, namespace = config.namespace }
        , spec =
          { chart.spec
            =
            { chart = config.chart
            , version = config.version
            , interval = config.interval
            , sourceRef = config.sourceRef
            }
          , interval = config.interval
          , valuesFrom = config.valuesFrom
          , values = config.values
          }
        }

-- Simple version without values for minimal HelmReleases
let mkSimpleHelmRelease =
      \(name : Text) ->
      \(namespace : Text) ->
      \(chart : Text) ->
      \(version : Text) ->
      \(repoName : Text) ->
        mkHelmRelease
          { name
          , namespace
          , chart
          , version = Some version
          , sourceRef = { kind = "HelmRepository", name = repoName, namespace }
          , interval = "30m"
          , valuesFrom = None (List ValuesFrom)
          , values = None JSON.Type
          }

in  { mkHelmRelease, mkSimpleHelmRelease, HelmReleaseConfig, ValuesFrom, JSON }
