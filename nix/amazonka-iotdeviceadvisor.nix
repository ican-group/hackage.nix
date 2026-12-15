{
  "2.0" = {
    sha256 = "e55e97ed7ca01e3f9519ca1413f09e2627f9730c026235b6cbd15ce7fd5e9e76";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iotdeviceadvisor-2.0-r0-62c960b40a76d717fd6c670e487199f1128a6fe243d5fd27ea09e3b69b187ea9.nix;
        revNum = 0;
        sha256 = "62c960b40a76d717fd6c670e487199f1128a6fe243d5fd27ea09e3b69b187ea9";
      };
      r1 = {
        nix = import ../hackage/amazonka-iotdeviceadvisor-2.0-r1-a2f8c0bbad61ed643d9536e86a2e0fd0db2e48da71eec0f67b1dbaa3c0211638.nix;
        revNum = 1;
        sha256 = "a2f8c0bbad61ed643d9536e86a2e0fd0db2e48da71eec0f67b1dbaa3c0211638";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "57519a3039113fd4ab7f070c17814818039c4844faf0fd47244310de373bc8b1";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-iotdeviceadvisor-2.1-r0-213054323eb111b7ac7c9081ba0a4b24d8c483e173ad673b20e0f6f14fbe6606.nix;
        revNum = 0;
        sha256 = "213054323eb111b7ac7c9081ba0a4b24d8c483e173ad673b20e0f6f14fbe6606";
      };
      default = "r0";
    };
  };
}