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
      identifier = { name = "streamly-http-tls"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Xavier Dectot <xavier@wheredoibegin.fr>";
      author = "Xavier Dectot";
      homepage = "https://github.com/GuillaumedeVolpiano/streamly-http-tls";
      url = "";
      synopsis = "Fetch http and https URLs with Streamly";
      description = "The convenient face of streamly-http: give a URL, get the response. The\nscheme chooses between plain TCP and TLS (through streamly-network-tls),\nand redirects are followed.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."streamly-core" or (errorHandler.buildDepError "streamly-core"))
          (hsPkgs."streamly-http" or (errorHandler.buildDepError "streamly-http"))
          (hsPkgs."streamly-network-tls" or (errorHandler.buildDepError "streamly-network-tls"))
        ];
        buildable = true;
      };
      tests = {
        "streamly-http-tls-test" = {
          depends = [
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."streamly-bytestring" or (errorHandler.buildDepError "streamly-bytestring"))
            (hsPkgs."streamly-core" or (errorHandler.buildDepError "streamly-core"))
            (hsPkgs."streamly-http" or (errorHandler.buildDepError "streamly-http"))
            (hsPkgs."streamly-http-tls" or (errorHandler.buildDepError "streamly-http-tls"))
            (hsPkgs."streamly-network-tls" or (errorHandler.buildDepError "streamly-network-tls"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tls" or (errorHandler.buildDepError "tls"))
          ];
          buildable = true;
        };
      };
    };
  }