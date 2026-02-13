-- Default values for common configurations
-- Customize these values for your environment

-- Default domain for all services (change to your domain)
let defaultDomain = "example.com"

-- Default storage class
let defaultStorageClass = "longhorn"

-- Default intervals
let defaultHelmInterval = "30m"
let defaultOCIInterval = "10m"

-- Default ingress class
let defaultIngressClass = "tailscale"

-- Default CNPG settings
let defaultCNPGInstances = 3
let defaultCNPGMaxSyncReplicas = 2
let defaultCNPGMinSyncReplicas = 1

-- Common tolerations
let amdToleration =
      { key = "arch"
      , operator = "Equal"
      , value = Some "amd"
      , effect = "NoSchedule"
      }

let arm64NodeSelector =
      { key = "kubernetes.io/arch"
      , value = "arm64"
      }

let amd64NodeSelector =
      { key = "kubernetes.io/arch"
      , value = "amd64"
      }

-- Common annotations for Tailscale
let tailscaleForwardAnnotation =
      [ { mapKey = "tailscale.com/experimental-forward-cluster-traffic-via-ingress"
        , mapValue = "true"
        }
      ]

in  { defaultDomain
    , defaultStorageClass
    , defaultHelmInterval
    , defaultOCIInterval
    , defaultIngressClass
    , defaultCNPGInstances
    , defaultCNPGMaxSyncReplicas
    , defaultCNPGMinSyncReplicas
    , amdToleration
    , arm64NodeSelector
    , amd64NodeSelector
    , tailscaleForwardAnnotation
    }
