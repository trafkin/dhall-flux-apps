-- Persistence configuration for PVCs
let Persistence =
      { Type =
          { enabled : Bool
          , storageClass : Text
          , accessMode : Text
          , size : Text
          }
      , default =
          { enabled = True
          , storageClass = "longhorn"
          , accessMode = "ReadWriteOnce"
          , size = "10Gi"
          }
      }

in Persistence
