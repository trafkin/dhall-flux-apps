-- Node selector configuration for scheduling
let NodeSelector =
      { Type = { key : Text, value : Text }
      , default = { key = "kubernetes.io/arch", value = "arm64" }
      }

in NodeSelector
