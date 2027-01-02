{
  "0.1.0.0" = {
    sha256 = "40e057942fe0de9d37747d57093da367e6e98a7a0efed202d548d98b0dbe1f53";
    revisions = {
      r0 = {
        nix = import ../hackage/vulkan-utils-spirv-0.1.0.0-r0-b235534a37e1ae7e935103a86b8839d38d7b97126cae91bab6c8ec14d40d99d9.nix;
        revNum = 0;
        sha256 = "b235534a37e1ae7e935103a86b8839d38d7b97126cae91bab6c8ec14d40d99d9";
      };
      default = "r0";
    };
  };
  "0.2.0.0" = {
    sha256 = "e9b5e29fd4c98a35705809a9597f037537a7b8e3e3f44ad5f2eab01272a2dd7d";
    revisions = {
      r0 = {
        nix = import ../hackage/vulkan-utils-spirv-0.2.0.0-r0-ef45f5556dd534078453fad3e50457e386d92d17445d3100330d5737cab047ce.nix;
        revNum = 0;
        sha256 = "ef45f5556dd534078453fad3e50457e386d92d17445d3100330d5737cab047ce";
      };
      r1 = {
        nix = import ../hackage/vulkan-utils-spirv-0.2.0.0-r1-299cc8dcf19cd5fcf0852b3c96bf50adb1cda35153363cbf62554048074fa565.nix;
        revNum = 1;
        sha256 = "299cc8dcf19cd5fcf0852b3c96bf50adb1cda35153363cbf62554048074fa565";
      };
      default = "r1";
    };
  };
}