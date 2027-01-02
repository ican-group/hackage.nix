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
      identifier = { name = "abliteration"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2026 Catyonic OU";
      maintainer = "contact@catyonic.com";
      author = "Alexander von der Neymark";
      homepage = "https://abliteration.org/api";
      url = "";
      synopsis = "Client for the abliteration.org API";
      description = "A client for the public API of <https://abliteration.org>, a catalog of\nabliterated and uncensored language models: models, methods, indices,\nauthors, datasets and the timeline of the field.\n\nThe API needs a key and purchased credits. Every reply says what the call\ncost and how many credits are left.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."http-client" or (errorHandler.buildDepError "http-client"))
          (hsPkgs."http-client-tls" or (errorHandler.buildDepError "http-client-tls"))
          (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
        ];
        buildable = true;
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."abliteration" or (errorHandler.buildDepError "abliteration"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }