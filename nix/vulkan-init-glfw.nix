{
  "0.1.0.0" = {
    sha256 = "e6d0d1414b3562457f24126f55e012d36480e5a2f47860777db7475ec105a40c";
    revisions = {
      r0 = {
        nix = import ../hackage/vulkan-init-glfw-0.1.0.0-r0-45df24a5cc855c431590e9c1f6e9cde361c89e6bece1e6afd135759087dbabdf.nix;
        revNum = 0;
        sha256 = "45df24a5cc855c431590e9c1f6e9cde361c89e6bece1e6afd135759087dbabdf";
      };
      r1 = {
        nix = import ../hackage/vulkan-init-glfw-0.1.0.0-r1-dcc5bbbd6e3af727284283a557dc757aa92dba8a0e91a898506fa15132407ea8.nix;
        revNum = 1;
        sha256 = "dcc5bbbd6e3af727284283a557dc757aa92dba8a0e91a898506fa15132407ea8";
      };
      default = "r1";
    };
  };
}