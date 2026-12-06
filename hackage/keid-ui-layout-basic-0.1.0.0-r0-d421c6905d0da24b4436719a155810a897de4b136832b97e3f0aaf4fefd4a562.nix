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
      identifier = { name = "keid-ui-layout-basic"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "2026 IC Rainbow";
      maintainer = "keid@aenor.ru";
      author = "IC Rainbow";
      homepage = "https://keid.haskell-game.dev";
      url = "";
      synopsis = "Layout-based in-game UI for Keid engine.";
      description = "";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."geomancy" or (errorHandler.buildDepError "geomancy"))
          (hsPkgs."geomancy-layout" or (errorHandler.buildDepError "geomancy-layout"))
          (hsPkgs."kb-text-layout" or (errorHandler.buildDepError "kb-text-layout"))
          (hsPkgs."keid-core" or (errorHandler.buildDepError "keid-core"))
          (hsPkgs."keid-frp-banana" or (errorHandler.buildDepError "keid-frp-banana"))
          (hsPkgs."keid-render-basic" or (errorHandler.buildDepError "keid-render-basic"))
          (hsPkgs."ktx-font" or (errorHandler.buildDepError "ktx-font"))
          (hsPkgs."reactive-banana" or (errorHandler.buildDepError "reactive-banana"))
          (hsPkgs."resourcet" or (errorHandler.buildDepError "resourcet"))
          (hsPkgs."rio" or (errorHandler.buildDepError "rio"))
          (hsPkgs."unliftio" or (errorHandler.buildDepError "unliftio"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          (hsPkgs."vulkan" or (errorHandler.buildDepError "vulkan"))
        ];
        buildable = true;
      };
      tests = {
        "keid-ui-layout-basic-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."geomancy" or (errorHandler.buildDepError "geomancy"))
            (hsPkgs."geomancy-layout" or (errorHandler.buildDepError "geomancy-layout"))
            (hsPkgs."kb-text-layout" or (errorHandler.buildDepError "kb-text-layout"))
            (hsPkgs."keid-core" or (errorHandler.buildDepError "keid-core"))
            (hsPkgs."keid-render-basic" or (errorHandler.buildDepError "keid-render-basic"))
            (hsPkgs."keid-ui-layout-basic" or (errorHandler.buildDepError "keid-ui-layout-basic"))
            (hsPkgs."ktx-font" or (errorHandler.buildDepError "ktx-font"))
            (hsPkgs."msdf-atlas" or (errorHandler.buildDepError "msdf-atlas"))
            (hsPkgs."reactive-banana" or (errorHandler.buildDepError "reactive-banana"))
            (hsPkgs."rio" or (errorHandler.buildDepError "rio"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }