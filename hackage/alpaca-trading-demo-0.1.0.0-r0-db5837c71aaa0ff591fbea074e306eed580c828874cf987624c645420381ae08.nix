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
      specVersion = "2.2";
      identifier = { name = "alpaca-trading-demo"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2026 Marek Dudek";
      maintainer = "Marek Dudek <marek.dudek@gmail.com>";
      author = "Marek Dudek";
      homepage = "";
      url = "";
      synopsis = "Offline walkthrough of nine typed Alpaca Trading reads";
      description = "Replay synthetic projections by default. Includes an explicit, bounded\nmaintenance check for existing paper data and an independent offline caller.";
      buildType = "Simple";
    };
    components = {
      exes = {
        "alpaca-trading-demo" = {
          depends = [
            (hsPkgs."alpaca-trading-api" or (errorHandler.buildDepError "alpaca-trading-api"))
            (hsPkgs."alpaca-trading-client" or (errorHandler.buildDepError "alpaca-trading-client"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
          ];
          buildable = true;
        };
      };
      tests = {
        "protocol" = {
          depends = [
            (hsPkgs."alpaca-trading-api" or (errorHandler.buildDepError "alpaca-trading-api"))
            (hsPkgs."alpaca-trading-client" or (errorHandler.buildDepError "alpaca-trading-client"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
          ];
          buildable = true;
        };
      };
    };
  }