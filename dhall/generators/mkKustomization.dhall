-- Generate a Kustomization file with resource type mapping
let List/map =
      https://prelude.dhall-lang.org/v23.1.0/List/map
        sha256:dd845ffb4568d40327f2a817eb42d1c6f1b29571f9f0a8933f7a35e3dbff89c6

-- Resource types that map to standard file names
let Resource =
      < Namespace
      | HelmRepository
      | HelmRelease
      | Ingress
      | CNPGCluster
      | OCIRepository
      >

-- Map resource type to file name
let resourceToFile
    : Resource -> Text
    = \(r : Resource) ->
        merge
          { Namespace = "namespace.yaml"
          , HelmRepository = "helmrepository.yaml"
          , HelmRelease = "helmrelease.yaml"
          , Ingress = "ingress.yaml"
          , CNPGCluster = "cnpg.yaml"
          , OCIRepository = "ocirepository.yaml"
          }
          r

-- Generate kustomization from resource types + extra files (e.g., secrets)
let mkKustomization =
      \(resources : List Resource) ->
      \(extraFiles : List Text) ->
        let resourceFiles = List/map Resource Text resourceToFile resources
        in  { apiVersion = "kustomize.config.k8s.io/v1beta1"
            , kind = "Kustomization"
            , resources = resourceFiles # extraFiles
            }

-- Generate namespaced kustomization
let mkNamespacedKustomization =
      \(namespace : Text) ->
      \(resources : List Resource) ->
      \(extraFiles : List Text) ->
        let resourceFiles = List/map Resource Text resourceToFile resources
        in  { apiVersion = "kustomize.config.k8s.io/v1beta1"
            , kind = "Kustomization"
            , namespace
            , resources = resourceFiles # extraFiles
            }

in  { mkKustomization
    , mkNamespacedKustomization
    , Resource
    , resourceToFile
    }
