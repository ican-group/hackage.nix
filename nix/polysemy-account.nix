{
  "0.1.0.0" = {
    sha256 = "a904076fadf0dac53f16105eab466af09951ffaf34a563604adf4e05e822eb7a";
    revisions = {
      r0 = {
        nix = import ../hackage/polysemy-account-0.1.0.0-r0-88a4a80b3ab58469c87074360e4999ca66092f115c37a06cfa31af089b388619.nix;
        revNum = 0;
        sha256 = "88a4a80b3ab58469c87074360e4999ca66092f115c37a06cfa31af089b388619";
      };
      default = "r0";
    };
  };
  "0.2.0.0" = {
    sha256 = "253ca86189d69eb07ddaf7e0327f9894d99ffb190637e1a5fad5612ab7444b48";
    revisions = {
      r0 = {
        nix = import ../hackage/polysemy-account-0.2.0.0-r0-a0ae2b809950bd8d74feaa1f7b0ded507e228e3b09f7ace9815c260446bcacf5.nix;
        revNum = 0;
        sha256 = "a0ae2b809950bd8d74feaa1f7b0ded507e228e3b09f7ace9815c260446bcacf5";
      };
      r1 = {
        nix = import ../hackage/polysemy-account-0.2.0.0-r1-2040c15e778f5b6843822e787b2e1070c251af41a9fbb8f27e12d5c08b8de90e.nix;
        revNum = 1;
        sha256 = "2040c15e778f5b6843822e787b2e1070c251af41a9fbb8f27e12d5c08b8de90e";
      };
      default = "r1";
    };
  };
}