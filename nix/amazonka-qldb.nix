{
  "2.0" = {
    sha256 = "8cedb9ba60811932ec8cba634aa588cd39c0b65d58728cc27c0bc0232b00837b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-qldb-2.0-r0-3b2840f1f98cd6b3e99eeca2697e3298301c4c968d84276cc4c071e858277411.nix;
        revNum = 0;
        sha256 = "3b2840f1f98cd6b3e99eeca2697e3298301c4c968d84276cc4c071e858277411";
      };
      r1 = {
        nix = import ../hackage/amazonka-qldb-2.0-r1-03e26fed39f526a7c174ebc3f5897cd2aaf7adf15ab5a65903fd094a76447336.nix;
        revNum = 1;
        sha256 = "03e26fed39f526a7c174ebc3f5897cd2aaf7adf15ab5a65903fd094a76447336";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "364f14cb40194caac16658c6e49f579b07a7adf9f91946314fe6ca79d1a0d00b";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-qldb-2.1-r0-4b2e66a0e7af2ad048ed3ede1dd51ae038b025ca2501712f8c95700e806d8d08.nix;
        revNum = 0;
        sha256 = "4b2e66a0e7af2ad048ed3ede1dd51ae038b025ca2501712f8c95700e806d8d08";
      };
      default = "r0";
    };
  };
}