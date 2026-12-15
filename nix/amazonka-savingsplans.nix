{
  "2.0" = {
    sha256 = "9deef6523b816f7ea70ec79dde374b1e55c47db9ca0928b36d8034e76932c944";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-savingsplans-2.0-r0-5e05ea18c4b61606ab0ab7778a6b37ca2a8593865e0f08567ed66401e4647c26.nix;
        revNum = 0;
        sha256 = "5e05ea18c4b61606ab0ab7778a6b37ca2a8593865e0f08567ed66401e4647c26";
      };
      r1 = {
        nix = import ../hackage/amazonka-savingsplans-2.0-r1-50e7932ecc35b3dad39183903b73f21adf03db702773cba369691df3c7a1e6e8.nix;
        revNum = 1;
        sha256 = "50e7932ecc35b3dad39183903b73f21adf03db702773cba369691df3c7a1e6e8";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "4787ba41169f2105eadb7f67fb7e15cef262d916d41c0cab92a842c0882651f2";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-savingsplans-2.1-r0-44a7b4e402d71fabcc74d691fcb4eb8ae434b62ce5b9b3cf60d4a95bed103703.nix;
        revNum = 0;
        sha256 = "44a7b4e402d71fabcc74d691fcb4eb8ae434b62ce5b9b3cf60d4a95bed103703";
      };
      default = "r0";
    };
  };
}