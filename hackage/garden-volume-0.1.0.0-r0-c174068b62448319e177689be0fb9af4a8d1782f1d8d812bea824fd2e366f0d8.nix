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
      identifier = { name = "garden-volume"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "2026 Justas Arbatauskis";
      maintainer = "info@kokybiskasvetaine.lt";
      author = "Justas Arbatauskis";
      homepage = "https://sodybai.lt/";
      url = "";
      synopsis = "Soil, compost and mulch volume for raised beds and pots";
      description = "Litres of soil for rectangular and round raised beds and for straight or\ntapered pots, the number of bags to buy, and the area that a volume of\nmulch covers at a given depth.";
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
            (hsPkgs."garden-volume" or (errorHandler.buildDepError "garden-volume"))
          ];
          buildable = true;
        };
      };
    };
  }