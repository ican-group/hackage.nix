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
      identifier = { name = "hledger-ukcgt"; version = "0.8.1.1"; };
      license = "GPL-3.0-or-later";
      copyright = "";
      maintainer = "Daniel Woffinden <daw@hey.com>";
      author = "Daniel Woffinden";
      homepage = "https://github.com/dwoffinden/hledger-ukcgt";
      url = "";
      synopsis = "UK Capital Gains Tax and Self Assessment calculator for hledger journals";
      description = "Calculate UK Capital Gains Tax (CGT) and HMRC Self Assessment figures\n(@SA108@, @SA100 TR3@, and @SA106@ Foreign) across multi-asset investment\nportfolios from a [hledger](https://hledger.org) (or other Plain Text\nAccounting) journal:\n\n* Exact rational share matching and pooling under @TCGA 1992@: same-day\n  matching (@s.105@), 30-day \"Bed & Breakfast\" matching (@s.106A@),\n  Section 104 pooling (@s.104@), stock splits and consolidations, corporate\n  spin-offs and demergers (@s.127@, @s.129@–@s.130@), Annual Exempt Amounts,\n  and the @2024\\/25@ 30 October 2024 Autumn Budget rate-period split.\n* Offshore reporting fund Excess Reported Income (ERI, @SI 2009\\/3001@)\n  Section 104 cost-basis uplifts and distribution income.\n* Opt-in @--income@ summaries for UK and foreign dividends, interest, and\n  foreign withholding tax mapped to HMRC 3-letter @SA106@ country codes.\n* Works with @hledger@ journals (including @hledger@ 2.0 lot cost basis),\n  @ledger-cli@ \\/ @goledger@ @.ledger@ files, and @beancount@ journals piped\n  via @beancount2ledger -f hledger | hledger-ukcgt -f -@.\n* Exports or streams (@--exec@) trade histories to external UK CGT\n  calculators (@cgt-calc@, @cgtcalc@, @LateGenXer\\/finance@, and\n  @cgtcalculator.com@) for independent cross-checking.\n\n__Library API stability__: @hledger-ukcgt@ is primarily a command-line\napplication. Its @Hledger.Ukcgt.*@ modules are exposed for testing and\ninspection, and only the CLI interface is covered by the package's\n[PVP](https://pvp.haskell.org/) versioning contract.";
      buildType = "Simple";
    };
    components = {
      "library" = {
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
      exes = {
        "hledger-ukcgt" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hledger-ukcgt" or (errorHandler.buildDepError "hledger-ukcgt"))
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
            (hsPkgs."country" or (errorHandler.buildDepError "country"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hledger-lib" or (errorHandler.buildDepError "hledger-lib"))
            (hsPkgs."hledger-ukcgt" or (errorHandler.buildDepError "hledger-ukcgt"))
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