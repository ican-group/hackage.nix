{
  "2.0" = {
    sha256 = "5e3eb3adf402f773fe5bffecc807e464fa599b9cedb03880ef687429ed29207a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-appintegrations-2.0-r0-e6689168021811f9ae7381d42b5705163dd7848b471795668420749f66e51fbc.nix;
        revNum = 0;
        sha256 = "e6689168021811f9ae7381d42b5705163dd7848b471795668420749f66e51fbc";
      };
      r1 = {
        nix = import ../hackage/amazonka-appintegrations-2.0-r1-3fe227039ad3d900adff8fc3a805956670b483197e9620f9d22ae648a474c773.nix;
        revNum = 1;
        sha256 = "3fe227039ad3d900adff8fc3a805956670b483197e9620f9d22ae648a474c773";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "1152aeb8c4695da3a4a9d7b94787b8dfae3524c3a3a6933e7b86c625f587ef78";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-appintegrations-2.1-r0-d0774fc397bb0a26d2f721e7db358584489206756e4b4425249eb5c557059f9c.nix;
        revNum = 0;
        sha256 = "d0774fc397bb0a26d2f721e7db358584489206756e4b4425249eb5c557059f9c";
      };
      default = "r0";
    };
  };
}