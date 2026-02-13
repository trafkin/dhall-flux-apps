-- Generators package - exports all generator functions
let Namespace = ./mkNamespace.dhall
let Ingress = ./mkIngress.dhall
let HelmRepository = ./mkHelmRepository.dhall
let OCIRepository = ./mkOCIRepository.dhall
let HelmRelease = ./mkHelmRelease.dhall
let CNPGCluster = ./mkCNPGCluster.dhall
let Kustomization = ./mkKustomization.dhall

in  { mkNamespace = Namespace
    , mkIngress = Ingress.mkIngress
    , mkTailscaleIngress = Ingress.mkTailscaleIngress
    , IngressConfig = Ingress.IngressConfig
    , mkHelmRepository = HelmRepository.mkHelmRepository
    , mkDefaultHelmRepository = HelmRepository.mkDefaultHelmRepository
    , mkOCIHelmRepository = HelmRepository.mkOCIHelmRepository
    , HelmRepoConfig = HelmRepository.HelmRepoConfig
    , mkOCIRepository = OCIRepository.mkOCIRepository
    , mkDefaultOCIRepository = OCIRepository.mkDefaultOCIRepository
    , OCIRepoConfig = OCIRepository.OCIRepoConfig
    , mkHelmRelease = HelmRelease.mkHelmRelease
    , mkSimpleHelmRelease = HelmRelease.mkSimpleHelmRelease
    , HelmReleaseConfig = HelmRelease.HelmReleaseConfig
    , ValuesFrom = HelmRelease.ValuesFrom
    , JSON = HelmRelease.JSON
    , mkCNPGCluster = CNPGCluster.mkCNPGCluster
    , mkDefaultCNPGCluster = CNPGCluster.mkDefaultCNPGCluster
    , CNPGConfig = CNPGCluster.CNPGConfig
    , mkKustomization = Kustomization.mkKustomization
    , mkNamespacedKustomization = Kustomization.mkNamespacedKustomization
    , Resource = Kustomization.Resource
    }
