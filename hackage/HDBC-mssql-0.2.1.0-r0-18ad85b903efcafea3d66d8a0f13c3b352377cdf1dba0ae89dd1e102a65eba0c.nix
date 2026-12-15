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
    flags = { hrr = false; };
    package = {
      specVersion = "2.4";
      identifier = { name = "HDBC-mssql"; version = "0.2.1.0"; };
      license = "BSD-3-Clause";
      copyright = "2019-2026 Takamasa Mitsuji";
      maintainer = "tkms@mitsuji.org";
      author = "Takamasa Mitsuji";
      homepage = "https://mitsuji.github.io/mssql-simple/hdbc-mssql.html";
      url = "";
      synopsis = "Microsoft SQL Server driver for HDBC (pure Haskell, no ODBC)";
      description = "An HDBC driver for Microsoft SQL Server and Azure SQL Database, built on\nmssql-simple and ms-tds (the TDS protocol in Haskell): no ODBC driver or C\nlibrary is needed. TLS, certificate validation, TDS 8.0 strict encryption\nand Microsoft Entra ID tokens come from mssql-simple.\n\nPlease see the README on GitHub at <https://github.com/mitsuji/HDBC-mssql#readme>";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."HDBC" or (errorHandler.buildDepError "HDBC"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          (hsPkgs."uuid-types" or (errorHandler.buildDepError "uuid-types"))
          (hsPkgs."mssql-simple" or (errorHandler.buildDepError "mssql-simple"))
          (hsPkgs."ms-tds" or (errorHandler.buildDepError "ms-tds"))
        ];
        buildable = true;
      };
      tests = {
        "HDBC-mssql-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."HDBC-mssql" or (errorHandler.buildDepError "HDBC-mssql"))
            (hsPkgs."HDBC" or (errorHandler.buildDepError "HDBC"))
            (hsPkgs."mssql-simple" or (errorHandler.buildDepError "mssql-simple"))
            (hsPkgs."ms-tds" or (errorHandler.buildDepError "ms-tds"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
          ];
          buildable = true;
        };
        "HDBC-mssql-integration" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."HDBC-mssql" or (errorHandler.buildDepError "HDBC-mssql"))
            (hsPkgs."HDBC" or (errorHandler.buildDepError "HDBC"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."mssql-simple" or (errorHandler.buildDepError "mssql-simple"))
            (hsPkgs."ms-tds" or (errorHandler.buildDepError "ms-tds"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
          ];
          buildable = true;
        };
        "HDBC-mssql-common" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."HDBC-mssql" or (errorHandler.buildDepError "HDBC-mssql"))
            (hsPkgs."HDBC" or (errorHandler.buildDepError "HDBC"))
            (hsPkgs."HUnit" or (errorHandler.buildDepError "HUnit"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."convertible" or (errorHandler.buildDepError "convertible"))
            (hsPkgs."old-time" or (errorHandler.buildDepError "old-time"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          buildable = true;
        };
        "HDBC-mssql-hrr" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."HDBC-mssql" or (errorHandler.buildDepError "HDBC-mssql"))
            (hsPkgs."HDBC" or (errorHandler.buildDepError "HDBC"))
            (hsPkgs."relational-query-HDBC" or (errorHandler.buildDepError "relational-query-HDBC"))
            (hsPkgs."relational-query" or (errorHandler.buildDepError "relational-query"))
            (hsPkgs."relational-schemas" or (errorHandler.buildDepError "relational-schemas"))
            (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
          ];
          buildable = if !flags.hrr then false else true;
        };
      };
    };
  }