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
    flags = { tests = false; };
    package = {
      specVersion = "1.12";
      identifier = { name = "spirv-reflect-ffi"; version = "0.4.2"; };
      license = "BSD-3-Clause";
      copyright = "2022 IC Rainbow";
      maintainer = "ic.rbow@gmail.com";
      author = "IC Rainbow";
      homepage = "";
      url = "";
      synopsis = "C-library loader for spirv-reflect tool.";
      description = "";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."spirv-enum" or (errorHandler.buildDepError "spirv-enum"))
          (hsPkgs."spirv-reflect-types" or (errorHandler.buildDepError "spirv-reflect-types"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          (hsPkgs."vector-algorithms" or (errorHandler.buildDepError "vector-algorithms"))
        ];
        build-tools = [
          (hsPkgs.pkgsBuildBuild.c2hs.components.exes.c2hs or (pkgs.pkgsBuildBuild.c2hs or (errorHandler.buildToolDepError "c2hs:c2hs")))
        ];
        buildable = true;
      };
      tests = {
        "spirv-reflect-yaml-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."spirv-reflect-ffi" or (errorHandler.buildDepError "spirv-reflect-ffi"))
            (hsPkgs."spirv-reflect-types" or (errorHandler.buildDepError "spirv-reflect-types"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = if !flags.tests then false else true;
        };
      };
    };
  }