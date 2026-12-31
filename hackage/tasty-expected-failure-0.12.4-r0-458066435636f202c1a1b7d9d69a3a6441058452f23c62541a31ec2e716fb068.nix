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
      specVersion = "1.10";
      identifier = { name = "tasty-expected-failure"; version = "0.12.4"; };
      license = "MIT";
      copyright = "2015 Joachim Breitner";
      maintainer = "mail@joachim-breitner.de";
      author = "Joachim Breitner";
      homepage = "http://github.com/nomeata/tasty-expected-failure";
      url = "";
      synopsis = "Mark tasty tests as failure expected";
      description = "With the function 'Test.Tasty.ExpectedFailure.expectFail' in the provided module\n\"Test.Tasty.ExpectedFailure\", you can mark that you expect test cases to fail,\nand not to pass.\n\nThis can for example be used for test-driven development: create the tests,\nmark them with 'Test.Tasty.ExpectedFailure.expectFail', and you can still push\nto the main branch, without your continuous integration branch failing.\n\nOnce someone implements the feature or fixes the bug (maybe unknowingly), the\ntest suite will tell him so, due to the now unexpectedly passing test, and he\ncan remove the 'Test.Tasty.ExpectedFailure.expectFail' marker.\n\nThe module also provides 'Test.Tasty.ExpectedFailure.ignoreTest' to avoid\nrunning a test. Both functions are implemented via the more general\n'Test.Tasty.ExpectedFailure.wrapTest', which is also provided.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
        ] ++ pkgs.lib.optional (!system.isX86_64 && !system.isAarch64 && !system.isPpc64le && !system.isPpc64 && !system.isS390x && !system.isRiscv64 && !system.isLoongarch64) (hsPkgs."unbounded-delays" or (errorHandler.buildDepError "unbounded-delays"));
        buildable = true;
      };
      tests = {
        "expected-fail-tests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tasty-golden" or (errorHandler.buildDepError "tasty-golden"))
            (hsPkgs."tasty-expected-failure" or (errorHandler.buildDepError "tasty-expected-failure"))
          ];
          buildable = true;
        };
        "expected-fail-hh-tests" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."hedgehog" or (errorHandler.buildDepError "hedgehog"))
            (hsPkgs."monad-control" or (errorHandler.buildDepError "monad-control"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hedgehog" or (errorHandler.buildDepError "tasty-hedgehog"))
            (hsPkgs."tasty-expected-failure" or (errorHandler.buildDepError "tasty-expected-failure"))
          ];
          buildable = true;
        };
      };
    };
  }