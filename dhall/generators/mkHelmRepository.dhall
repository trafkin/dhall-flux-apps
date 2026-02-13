-- Generate a Flux HelmRepository
let HelmRepoConfig =
      { name : Text
      , namespace : Text
      , url : Text
      , type : Text
      , interval : Text
      , timeout : Text
      }

let mkHelmRepository =
      \(config : HelmRepoConfig) ->
        { apiVersion = "source.toolkit.fluxcd.io/v1"
        , kind = "HelmRepository"
        , metadata =
            { name = config.name
            , namespace = config.namespace
            }
        , spec =
            { type = config.type
            , interval = config.interval
            , url = config.url
            , timeout = config.timeout
            }
        }

let mkDefaultHelmRepository =
      \(name : Text) ->
      \(namespace : Text) ->
      \(url : Text) ->
        mkHelmRepository
          { name
          , namespace
          , url
          , type = "default"
          , interval = "30m"
          , timeout = "3m"
          }

let mkOCIHelmRepository =
      \(name : Text) ->
      \(namespace : Text) ->
      \(url : Text) ->
        mkHelmRepository
          { name
          , namespace
          , url
          , type = "oci"
          , interval = "30m"
          , timeout = "3m"
          }

in { mkHelmRepository, mkDefaultHelmRepository, mkOCIHelmRepository, HelmRepoConfig }
