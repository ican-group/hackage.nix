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
    flags = { no-build-tool-depends = false; recompile = false; };
    package = {
      specVersion = "3.0";
      identifier = { name = "river-rhine"; version = "0.7.0.0"; };
      license = "EUPL-1.2";
      copyright = "";
      maintainer = "Marc Jakobi <marc@jakobi.dev>";
      author = "Marc Jakobi";
      homepage = "https://river-rhine.mrcjkb.dev";
      url = "";
      synopsis = "Tiling window manager for the river Wayland compositor, built with rhine";
      description = "river-rhine implements the river-window-management-v1 protocol and provides\nthe window management policy for the\n<https://codeberg.org/river/river river> Wayland compositor.\n\nIts architecture is built on\n<https://hackage.haskell.org/package/effectful effectful> and\n<https://www.frprhine.org/ rhine>.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."colour" or (errorHandler.buildDepError "colour"))
          (hsPkgs."composition-extra" or (errorHandler.buildDepError "composition-extra"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
          (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
          (hsPkgs."effectful-river" or (errorHandler.buildDepError "effectful-river"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."log-base" or (errorHandler.buildDepError "log-base"))
          (hsPkgs."log-effectful" or (errorHandler.buildDepError "log-effectful"))
          (hsPkgs."monad-time-effectful" or (errorHandler.buildDepError "monad-time-effectful"))
          (hsPkgs."network-effectful" or (errorHandler.buildDepError "network-effectful"))
          (hsPkgs."process" or (errorHandler.buildDepError "process"))
          (hsPkgs."rhine" or (errorHandler.buildDepError "rhine"))
          (hsPkgs."river-bindings" or (errorHandler.buildDepError "river-bindings"))
          (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."wayland-client" or (errorHandler.buildDepError "wayland-client"))
        ] ++ pkgs.lib.optional (flags.recompile) (hsPkgs."unix" or (errorHandler.buildDepError "unix"));
        buildable = true;
      };
      exes = {
        "river-rhine" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."river-rhine" or (errorHandler.buildDepError "river-rhine"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ] ++ pkgs.lib.optional (flags.recompile) (hsPkgs."directory" or (errorHandler.buildDepError "directory"));
          buildable = true;
        };
        "rhinectl" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
            (hsPkgs."network-effectful" or (errorHandler.buildDepError "network-effectful"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."river-bindings" or (errorHandler.buildDepError "river-bindings"))
            (hsPkgs."river-rhine" or (errorHandler.buildDepError "river-rhine"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
      tests = {
        "river-rhine-policy-test" = {
          depends = [
            (hsPkgs."automaton" or (errorHandler.buildDepError "automaton"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
            (hsPkgs."effectful-river" or (errorHandler.buildDepError "effectful-river"))
            (hsPkgs."log-base" or (errorHandler.buildDepError "log-base"))
            (hsPkgs."log-effectful" or (errorHandler.buildDepError "log-effectful"))
            (hsPkgs."monad-time-effectful" or (errorHandler.buildDepError "monad-time-effectful"))
            (hsPkgs."network-effectful" or (errorHandler.buildDepError "network-effectful"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."rhine" or (errorHandler.buildDepError "rhine"))
            (hsPkgs."river-bindings" or (errorHandler.buildDepError "river-bindings"))
            (hsPkgs."river-rhine" or (errorHandler.buildDepError "river-rhine"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."transformers" or (errorHandler.buildDepError "transformers"))
          ];
          build-tools = pkgs.lib.optional (!flags.no-build-tool-depends) (hsPkgs.pkgsBuildBuild.tasty-discover.components.exes.tasty-discover or (pkgs.pkgsBuildBuild.tasty-discover or (errorHandler.buildToolDepError "tasty-discover:tasty-discover")));
          buildable = true;
        };
        "river-rhine-recompile-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."river-rhine" or (errorHandler.buildDepError "river-rhine"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
          ];
          build-tools = pkgs.lib.optional (!flags.no-build-tool-depends) (hsPkgs.pkgsBuildBuild.tasty-discover.components.exes.tasty-discover or (pkgs.pkgsBuildBuild.tasty-discover or (errorHandler.buildToolDepError "tasty-discover:tasty-discover")));
          buildable = if !flags.recompile then false else true;
        };
      };
    };
  }