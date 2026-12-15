{
  "2.0" = {
    sha256 = "8f8897e62ecbfd5767dece581203ab4f56b84ca499e3bda77eccf18a16b3453d";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-signer-2.0-r0-ba07390150f8e37d1f33658adaa2bcc5c098b89e39edbc69af70142b3dcdea54.nix;
        revNum = 0;
        sha256 = "ba07390150f8e37d1f33658adaa2bcc5c098b89e39edbc69af70142b3dcdea54";
      };
      r1 = {
        nix = import ../hackage/amazonka-signer-2.0-r1-f80d8889561b827c5b2c51da89b71cc6ce8c0893e63989ece0731528d0a12e48.nix;
        revNum = 1;
        sha256 = "f80d8889561b827c5b2c51da89b71cc6ce8c0893e63989ece0731528d0a12e48";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "b197b636ebed375dc96a9e8d8e29602d1998c670b34fbe0dd2e16ea8798b9f7f";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-signer-2.1-r0-570a0ef8270f4ebc6b406b126556c54e269353519faf6347b8e32be2c4424eff.nix;
        revNum = 0;
        sha256 = "570a0ef8270f4ebc6b406b126556c54e269353519faf6347b8e32be2c4424eff";
      };
      default = "r0";
    };
  };
}