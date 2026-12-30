{ system
  , compiler
  , flags
  , pkgs
  , hsPkgs
  , pkgconfPkgs
  , errorHandler
  , config
  , ... }:
  {
    flags = {};
    package = {
      specVersion = "3.12";
      identifier = { name = "shoko-event-store-sql"; version = "0.2.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "shinzui@users.noreply.github.com";
      author = "Shoko contributors";
      homepage = "";
      url = "";
      synopsis = "Read-only SQL event scanner for Shoko";
      description = "The bounded PostgreSQL snapshot scanner shared by the Shoko SQL event-store adapters.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."shoko-core" or (errorHandler.buildDepError "shoko-core"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."hasql" or (errorHandler.buildDepError "hasql"))
          (hsPkgs."postgresql-connection-string" or (errorHandler.buildDepError "postgresql-connection-string"))
          (hsPkgs."shoko-event-store" or (errorHandler.buildDepError "shoko-event-store"))
          (hsPkgs."shoko-postgres-adapter" or (errorHandler.buildDepError "shoko-postgres-adapter"))
        ];
        buildable = true;
      };
    };
  }