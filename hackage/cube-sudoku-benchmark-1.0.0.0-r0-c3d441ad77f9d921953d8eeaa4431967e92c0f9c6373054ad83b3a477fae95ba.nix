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
      identifier = { name = "cube-sudoku-benchmark"; version = "1.0.0.0"; };
      license = "Apache-2.0 AND CC-BY-4.0";
      copyright = "2026 Patrick Schibli";
      maintainer = "Patrick Schibli <patrick@dream-factory.app>";
      author = "Patrick Schibli";
      homepage = "https://www.dream-factory.app/cubesudoku/en/datasets";
      url = "";
      synopsis = "Evaluate constraint solvers on 5,000 connected Sudoku puzzles";
      description = "Run a solver on fixed training, validation and test splits. Count\nvalid answers, incorrect answers and abstentions per split and tier.\nA solver receives only the clues. A separate validator checks each\nanswer against the 150 distinct Sudoku units on the cube.\n\nCompare local candidates across faces and follow a naked-single\nsolver to a fixed point in the constraint propagation tutorial.\nThe complete <https://doi.org/10.5281/zenodo.24342566 dataset>\nis included for offline use.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."array" or (errorHandler.buildDepError "array"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
        ];
        buildable = true;
      };
      tests = {
        "benchmark-tests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."cube-sudoku-benchmark" or (errorHandler.buildDepError "cube-sudoku-benchmark"))
          ];
          buildable = true;
        };
        "propagation-tutorial" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."cube-sudoku-benchmark" or (errorHandler.buildDepError "cube-sudoku-benchmark"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "singles" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."cube-sudoku-benchmark" or (errorHandler.buildDepError "cube-sudoku-benchmark"))
          ];
          buildable = true;
        };
      };
    };
  }