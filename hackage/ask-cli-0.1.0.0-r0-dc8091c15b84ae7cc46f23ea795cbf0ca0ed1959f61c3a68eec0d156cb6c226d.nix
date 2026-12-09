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
      identifier = { name = "ask-cli"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "talchrist09@gmail.com";
      author = "Chris";
      homepage = "https://github.com/ChrisCoolDev/ask_framework";
      url = "";
      synopsis = "Artisan-style scaffolding and code generation CLI for Ask";
      description = "Command-line tool for creating new Ask API projects (--dialect sqlite|postgres)\nand generating Controllers, Services, Repositories, Domains, and SQL migrations.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."ask-core" or (errorHandler.buildDepError "ask-core"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."process" or (errorHandler.buildDepError "process"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
        ];
        buildable = true;
      };
      exes = {
        "ask" = {
          depends = [
            (hsPkgs."ask-cli" or (errorHandler.buildDepError "ask-cli"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
          ];
          buildable = true;
        };
      };
      tests = {
        "ask-cli-test" = {
          depends = [
            (hsPkgs."ask-cli" or (errorHandler.buildDepError "ask-cli"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }