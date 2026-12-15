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
      identifier = { name = "fast-xml-streamly"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Lorenzo";
      author = "Lorenzo";
      homepage = "https://github.com/lorenzo/fast-xml";
      url = "";
      synopsis = "Streamly interface to the fast-xml streaming parser";
      description = "Parse XML from a streamly stream of 'ByteString' chunks into events or\nselected elements, in memory bounded by the largest piece of markup or\nselected element, with the checks and entity processing of @fast-xml@.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."exceptions" or (errorHandler.buildDepError "exceptions"))
          (hsPkgs."fast-xml" or (errorHandler.buildDepError "fast-xml"))
          (hsPkgs."streamly-core" or (errorHandler.buildDepError "streamly-core"))
        ];
        buildable = true;
      };
      tests = {
        "fast-xml-streamly-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."fast-xml" or (errorHandler.buildDepError "fast-xml"))
            (hsPkgs."fast-xml-streamly" or (errorHandler.buildDepError "fast-xml-streamly"))
            (hsPkgs."streamly-core" or (errorHandler.buildDepError "streamly-core"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = true;
        };
      };
    };
  }