{
  "2.0" = {
    sha256 = "7036ecc536a7005be6a2f8556186f5b488fbeb2a8c282220674226decedf564c";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-amplify-2.0-r0-85865da6c1ff6e2d840500b7344f4c03f7c590093eb08914ca21c354fe53cfd3.nix;
        revNum = 0;
        sha256 = "85865da6c1ff6e2d840500b7344f4c03f7c590093eb08914ca21c354fe53cfd3";
      };
      r1 = {
        nix = import ../hackage/amazonka-amplify-2.0-r1-9113ec3bd69159c17e46a6467ce4fad0e54abadf26c6fc076168440358d8a2be.nix;
        revNum = 1;
        sha256 = "9113ec3bd69159c17e46a6467ce4fad0e54abadf26c6fc076168440358d8a2be";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "7fa8038bcef66e68aefa0baea3e1d385d964c3ca88b12a0e25b6d7d15cd24751";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-amplify-2.1-r0-086525321b178efb9308968c28123abf65dc65edcf2f74287533278adaf632d3.nix;
        revNum = 0;
        sha256 = "086525321b178efb9308968c28123abf65dc65edcf2f74287533278adaf632d3";
      };
      default = "r0";
    };
  };
}