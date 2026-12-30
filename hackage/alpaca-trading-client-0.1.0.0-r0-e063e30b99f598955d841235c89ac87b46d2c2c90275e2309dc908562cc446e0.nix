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
      identifier = { name = "alpaca-trading-client"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2026 Marek Dudek";
      maintainer = "Marek Dudek <marek.dudek@gmail.com>";
      author = "Marek Dudek";
      homepage = "";
      url = "";
      synopsis = "Single-attempt HTTPS for typed Alpaca Trading paper reads";
      description = "Executes validated reads against the fixed paper origin with explicit\ncredentials. Includes isolated HTTPS tests and an offline caller.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."alpaca-trading-api" or (errorHandler.buildDepError "alpaca-trading-api"))
          (hsPkgs."async" or (errorHandler.buildDepError "async"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."crypton-x509-store" or (errorHandler.buildDepError "crypton-x509-store"))
          (hsPkgs."network" or (errorHandler.buildDepError "network"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
        ];
        buildable = true;
      };
      tests = {
        "contracts" = {
          depends = [
            (hsPkgs."alpaca-trading-api" or (errorHandler.buildDepError "alpaca-trading-api"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."crypton-x509-store" or (errorHandler.buildDepError "crypton-x509-store"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
          ];
          buildable = true;
        };
      };
    };
  }