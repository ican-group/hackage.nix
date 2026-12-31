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
    flags = { pedantic = false; };
    package = {
      specVersion = "1.12";
      identifier = { name = "overloaded-records"; version = "1.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "(c) 2014, 2017, 2024-2026 Peter Trško";
      maintainer = "peter.trsko@gmail.com";
      author = "Peter Trško";
      homepage = "https://github.com/trskop/overloaded-records#readme";
      url = "";
      synopsis = "Overloaded records and overloaded labels based on current GHC functionality.";
      description = "Overloaded records and overloaded labels based on current GHC functionality,\nnamely @OverloadedRecordDot@ and @OverloadedLabels@ language extensions.\n\nFor usage examples see \"Data.Record\" and \"Data.Label\" modules.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."tagged" or (errorHandler.buildDepError "tagged"))
        ];
        buildable = true;
      };
      tests = {
        "overloaded-records-unit-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."generic-lens" or (errorHandler.buildDepError "generic-lens"))
            (hsPkgs."overloaded-records" or (errorHandler.buildDepError "overloaded-records"))
            (hsPkgs."tagged" or (errorHandler.buildDepError "tagged"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = true;
        };
      };
    };
  }