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
      specVersion = "2.0";
      identifier = { name = "sec-edgar-demo"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "Marek Dudek";
      author = "";
      homepage = "https://github.com/black-belt-badger/sec-edgar-demo#readme";
      url = "";
      synopsis = "Browse SEC EDGAR filings in a Brick terminal";
      description = "Explore a packaged filings sample or fetch recent submissions by CIK.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
          (hsPkgs."sec-edgar-api" or (errorHandler.buildDepError "sec-edgar-api"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
        ];
        buildable = true;
      };
      exes = {
        "sec-edgar-demo" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."brick" or (errorHandler.buildDepError "brick"))
            (hsPkgs."sec-edgar-api" or (errorHandler.buildDepError "sec-edgar-api"))
            (hsPkgs."sec-edgar-client" or (errorHandler.buildDepError "sec-edgar-client"))
            (hsPkgs."sec-edgar-demo" or (errorHandler.buildDepError "sec-edgar-demo"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
            (hsPkgs."vty" or (errorHandler.buildDepError "vty"))
          ];
          buildable = true;
        };
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."sec-edgar-api" or (errorHandler.buildDepError "sec-edgar-api"))
            (hsPkgs."sec-edgar-demo" or (errorHandler.buildDepError "sec-edgar-demo"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          build-tools = [
            (hsPkgs.pkgsBuildBuild.hspec-discover.components.exes.hspec-discover or (pkgs.pkgsBuildBuild.hspec-discover or (errorHandler.buildToolDepError "hspec-discover:hspec-discover")))
          ];
          buildable = true;
        };
      };
    };
  }