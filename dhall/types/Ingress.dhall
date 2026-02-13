-- Ingress configuration for Tailscale ingress
let Annotations = ./Annotations.dhall

let Ingress =
      { Type =
          { enabled : Bool
          , port : Natural
          , path : Text
          , pathType : Text
          , ingressClassName : Text
          , annotations : Optional Annotations
          }
      , default =
          { enabled = True
          , port = 8080
          , path = "/"
          , pathType = "Prefix"
          , ingressClassName = "tailscale"
          , annotations = None Annotations
          }
      }

in Ingress
