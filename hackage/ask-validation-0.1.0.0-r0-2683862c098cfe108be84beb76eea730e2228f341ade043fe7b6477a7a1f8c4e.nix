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
      identifier = { name = "ask-validation"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "talchrist09@gmail.com";
      author = "Chris";
      homepage = "https://github.com/ChrisCoolDev/ask_framework";
      url = "";
      synopsis = "Declarative Applicative request validation for Ask";
      description = "Applicative field validation for the Ask web framework, accumulating all\nfield errors in a single pass for HTTP 422 JSON error responses.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."ask-core" or (errorHandler.buildDepError "ask-core"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
        ];
        buildable = true;
      };
      tests = {
        "ask-validation-test" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."ask-core" or (errorHandler.buildDepError "ask-core"))
            (hsPkgs."ask-validation" or (errorHandler.buildDepError "ask-validation"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }