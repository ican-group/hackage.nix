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
    flags = { build-example = false; };
    package = {
      specVersion = "2.2";
      identifier = { name = "perfect-vector-shuffle"; version = "0.1.2.0"; };
      license = "BSD-3-Clause";
      copyright = "2019 Callan McGill";
      maintainer = "callan.mcgill@gmail.com";
      author = "Callan McGill";
      homepage = "https://github.com/Boarders/perfect-vector-shuffle";
      url = "";
      synopsis = "Library for performing vector shuffles";
      description = "\nThis package contains functions for performing in-place Fisher--Yates\nshuffles on mutable and immutable vectors along with related\nfunctionality including partial shuffles, random sampling with and\nwithout replacement, Sattolo maximal cycles, and derangements. The\nshuffles are uniform at random amongst all permutations.\n\nFor an example of how to use it:\n\n@\nmodule Main where\nimport Data.Vector\nimport Immutable.Shuffle\nmain :: IO ()\nmain = do\nshuffleMyVector >>= print\ncycleMyVector   >>= print\nderangeMyVector >>= print\nmyVector :: Vector Int\nmyVector = fromList [1..10]\nshuffleMyVector :: IO (Vector Int)\nshuffleMyVector = shuffleM myVector\ncycleMyVector :: IO (Vector Int)\ncycleMyVector = maximalCycleM myVector\nderangeMyVector :: IO (Vector Int)\nderangeMyVector = derangementM myVector\n@\n\nThis gives the following:\n\n@\n>>> main\n[2,8,1,5,10,9,7,3,6,4]\n[6,8,4,10,9,2,5,7,3,1]\n[8,5,4,1,10,9,3,6,2,7]\n>>> main\n[7,9,3,5,10,6,8,1,2,4]\n[2,4,10,7,8,1,5,9,3,6]\n[4,8,5,2,7,3,9,6,10,1]\n@";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."MonadRandom" or (errorHandler.buildDepError "MonadRandom"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."random" or (errorHandler.buildDepError "random"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      exes = {
        "example" = {
          depends = [
            (hsPkgs."perfect-vector-shuffle" or (errorHandler.buildDepError "perfect-vector-shuffle"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = if !flags.build-example then false else true;
        };
      };
      tests = {
        "testsuite" = {
          depends = [
            (hsPkgs."perfect-vector-shuffle" or (errorHandler.buildDepError "perfect-vector-shuffle"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."MonadRandom" or (errorHandler.buildDepError "MonadRandom"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."random" or (errorHandler.buildDepError "random"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }