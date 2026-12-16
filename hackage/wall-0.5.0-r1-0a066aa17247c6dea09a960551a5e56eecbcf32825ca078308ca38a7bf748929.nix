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
      specVersion = "1.18";
      identifier = { name = "wall"; version = "0.5.0"; };
      license = "MIT";
      copyright = "2026 Mercury Technologies, Inc.";
      maintainer = "chiroptical,\nparsonsmatt,\njade,\nbecca";
      author = "";
      homepage = "https://github.com/MercuryTechnologies/wall#readme";
      url = "";
      synopsis = "Declare entities and their dependency graph; interpret it in any monad monadic context.";
      description = "Describes how the entities a system needs are created, and in what order. The\nlibrary is like graphula, but it is not tied to persistent or Arbitrary.\n\nA /brick/ declares an entity's input, its typed dependencies and its output. A\n/mason/ inteprets the dependency graph in any monad. A /registry/ collects the\nbricks, and you can inspect it without a database connection.\n\nYou compose bricks into a /layout/ in Haskell, with references that are\nchecked at compile time, or into a JSON /plan/. wall validates inputs,\ndependencies and unique keys before any effect runs. You can build a CLI which\ncatalogs, lints, or runs plans. The CLI can be driven by humans or LLMs.\n\nUse it to build test fixtures or seed an environment with fake data.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
          (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
        ];
        buildable = true;
      };
      tests = {
        "wall-test" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."wall" or (errorHandler.buildDepError "wall"))
          ];
          build-tools = [
            (hsPkgs.pkgsBuildBuild.hspec-discover.components.exes.hspec-discover or (pkgs.pkgsBuildBuild.hspec-discover or (errorHandler.buildToolDepError "hspec-discover:hspec-discover")))
          ];
          buildable = true;
        };
      };
    };
  }