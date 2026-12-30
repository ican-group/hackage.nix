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
    flags = { hidraw = false; plugins = false; latency = true; };
    package = {
      specVersion = "2.4";
      identifier = { name = "powerdeck"; version = "0.1.5.0"; };
      license = "MIT";
      copyright = "";
      maintainer = "fred.mitchell@atomlogik.de";
      author = "Fred Mitchell";
      homepage = "https://github.com/flajann2/powerdeck";
      url = "";
      synopsis = "Drive Elgato Stream Decks, with animated WebP and GIF keys";
      description = "PowerDeck puts pages of buttons on an Elgato Stream Deck, under Linux. Keys can\nhave animated WebP and GIF pictures, labels, several states, and commands to\nrun. This package has the window, @powerdeck-ui@, a command for the terminal,\n@powerdeck@, and a library to drive decks from Haskell, starting at\n\"PowerDeck\".";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."JuicyPixels" or (errorHandler.buildDepError "JuicyPixels"))
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."async" or (errorHandler.buildDepError "async"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."process" or (errorHandler.buildDepError "process"))
          (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
          (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          (hsPkgs."network" or (errorHandler.buildDepError "network"))
          (hsPkgs."array" or (errorHandler.buildDepError "array"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."zlib" or (errorHandler.buildDepError "zlib"))
        ] ++ pkgs.lib.optionals (flags.plugins) [
          (hsPkgs."postillon" or (errorHandler.buildDepError "postillon"))
          (hsPkgs."serialise" or (errorHandler.buildDepError "serialise"))
        ];
        pkgconfig = [
          (pkgconfPkgs."libwebp" or (errorHandler.pkgConfDepError "libwebp"))
          (pkgconfPkgs."libwebpdemux" or (errorHandler.pkgConfDepError "libwebpdemux"))
          (pkgconfPkgs."librsvg-2.0" or (errorHandler.pkgConfDepError "librsvg-2.0"))
          (pkgconfPkgs."pangocairo" or (errorHandler.pkgConfDepError "pangocairo"))
          (pkgconfPkgs."pangoft2" or (errorHandler.pkgConfDepError "pangoft2"))
          (pkgconfPkgs."fontconfig" or (errorHandler.pkgConfDepError "fontconfig"))
          (pkgconfPkgs."freetype2" or (errorHandler.pkgConfDepError "freetype2"))
          (pkgconfPkgs."wayland-client" or (errorHandler.pkgConfDepError "wayland-client"))
          (pkgconfPkgs."xkbcommon" or (errorHandler.pkgConfDepError "xkbcommon"))
        ] ++ (if flags.hidraw
          then [
            (pkgconfPkgs."hidapi-hidraw" or (errorHandler.pkgConfDepError "hidapi-hidraw"))
          ]
          else [
            (pkgconfPkgs."hidapi-libusb" or (errorHandler.pkgConfDepError "hidapi-libusb"))
          ]);
        buildable = true;
      };
      exes = {
        "powerdeck" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."JuicyPixels" or (errorHandler.buildDepError "JuicyPixels"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
            (hsPkgs."powerdeck" or (errorHandler.buildDepError "powerdeck"))
          ];
          buildable = true;
        };
        "powerdeck-ui" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."JuicyPixels" or (errorHandler.buildDepError "JuicyPixels"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
            (hsPkgs."powerdeck" or (errorHandler.buildDepError "powerdeck"))
          ];
          pkgconfig = [
            (pkgconfPkgs."gtk4" or (errorHandler.pkgConfDepError "gtk4"))
          ];
          buildable = true;
        };
        "powerdeck-example-plugin" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."JuicyPixels" or (errorHandler.buildDepError "JuicyPixels"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ] ++ pkgs.lib.optionals (flags.plugins) [
            (hsPkgs."powerdeck" or (errorHandler.buildDepError "powerdeck"))
            (hsPkgs."postillon" or (errorHandler.buildDepError "postillon"))
          ];
          buildable = if flags.plugins then true else false;
        };
      };
      tests = {
        "spec" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."JuicyPixels" or (errorHandler.buildDepError "JuicyPixels"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
            (hsPkgs."powerdeck" or (errorHandler.buildDepError "powerdeck"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
          ];
          buildable = true;
        };
        "typing" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."JuicyPixels" or (errorHandler.buildDepError "JuicyPixels"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
            (hsPkgs."powerdeck" or (errorHandler.buildDepError "powerdeck"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
          ];
          pkgconfig = [
            (pkgconfPkgs."wayland-server" or (errorHandler.pkgConfDepError "wayland-server"))
            (pkgconfPkgs."xkbcommon" or (errorHandler.pkgConfDepError "xkbcommon"))
          ];
          buildable = true;
        };
        "plugins" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."JuicyPixels" or (errorHandler.buildDepError "JuicyPixels"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."process" or (errorHandler.buildDepError "process"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
            (hsPkgs."vector" or (errorHandler.buildDepError "vector"))
          ] ++ pkgs.lib.optionals (flags.plugins) [
            (hsPkgs."powerdeck" or (errorHandler.buildDepError "powerdeck"))
            (hsPkgs."postillon" or (errorHandler.buildDepError "postillon"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
          ];
          buildable = if flags.plugins then true else false;
        };
      };
    };
  }