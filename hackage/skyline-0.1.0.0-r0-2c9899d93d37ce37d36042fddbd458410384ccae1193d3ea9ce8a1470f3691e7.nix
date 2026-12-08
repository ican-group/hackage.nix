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
      identifier = { name = "skyline"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "David Cox";
      maintainer = "dwc1295@gmail.com";
      author = "dopamane";
      homepage = "https://github.com/dopamane/skyline";
      url = "";
      synopsis = "audio visualizer";
      description = "";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
        buildable = true;
      };
      exes = {
        "skyline" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."rap" or (errorHandler.buildDepError "rap"))
            (hsPkgs."skyline" or (errorHandler.buildDepError "skyline"))
            (hsPkgs."wav" or (errorHandler.buildDepError "wav"))
          ];
          buildable = true;
        };
      };
      tests = {
        "test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."rap" or (errorHandler.buildDepError "rap"))
            (hsPkgs."skyline" or (errorHandler.buildDepError "skyline"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-golden" or (errorHandler.buildDepError "tasty-golden"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."wav" or (errorHandler.buildDepError "wav"))
          ];
          buildable = true;
        };
      };
    };
  }