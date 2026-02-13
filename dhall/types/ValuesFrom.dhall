-- ValuesFrom configuration for HelmRelease (SOPS secrets support)
let ValuesFrom =
      { Type =
          { kind : Text
          , name : Text
          , valuesKey : Optional Text
          }
      , default =
          { kind = "Secret"
          , name = ""
          , valuesKey = None Text
          }
      }

in ValuesFrom
