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
    flags = { no-build-tool-depends = false; };
    package = {
      specVersion = "3.0";
      identifier = { name = "janus"; version = "2026.12.30"; };
      license = "EUPL-1.2";
      copyright = "";
      maintainer = "Marc Jakobi <marc@jakobi.dev>";
      author = "Marc Jakobi";
      homepage = "https://river-rhine.mrcjkb.dev";
      url = "";
      synopsis = "A Wayland login manager";
      description = "A login manager for Wayland sessions driven by greetd and cage.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."cairo" or (errorHandler.buildDepError "cairo"))
          (hsPkgs."casing" or (errorHandler.buildDepError "casing"))
          (hsPkgs."colour" or (errorHandler.buildDepError "colour"))
          (hsPkgs."composition-extra" or (errorHandler.buildDepError "composition-extra"))
          (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
          (hsPkgs."dhall" or (errorHandler.buildDepError "dhall"))
          (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
          (hsPkgs."effectful-wayland" or (errorHandler.buildDepError "effectful-wayland"))
          (hsPkgs."extra" or (errorHandler.buildDepError "extra"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."log-effectful" or (errorHandler.buildDepError "log-effectful"))
          (hsPkgs."monad-time-effectful" or (errorHandler.buildDepError "monad-time-effectful"))
          (hsPkgs."network-effectful" or (errorHandler.buildDepError "network-effectful"))
          (hsPkgs."pango" or (errorHandler.buildDepError "pango"))
          (hsPkgs."rhine" or (errorHandler.buildDepError "rhine"))
          (hsPkgs."shellwords" or (errorHandler.buildDepError "shellwords"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
        ];
        pkgconfig = [
          (pkgconfPkgs."xkbcommon" or (errorHandler.pkgConfDepError "xkbcommon"))
        ];
        buildable = true;
      };
      exes = {
        "janus" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
            (hsPkgs."effectful-wayland" or (errorHandler.buildDepError "effectful-wayland"))
            (hsPkgs."janus" or (errorHandler.buildDepError "janus"))
            (hsPkgs."log-base" or (errorHandler.buildDepError "log-base"))
            (hsPkgs."log-effectful" or (errorHandler.buildDepError "log-effectful"))
            (hsPkgs."monad-time-effectful" or (errorHandler.buildDepError "monad-time-effectful"))
            (hsPkgs."network-effectful" or (errorHandler.buildDepError "network-effectful"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = true;
        };
      };
      tests = {
        "janus-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
            (hsPkgs."janus" or (errorHandler.buildDepError "janus"))
            (hsPkgs."log-effectful" or (errorHandler.buildDepError "log-effectful"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."temporary" or (errorHandler.buildDepError "temporary"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          build-tools = pkgs.lib.optional (!flags.no-build-tool-depends) (hsPkgs.pkgsBuildBuild.tasty-discover.components.exes.tasty-discover or (pkgs.pkgsBuildBuild.tasty-discover or (errorHandler.buildToolDepError "tasty-discover:tasty-discover")));
          buildable = true;
        };
      };
    };
  }