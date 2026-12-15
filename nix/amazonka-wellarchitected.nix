{
  "2.0" = {
    sha256 = "f2c4f8c9be662e2fcf80c3949ac77fc5ce1295a0b73f7879934c103e9a37c90c";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-wellarchitected-2.0-r0-9dd84634807df06a214ee7289a04bcad38abd5fae2c45f685c9bf5a1f32d68e7.nix;
        revNum = 0;
        sha256 = "9dd84634807df06a214ee7289a04bcad38abd5fae2c45f685c9bf5a1f32d68e7";
      };
      r1 = {
        nix = import ../hackage/amazonka-wellarchitected-2.0-r1-d2be60aa65b51646e7ccb34e6aa39d17557ff5f723ebb1c62bd08a655b7d8709.nix;
        revNum = 1;
        sha256 = "d2be60aa65b51646e7ccb34e6aa39d17557ff5f723ebb1c62bd08a655b7d8709";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "fd98676c282941f2711e518510ce4e5e4c51f6fdad884ac3eb47d70c08a641b1";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-wellarchitected-2.1-r0-a551aeebe1fdd258c26eb80871ffba5687b57b8154b47985bc10ebb12aa5a121.nix;
        revNum = 0;
        sha256 = "a551aeebe1fdd258c26eb80871ffba5687b57b8154b47985bc10ebb12aa5a121";
      };
      default = "r0";
    };
  };
}