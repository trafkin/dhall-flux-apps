-- Generate a Tailscale Ingress
let Annotations = ../types/Annotations.dhall

let IngressConfig =
      { name : Text
      , namespace : Text
      , serviceName : Text
      , port : Natural
      , path : Text
      , pathType : Text
      , ingressClassName : Text
      , annotations : Optional Annotations
      }

let mkIngress =
      \(config : IngressConfig) ->
        { apiVersion = "networking.k8s.io/v1"
        , kind = "Ingress"
        , metadata =
            { name = config.name
            , namespace = config.namespace
            , annotations = config.annotations
            }
        , spec =
            { tls = [ { hosts = [ config.name ], secretName = None Text } ]
            , ingressClassName = config.ingressClassName
            , rules =
              [ { host = None Text
                , http =
                    { paths =
                      [ { path = config.path
                        , pathType = config.pathType
                        , backend =
                            { service =
                                { name = config.serviceName
                                , port = { number = config.port }
                                }
                            }
                        }
                      ]
                    }
                }
              ]
            }
        }

let mkTailscaleIngress =
      \(name : Text) ->
      \(namespace : Text) ->
      \(port : Natural) ->
        mkIngress
          { name
          , namespace
          , serviceName = name
          , port
          , path = "/"
          , pathType = "Prefix"
          , ingressClassName = "tailscale"
          , annotations = None Annotations
          }

in { mkIngress, mkTailscaleIngress, IngressConfig }
