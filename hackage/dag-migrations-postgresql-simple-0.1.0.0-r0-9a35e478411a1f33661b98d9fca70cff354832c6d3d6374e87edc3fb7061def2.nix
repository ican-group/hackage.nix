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
      identifier = {
        name = "dag-migrations-postgresql-simple";
        version = "0.1.0.0";
      };
      license = "MIT";
      copyright = "";
      maintainer = "Kris Nuttycombe <kris@nutty.land>";
      author = "Kris Nuttycombe";
      homepage = "https://github.com/nuttycom/dag-migrations";
      url = "";
      synopsis = "A PostgreSQL adapter for dag-migrations";
      description = "An adapter that runs dag-migrations against PostgreSQL through\npostgresql-simple. It keeps the tracking table installed_migrations,\nupgrades the table of dbmigrations in place, and holds an advisory lock\nfor the length of a run. The package includes the guide\n<https://github.com/nuttycom/dag-migrations/blob/canon/dag-migrations-postgresql-simple/docs/converting-from-dbmigrations.md docs/converting-from-dbmigrations.md>,\nwith the steps by which a project moves from dbmigrations. The adapter\nneeds PostgreSQL 9.6 or later, and is tested on PostgreSQL 13 and later.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."dag-migrations" or (errorHandler.buildDepError "dag-migrations"))
          (hsPkgs."postgresql-libpq" or (errorHandler.buildDepError "postgresql-libpq"))
          (hsPkgs."postgresql-simple" or (errorHandler.buildDepError "postgresql-simple"))
          (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
        ];
        buildable = true;
      };
      tests = {
        "dag-migrations-postgresql-simple-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."dag-migrations" or (errorHandler.buildDepError "dag-migrations"))
            (hsPkgs."dag-migrations-conformance" or (errorHandler.buildDepError "dag-migrations-conformance"))
            (hsPkgs."dag-migrations-postgresql-simple" or (errorHandler.buildDepError "dag-migrations-postgresql-simple"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."hspec-hedgehog" or (errorHandler.buildDepError "hspec-hedgehog"))
            (hsPkgs."postgresql-simple" or (errorHandler.buildDepError "postgresql-simple"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
          ];
          buildable = true;
        };
      };
    };
  }