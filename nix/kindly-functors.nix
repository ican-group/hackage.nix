{
  "0.1.0.0" = {
    sha256 = "10394133f9a099486002ddb2be66abba7555b4eacca2ec6740e5e414c75d5923";
    revisions = {
      r0 = {
        nix = import ../hackage/kindly-functors-0.1.0.0-r0-2e4858a13f324e3da006999f6369d7eff8b6f176ed6d60981fb431e3aca52c4b.nix;
        revNum = 0;
        sha256 = "2e4858a13f324e3da006999f6369d7eff8b6f176ed6d60981fb431e3aca52c4b";
      };
      default = "r0";
    };
  };
  "0.1.0.1" = {
    sha256 = "f6c76b40ce0e044606de7707f3a37de80c19ee6e7203982cbe83cd2bbd1eb9ab";
    revisions = {
      r0 = {
        nix = import ../hackage/kindly-functors-0.1.0.1-r0-6b42ae92ae4a54ebffb7ac76080ebd7e5dc3e6a8da928eea83ce1c6485565fa3.nix;
        revNum = 0;
        sha256 = "6b42ae92ae4a54ebffb7ac76080ebd7e5dc3e6a8da928eea83ce1c6485565fa3";
      };
      default = "r0";
    };
  };
  "0.2.0.0" = {
    sha256 = "3a8bc32c017c4b19610ad52e377af7c8ea227d763b1aeaf94f626b26b712c94e";
    revisions = {
      r0 = {
        nix = import ../hackage/kindly-functors-0.2.0.0-r0-f15ed4a750699fe4ebec6b8a8e7423010f97ceb05be12b23cf5f4397a46b2c9a.nix;
        revNum = 0;
        sha256 = "f15ed4a750699fe4ebec6b8a8e7423010f97ceb05be12b23cf5f4397a46b2c9a";
      };
      r1 = {
        nix = import ../hackage/kindly-functors-0.2.0.0-r1-f913ee6c696e007fbf120d7c893eb9a54e7a026e42187064a0578ffcb7091805.nix;
        revNum = 1;
        sha256 = "f913ee6c696e007fbf120d7c893eb9a54e7a026e42187064a0578ffcb7091805";
      };
      r2 = {
        nix = import ../hackage/kindly-functors-0.2.0.0-r2-e08b986bdc22fdaf1c0554f8a0f559bc59d05992453dc6bc2be917b5918163fd.nix;
        revNum = 2;
        sha256 = "e08b986bdc22fdaf1c0554f8a0f559bc59d05992453dc6bc2be917b5918163fd";
      };
      default = "r2";
    };
  };
}