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
    flags = { dev = false; };
    package = {
      specVersion = "3.0";
      identifier = { name = "figment-wai"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "(c) 2026 Sabrinathan Nair";
      maintainer = "bombay.boyz@hotmail.com";
      author = "Sabrinathan Nair";
      homepage = "https://github.com/Bombay-Boyz/Figment";
      url = "";
      synopsis = "Status, provenance and reload endpoints for Figment, as a WAI application";
      description = "Mount a few HTTP endpoints next to your service so that its configuration\ncan be inspected and reloaded while it runs: whether it is healthy, which\nprovider supplied every key (never the values), the last reload error,\na JSON Schema and a Markdown settings reference, and a reload trigger.\n.\nIt is plain WAI, so it works unchanged with Warp, Servant (as a @Raw@\nendpoint), Scotty, Yesod and anything else built on WAI. Everything but\nthe status endpoint is off until you switch it on, and every request goes\nthrough an authorisation hook you control.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."figment" or (errorHandler.buildDepError "figment"))
          (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."wai" or (errorHandler.buildDepError "wai"))
        ];
        buildable = true;
      };
      tests = {
        "figment-wai-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."figment" or (errorHandler.buildDepError "figment"))
            (hsPkgs."figment-wai" or (errorHandler.buildDepError "figment-wai"))
            (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."wai" or (errorHandler.buildDepError "wai"))
          ];
          buildable = true;
        };
      };
    };
  }