-- Generate a CloudNativePG Cluster
let CNPGConfig =
      { name : Text
      , namespace : Text
      , instances : Natural
      , maxSyncReplicas : Natural
      , minSyncReplicas : Natural
      , storageSize : Text
      , storageClass : Optional Text
      }

let mkCNPGCluster =
      \(config : CNPGConfig) ->
        { apiVersion = "postgresql.cnpg.io/v1"
        , kind = "Cluster"
        , metadata =
            { name = config.name
            , namespace = config.namespace
            }
        , spec =
            { instances = config.instances
            , maxSyncReplicas = config.maxSyncReplicas
            , minSyncReplicas = config.minSyncReplicas
            , storage =
                { size = config.storageSize
                , storageClass = config.storageClass
                }
            }
        }

let mkDefaultCNPGCluster =
      \(name : Text) ->
      \(namespace : Text) ->
      \(storageSize : Text) ->
        mkCNPGCluster
          { name
          , namespace
          , instances = 3
          , maxSyncReplicas = 2
          , minSyncReplicas = 1
          , storageSize
          , storageClass = Some "longhorn"
          }

in { mkCNPGCluster, mkDefaultCNPGCluster, CNPGConfig }
