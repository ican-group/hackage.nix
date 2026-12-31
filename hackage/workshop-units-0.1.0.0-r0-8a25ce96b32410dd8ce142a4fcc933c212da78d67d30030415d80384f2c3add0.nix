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
      identifier = { name = "workshop-units"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "2026 Justas Arbatauskis";
      maintainer = "info@kokybiskasvetaine.lt";
      author = "Justas Arbatauskis";
      homepage = "https://dirbtuvems.lt/";
      url = "";
      synopsis = "Exact torque, pressure, air flow, power, mass and length conversion";
      description = "Unit conversion for the workshop with factors that follow from the exact\ndefinitions of the inch, the pound and standard gravity, so a @Rational@\nvalue converts without rounding. Also finds the nearest fraction of an inch\nfor a length in millimetres, together with its error.";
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
            (hsPkgs."workshop-units" or (errorHandler.buildDepError "workshop-units"))
          ];
          buildable = true;
        };
      };
    };
  }