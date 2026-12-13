{
  description = "Rufin (Nightly), as its latest release was built";

  nixConfig = {
    extra-substituters = [ "https://rufin.cachix.org" ];
    extra-trusted-public-keys = [
      "rufin.cachix.org-1:7+XHqna/b9jZpCorYvZIoE0UjLju4IKbXlJGt35+SNc="
    ];
  };

  inputs.rufin.url = "github:rufin-app/rufin/7f1f9f65a9077d7ad3767b03fa1197277cd3c991";

  outputs =
    { rufin, ... }:
    {
      packages = builtins.mapAttrs (_: packages: {
        default = packages.rufin-nightly;
      }) rufin.packages;
    };
}
