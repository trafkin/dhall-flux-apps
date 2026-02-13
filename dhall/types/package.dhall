-- Types package - exports all types
let App = ./App.dhall
let Annotations = ./Annotations.dhall
let Labels = ./Labels.dhall
let HelmSource = ./HelmSource.dhall
let Database = ./Database.dhall
let Ingress = ./Ingress.dhall
let Persistence = ./Persistence.dhall
let NodeSelector = ./NodeSelector.dhall
let Toleration = ./Toleration.dhall
let ValuesFrom = ./ValuesFrom.dhall

in  { App = App.App
    , HelmConfig = App.HelmConfig
    , Annotations
    , Labels
    , HelmSource
    , Database
    , Ingress
    , Persistence
    , NodeSelector
    , Toleration
    , ValuesFrom
    }
