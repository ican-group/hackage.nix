{
  "2.0" = {
    sha256 = "5b4eb9ba800f27f210ca002e74e8dc0788524f24d0b05142593c2305bad7789a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-rolesanywhere-2.0-r0-5e253e508777b79f92ee61c8db6d07e1e7c42460ccbc671edde1eb73ec641e1a.nix;
        revNum = 0;
        sha256 = "5e253e508777b79f92ee61c8db6d07e1e7c42460ccbc671edde1eb73ec641e1a";
      };
      r1 = {
        nix = import ../hackage/amazonka-rolesanywhere-2.0-r1-a368596f2f1b7f01a7afdccdc0463534a75973b9723fb9464c371768c1446c27.nix;
        revNum = 1;
        sha256 = "a368596f2f1b7f01a7afdccdc0463534a75973b9723fb9464c371768c1446c27";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "e3125c83b56ba2c495573df7f215450c09982bf6be4713ee6286782e43a3bb7a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-rolesanywhere-2.1-r0-18dff567241589aaf748a3863706e4731da45f5e0f06af58859cdc8893ecd807.nix;
        revNum = 0;
        sha256 = "18dff567241589aaf748a3863706e4731da45f5e0f06af58859cdc8893ecd807";
      };
      default = "r0";
    };
  };
}