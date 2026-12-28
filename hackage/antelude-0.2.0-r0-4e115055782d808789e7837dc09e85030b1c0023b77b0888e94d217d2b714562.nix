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
      specVersion = "3.4";
      identifier = { name = "antelude"; version = "0.2.0"; };
      license = "MIT";
      copyright = "© 2027 dneaves";
      maintainer = "dev@dneaves.com";
      author = "dneaves";
      homepage = "https://tangled.org/dneaves.com/antelude";
      url = "";
      synopsis = "Reorganized standard library and alternate Prelude.";
      description = "A reshaped base library with some fixed-up functions, as well as a companion Prelude for use.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
        buildable = true;
      };
      tests = {
        "antelude-test" = {
          depends = [
            (hsPkgs."antelude" or (errorHandler.buildDepError "antelude"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
          ];
          buildable = true;
        };
      };
    };
  }