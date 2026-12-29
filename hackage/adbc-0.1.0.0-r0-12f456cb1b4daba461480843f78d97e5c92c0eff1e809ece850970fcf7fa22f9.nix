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
      identifier = { name = "adbc"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "(c) 2026 Michael Chavinda";
      maintainer = "mschavinda@gmail.com";
      author = "Michael Chavinda";
      homepage = "https://github.com/DataHaskell/adbc-hs";
      url = "";
      synopsis = "Haskell bindings to the Apache Arrow ADBC 1.0/1.1 C API.";
      description = "Standalone, dependency-light Haskell bindings to Apache Arrow Database\nConnectivity (ADBC). Dynamically loads any ADBC-compliant driver shared\nlibrary (BigQuery, PostgreSQL, Snowflake, SQLite, DuckDB, Flight SQL, etc.)\nand exposes exception-safe handles and raw Arrow C Data / Stream Interface\npointers for zero-copy integration with Arrow-compatible libraries.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
        ];
        libs = pkgs.lib.optional (system.isLinux) (pkgs."dl" or (errorHandler.sysDepError "dl"));
        buildable = true;
      };
      tests = {
        "adbc-tests" = {
          depends = [
            (hsPkgs."adbc" or (errorHandler.buildDepError "adbc"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."HUnit" or (errorHandler.buildDepError "HUnit"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }