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
      identifier = { name = "bernstein"; version = "0.1.0.0"; };
      license = "BSD-3-Clause";
      copyright = "";
      maintainer = "sheaf";
      author = "sheaf";
      homepage = "https://codeberg.org/sheaf/bernstein";
      url = "";
      synopsis = "Multivariate Taylor models in Bernstein form";
      description = "A toolbox for fast and correct real root isolation using Taylor models, with\npolynomials stored as tensors of coefficients in the Bernstein basis.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
          (hsPkgs."ghc-experimental" or (errorHandler.buildDepError "ghc-experimental"))
          (hsPkgs."bernstein".components.sublibs.interval or (errorHandler.buildDepError "bernstein:interval"))
          (hsPkgs."bernstein".components.sublibs.memory or (errorHandler.buildDepError "bernstein:memory"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
        ];
        buildable = true;
      };
      sublibs = {
        "interval" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."ghc-experimental" or (errorHandler.buildDepError "ghc-experimental"))
            (hsPkgs."rounded-hw" or (errorHandler.buildDepError "rounded-hw"))
          ];
          buildable = true;
        };
        "memory" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          ];
          buildable = true;
        };
        "bernstein-fortran" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."bernstein".components.sublibs.interval or (errorHandler.buildDepError "bernstein:interval"))
            (hsPkgs."bernstein".components.sublibs.memory or (errorHandler.buildDepError "bernstein:memory"))
            (hsPkgs."bernstein" or (errorHandler.buildDepError "bernstein"))
          ];
          libs = [
            (pkgs."bernstein" or (errorHandler.sysDepError "bernstein"))
            (pkgs."gfortran" or (errorHandler.sysDepError "gfortran"))
          ];
          buildable = true;
        };
      };
      tests = {
        "test-bernstein" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."bernstein".components.sublibs.interval or (errorHandler.buildDepError "bernstein:interval"))
            (hsPkgs."bernstein".components.sublibs.memory or (errorHandler.buildDepError "bernstein:memory"))
            (hsPkgs."bernstein" or (errorHandler.buildDepError "bernstein"))
            (hsPkgs."bernstein".components.sublibs.bernstein-fortran or (errorHandler.buildDepError "bernstein:bernstein-fortran"))
            (hsPkgs."code-page" or (errorHandler.buildDepError "code-page"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."falsify" or (errorHandler.buildDepError "falsify"))
            (hsPkgs."tasty-falsify" or (errorHandler.buildDepError "tasty-falsify"))
          ];
          buildable = true;
        };
      };
      benchmarks = {
        "bench-bernstein" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."bernstein".components.sublibs.interval or (errorHandler.buildDepError "bernstein:interval"))
            (hsPkgs."bernstein".components.sublibs.memory or (errorHandler.buildDepError "bernstein:memory"))
            (hsPkgs."bernstein" or (errorHandler.buildDepError "bernstein"))
            (hsPkgs."bernstein".components.sublibs.bernstein-fortran or (errorHandler.buildDepError "bernstein:bernstein-fortran"))
            (hsPkgs."code-page" or (errorHandler.buildDepError "code-page"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."deepseq" or (errorHandler.buildDepError "deepseq"))
            (hsPkgs."tasty-bench" or (errorHandler.buildDepError "tasty-bench"))
          ];
          buildable = true;
        };
      };
    };
  }