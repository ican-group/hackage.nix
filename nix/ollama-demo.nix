{
  "0.1.0.0" = {
    sha256 = "452a7b1065d52a97fdc52d9766026f4f6ee05dcb71dc7b10cbc61e930cf91def";
    revisions = {
      r0 = {
        nix = import ../hackage/ollama-demo-0.1.0.0-r0-d009b76ff4c5844fdda368f39004441753daa52e25c363ff77c392d68958462f.nix;
        revNum = 0;
        sha256 = "d009b76ff4c5844fdda368f39004441753daa52e25c363ff77c392d68958462f";
      };
      default = "r0";
    };
  };
  "0.1.1.0" = {
    sha256 = "95f7ed5d3f133ecf95f36db6f0550aae8789956ce254bf3dcaf3f28925545b03";
    revisions = {
      r0 = {
        nix = import ../hackage/ollama-demo-0.1.1.0-r0-21dddfcebed4101d34feb490de7e9dceccb09908fcd18800a9a424b2fbad71a1.nix;
        revNum = 0;
        sha256 = "21dddfcebed4101d34feb490de7e9dceccb09908fcd18800a9a424b2fbad71a1";
      };
      default = "r0";
    };
  };
  "0.1.1.1" = {
    sha256 = "89287b7f3e6af76106584b055a47313f3cdae80373f9402ee80b08b2d8d5d5a6";
    revisions = {
      r0 = {
        nix = import ../hackage/ollama-demo-0.1.1.1-r0-b9d63add2d4351d56a67873752770157b747a6ff471bf64bc8ce0ac94fe1a86e.nix;
        revNum = 0;
        sha256 = "b9d63add2d4351d56a67873752770157b747a6ff471bf64bc8ce0ac94fe1a86e";
      };
      r1 = {
        nix = import ../hackage/ollama-demo-0.1.1.1-r1-cac4d1e148956decbe8fc214e2db7437e32243422839cea2309cb32baf931e88.nix;
        revNum = 1;
        sha256 = "cac4d1e148956decbe8fc214e2db7437e32243422839cea2309cb32baf931e88";
      };
      default = "r1";
    };
  };
}