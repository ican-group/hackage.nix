{
  "2.0" = {
    sha256 = "d209957c186823ecdfba8fe8723097b7e39917483270b497ec0dd25bf208590a";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-mwaa-2.0-r0-84ceadedec556a07863b6c91167ee587af7bf963f5c16a6539d333a2a484fbe2.nix;
        revNum = 0;
        sha256 = "84ceadedec556a07863b6c91167ee587af7bf963f5c16a6539d333a2a484fbe2";
      };
      r1 = {
        nix = import ../hackage/amazonka-mwaa-2.0-r1-530836e761596e528529830aca1ed18ae271eb3892189f48e7f2a6aa59683727.nix;
        revNum = 1;
        sha256 = "530836e761596e528529830aca1ed18ae271eb3892189f48e7f2a6aa59683727";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "ed3345bb36eee0c2068bdff1f81fea95aacb2c95dfeb161caac6a3079eb6f571";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-mwaa-2.1-r0-001cd8a84e2cd738e80d2a0c9f3e4a00c4317da9d75c48d7f261f151d36f6aae.nix;
        revNum = 0;
        sha256 = "001cd8a84e2cd738e80d2a0c9f3e4a00c4317da9d75c48d7f261f151d36f6aae";
      };
      default = "r0";
    };
  };
}