-- Main App configuration type that combines all components
let Annotations = ./Annotations.dhall
let Labels = ./Labels.dhall
let HelmSource = ./HelmSource.dhall
let Database = ./Database.dhall
let Ingress = ./Ingress.dhall
let Persistence = ./Persistence.dhall
let NodeSelector = ./NodeSelector.dhall
let Toleration = ./Toleration.dhall
let ValuesFrom = ./ValuesFrom.dhall

let HelmConfig =
      { Type =
          { source : HelmSource
          , chart : Text
          , version : Optional Text
          , interval : Text
          , valuesFrom : Optional (List ValuesFrom.Type)
          }
      , default =
          { version = None Text
          , interval = "30m"
          , valuesFrom = None (List ValuesFrom.Type)
          }
      }

let App =
      { Type =
          { name : Text
          , namespace : Optional Text  -- defaults to name
          , domain : Text              -- base domain for URLs
          , helm : Optional HelmConfig.Type
          , database : Optional Database.Type
          , ingress : Optional Ingress.Type
          , persistence : Optional Persistence.Type
          , replicaCount : Natural
          , nodeSelector : Optional NodeSelector.Type
          , tolerations : Optional (List Toleration.Type)
          , annotations : Optional Annotations
          , labels : Optional Labels
          }
      , default =
          { namespace = None Text
          , domain = "example.com"
          , helm = None HelmConfig.Type
          , database = None Database.Type
          , ingress = None Ingress.Type
          , persistence = None Persistence.Type
          , replicaCount = 1
          , nodeSelector = None NodeSelector.Type
          , tolerations = None (List Toleration.Type)
          , annotations = None Annotations
          , labels = None Labels
          }
      }

in { App, HelmConfig }
