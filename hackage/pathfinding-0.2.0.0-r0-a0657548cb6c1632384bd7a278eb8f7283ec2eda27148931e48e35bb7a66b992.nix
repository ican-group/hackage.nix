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
      specVersion = "2.4";
      identifier = { name = "pathfinding"; version = "0.2.0.0"; };
      license = "MIT";
      copyright = "2015-2026 Rémi Vion";
      maintainer = "vion.remi@gmail.com";
      author = "Rémi Vion";
      homepage = "https://github.com/rvion/pathfinding";
      url = "";
      synopsis = "Shortest paths: BFS, Dijkstra and A*, on grids, graphs or any neighbour function";
      description = "Shortest path search over any graph you describe with a neighbour function:\nbreadth first search, Dijkstra and A*. Ready made helpers for 2D grids\n(4-way and 8-way moves) and for weighted graphs given as edges.\nSee the README for examples.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."array" or (errorHandler.buildDepError "array"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
        ];
        buildable = true;
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."pathfinding" or (errorHandler.buildDepError "pathfinding"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
          ];
          buildable = true;
        };
      };
    };
  }