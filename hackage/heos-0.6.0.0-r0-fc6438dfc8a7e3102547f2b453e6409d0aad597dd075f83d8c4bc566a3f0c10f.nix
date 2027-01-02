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
      specVersion = "3.12";
      identifier = { name = "heos"; version = "0.6.0.0"; };
      license = "MIT";
      copyright = "(c) 2026 Cybervoid";
      maintainer = "cybervoid@shenshin.nl";
      author = "Cybervoid";
      homepage = "https://github.com/cybervoid0/heosd/tree/main/heos";
      url = "";
      synopsis = "Control Denon and Marantz devices over the HEOS CLI protocol";
      description = "A client for the HEOS CLI protocol, the network control protocol of\nDenon and Marantz receivers, amplifiers and speakers.\n\n* finds devices on the local network over SSDP;\n\n* keeps one long-lived connection, with heartbeats and automatic\n  reconnect;\n\n* every HEOS command is a typed Haskell value;\n\n* device events (volume, playback, queue) keep a live view of the\n  device's state;\n\n* a second connection speaks the receiver's own control protocol for\n  power.\n\nStart with the module \"Heos\": it re-exports what an application needs.\nEverything a device can be asked to do is in \"Heos.Operations\".\n\"Heos.Internal\" holds the lower layers, which may change in any version.\n\nThis is an unofficial library. HEOS, Denon and Marantz are trademarks of\ntheir owners.";
      buildType = "Simple";
    };
    components = {
      "library" = {
        depends = [
          (hsPkgs."base" or (errorHandler.buildDepError "base"))
          (hsPkgs."text" or (errorHandler.buildDepError "text"))
          (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
          (hsPkgs."network" or (errorHandler.buildDepError "network"))
          (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
          (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
          (hsPkgs."async" or (errorHandler.buildDepError "async"))
          (hsPkgs."retry" or (errorHandler.buildDepError "retry"))
          (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
          (hsPkgs."exceptions" or (errorHandler.buildDepError "exceptions"))
          (hsPkgs."time" or (errorHandler.buildDepError "time"))
          (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
          (hsPkgs."unliftio" or (errorHandler.buildDepError "unliftio"))
          (hsPkgs."iproute" or (errorHandler.buildDepError "iproute"))
        ];
        buildable = true;
      };
      tests = {
        "heos-test" = {
          depends = [
            (hsPkgs."base" or (errorHandler.buildDepError "base"))
            (hsPkgs."heos" or (errorHandler.buildDepError "heos"))
            (hsPkgs."text" or (errorHandler.buildDepError "text"))
            (hsPkgs."bytestring" or (errorHandler.buildDepError "bytestring"))
            (hsPkgs."network" or (errorHandler.buildDepError "network"))
            (hsPkgs."stm" or (errorHandler.buildDepError "stm"))
            (hsPkgs."async" or (errorHandler.buildDepError "async"))
            (hsPkgs."retry" or (errorHandler.buildDepError "retry"))
            (hsPkgs."aeson" or (errorHandler.buildDepError "aeson"))
            (hsPkgs."containers" or (errorHandler.buildDepError "containers"))
            (hsPkgs."mtl" or (errorHandler.buildDepError "mtl"))
            (hsPkgs."time" or (errorHandler.buildDepError "time"))
            (hsPkgs."hspec" or (errorHandler.buildDepError "hspec"))
            (hsPkgs."QuickCheck" or (errorHandler.buildDepError "QuickCheck"))
            (hsPkgs."directory" or (errorHandler.buildDepError "directory"))
            (hsPkgs."filepath" or (errorHandler.buildDepError "filepath"))
            (hsPkgs."unix" or (errorHandler.buildDepError "unix"))
          ];
          build-tools = [
            (hsPkgs.pkgsBuildBuild.hspec-discover.components.exes.hspec-discover or (pkgs.pkgsBuildBuild.hspec-discover or (errorHandler.buildToolDepError "hspec-discover:hspec-discover")))
          ];
          buildable = true;
        };
      };
    };
  }