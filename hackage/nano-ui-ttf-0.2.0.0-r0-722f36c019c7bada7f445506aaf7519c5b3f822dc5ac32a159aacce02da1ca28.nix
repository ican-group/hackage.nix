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
      identifier = { name = "nano-ui-ttf"; version = "0.2.0.0"; };
      license = "MIT AND OFL-1.1";
      copyright = "";
      maintainer = "zacharyachurchill@gmail.com";
      author = "goolord";
      homepage = "https://github.com/goolord/nano-ui";
      url = "";
      synopsis = "Shared SDL3_ttf shaping, glyph atlas, and font cache for nano-ui";
      description = "Internal shared TrueType shaping, glyph atlas bookkeeping, font caching,\nand bundled Inter font used by nano-ui-sdl and nano-ui-sdl-web.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."file-embed" or (errorHandler.buildDepError "file-embed"))
          (hsPkgs."nano-ui" or (errorHandler.buildDepError "nano-ui"))
          (hsPkgs."primitive" or (errorHandler.buildDepError "primitive"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
        ];
        pkgconfig = pkgs.lib.optionals (flags.sdl) [
          (pkgconfPkgs."sdl3" or (errorHandler.pkgConfDepError "sdl3"))
          (pkgconfPkgs."sdl3-ttf" or (errorHandler.pkgConfDepError "sdl3-ttf"))
        ];
        build-tools = [
          (hsPkgs.pkgsBuildBuild.hsc2hs.components.exes.hsc2hs or (pkgs.pkgsBuildBuild.hsc2hs or (errorHandler.buildToolDepError "hsc2hs:hsc2hs")))
        ];
        buildable = if !flags.sdl then false else true;
      };
    };
  }