-- Simple Application Definition Example
-- Demonstrates minimal app setup with namespace, helm repo, release, and ingress
let Lib = ../dhall/package.dhall

let Presets = Lib.Presets

let JSON = Lib.JSON

let name = "my-app"

let namespace = name

-- Create namespace
let ns = Lib.mkNamespace name

-- Create HelmRepository pointing to a chart registry
let helmRepo =
      Lib.mkDefaultHelmRepository
        "bitnami"
        namespace
        "https://charts.bitnami.com/bitnami"

-- Create Tailscale ingress on port 8080
let ingress = Lib.mkTailscaleIngress name namespace 8080

-- Create HelmRelease with some values
let helmRelease =
      Lib.mkHelmRelease
        { name
        , namespace
        , chart = "nginx"
        , version = Some "15.0.0"
        , sourceRef = { kind = helmRepo.kind, name = "bitnami", namespace }
        , interval = "30m"
        , valuesFrom = None (List { kind : Text, name : Text, valuesKey : Optional Text })
        , values = Some
            ( JSON.object
                [ { mapKey = "replicaCount"
                  , mapValue = JSON.natural 2
                  }
                , { mapKey = "service"
                  , mapValue =
                      JSON.object
                        [ { mapKey = "type"
                          , mapValue = JSON.string "ClusterIP"
                          }
                        , { mapKey = "port"
                          , mapValue = JSON.natural 8080
                          }
                        ]
                  }
                ]
            )
        }

-- Generate kustomization.yaml
let Resource = Lib.Resource

let kustomization =
      Lib.mkKustomization
        [ Resource.Namespace
        , Resource.HelmRepository
        , Resource.HelmRelease
        , Resource.Ingress
        ]
        ([] : List Text)

in  { namespace = ns
    , helmRepository = helmRepo
    , helmRelease
    , ingress
    , kustomization
    }
