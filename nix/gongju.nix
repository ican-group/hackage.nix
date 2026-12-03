{
  "0.1.0.0" = {
    sha256 = "7933b579f6950fc15583611839a731f1bf653afe5f883d5af073d049217fa99a";
    revisions = {
      r0 = {
        nix = import ../hackage/gongju-0.1.0.0-r0-6cd87c297a957cb6591cc9f46a723bffcdcc21994542439e831e87482ee1333e.nix;
        revNum = 0;
        sha256 = "6cd87c297a957cb6591cc9f46a723bffcdcc21994542439e831e87482ee1333e";
      };
      default = "r0";
    };
  };
  "0.1.2.0" = {
    sha256 = "ab6b046a8dd3f19396072f41eafbf3c9f44759c21600773fad99b9ae1d0f354d";
    revisions = {
      r0 = {
        nix = import ../hackage/gongju-0.1.2.0-r0-b1db0927e49e80a1a86d63ee652c51798d445ebc9961a12b742df6316fc0afcf.nix;
        revNum = 0;
        sha256 = "b1db0927e49e80a1a86d63ee652c51798d445ebc9961a12b742df6316fc0afcf";
      };
      default = "r0";
    };
  };
}