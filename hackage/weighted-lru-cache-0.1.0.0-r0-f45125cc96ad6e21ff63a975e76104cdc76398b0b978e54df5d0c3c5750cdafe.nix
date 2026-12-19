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
    flags = { compare-benchmarks = false; };
    package = {
      specVersion = "2.4";
      identifier = { name = "weighted-lru-cache"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "(c) 2026 Iustin Pop";
      maintainer = "Iustin Pop <iustin@k1024.org>";
      author = "Iustin Pop <iustin@k1024.org>";
      homepage = "https://github.com/iustin/weighted-lru-cache";
      url = "";
      synopsis = "Pure LRU cache limited by total entry weight";
      description = "A small, pure Haskell LRU cache where each entry carries a caller-supplied\nweight and least recently used entries are evicted until the total weight\nfits within a configured limit.\nDesigned for caches whose entries vary widely in cost (for example, byte\nsizes of decoded images, file sizes, or row/result counts), where a plain\nentry-count limit either fails to bound memory or wastes capacity on small\nentries.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."psqueues" or (errorHandler.buildDepError "psqueues"))
        ];
        buildable = true;
      };
      tests = {
        "weighted-lru-cache-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."weighted-lru-cache" or (errorHandler.buildDepError "weighted-lru-cache"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "weighted-lru-cache-bench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."tasty-bench" or (errorHandler.buildDepError "tasty-bench"))
            (hsPkgs."weighted-lru-cache" or (errorHandler.buildDepError "weighted-lru-cache"))
          ];
          buildable = true;
        };
        "weighted-lru-cache-compare" = {
          depends = pkgs.lib.optionals (flags.compare-benchmarks) [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."lrucache" or (errorHandler.buildDepError "lrucache"))
            (hsPkgs."lrucaching" or (errorHandler.buildDepError "lrucaching"))
            (hsPkgs."tasty-bench" or (errorHandler.buildDepError "tasty-bench"))
            (hsPkgs."weighted-lru-cache" or (errorHandler.buildDepError "weighted-lru-cache"))
          ];
          buildable = if flags.compare-benchmarks then true else false;
        };
      };
    };
  }