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
      identifier = { name = "river-codegen"; version = "0.1.0.0"; };
      license = "EUPL-1.2";
      copyright = "";
      maintainer = "Marc Jakobi <marc@jakobi.dev>";
      author = "Marc Jakobi";
      homepage = "https://river-rhine.mrcjkb.dev";
      url = "";
      synopsis = "Generate Haskell bindings for the river Wayland protocols";
      description = "River-specific protocol renderer, built on wayland-codegen.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."wayland-codegen" or (errorHandler.buildDepError "wayland-codegen"))
        ];
        buildable = true;
      };
      exes = {
        "codegen" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."river-codegen" or (errorHandler.buildDepError "river-codegen"))
          ];
          buildable = true;
        };
      };
    };
  }