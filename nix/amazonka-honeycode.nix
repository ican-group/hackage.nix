{
  "2.0" = {
    sha256 = "2766743056149cfc539e0b7f7410009360e5676388d09dcccdc5f93eb4e8e139";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-honeycode-2.0-r0-198cc7b403afb0db9cd7d158a4dc8f52bdec5837e515a662e42de48be1581783.nix;
        revNum = 0;
        sha256 = "198cc7b403afb0db9cd7d158a4dc8f52bdec5837e515a662e42de48be1581783";
      };
      r1 = {
        nix = import ../hackage/amazonka-honeycode-2.0-r1-97ce242439464cc5567cef877f25530b5822e489671551911071f40029c0c7b7.nix;
        revNum = 1;
        sha256 = "97ce242439464cc5567cef877f25530b5822e489671551911071f40029c0c7b7";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "0e353d41dde436fbf2fb9cb4014f97d74781daa2697902c80b68dfbeea62a468";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-honeycode-2.1-r0-444f9e736525f3fcd5bbcff02898fc12cb701bd15deca203a1063ca25c95a3bc.nix;
        revNum = 0;
        sha256 = "444f9e736525f3fcd5bbcff02898fc12cb701bd15deca203a1063ca25c95a3bc";
      };
      default = "r0";
    };
  };
}