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
      specVersion = "3.8";
      identifier = { name = "haraglide"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "2026 tokunaga";
      maintainer = "tokunaga@jocarium.productions";
      author = "tokunaga";
      homepage = "";
      url = "";
      synopsis = "Compile-time typed i18n messages from JSON, without committed generated code";
      description = "Haraglide turns per-locale JSON message definitions into typed Haskell\nmessage functions at compile time via Template Haskell. Generated code is\na build artifact only, missing translations and placeholder mismatches are\ncompile-time errors, locales are explicit values resolved once by the\ncaller, and each locale lives in its own module so unused locales never\nreach the binary.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."template-haskell" or (errorHandler.buildDepError "template-haskell"))
        ];
        buildable = true;
      };
      exes = {
        "haraglide-example" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."haraglide" or (errorHandler.buildDepError "haraglide"))
          ];
          buildable = true;
        };
      };
      tests = {
        "haraglide-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."haraglide" or (errorHandler.buildDepError "haraglide"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "haraglide-bench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."haraglide" or (errorHandler.buildDepError "haraglide"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          ];
          buildable = true;
        };
      };
    };
  }