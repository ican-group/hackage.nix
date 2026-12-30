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
      identifier = { name = "shoko-postgres-adapter"; version = "0.2.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "shinzui@users.noreply.github.com";
      author = "Shoko contributors";
      homepage = "";
      url = "";
      synopsis = "Scoped PostgreSQL evidence for Shoko";
      description = "Typed, correlated, read-only SQL observations for Shoko context bindings.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."shoko-core" or (errorHandler.buildDepError "shoko-core"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."hasql" or (errorHandler.buildDepError "hasql"))
          (hsPkgs."postgresql-connection-string" or (errorHandler.buildDepError "postgresql-connection-string"))
        ];
        buildable = true;
      };
      tests = {
        "postgres-adapter-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."shoko-core" or (errorHandler.buildDepError "shoko-core"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."hasql" or (errorHandler.buildDepError "hasql"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."shoko-postgres-adapter" or (errorHandler.buildDepError "shoko-postgres-adapter"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
          ];
          buildable = true;
        };
      };
    };
  }