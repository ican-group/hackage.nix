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
      specVersion = "3.8";
      identifier = { name = "hasskey"; version = "1.1.0.1"; };
      license = "Apache-2.0";
      copyright = "";
      maintainer = "tokunaga@jocarium.productions";
      author = "tokunaga";
      homepage = "";
      url = "";
      synopsis = "Phone passkeys for native Haskell programs, without a browser or a domain";
      description = "Register and authenticate passkeys on a phone from a native program:\nQR code, BLE proximity, the standard FIDO tunnel service, Noise KNpsk0\nand CTAP2 (FIDO Proximity Exchange Protocol / hybrid transport), with\nevery response verified in Haskell. Needs no browser, no web server and\nno domain: relying-party IDs default to a persistent local realm under\nthe reserved name @hasskey.invalid@. BLE scanning is implemented for\nWindows and for Linux (BlueZ over D-Bus, needs @gio-2.0@); build\nprograms with @-threaded@.";
      buildType = "Custom";
      setup-depends = [
        (hsPkgs.pkgsBuildBuild.base or (pkgs.pkgsBuildBuild.base or (errorHandler.setupDepError "base")))
        (hsPkgs.pkgsBuildBuild.Cabal or (pkgs.pkgsBuildBuild.Cabal or (errorHandler.setupDepError "Cabal")))
        (hsPkgs.pkgsBuildBuild.directory or (pkgs.pkgsBuildBuild.directory or (errorHandler.setupDepError "directory")))
        (hsPkgs.pkgsBuildBuild.filepath or (pkgs.pkgsBuildBuild.filepath or (errorHandler.setupDepError "filepath")))
      ];
    };
    components = {
      "library" = {
        depends = ([
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."cborg" or (errorHandler.buildDepError "cborg"))
          (hsPkgs."crypton" or (errorHandler.buildDepError "crypton"))
          (hsPkgs."crypton-connection" or (errorHandler.buildDepError "crypton-connection"))
          (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
          (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
          (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
          (hsPkgs."ram" or (errorHandler.buildDepError "ram"))
          (hsPkgs."qrcode-core" or (errorHandler.buildDepError "qrcode-core"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."websockets" or (errorHandler.buildDepError "websockets"))
        ] ++ pkgs.lib.optionals (system.isWindows) [
          (hsPkgs."Win32" or (errorHandler.buildDepError "Win32"))
          (hsPkgs."system-cxx-std-lib" or (errorHandler.buildDepError "system-cxx-std-lib"))
        ]) ++ pkgs.lib.optional (!system.isWindows) (hsPkgs."unix" or (errorHandler.buildDepError "unix"));
        libs = pkgs.lib.optional (system.isWindows) (pkgs."WindowsApp" or (errorHandler.sysDepError "WindowsApp"));
        pkgconfig = pkgs.lib.optional (system.isLinux) (pkgconfPkgs."gio-2.0" or (errorHandler.pkgConfDepError "gio-2.0"));
        buildable = true;
      };
      exes = {
        "hasskey-demo" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."hasskey" or (errorHandler.buildDepError "hasskey"))
            (hsPkgs."crypton" or (errorHandler.buildDepError "crypton"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."ram" or (errorHandler.buildDepError "ram"))
          ];
          buildable = true;
        };
      };
      tests = {
        "hasskey-test" = {
          depends = ([
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."binary" or (errorHandler.buildDepError "binary"))
            (hsPkgs."cborg" or (errorHandler.buildDepError "cborg"))
            (hsPkgs."crypton" or (errorHandler.buildDepError "crypton"))
            (hsPkgs."crypton-connection" or (errorHandler.buildDepError "crypton-connection"))
            (hsPkgs."data-default" or (errorHandler.buildDepError "data-default"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."ram" or (errorHandler.buildDepError "ram"))
            (hsPkgs."qrcode-core" or (errorHandler.buildDepError "qrcode-core"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."websockets" or (errorHandler.buildDepError "websockets"))
          ] ++ pkgs.lib.optionals (system.isWindows) [
            (hsPkgs."Win32" or (errorHandler.buildDepError "Win32"))
            (hsPkgs."system-cxx-std-lib" or (errorHandler.buildDepError "system-cxx-std-lib"))
          ]) ++ pkgs.lib.optional (!system.isWindows) (hsPkgs."unix" or (errorHandler.buildDepError "unix"));
          libs = pkgs.lib.optional (system.isWindows) (pkgs."WindowsApp" or (errorHandler.sysDepError "WindowsApp"));
          pkgconfig = pkgs.lib.optional (system.isLinux) (pkgconfPkgs."gio-2.0" or (errorHandler.pkgConfDepError "gio-2.0"));
          buildable = true;
        };
      };
    };
  }