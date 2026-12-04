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
      specVersion = "3.0";
      identifier = {
        name = "dag-migrations-conformance";
        version = "0.1.0.0";
      };
      license = "MIT";
      copyright = "";
      maintainer = "Kris Nuttycombe <kris@nutty.land>";
      author = "Kris Nuttycombe";
      homepage = "https://github.com/nuttycom/dag-migrations";
      url = "";
      synopsis = "The conformance test suite for dag-migrations adapters";
      description = "A test suite that every adapter for dag-migrations runs against its\ndatabase, to show that it satisfies the adapter contract, and an\nin-memory reference adapter that passes it.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."dag-migrations" or (errorHandler.buildDepError "dag-migrations"))
          (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
        ];
        buildable = true;
      };
      tests = {
        "dag-migrations-conformance-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."dag-migrations-conformance" or (errorHandler.buildDepError "dag-migrations-conformance"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
          ];
          buildable = true;
        };
      };
    };
  }