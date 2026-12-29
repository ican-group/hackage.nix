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
      identifier = { name = "alpaca-market-data-demo"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2026 Marek Dudek";
      maintainer = "Marek Dudek <marek.dudek@gmail.com>";
      author = "Marek Dudek";
      homepage = "https://github.com/black-belt-badger/alpaca-market-data-demo#readme";
      url = "";
      synopsis = "Replay and inspect historical and streaming Alpaca bars";
      description = "A terminal walkthrough of historical pagination, WebSocket acknowledgements\nand reconnects. Includes synthetic stock bars and opt-in read-only examples\nrunning against Alpaca market data through alpaca-market-data-client and alpaca-market-data-api.";
      buildType = "Simple";
    };
    components = {
      exes = {
        "alpaca-market-data-demo" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."alpaca-market-data-api" or (errorHandler.buildDepError "alpaca-market-data-api"))
            (hsPkgs."alpaca-market-data-client" or (errorHandler.buildDepError "alpaca-market-data-client"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          buildable = true;
        };
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
          ];
          build-tools = [
            (hsPkgs.pkgsBuildBuild.alpaca-market-data-demo.components.exes.alpaca-market-data-demo or (pkgs.pkgsBuildBuild.alpaca-market-data-demo or (errorHandler.buildToolDepError "alpaca-market-data-demo:alpaca-market-data-demo")))
          ];
          buildable = true;
        };
      };
    };
  }