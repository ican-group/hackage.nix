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
      specVersion = "1.18";
      identifier = { name = "atelier-delay"; version = "0.0.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "victor.bakke@tweag.io";
      author = "Victor Nascimento Bakke";
      homepage = "https://github.com/tweag/tricorder#readme";
      url = "";
      synopsis = "Effectful Delay effect using time-units";
      description = "`threadDelay`-like effect for using `time-units` types when waiting with `effectful`.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
          (hsPkgs."effectful-core" or (errorHandler.buildDepError "effectful-core"))
          (hsPkgs."time-units" or (errorHandler.buildDepError "time-units"))
        ];
        buildable = true;
      };
    };
  }