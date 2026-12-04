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
      identifier = { name = "dag-migrations"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "Kris Nuttycombe <kris@nutty.land>";
      author = "Kris Nuttycombe";
      homepage = "https://github.com/nuttycom/dag-migrations";
      url = "";
      synopsis = "Database migrations that form a directed acyclic graph";
      description = "Migrations declare their dependencies, and run in a monad that each\nproject chooses. The library validates the dependency graph, plans runs\npurely, and runs each migration in its own transaction through a\ndatabase adapter. The package includes the guide\n<https://github.com/nuttycom/dag-migrations/blob/canon/dag-migrations/docs/writing-haskell-migrations.md docs/writing-haskell-migrations.md>,\non writing and running migrations.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
        ];
        buildable = true;
      };
      tests = {
        "dag-migrations-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."dag-migrations" or (errorHandler.buildDepError "dag-migrations"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."hspec-hedgehog" or (errorHandler.buildDepError "hspec-hedgehog"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          ];
          buildable = true;
        };
      };
    };
  }