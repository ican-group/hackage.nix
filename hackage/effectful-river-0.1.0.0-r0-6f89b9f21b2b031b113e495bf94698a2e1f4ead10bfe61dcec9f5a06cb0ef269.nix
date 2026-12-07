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
      specVersion = "3.0";
      identifier = { name = "effectful-river"; version = "0.1.0.0"; };
      license = "EUPL-1.2";
      copyright = "";
      maintainer = "Marc Jakobi <marc@jakobi.dev>";
      author = "Marc Jakobi";
      homepage = "https://river-rhine.mrcjkb.dev";
      url = "";
      synopsis = "Effectful interface to the river window management protocol";
      description = "The river window management protocol as an\n<https://hackage.haskell.org/package/effectful effectful> effect, with an\ninterpreter over\n<https://hackage.haskell.org/package/river-bindings river-bindings> and a\nscripted interpreter for tests.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
          (hsPkgs."effectful-wayland" or (errorHandler.buildDepError "effectful-wayland"))
          (hsPkgs."otel-effectful" or (errorHandler.buildDepError "otel-effectful"))
          (hsPkgs."river-bindings" or (errorHandler.buildDepError "river-bindings"))
          (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."wayland-client" or (errorHandler.buildDepError "wayland-client"))
        ];
        buildable = true;
      };
      tests = {
        "effectful-river-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
            (hsPkgs."effectful-river" or (errorHandler.buildDepError "effectful-river"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
          ];
          buildable = true;
        };
      };
    };
  }