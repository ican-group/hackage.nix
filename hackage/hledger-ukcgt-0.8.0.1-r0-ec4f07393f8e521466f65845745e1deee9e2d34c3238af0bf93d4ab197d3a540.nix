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
    flags = { fifo = true; };
    package = {
      specVersion = "3.0";
      identifier = { name = "hledger-ukcgt"; version = "0.8.0.1"; };
      license = "GPL-3.0-or-later";
      copyright = "";
      maintainer = "Daniel Woffinden <daw@hey.com>";
      author = "Daniel Woffinden";
      homepage = "https://github.com/dwoffinden/hledger-ukcgt";
      url = "";
      synopsis = "Calculate UK Capital Gains Tax from hledger journals";
      description = "Calculate UK Capital Gains Tax across single or multiple investment assets\nfrom a hledger journal (covering same-day matching, 30-day Bed & Breakfast\nmatching, Section 104 pooling, stock splits/consolidations, corporate\nspin-offs/demergers, and offshore reporting fund Excess Reported Income), or\nexport trade data for external calculators (cgt-calc, cgtcalc,\nLateGenXer/finance, and cgtcalculator.com).";
      buildType = "Simple";
    };
    components = {
      sublibs = {
        "hledger-ukcgt-lib" = {
          depends = [
            (hsPkgs."ansi-terminal" or (errorHandler.buildDepError "ansi-terminal"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."country" or (errorHandler.buildDepError "country"))
            (hsPkgs."Decimal" or (errorHandler.buildDepError "Decimal"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hledger-lib" or (errorHandler.buildDepError "hledger-lib"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."prettyprinter" or (errorHandler.buildDepError "prettyprinter"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          ] ++ pkgs.lib.optional (flags.fifo && !system.isWindows) (hsPkgs."unix" or (errorHandler.buildDepError "unix"));
          buildable = true;
        };
      };
      exes = {
        "hledger-ukcgt" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hledger-ukcgt".components.sublibs.hledger-ukcgt-lib or (errorHandler.buildDepError "hledger-ukcgt:hledger-ukcgt-lib"))
          ];
          buildable = true;
        };
      };
      tests = {
        "hledger-ukcgt-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hledger-lib" or (errorHandler.buildDepError "hledger-lib"))
            (hsPkgs."hledger-ukcgt".components.sublibs.hledger-ukcgt-lib or (errorHandler.buildDepError "hledger-ukcgt:hledger-ukcgt-lib"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-golden" or (errorHandler.buildDepError "tasty-golden"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          ] ++ pkgs.lib.optional (flags.fifo && !system.isWindows) (hsPkgs."process" or (errorHandler.buildDepError "process"));
          buildable = true;
        };
      };
    };
  }