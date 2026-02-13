-- Toleration configuration for scheduling
let Toleration =
      { Type =
          { key : Text
          , operator : Text
          , value : Optional Text
          , effect : Text
          }
      , default =
          { key = "arch"
          , operator = "Equal"
          , value = Some "amd"
          , effect = "NoSchedule"
          }
      }

in Toleration
