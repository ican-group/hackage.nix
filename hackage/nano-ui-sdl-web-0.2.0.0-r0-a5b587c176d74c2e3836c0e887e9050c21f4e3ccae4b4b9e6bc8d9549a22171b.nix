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
    flags = { sdl = true; };
    package = {
      specVersion = "3.4";
      identifier = { name = "nano-ui-sdl-web"; version = "0.2.0.0"; };
      license = "MIT AND OFL-1.1";
      copyright = "";
      maintainer = "zacharyachurchill@gmail.com";
      author = "goolord";
      homepage = "https://github.com/goolord/nano-ui";
      url = "";
      synopsis = "Browser backend for nano-ui with SDL_ttf text and WebGL2";
      description = "Runs nano-ui views in a browser canvas. Built with GHC's WebAssembly\nbackend, it shapes and rasterises text with SDL_ttf, as nano-ui-sdl does,\nand draws with WebGL2. Requires SDL3 and SDL3_ttf (built for wasm32-wasi\nfor the browser) and pkg-config. The bundled Inter font is under the SIL\nOpen Font License 1.1.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."nano-ui" or (errorHandler.buildDepError "nano-ui"))
          (hsPkgs."nano-ui-emit" or (errorHandler.buildDepError "nano-ui-emit"))
          (hsPkgs."nano-ui-ttf" or (errorHandler.buildDepError "nano-ui-ttf"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
        ];
        pkgconfig = pkgs.lib.optionals (flags.sdl) [
          (pkgconfPkgs."sdl3" or (errorHandler.pkgConfDepError "sdl3"))
          (pkgconfPkgs."sdl3-ttf" or (errorHandler.pkgConfDepError "sdl3-ttf"))
        ];
        buildable = if !flags.sdl then false else true;
      };
      exes = {
        "nano-ui-sdl-web-demo" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."nano-ui" or (errorHandler.buildDepError "nano-ui"))
            (hsPkgs."nano-ui-sdl-web" or (errorHandler.buildDepError "nano-ui-sdl-web"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
          ];
          buildable = if !flags.sdl then false else true;
        };
      };
      tests = {
        "nano-ui-sdl-web-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."nano-ui" or (errorHandler.buildDepError "nano-ui"))
            (hsPkgs."nano-ui-sdl-web" or (errorHandler.buildDepError "nano-ui-sdl-web"))
            (hsPkgs."nano-ui-ttf" or (errorHandler.buildDepError "nano-ui-ttf"))
            (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ];
          buildable = if !flags.sdl then false else true;
        };
      };
    };
  }