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
      specVersion = "3.12";
      identifier = { name = "effectful-websockets-tls"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Xavier Dectot <xavier@wheredoibegin.fr>";
      author = "Xavier Dectot";
      homepage = "https://github.com/GuillaumedeVolpiano/effectful-websockets-tls";
      url = "";
      synopsis = "The WebSocket effect of effectful-websockets, over TLS too";
      description = "Interpreters for the WebSocket effect of effectful-websockets that open\nsecure WebSockets, through streamly-websockets-tls. A package apart, so\nthat programs that only speak in clear need not build a TLS stack.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."effectful-core" or (errorHandler.buildDepError "effectful-core"))
          (hsPkgs."effectful-websockets" or (errorHandler.buildDepError "effectful-websockets"))
          (hsPkgs."streamly-core" or (errorHandler.buildDepError "streamly-core"))
          (hsPkgs."streamly-http" or (errorHandler.buildDepError "streamly-http"))
          (hsPkgs."streamly-network-tls" or (errorHandler.buildDepError "streamly-network-tls"))
          (hsPkgs."streamly-websockets" or (errorHandler.buildDepError "streamly-websockets"))
          (hsPkgs."streamly-websockets-tls" or (errorHandler.buildDepError "streamly-websockets-tls"))
          (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
        ];
        buildable = true;
      };
      tests = {
        "effectful-websockets-tls-test" = {
          depends = [
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."effectful-core" or (errorHandler.buildDepError "effectful-core"))
            (hsPkgs."effectful-websockets" or (errorHandler.buildDepError "effectful-websockets"))
            (hsPkgs."effectful-websockets-tls" or (errorHandler.buildDepError "effectful-websockets-tls"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."streamly-core" or (errorHandler.buildDepError "streamly-core"))
            (hsPkgs."streamly-websockets" or (errorHandler.buildDepError "streamly-websockets"))
            (hsPkgs."streamly-websockets-tls" or (errorHandler.buildDepError "streamly-websockets-tls"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = true;
        };
      };
    };
  }