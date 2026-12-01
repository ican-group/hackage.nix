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
      identifier = { name = "ghc-experimental"; version = "9.1402.0"; };
      license = "BSD-3-Clause";
      copyright = "(c) 2023 The GHC Team";
      maintainer = "ghc-devs@haskell.org";
      author = "The GHC Team";
      homepage = "https://www.haskell.org/ghc/";
      url = "";
      synopsis = "Experimental features of GHC's standard library and unstable GHC internals.";
      description = "This package is where experimental GHC standard library interfaces start\nlife and mature. Eventually, stabilized interfaces will be\nmigrated into the @base@ library.\n\nThis library also exposes some interfaces that are considered too unstable for\nthe @base@ library like primitives built into GHC.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."ghc-internal" or (errorHandler.buildDepError "ghc-internal"))
        ];
        buildable = true;
      };
    };
  }