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
      identifier = { name = "pykinos-containers"; version = "0.1.1.0"; };
      license = "(EUPL-1.2 OR Apache-2.0)";
      copyright = "";
      maintainer = "nadia.yvette.chambers@ik.me";
      author = "Nadia Yvette Chambers";
      homepage = "";
      url = "";
      synopsis = "Drop-in replacements for Data.IntSet, Data.IntMap, Data.Map";
      description = "Drop-in replacements for Data.IntSet, Data.IntMap.Strict, and Data.Map.Strict\nbacked by unboxed Roaring Bitmaps, 4-tier Adaptive Radix Trees (ART), and\ncache-blocked B+ trees with lawful unconstrained Functor/Foldable/Traversable.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."pykinos-core" or (errorHandler.buildDepError "pykinos-core"))
        ];
        buildable = true;
      };
      tests = {
        "pykinos-containers-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."pykinos-core" or (errorHandler.buildDepError "pykinos-core"))
            (hsPkgs."pykinos-containers" or (errorHandler.buildDepError "pykinos-containers"))
          ];
          buildable = true;
        };
      };
    };
  }