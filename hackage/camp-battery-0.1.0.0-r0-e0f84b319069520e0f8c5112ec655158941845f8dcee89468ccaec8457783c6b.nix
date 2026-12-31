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
      identifier = { name = "camp-battery"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "2026 Justas Arbatauskis";
      maintainer = "info@kokybiskasvetaine.lt";
      author = "Justas Arbatauskis";
      homepage = "https://aktyviam.lt/";
      url = "";
      synopsis = "How many days a battery runs a camping fridge, lamps and other loads";
      description = "Daily energy balance of a battery in a camp or a camper van: loads with\ntheir power and hours of use, usable capacity, losses of the inverter and\nenergy returned by a solar panel.";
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
            (hsPkgs."camp-battery" or (errorHandler.buildDepError "camp-battery"))
          ];
          buildable = true;
        };
      };
    };
  }