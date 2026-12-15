{
  "2.0" = {
    sha256 = "96800683adce2bb8f54b101dab020c09bb43b33a0cad53e889121452dc59ff22";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ec2-instance-connect-2.0-r0-0459d3d05047cd5daf4176af66cb83d766d04e484c3e7adec13b7f8d1c2d5b1e.nix;
        revNum = 0;
        sha256 = "0459d3d05047cd5daf4176af66cb83d766d04e484c3e7adec13b7f8d1c2d5b1e";
      };
      r1 = {
        nix = import ../hackage/amazonka-ec2-instance-connect-2.0-r1-c8b1f6200aef50b4417b84dad49a6a7d1c01c71a12b96c31e71824612e0cfedc.nix;
        revNum = 1;
        sha256 = "c8b1f6200aef50b4417b84dad49a6a7d1c01c71a12b96c31e71824612e0cfedc";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "83c85ce8080f2a641a40f10b21482a0d707c9a65f3ae83be8d60ef7a45139f25";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-ec2-instance-connect-2.1-r0-e078674978de1910c755f8efdbafa004dbb7900bc5f06fd5d42b8a64affe49c6.nix;
        revNum = 0;
        sha256 = "e078674978de1910c755f8efdbafa004dbb7900bc5f06fd5d42b8a64affe49c6";
      };
      default = "r0";
    };
  };
}