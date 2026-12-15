{
  "2.0" = {
    sha256 = "69c941e1646fdc23db55c09248b8b700b6032b762bb9846a03e36235ad19bbb3";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-s3-encryption-2.0-r0-122db2c743853c5a12782afcdd9579ad81fe5f096230188c4504bff8f92aaa1b.nix;
        revNum = 0;
        sha256 = "122db2c743853c5a12782afcdd9579ad81fe5f096230188c4504bff8f92aaa1b";
      };
      r1 = {
        nix = import ../hackage/amazonka-s3-encryption-2.0-r1-1d60f106a35b2d3911c2d238487dfdc13c48379cad921409183bc196255b1d2d.nix;
        revNum = 1;
        sha256 = "1d60f106a35b2d3911c2d238487dfdc13c48379cad921409183bc196255b1d2d";
      };
      r2 = {
        nix = import ../hackage/amazonka-s3-encryption-2.0-r2-b864b2a130bc7c77d26c8ffb2de07ffc6bcf834a89ee79278e2c653c17b4f53e.nix;
        revNum = 2;
        sha256 = "b864b2a130bc7c77d26c8ffb2de07ffc6bcf834a89ee79278e2c653c17b4f53e";
      };
      r3 = {
        nix = import ../hackage/amazonka-s3-encryption-2.0-r3-e265aa55c8fb19cc37a26ab1e9b839201a1e9ec115acd23afc42dbdf22b06255.nix;
        revNum = 3;
        sha256 = "e265aa55c8fb19cc37a26ab1e9b839201a1e9ec115acd23afc42dbdf22b06255";
      };
      default = "r3";
    };
  };
  "2.1" = {
    sha256 = "212deed5776e7ddb0c12f669ff2915ef000fa15e362db142a683cecaa9a8eaca";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-s3-encryption-2.1-r0-e78fc7f6e20e247339a49c62f43e88076899f0dd257993af5d41f5f6c7b7de72.nix;
        revNum = 0;
        sha256 = "e78fc7f6e20e247339a49c62f43e88076899f0dd257993af5d41f5f6c7b7de72";
      };
      default = "r0";
    };
  };
}