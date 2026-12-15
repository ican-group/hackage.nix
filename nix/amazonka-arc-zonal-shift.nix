{
  "2.0" = {
    sha256 = "edbdb946fb73ce49c08a7d506e93622d8b406e0dd01c4d26696c26ab42ed7f71";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-arc-zonal-shift-2.0-r0-d8b627959d203202306b9813d1cec0e1f5ca066f859eb7976be7339b63aca671.nix;
        revNum = 0;
        sha256 = "d8b627959d203202306b9813d1cec0e1f5ca066f859eb7976be7339b63aca671";
      };
      r1 = {
        nix = import ../hackage/amazonka-arc-zonal-shift-2.0-r1-9ced34476736213665ba36b2f8a884d9092d54b8d8313f65b42f5eacf6961ba4.nix;
        revNum = 1;
        sha256 = "9ced34476736213665ba36b2f8a884d9092d54b8d8313f65b42f5eacf6961ba4";
      };
      default = "r1";
    };
  };
  "2.1" = {
    sha256 = "3e6847e9b6dd4c64f2b67afd34867dbe085655697472d333f2b1849485c320b8";
    revisions = {
      r0 = {
        nix = import ../hackage/amazonka-arc-zonal-shift-2.1-r0-612c7f47d178d2b0106f5c74f4fd2b1879cf003413d6cbbbd7ce7829234c639c.nix;
        revNum = 0;
        sha256 = "612c7f47d178d2b0106f5c74f4fd2b1879cf003413d6cbbbd7ce7829234c639c";
      };
      default = "r0";
    };
  };
}