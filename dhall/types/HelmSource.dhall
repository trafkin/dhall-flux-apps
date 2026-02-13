-- Helm source configuration - can be HelmRepository or OCIRepository
let HelmSource =
      < HelmRepository : { name : Text, url : Text, type : Optional Text }
      | OCIRepository : { name : Text, url : Text, semver : Optional Text }
      >

in HelmSource
