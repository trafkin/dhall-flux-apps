-- Generate a Flux OCIRepository
let OCIRepoConfig =
      { name : Text
      , namespace : Text
      , url : Text
      , semver : Text
      , interval : Text
      }

let mkOCIRepository =
      \(config : OCIRepoConfig) ->
        { apiVersion = "source.toolkit.fluxcd.io/v1"
        , kind = "OCIRepository"
        , metadata = { name = config.name, namespace = config.namespace }
        , spec =
          { interval = config.interval
          , url = config.url
          , ref.semver = config.semver
          }
        }

let mkDefaultOCIRepository =
      \(name : Text) ->
      \(namespace : Text) ->
      \(url : Text) ->
      \(semver : Text) ->
        mkOCIRepository { name, namespace, url, semver, interval = "10m" }

in  { mkOCIRepository, mkDefaultOCIRepository, OCIRepoConfig }
