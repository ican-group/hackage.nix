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
      identifier = { name = "holeyexp"; version = "0.4.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Harley Eades III <harley.eades@gmail.com>";
      author = "Harley Eades III";
      homepage = "https://github.com/DevWKB/holey-expression";
      url = "";
      synopsis = "Add, fill, plug holes in monoids";
      description = "Adds placeholders called holes to any monoid. A hole has a natural\nnumber index and is empty, filled (it holds a value) or plugged (it\nhas been replaced by its value's text). Expressions compose, render to\ntext once every hole has text, and are equal up to a renaming of hole\nindices.\n\nAn expression is also a schema: an incremental matcher reads text\nagainst it, a piece at a time, and recovers the values of its empty\nholes.\n\n\"Data.HoleyExp.HExp\" is the core API. \"Data.HoleyExp.Text\" adds a\nparser for the @$i(f)@ syntax that @show@ prints. The public\nsublibrary @holeyexp:quickcheck@ has QuickCheck generators.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."extra" or (errorHandler.buildDepError "extra"))
          (hsPkgs."megaparsec" or (errorHandler.buildDepError "megaparsec"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."lens" or (errorHandler.buildDepError "lens"))
        ];
        buildable = true;
      };
      sublibs = {
        "quickcheck" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."extra" or (errorHandler.buildDepError "extra"))
            (hsPkgs."megaparsec" or (errorHandler.buildDepError "megaparsec"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."lens" or (errorHandler.buildDepError "lens"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."quickcheck-instances" or (errorHandler.buildDepError "quickcheck-instances"))
            (hsPkgs."holeyexp" or (errorHandler.buildDepError "holeyexp"))
          ];
          buildable = true;
        };
      };
      tests = {
        "holey-expression-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."extra" or (errorHandler.buildDepError "extra"))
            (hsPkgs."megaparsec" or (errorHandler.buildDepError "megaparsec"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."lens" or (errorHandler.buildDepError "lens"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."quickcheck-instances" or (errorHandler.buildDepError "quickcheck-instances"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."holeyexp" or (errorHandler.buildDepError "holeyexp"))
            (hsPkgs."holeyexp".components.sublibs.quickcheck or (errorHandler.buildDepError "holeyexp:quickcheck"))
          ];
          build-tools = [
            (hsPkgs.pkgsBuildBuild.hspec-discover.components.exes.hspec-discover or (pkgs.pkgsBuildBuild.hspec-discover or (errorHandler.buildToolDepError "hspec-discover:hspec-discover")))
          ];
          buildable = true;
        };
      };
    };
  }