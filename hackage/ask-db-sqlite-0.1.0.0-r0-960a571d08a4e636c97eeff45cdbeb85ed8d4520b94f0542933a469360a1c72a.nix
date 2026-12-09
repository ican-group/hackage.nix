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
      identifier = { name = "ask-db-sqlite"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "talchrist09@gmail.com";
      author = "Chris";
      homepage = "https://github.com/ChrisCoolDev/ask_framework";
      url = "";
      synopsis = "SQLite database driver for Ask";
      description = "Thread-safe SQLite backend for ask-db built on direct-sqlite with WAL mode,\nforeign key enforcement, and atomic transactions.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."ask-core" or (errorHandler.buildDepError "ask-core"))
          (hsPkgs."ask-db" or (errorHandler.buildDepError "ask-db"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."direct-sqlite" or (errorHandler.buildDepError "direct-sqlite"))
          (hsPkgs."resource-pool" or (errorHandler.buildDepError "resource-pool"))
          (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."uuid-types" or (errorHandler.buildDepError "uuid-types"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      tests = {
        "ask-db-sqlite-test" = {
          depends = [
            (hsPkgs."ask-core" or (errorHandler.buildDepError "ask-core"))
            (hsPkgs."ask-db" or (errorHandler.buildDepError "ask-db"))
            (hsPkgs."ask-db-sqlite" or (errorHandler.buildDepError "ask-db-sqlite"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }