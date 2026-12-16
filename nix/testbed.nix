{
  "0.2.0" = {
    sha256 = "15256e9ca3844acb97ba8b701140f691e06a29e94795f6001f404b34ee149880";
    revisions = {
      r0 = {
        nix = import ../hackage/testbed-0.2.0-r0-7d311118f45b7ea168a61461cb67a3ffa0c7f25a385cda8b4351806c00fbf3c6.nix;
        revNum = 0;
        sha256 = "7d311118f45b7ea168a61461cb67a3ffa0c7f25a385cda8b4351806c00fbf3c6";
      };
      default = "r0";
    };
  };
  "0.3.0" = {
    sha256 = "9179ca83b6d5d850f5ff33134b6f6669b47e4112a2c72218f6dddceeb0118cfd";
    revisions = {
      r0 = {
        nix = import ../hackage/testbed-0.3.0-r0-59c1b8a7736352414bf25c4f94247062344ff4522ba28630634ed1e8f5cacb07.nix;
        revNum = 0;
        sha256 = "59c1b8a7736352414bf25c4f94247062344ff4522ba28630634ed1e8f5cacb07";
      };
      default = "r0";
    };
  };
}