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
    flags = { th = true; };
    package = {
      specVersion = "3.0";
      identifier = { name = "free-alacarte"; version = "1.5.0.0"; };
      license = "MIT";
      copyright = "Copyright © 2024-2026 Josep Bigorra";
      maintainer = "Josep Bigorra <jjbigorra@gmail.com>";
      author = "Josep Bigorra";
      homepage = "https://github.com/jjba23/free-alacarte";
      url = "";
      synopsis = "Free monads based on intuitions from the Data types à la Carte.";
      description = "Free monads based on intuitions from the Data types à la Carte paper.\nCombine functors and make embedded DSLs in Haskell.\n.\nThe library provides the coproduct of functors, the :<: subtyping\nrelation, the free monad, its fold, a monad-polymorphic runner and a\nsmall IO interpreter, plus an optional Template Haskell helper\n(Free.AlaCarte.TH) that generates smart constructors and Exec\ninstances for effect declarations, including GADT, existential and\nmulti-parameter effects.  The th flag (enabled by default) controls\nthe helper; turn it off to build without the helper or its\ntemplate-haskell dependency.  The README has runnable examples for\nthe classical teletype/filesystem stack, CQRS commands over a\npersistence repository, pure interpretation with foldFree/interpret\nand the Template Haskell generators, and explains what they produce,\nhow they work and their trade-offs and limits.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
        ] ++ pkgs.lib.optional (flags.th) (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"));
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
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ] ++ pkgs.lib.optional (flags.th) (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"));
          buildable = if flags.th then true else false;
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