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
      identifier = { name = "ask"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "talchrist09@gmail.com";
      author = "Christian Ludovic ";
      homepage = "https://github.com/ChrisCoolDev/ask_framework";
      url = "";
      synopsis = "Laravel-inspired Haskell web framework built on ReaderT and WAI/Warp";
      description = "Umbrella package for the Ask web framework, re-exporting Ask.Core,\nAsk.Validation, Ask.Http, and Ask.Db behind a unified API with Handle and\nboot-validated IoC dependency injection, Segment Trie routing, security,\nrate-limiting, gzip, JWT, OpenAPI 3.1/Swagger UI middlewares, Applicative\nvalidation, SQLite WAL and PostgreSQL drivers, query builder, and SQL migrations.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."ask-core" or (errorHandler.buildDepError "ask-core"))
          (hsPkgs."ask-db" or (errorHandler.buildDepError "ask-db"))
          (hsPkgs."ask-http" or (errorHandler.buildDepError "ask-http"))
          (hsPkgs."ask-validation" or (errorHandler.buildDepError "ask-validation"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."wai" or (errorHandler.buildDepError "wai"))
        ];
        buildable = true;
      };
      tests = {
        "ask-test" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."ask" or (errorHandler.buildDepError "ask"))
            (hsPkgs."ask-db-sqlite" or (errorHandler.buildDepError "ask-db-sqlite"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."http-types" or (errorHandler.buildDepError "http-types"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."wai" or (errorHandler.buildDepError "wai"))
            (hsPkgs."wai-extra" or (errorHandler.buildDepError "wai-extra"))
          ];
          buildable = true;
        };
      };
    };
  }