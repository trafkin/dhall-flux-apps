-- Generate a Kubernetes Namespace
let mkNamespace =
      \(name : Text) ->
        { apiVersion = "v1"
        , kind = "Namespace"
        , metadata = { name }
        }

in mkNamespace
