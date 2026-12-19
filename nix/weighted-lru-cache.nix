{
  "0.1.0.0" = {
    sha256 = "7b61d425fbb561d2142f230d67deed60c510d1a5e9fb9633a45e815d4450f78e";
    revisions = {
      r0 = {
        nix = import ../hackage/weighted-lru-cache-0.1.0.0-r0-f45125cc96ad6e21ff63a975e76104cdc76398b0b978e54df5d0c3c5750cdafe.nix;
        revNum = 0;
        sha256 = "f45125cc96ad6e21ff63a975e76104cdc76398b0b978e54df5d0c3c5750cdafe";
      };
      default = "r0";
    };
  };
  "0.1.0.1" = {
    sha256 = "dba177722f7ee667c91d911aaf18b4c7616709d8c9f28b8b0ccd27f942e7b271";
    revisions = {
      r0 = {
        nix = import ../hackage/weighted-lru-cache-0.1.0.1-r0-2acd9804d113c6add00783920e2490764926894401e25e35f53c739739afed71.nix;
        revNum = 0;
        sha256 = "2acd9804d113c6add00783920e2490764926894401e25e35f53c739739afed71";
      };
      r1 = {
        nix = import ../hackage/weighted-lru-cache-0.1.0.1-r1-3d67c6752a7d44fb848cb6f1cadeff9d90d203de1b75b5c6cc6da89de28cc235.nix;
        revNum = 1;
        sha256 = "3d67c6752a7d44fb848cb6f1cadeff9d90d203de1b75b5c6cc6da89de28cc235";
      };
      r2 = {
        nix = import ../hackage/weighted-lru-cache-0.1.0.1-r2-75d9e1bdcfd753986d1a967bede883112056f3031d75f91ce91f0bf96df8b5b7.nix;
        revNum = 2;
        sha256 = "75d9e1bdcfd753986d1a967bede883112056f3031d75f91ce91f0bf96df8b5b7";
      };
      default = "r2";
    };
  };
}