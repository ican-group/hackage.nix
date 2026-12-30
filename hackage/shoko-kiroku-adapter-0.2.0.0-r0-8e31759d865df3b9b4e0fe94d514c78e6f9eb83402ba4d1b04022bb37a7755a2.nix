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
      identifier = { name = "shoko-kiroku-adapter"; version = "0.2.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "shinzui@users.noreply.github.com";
      author = "Shoko contributors";
      homepage = "";
      url = "";
      synopsis = "Bounded Kiroku event evidence for Shoko";
      description = "Finite, correlated Kiroku stream and category readers for Shoko context bindings.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."shoko-core" or (errorHandler.buildDepError "shoko-core"))
          (hsPkgs."hasql" or (errorHandler.buildDepError "hasql"))
          (hsPkgs."kiroku-store" or (errorHandler.buildDepError "kiroku-store"))
          (hsPkgs."shoko-event-store" or (errorHandler.buildDepError "shoko-event-store"))
          (hsPkgs."shoko-event-store-sql" or (errorHandler.buildDepError "shoko-event-store-sql"))
          (hsPkgs."uuid" or (errorHandler.buildDepError "uuid"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
    };
  }