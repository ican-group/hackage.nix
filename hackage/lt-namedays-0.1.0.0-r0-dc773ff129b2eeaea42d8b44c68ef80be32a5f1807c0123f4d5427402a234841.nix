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
      identifier = { name = "lt-namedays"; version = "0.1.0.0"; };
      license = "BSD-3-Clause AND CC-BY-SA-4.0";
      copyright = "2026 Justas Arbatauskis";
      maintainer = "info@kokybiskasvetaine.lt";
      author = "Justas Arbatauskis";
      homepage = "https://dovanasuvardu.lt/";
      url = "";
      synopsis = "Lithuanian name-day calendar";
      description = "Names celebrated on each day of the year in Lithuania, and the days on which\na name is celebrated: 2381 different names. The list of names comes from the\nLithuanian Wikipedia and is licensed under CC BY-SA 4.0.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
        ];
        buildable = true;
      };
      tests = {
        "test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."lt-namedays" or (errorHandler.buildDepError "lt-namedays"))
          ];
          buildable = true;
        };
      };
    };
  }