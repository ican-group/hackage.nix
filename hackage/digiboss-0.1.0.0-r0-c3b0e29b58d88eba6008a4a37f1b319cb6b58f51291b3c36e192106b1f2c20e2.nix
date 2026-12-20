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
      identifier = { name = "digiboss"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "David Cox";
      maintainer = "dwc1295@gmail.com";
      author = "dopamane";
      homepage = "https://github.com/dopamane/digiboss";
      url = "";
      synopsis = "realtime synth";
      description = "";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."async" or (errorHandler.buildDepError "async"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."process" or (errorHandler.buildDepError "process"))
          (hsPkgs."rap" or (errorHandler.buildDepError "rap"))
          (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          (hsPkgs."wav" or (errorHandler.buildDepError "wav"))
        ];
        buildable = true;
      };
      exes = {
        "db" = {
          depends = [
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."digiboss" or (errorHandler.buildDepError "digiboss"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          ];
          buildable = true;
        };
      };
      tests = {
        "test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."digiboss" or (errorHandler.buildDepError "digiboss"))
          ];
          buildable = true;
        };
      };
    };
  }