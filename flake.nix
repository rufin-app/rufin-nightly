{
  description = "Rufin (Nightly), as its latest release was built";

  nixConfig = {
    extra-substituters = [ "https://rufin.cachix.org" ];
    extra-trusted-public-keys = [
      "rufin.cachix.org-1:7+XHqna/b9jZpCorYvZIoE0UjLju4IKbXlJGt35+SNc="
    ];
  };

  inputs.rufin.url = "github:rufin-app/rufin/6a04f8a6daffe5c10b5d846943567a27f9ec00a8";

  outputs =
    { rufin, ... }:
    {
      packages = builtins.mapAttrs (_: packages: {
        default = packages.rufin-nightly;
      }) rufin.packages;
    };
}
