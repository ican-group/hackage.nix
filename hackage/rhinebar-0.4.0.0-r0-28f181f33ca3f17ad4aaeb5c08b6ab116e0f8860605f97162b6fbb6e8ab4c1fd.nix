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
      identifier = { name = "rhinebar"; version = "0.4.0.0"; };
      license = "EUPL-1.2";
      copyright = "";
      maintainer = "Marc Jakobi <marc@jakobi.dev>";
      author = "Marc Jakobi";
      homepage = "https://river-rhine.mrcjkb.dev";
      url = "";
      synopsis = "A native status bar for river-rhine";
      description = "A <https://www.frprhine.org/ rhine>-driven status bar for\n<https://tangled.org/mrcjkb.tngl.sh/river-rhine river-rhine>, rendering its status file\non per-output layer-shell surfaces.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."cairo" or (errorHandler.buildDepError "cairo"))
          (hsPkgs."colour" or (errorHandler.buildDepError "colour"))
          (hsPkgs."composition-extra" or (errorHandler.buildDepError "composition-extra"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
          (hsPkgs."dbus" or (errorHandler.buildDepError "dbus"))
          (hsPkgs."dimensional" or (errorHandler.buildDepError "dimensional"))
          (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
          (hsPkgs."effectful-wayland" or (errorHandler.buildDepError "effectful-wayland"))
          (hsPkgs."extra" or (errorHandler.buildDepError "extra"))
          (hsPkgs."http-client-effectful" or (errorHandler.buildDepError "http-client-effectful"))
          (hsPkgs."http-client-tls" or (errorHandler.buildDepError "http-client-tls"))
          (hsPkgs."monad-time-effectful" or (errorHandler.buildDepError "monad-time-effectful"))
          (hsPkgs."network-effectful" or (errorHandler.buildDepError "network-effectful"))
          (hsPkgs."pango" or (errorHandler.buildDepError "pango"))
          (hsPkgs."rhine" or (errorHandler.buildDepError "rhine"))
          (hsPkgs."river-bindings" or (errorHandler.buildDepError "river-bindings"))
          (hsPkgs."river-rhine" or (errorHandler.buildDepError "river-rhine"))
          (hsPkgs."scientific" or (errorHandler.buildDepError "scientific"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
        ] ++ pkgs.lib.optionals (flags.recompile) [
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
        ];
        buildable = true;
      };
      exes = {
        "rhinebar" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."optparse-applicative" or (errorHandler.buildDepError "optparse-applicative"))
            (hsPkgs."rhinebar" or (errorHandler.buildDepError "rhinebar"))
          ] ++ pkgs.lib.optional (flags.recompile) (hsPkgs."directory" or (errorHandler.buildDepError "directory"));
          buildable = true;
        };
      };
      tests = {
        "rhinebar-test" = {
          depends = [
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."dimensional" or (errorHandler.buildDepError "dimensional"))
            (hsPkgs."effectful" or (errorHandler.buildDepError "effectful"))
            (hsPkgs."extra" or (errorHandler.buildDepError "extra"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."rhinebar" or (errorHandler.buildDepError "rhinebar"))
            (hsPkgs."river-bindings" or (errorHandler.buildDepError "river-bindings"))
            (hsPkgs."river-rhine" or (errorHandler.buildDepError "river-rhine"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."tasty-quickcheck" or (errorHandler.buildDepError "tasty-quickcheck"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          build-tools = pkgs.lib.optional (!flags.no-build-tool-depends) (hsPkgs.pkgsBuildBuild.tasty-discover.components.exes.tasty-discover or (pkgs.pkgsBuildBuild.tasty-discover or (errorHandler.buildToolDepError "tasty-discover:tasty-discover")));
          buildable = true;
        };
      };
    };
  }