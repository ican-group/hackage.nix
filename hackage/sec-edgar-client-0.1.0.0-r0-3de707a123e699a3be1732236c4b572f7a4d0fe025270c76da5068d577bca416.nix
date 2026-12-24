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
      identifier = { name = "sec-edgar-client"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2026 Marek Dudek";
      maintainer = "Marek Dudek <marek.dudek@gmail.com>";
      author = "Marek Dudek";
      homepage = "https://github.com/black-belt-badger/sec-edgar-client#readme";
      url = "";
      synopsis = "Execute prepared SEC EDGAR operations";
      description = "Execute prepared sec-edgar-api operations with a shared HTTPS\nmanager, identifying User-Agent, paced request starts and typed\ntransport and operation failures.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."sec-edgar-client".components.sublibs.client-internal or (errorHandler.buildDepError "sec-edgar-client:client-internal"))
        ];
        buildable = true;
      };
      sublibs = {
        "client-internal" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."crypton-x509" or (errorHandler.buildDepError "crypton-x509"))
            (hsPkgs."crypton-x509-validation" or (errorHandler.buildDepError "crypton-x509-validation"))
            (hsPkgs."http-client" or (errorHandler.buildDepError "http-client"))
            (hsPkgs."http-client-tls" or (errorHandler.buildDepError "http-client-tls"))
            (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
            (hsPkgs."sec-edgar-api" or (errorHandler.buildDepError "sec-edgar-api"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."zlib" or (errorHandler.buildDepError "zlib"))
          ];
          buildable = true;
        };
      };
      exes = {
        "edgar-tutorials" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."http-client" or (errorHandler.buildDepError "http-client"))
            (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
            (hsPkgs."sec-edgar-api" or (errorHandler.buildDepError "sec-edgar-api"))
            (hsPkgs."sec-edgar-client" or (errorHandler.buildDepError "sec-edgar-client"))
            (hsPkgs."sec-edgar-client".components.sublibs.client-internal or (errorHandler.buildDepError "sec-edgar-client:client-internal"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          buildable = true;
        };
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."http-client" or (errorHandler.buildDepError "http-client"))
            (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
            (hsPkgs."sec-edgar-api" or (errorHandler.buildDepError "sec-edgar-api"))
            (hsPkgs."sec-edgar-client" or (errorHandler.buildDepError "sec-edgar-client"))
            (hsPkgs."sec-edgar-client".components.sublibs.client-internal or (errorHandler.buildDepError "sec-edgar-client:client-internal"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
          ];
          build-tools = [
            (hsPkgs.pkgsBuildBuild.hspec-discover.components.exes.hspec-discover or (pkgs.pkgsBuildBuild.hspec-discover or (errorHandler.buildToolDepError "hspec-discover:hspec-discover")))
          ];
          buildable = true;
        };
      };
    };
  }