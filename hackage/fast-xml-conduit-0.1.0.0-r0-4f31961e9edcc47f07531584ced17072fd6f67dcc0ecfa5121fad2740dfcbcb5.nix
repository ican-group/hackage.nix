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
      identifier = { name = "fast-xml-conduit"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "Lorenzo";
      author = "Lorenzo";
      homepage = "https://github.com/lorenzo/fast-xml";
      url = "";
      synopsis = "Conduit interface to the fast-xml streaming parser";
      description = "Parse XML from a conduit of 'ByteString' chunks (a file, a socket, a\ndecompressor) into events or selected elements, in memory bounded by\nthe largest piece of markup or selected element, with the checks and\nentity processing of @fast-xml@.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."conduit" or (errorHandler.buildDepError "conduit"))
          (hsPkgs."exceptions" or (errorHandler.buildDepError "exceptions"))
          (hsPkgs."fast-xml" or (errorHandler.buildDepError "fast-xml"))
        ];
        buildable = true;
      };
      tests = {
        "fast-xml-conduit-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."conduit" or (errorHandler.buildDepError "conduit"))
            (hsPkgs."fast-xml" or (errorHandler.buildDepError "fast-xml"))
            (hsPkgs."fast-xml-conduit" or (errorHandler.buildDepError "fast-xml-conduit"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = true;
        };
      };
    };
  }