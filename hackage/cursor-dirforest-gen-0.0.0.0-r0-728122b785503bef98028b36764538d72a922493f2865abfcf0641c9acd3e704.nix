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
      specVersion = "1.12";
      identifier = { name = "cursor-dirforest-gen"; version = "0.0.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "";
      author = "";
      homepage = "https://github.com/NorfairKing/cursor-dirforest#readme";
      url = "";
      synopsis = "Generators for cursors for typed directory forests";
      description = "";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."cursor" or (errorHandler.buildDepError "cursor"))
          (hsPkgs."cursor-dirforest" or (errorHandler.buildDepError "cursor-dirforest"))
          (hsPkgs."cursor-gen" or (errorHandler.buildDepError "cursor-gen"))
          (hsPkgs."genvalidity" or (errorHandler.buildDepError "genvalidity"))
          (hsPkgs."genvalidity-containers" or (errorHandler.buildDepError "genvalidity-containers"))
          (hsPkgs."genvalidity-dirforest" or (errorHandler.buildDepError "genvalidity-dirforest"))
        ];
        buildable = true;
      };
      tests = {
        "cursor-dirforest-test" = {
          depends = [
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."cursor" or (errorHandler.buildDepError "cursor"))
            (hsPkgs."cursor-dirforest" or (errorHandler.buildDepError "cursor-dirforest"))
            (hsPkgs."cursor-dirforest-gen" or (errorHandler.buildDepError "cursor-dirforest-gen"))
            (hsPkgs."dirforest" or (errorHandler.buildDepError "dirforest"))
            (hsPkgs."genvalidity-hspec" or (errorHandler.buildDepError "genvalidity-hspec"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."path" or (errorHandler.buildDepError "path"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "cursor-dirforest-bench" = {
          depends = [
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."criterion" or (errorHandler.buildDepError "criterion"))
            (hsPkgs."cursor-dirforest" or (errorHandler.buildDepError "cursor-dirforest"))
            (hsPkgs."cursor-dirforest-gen" or (errorHandler.buildDepError "cursor-dirforest-gen"))
            (hsPkgs."genvalidity-criterion" or (errorHandler.buildDepError "genvalidity-criterion"))
          ];
          buildable = true;
        };
      };
    };
  }