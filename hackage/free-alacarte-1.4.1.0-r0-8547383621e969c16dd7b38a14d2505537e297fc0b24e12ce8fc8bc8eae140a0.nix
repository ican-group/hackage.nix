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
      identifier = { name = "free-alacarte"; version = "1.4.1.0"; };
      license = "MIT";
      copyright = "Copyright © 2024-2026 Josep Bigorra";
      maintainer = "Josep Bigorra <jjbigorra@gmail.com>";
      author = "Josep Bigorra";
      homepage = "https://github.com/jjba23/free-alacarte";
      url = "";
      synopsis = "Free monads based on intuitions from the Data types à la Carte.";
      description = "Free monads based on intuitions from the Data types à la Carte paper.\nCombine functors and make embedded DSLs in Haskell.\n.\nThe library provides the coproduct of functors, the :<: subtyping\nrelation, the free monad, its fold, a monad-polymorphic runner and a\nsmall IO interpreter, plus an optional Template Haskell helper\n(Free.AlaCarte.TH) that generates smart constructors for effect\ndeclarations.  The README has runnable examples for the classical\nteletype/filesystem stack, CQRS commands over a persistence\nrepository, pure interpretation with foldFree/interpret and the\nTemplate Haskell generator, and explains what the generator produces,\nhow it works and its trade-offs and limits.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
        ];
        buildable = true;
      };
      tests = {
        "free-alacarte-spec" = {
          depends = [
            (hsPkgs."free-alacarte" or (errorHandler.buildDepError "free-alacarte"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."relude" or (errorHandler.buildDepError "relude"))
            (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "free-alacarte-bench" = {
          depends = [
            (hsPkgs."free-alacarte" or (errorHandler.buildDepError "free-alacarte"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
          ];
          buildable = true;
        };
      };
    };
  }