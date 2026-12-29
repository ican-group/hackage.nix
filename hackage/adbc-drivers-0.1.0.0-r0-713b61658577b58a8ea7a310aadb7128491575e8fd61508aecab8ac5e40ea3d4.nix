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
      specVersion = "3.4";
      identifier = { name = "adbc-drivers"; version = "0.1.0.0"; };
      license = "MIT";
      copyright = "(c) 2026 Michael Chavinda";
      maintainer = "mschavinda@gmail.com";
      author = "Michael Chavinda";
      homepage = "https://github.com/DataHaskell/adbc-drivers";
      url = "";
      synopsis = "Strongly-typed vendor driver configurations for adbc";
      description = "Strongly-typed, secret-redacting driver configuration builders for\nBigQuery, DuckDB, PostgreSQL, SQLite, Snowflake, and Arrow Flight SQL\non top of the vendor-agnostic @adbc@ core package.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."adbc" or (errorHandler.buildDepError "adbc"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
        ];
        buildable = true;
      };
      tests = {
        "adbc-drivers-tests" = {
          depends = [
            (hsPkgs."adbc" or (errorHandler.buildDepError "adbc"))
            (hsPkgs."adbc-drivers" or (errorHandler.buildDepError "adbc-drivers"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."HUnit" or (errorHandler.buildDepError "HUnit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
    };
  }