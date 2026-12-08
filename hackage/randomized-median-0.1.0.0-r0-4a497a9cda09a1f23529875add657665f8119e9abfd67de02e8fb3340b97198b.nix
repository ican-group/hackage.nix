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
    flags = { llvm = false; };
    package = {
      specVersion = "3.0";
      identifier = { name = "randomized-median"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2025 Jose Storopoli";
      maintainer = "jose@storopoli.com";
      author = "Jose Storopoli";
      homepage = "https://github.com/storopoli/randomized-median";
      url = "";
      synopsis = "Linear-time randomized median algorithm";
      description = "A fast, pure Haskell implementation of the randomized linear-time median\nalgorithm (Algorithm 3.1) from Michael Mitzenmacher and Eli Upfal's\n/Probability and Computing/.\n\nGiven a vector of @n@ elements from a totally ordered type, a single\nrandomized attempt samples @ceil(n^(3\\/4))@ elements with replacement,\nbrackets the median between two sample order statistics, and resolves the\nexact median in a single read-only linear pass using @O(n^(3\\/4))@ auxiliary\nspace—never returning an incorrect value. Both single-attempt and Las Vegas\n(automatic retry) variants are provided, along with exact deterministic\nreference medians and list convenience wrappers.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."random" or (errorHandler.buildDepError "random"))
          (hsPkgs."randomized-median".components.sublibs.internal or (errorHandler.buildDepError "randomized-median:internal"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      sublibs = {
        "internal" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
      tests = {
        "randomized-median-tests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."random" or (errorHandler.buildDepError "random"))
            (hsPkgs."randomized-median" or (errorHandler.buildDepError "randomized-median"))
            (hsPkgs."randomized-median".components.sublibs.internal or (errorHandler.buildDepError "randomized-median:internal"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "randomized-median-bench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."criterion" or (errorHandler.buildDepError "criterion"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."random" or (errorHandler.buildDepError "random"))
            (hsPkgs."randomized-median" or (errorHandler.buildDepError "randomized-median"))
            (hsPkgs."randomized-median".components.sublibs.internal or (errorHandler.buildDepError "randomized-median:internal"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
            (hsPkgs."vector-algorithms" or (errorHandler.buildDepError "vector-algorithms"))
          ];
          buildable = true;
        };
      };
    };
  }