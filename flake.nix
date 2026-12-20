{
  description = "Rufin (Nightly), as its latest release was built";

  nixConfig = {
    extra-substituters = [ "https://rufin.cachix.org" ];
    extra-trusted-public-keys = [
      "rufin.cachix.org-1:7+XHqna/b9jZpCorYvZIoE0UjLju4IKbXlJGt35+SNc="
    ];
  };

  inputs.rufin.url = "github:rufin-app/rufin/a8851210cd20165f3ad38a5b0a0d5f41683312d3";

  outputs =
    { rufin, ... }:
    {
      packages = builtins.mapAttrs (_: packages: {
        default = packages.rufin-nightly;
      }) rufin.packages;
    };
}
