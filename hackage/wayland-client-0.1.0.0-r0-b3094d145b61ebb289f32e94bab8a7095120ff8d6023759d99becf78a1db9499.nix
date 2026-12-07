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
      identifier = { name = "wayland-client"; version = "0.1.0.0"; };
      license = "EUPL-1.2";
      copyright = "";
      maintainer = "Marc Jakobi <marc@jakobi.dev>";
      author = "Marc Jakobi";
      homepage = "https://river-rhine.mrcjkb.dev";
      url = "";
      synopsis = "Bindings to the Wayland client library";
      description = "Haskell bindings to libwayland-client, the client side of the Wayland display\nprotocol.";
      buildType = "Custom";
      setup-depends = [
        (hsPkgs.pkgsBuildBuild.Cabal or (pkgs.pkgsBuildBuild.Cabal or (errorHandler.setupDepError "Cabal")))
        (hsPkgs.pkgsBuildBuild.base or (pkgs.pkgsBuildBuild.base or (errorHandler.setupDepError "base")))
        (hsPkgs.pkgsBuildBuild.bytestring or (pkgs.pkgsBuildBuild.bytestring or (errorHandler.setupDepError "bytestring")))
        (hsPkgs.pkgsBuildBuild.directory or (pkgs.pkgsBuildBuild.directory or (errorHandler.setupDepError "directory")))
        (hsPkgs.pkgsBuildBuild.filepath or (pkgs.pkgsBuildBuild.filepath or (errorHandler.setupDepError "filepath")))
        (hsPkgs.pkgsBuildBuild.process or (pkgs.pkgsBuildBuild.process or (errorHandler.setupDepError "process")))
        (hsPkgs.pkgsBuildBuild.wayland-codegen or (pkgs.pkgsBuildBuild.wayland-codegen or (errorHandler.setupDepError "wayland-codegen")))
      ];
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
        ];
        pkgconfig = [
          (pkgconfPkgs."wayland-client" or (errorHandler.pkgConfDepError "wayland-client"))
          (pkgconfPkgs."xkbcommon" or (errorHandler.pkgConfDepError "xkbcommon"))
        ];
        buildable = true;
      };
      exes = {
        "bindings-spec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."wayland-client" or (errorHandler.buildDepError "wayland-client"))
          ];
          buildable = true;
        };
      };
      tests = {
        "wayland-client-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."tasty" or (errorHandler.buildDepError "tasty"))
            (hsPkgs."tasty-hunit" or (errorHandler.buildDepError "tasty-hunit"))
            (hsPkgs."wayland-client" or (errorHandler.buildDepError "wayland-client"))
          ];
          libs = [ (pkgs."pthread" or (errorHandler.sysDepError "pthread")) ];
          pkgconfig = [
            (pkgconfPkgs."wayland-server" or (errorHandler.pkgConfDepError "wayland-server"))
          ];
          buildable = true;
        };
      };
    };
  }