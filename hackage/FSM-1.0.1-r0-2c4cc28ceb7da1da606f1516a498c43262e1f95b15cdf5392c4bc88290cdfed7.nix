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
      identifier = { name = "FSM"; version = "1.0.1"; };
      license = "BSD-3-Clause";
      copyright = "2020 Pablo Domínguez Balbás";
      maintainer = "Pablo Domínguez Balbás <pabdombal@alum.us.es>";
      author = "Pablo Domínguez Balbás";
      homepage = "https://github.com/Pablo-Dominguez/my-stack-fsm-package#readme";
      url = "";
      synopsis = "CTL model checking over finite state machines";
      description = "Please see the README on GitHub at <https://github.com/Pablo-Dominguez/my-stack-fsm-package#readme>";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."matrix" or (errorHandler.buildDepError "matrix"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        buildable = true;
      };
      exes = {
        "FSM-example" = {
          depends = [
            (hsPkgs."FSM" or (errorHandler.buildDepError "FSM"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."matrix" or (errorHandler.buildDepError "matrix"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
      tests = {
        "FSM-test" = {
          depends = [
            (hsPkgs."FSM" or (errorHandler.buildDepError "FSM"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."matrix" or (errorHandler.buildDepError "matrix"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = true;
        };
      };
    };
  }