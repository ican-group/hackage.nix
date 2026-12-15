{
  "2.0" = {
    sha256 = "fb612ec290d6272e1e8acfaec670c3ae6fe5b14f866d7478bb839dc9825968e9";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-proton-2.0-r0-1aadccece9fb0d0628c45869f07a7a7791c54378f98b5c656924e0a84d2fe1cf.nix;
        revNum = 0;
        sha256 = "1aadccece9fb0d0628c45869f07a7a7791c54378f98b5c656924e0a84d2fe1cf";
      };
      r1 = {
        nix = import ../hackage/amazonka-proton-2.0-r1-a0263328f72bb0eadc03e5dc55ffa64c7f8289c14436bab0ab76c1243237f757.nix;
        revNum = 1;
        sha256 = "a0263328f72bb0eadc03e5dc55ffa64c7f8289c14436bab0ab76c1243237f757";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "e4b3b87f76a5ace1c11d9122f1135792e3956fe6592c56ff3e4971a4c9f75c69";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-proton-2.1-r0-271c05f98d3e7aa2e1f8767af6e19cd9e1cf6ba99cc39d7da6d356972cbde759.nix;
        revNum = 0;
        sha256 = "271c05f98d3e7aa2e1f8767af6e19cd9e1cf6ba99cc39d7da6d356972cbde759";
      };
      default = "r0";
    };
  };
}