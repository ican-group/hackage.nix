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
      specVersion = "2.4";
      identifier = { name = "security-txt"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "2026 Justas Arbatauskis";
      maintainer = "info@kokybiskasvetaine.lt";
      author = "Justas Arbatauskis";
      homepage = "https://kokybiskasvetaine.lt/";
      url = "";
      synopsis = "Parser and checker for security.txt files (RFC 9116)";
      description = "Reads the fields of a @security.txt@ file and reports what is wrong with it:\nmissing or repeated fields, a passed or badly written expiry date, contacts\nthat are not URIs, web addresses without HTTPS and lines that are not fields.\nFiles with an OpenPGP cleartext signature are read too, but the signature is\nnot verified.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
        ];
        buildable = true;
      };
      tests = {
        "test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."security-txt" or (errorHandler.buildDepError "security-txt"))
          ];
          buildable = true;
        };
      };
    };
  }