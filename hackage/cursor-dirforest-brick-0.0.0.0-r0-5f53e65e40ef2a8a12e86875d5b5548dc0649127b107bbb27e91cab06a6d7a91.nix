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
      identifier = { name = "cursor-dirforest-brick"; version = "0.0.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "";
      author = "";
      homepage = "https://github.com/NorfairKing/cursor-dirforest#readme";
      url = "";
      synopsis = "Brick widgets for cursors for typed directory forests";
      description = "";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."brick" or (errorHandler.buildDepError "brick"))
          (hsPkgs."cursor" or (errorHandler.buildDepError "cursor"))
          (hsPkgs."cursor-brick" or (errorHandler.buildDepError "cursor-brick"))
          (hsPkgs."cursor-dirforest" or (errorHandler.buildDepError "cursor-dirforest"))
        ];
        buildable = true;
      };
    };
  }