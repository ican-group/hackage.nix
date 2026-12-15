{
  "2.0" = {
    sha256 = "9789bd1f8affb9b12c48b210c9d9f6971c2955d2052ee7af47e0a639d960a5fa";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-chime-sdk-voice-2.0-r0-01f8c304cd3c27f4e9e564f3598dddb17e0bfa10c2a387156783dbb5b3cfe5b8.nix;
        revNum = 0;
        sha256 = "01f8c304cd3c27f4e9e564f3598dddb17e0bfa10c2a387156783dbb5b3cfe5b8";
      };
      r1 = {
        nix = import ../hackage/amazonka-chime-sdk-voice-2.0-r1-11f70e5c0c2ee37fc47e16cde6d59b282ed18c01199098a4a632e5d07840cb4c.nix;
        revNum = 1;
        sha256 = "11f70e5c0c2ee37fc47e16cde6d59b282ed18c01199098a4a632e5d07840cb4c";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "801dc888b2007e2797fe4154e6c3348a917c6e183c2d016cc8650d73f9369bee";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-chime-sdk-voice-2.1-r0-1dfda5717b01d897805ef9a898ef2a06ae09bf7c7a51b73e9ef68b07c8ac54c6.nix;
        revNum = 0;
        sha256 = "1dfda5717b01d897805ef9a898ef2a06ae09bf7c7a51b73e9ef68b07c8ac54c6";
      };
      default = "r0";
    };
  };
}