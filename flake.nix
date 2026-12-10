{
  description = "Rufin (Nightly), as its latest release was built";

  nixConfig = {
    extra-substituters = [ "https://rufin.cachix.org" ];
    extra-trusted-public-keys = [
      "rufin.cachix.org-1:7+XHqna/b9jZpCorYvZIoE0UjLju4IKbXlJGt35+SNc="
    ];
  };

  inputs.rufin.url = "github:rufin-app/rufin/b66efba326e17b554af42a2433a3380cc4e5a3af";

  outputs =
    { rufin, ... }:
    {
      packages = builtins.mapAttrs (_: packages: {
        default = packages.rufin-nightly;
      }) rufin.packages;
    };
}
