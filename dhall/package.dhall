-- dhall-flux-apps - Dhall library for FluxCD GitOps applications
-- Main package entry point

let Kubernetes =
      https://raw.githubusercontent.com/dhall-lang/dhall-kubernetes/master/package.dhall
        sha256:263ee915ef545f2d771fdcd5cfa4fbb7f62772a861b5c197f998e5b71219112c

let JSON =
      https://prelude.dhall-lang.org/v23.1.0/JSON/package.dhall
        sha256:5f98b7722fd13509ef448b075e02b9ff98312ae7a406cf53ed25012dbc9990ac

let Types = ./types/package.dhall

let Generators = ./generators/package.dhall

let Presets = ./presets/package.dhall

in  { -- dhall-kubernetes
      Kubernetes
      -- JSON for helm values
    , JSON
      -- Types
    , Types
      -- Generators
    , mkNamespace = Generators.mkNamespace
    , mkIngress = Generators.mkIngress
    , mkTailscaleIngress = Generators.mkTailscaleIngress
    , mkHelmRepository = Generators.mkHelmRepository
    , mkDefaultHelmRepository = Generators.mkDefaultHelmRepository
    , mkOCIHelmRepository = Generators.mkOCIHelmRepository
    , mkOCIRepository = Generators.mkOCIRepository
    , mkDefaultOCIRepository = Generators.mkDefaultOCIRepository
    , mkHelmRelease = Generators.mkHelmRelease
    , mkSimpleHelmRelease = Generators.mkSimpleHelmRelease
    , mkCNPGCluster = Generators.mkCNPGCluster
    , mkDefaultCNPGCluster = Generators.mkDefaultCNPGCluster
    , mkKustomization = Generators.mkKustomization
    , mkNamespacedKustomization = Generators.mkNamespacedKustomization
    , Resource = Generators.Resource
    , IngressConfig = Generators.IngressConfig
    , HelmRepoConfig = Generators.HelmRepoConfig
    , OCIRepoConfig = Generators.OCIRepoConfig
    , HelmReleaseConfig = Generators.HelmReleaseConfig
    , CNPGConfig = Generators.CNPGConfig
    , Presets
    }
