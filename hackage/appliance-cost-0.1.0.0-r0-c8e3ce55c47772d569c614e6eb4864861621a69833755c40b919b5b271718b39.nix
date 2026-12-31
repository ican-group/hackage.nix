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
      identifier = { name = "appliance-cost"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "2026 Justas Arbatauskis";
      maintainer = "info@kokybiskasvetaine.lt";
      author = "Justas Arbatauskis";
      homepage = "https://buiciai.lt/";
      url = "";
      synopsis = "Running cost and payback time of household appliances";
      description = "Energy use and price per day, week, month and year from the watts on the\nlabel, the hours of use and the price of a kilowatt-hour, and the time in\nwhich a more economical appliance pays for itself.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [ (hsPkgs."base" or (errorHandler.buildDepError "base")) ];
        buildable = true;
      };
      tests = {
        "test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."appliance-cost" or (errorHandler.buildDepError "appliance-cost"))
          ];
          buildable = true;
        };
      };
    };
  }