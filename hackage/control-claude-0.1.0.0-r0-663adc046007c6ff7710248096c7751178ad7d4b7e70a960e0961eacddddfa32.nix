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
      identifier = { name = "control-claude"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "2026 Radin Khalaj";
      maintainer = "radikhalaj@gmail.com";
      author = "Radin Khalaj";
      homepage = "https://github.com/RadinKhalaj/HaskellControlClaude";
      url = "";
      synopsis = "Ask Claude questions from Haskell via the Anthropic Messages API";
      description = "@control-claude@ sends prompts to Claude through the Anthropic Messages API\n(@POST https:\\/\\/api.anthropic.com\\/v1\\/messages@) and returns the reply.\n\n> import Control.Claude\n> main = putStrLn (claude \"Name a Haskell typeclass.\")\n\nStart with \"Control.Claude\". See the README for installation, API keys and\nerror handling.";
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
        "control-claude-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."control-claude" or (errorHandler.buildDepError "control-claude"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = true;
        };
      };
    };
  }