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
      identifier = { name = "tone"; version = "0.3.0.0"; };
      license = "MIT";
      copyright = "David Cox";
      maintainer = "dwc1295@gmail.com";
      author = "dopamane";
      homepage = "https://github.com/dopamane/tone";
      url = "";
      synopsis = "tone synthesizer";
      description = "";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
        buildable = true;
      };
      exes = {
        "tone" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."rap" or (errorHandler.buildDepError "rap"))
            (hsPkgs."tone" or (errorHandler.buildDepError "tone"))
            (hsPkgs."wav" or (errorHandler.buildDepError "wav"))
          ];
          buildable = true;
        };
      };
      tests = {
        "test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tone" or (errorHandler.buildDepError "tone"))
          ];
          buildable = true;
        };
      };
    };
  }