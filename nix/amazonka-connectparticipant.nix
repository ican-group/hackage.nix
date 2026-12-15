{
  "2.0" = {
    sha256 = "baceab714adda207e4220cce71520fcb3de19dc74d22523169f1b3132de5c1c3";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-connectparticipant-2.0-r0-cafff7db3f6607a235f358be55b33d77b6c7ff5df66c33a8c30cb0ab0d871ebb.nix;
        revNum = 0;
        sha256 = "cafff7db3f6607a235f358be55b33d77b6c7ff5df66c33a8c30cb0ab0d871ebb";
      };
      r1 = {
        nix = import ../hackage/amazonka-connectparticipant-2.0-r1-84064ed23113d909e0b7ea88d59a9c6ce5f8c267cf7e99f2733cb5ac9105cd0c.nix;
        revNum = 1;
        sha256 = "84064ed23113d909e0b7ea88d59a9c6ce5f8c267cf7e99f2733cb5ac9105cd0c";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "cecdf24a12c216e2c80f61f55f5f56eeb15776e67313c7857b20777947aed0a0";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-connectparticipant-2.1-r0-98d5d4193693e3d159f3ec4c1bad599ccea91b5f301483095c793ec35f135587.nix;
        revNum = 0;
        sha256 = "98d5d4193693e3d159f3ec4c1bad599ccea91b5f301483095c793ec35f135587";
      };
      default = "r0";
    };
  };
}