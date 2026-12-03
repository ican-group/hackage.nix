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
      specVersion = "3.4";
      identifier = { name = "nano-ui-rgfw-bindings"; version = "0.2.0.0"; };
      license = "MIT AND Zlib";
      copyright = "";
      maintainer = "zacharyachurchill@gmail.com";
      author = "goolord";
      homepage = "https://github.com/goolord/nano-ui";
      url = "";
      synopsis = "Haskell bindings to RGFW";
      description = "Bindings to RGFW, a single-header C library for windows, input, and\nOpenGL contexts. The C source is bundled with the package, under RGFW's\nzlib licence.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
        ];
        libs = if system.isWindows
          then [
            (pkgs."gdi32" or (errorHandler.sysDepError "gdi32"))
            (pkgs."user32" or (errorHandler.sysDepError "user32"))
            (pkgs."shell32" or (errorHandler.sysDepError "shell32"))
          ]
          else pkgs.lib.optionals (!system.isOsx) [
            (pkgs."X11" or (errorHandler.sysDepError "X11"))
            (pkgs."Xcursor" or (errorHandler.sysDepError "Xcursor"))
            (pkgs."Xrandr" or (errorHandler.sysDepError "Xrandr"))
            (pkgs."Xi" or (errorHandler.sysDepError "Xi"))
          ];
        frameworks = pkgs.lib.optionals (!system.isWindows) (pkgs.lib.optionals (system.isOsx) [
          (pkgs."Cocoa" or (errorHandler.sysDepError "Cocoa"))
          (pkgs."CoreVideo" or (errorHandler.sysDepError "CoreVideo"))
          (pkgs."IOKit" or (errorHandler.sysDepError "IOKit"))
          (pkgs."OpenGL" or (errorHandler.sysDepError "OpenGL"))
        ]);
        build-tools = [
          (hsPkgs.pkgsBuildBuild.hsc2hs.components.exes.hsc2hs or (pkgs.pkgsBuildBuild.hsc2hs or (errorHandler.buildToolDepError "hsc2hs:hsc2hs")))
        ];
        buildable = true;
      };
      tests = {
        "nano-ui-rgfw-bindings-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."nano-ui-rgfw-bindings" or (errorHandler.buildDepError "nano-ui-rgfw-bindings"))
          ];
          buildable = true;
        };
      };
    };
  }