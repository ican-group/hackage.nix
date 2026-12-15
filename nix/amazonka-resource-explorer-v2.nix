{
  "2.0" = {
    sha256 = "8b23db1dec50c783062aed6493a3a6f115596afca89a138da0407627daa69b7c";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-resource-explorer-v2-2.0-r0-0581f80f9976125a08e3a58aac8f519738efd7b0af94e20b64e97b38dffb086c.nix;
        revNum = 0;
        sha256 = "0581f80f9976125a08e3a58aac8f519738efd7b0af94e20b64e97b38dffb086c";
      };
      r1 = {
        nix = import ../hackage/amazonka-resource-explorer-v2-2.0-r1-b0c900d8e71b5be3326da70f31dbb3acb3d641a71a28a7a6e4b2cf7ca38f4c67.nix;
        revNum = 1;
        sha256 = "b0c900d8e71b5be3326da70f31dbb3acb3d641a71a28a7a6e4b2cf7ca38f4c67";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "6993f444a414865117e9b494f00d5a25393d53e351863a95760f05c98c055101";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-resource-explorer-v2-2.1-r0-8846db739d24cd5c12c5f110d068b920ffd35e405ee972eaac3a37128f994f93.nix;
        revNum = 0;
        sha256 = "8846db739d24cd5c12c5f110d068b920ffd35e405ee972eaac3a37128f994f93";
      };
      default = "r0";
    };
  };
}