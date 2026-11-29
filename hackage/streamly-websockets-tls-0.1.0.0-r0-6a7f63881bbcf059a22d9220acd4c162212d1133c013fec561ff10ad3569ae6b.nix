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
      identifier = { name = "streamly-websockets-tls"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Xavier Dectot <xavier@wheredoibegin.fr>";
      author = "Xavier Dectot";
      homepage = "https://github.com/GuillaumedeVolpiano/streamly-websockets-tls";
      url = "";
      synopsis = "Secure WebSockets, and WebSockets by URL, with Streamly";
      description = "The convenient face of streamly-websockets: open a WebSocket from its\nURL, the scheme (ws or wss) choosing between plain TCP and TLS through\nstreamly-network-tls, and serve WebSockets over TLS.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."network" or (errorHandler.buildDepError "network"))
          (hsPkgs."streamly-http" or (errorHandler.buildDepError "streamly-http"))
          (hsPkgs."streamly-network-tls" or (errorHandler.buildDepError "streamly-network-tls"))
          (hsPkgs."streamly-websockets" or (errorHandler.buildDepError "streamly-websockets"))
        ];
        buildable = true;
      };
      tests = {
        "streamly-websockets-tls-test" = {
          depends = [
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."streamly-core" or (errorHandler.buildDepError "streamly-core"))
            (hsPkgs."streamly-http" or (errorHandler.buildDepError "streamly-http"))
            (hsPkgs."streamly-websockets" or (errorHandler.buildDepError "streamly-websockets"))
            (hsPkgs."streamly-websockets-tls" or (errorHandler.buildDepError "streamly-websockets-tls"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
          ];
          buildable = true;
        };
      };
    };
  }