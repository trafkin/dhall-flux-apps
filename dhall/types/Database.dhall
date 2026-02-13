-- Database configuration for CloudNativePG
let Database =
      { Type =
          { enabled : Bool
          , instances : Natural
          , maxSyncReplicas : Natural
          , minSyncReplicas : Natural
          , storageSize : Text
          , storageClass : Text
          }
      , default =
          { enabled = True
          , instances = 3
          , maxSyncReplicas = 2
          , minSyncReplicas = 1
          , storageSize = "20Gi"
          , storageClass = "longhorn"
          }
      }

in Database
