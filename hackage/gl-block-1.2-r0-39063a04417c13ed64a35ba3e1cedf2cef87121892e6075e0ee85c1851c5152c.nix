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
      specVersion = "2.2";
      identifier = { name = "gl-block"; version = "1.2"; };
      license = "(BSD-2-Clause OR Apache-2.0)";
      copyright = "2023-2026 IC Rainbow, 2014-2019 Edward Kmett";
      maintainer = "ic.rbow@gmail.com";
      author = "IC Rainbow";
      homepage = "";
      url = "";
      synopsis = "OpenGL standard memory layouts";
      description = "";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."half" or (errorHandler.buildDepError "half"))
          (hsPkgs."ptrdiff" or (errorHandler.buildDepError "ptrdiff"))
        ];
        buildable = true;
      };
      tests = {
        "gl-block-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."gl-block" or (errorHandler.buildDepError "gl-block"))
            (hsPkgs."half" or (errorHandler.buildDepError "half"))
            (hsPkgs."ptrdiff" or (errorHandler.buildDepError "ptrdiff"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          build-tools = [
            (hsPkgs.pkgsBuildBuild.tasty-discover.components.exes.tasty-discover or (pkgs.pkgsBuildBuild.tasty-discover or (errorHandler.buildToolDepError "tasty-discover:tasty-discover")))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "gl-block-bench" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."gl-block" or (errorHandler.buildDepError "gl-block"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-bench" or (errorHandler.buildDepError "tasty-bench"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }