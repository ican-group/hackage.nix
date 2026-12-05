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
      identifier = { name = "prometheus-ghc-stats"; version = "0.0.0.0"; };
      license = "MIT";
      copyright = "Copyright (c) 2025 Tom Sydney Kerckhove";
      maintainer = "syd@cs-syd.eu";
      author = "Tom Sydney Kerckhove";
      homepage = "https://github.com/NorfairKing/prometheus-ghc-stats#readme";
      url = "";
      synopsis = "";
      description = "Prometheus metrics for GHC Stats";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."prometheus" or (errorHandler.buildDepError "prometheus"))
        ];
        buildable = true;
      };
    };
  }