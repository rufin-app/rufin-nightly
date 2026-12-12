{
  description = "Rufin (Nightly), as its latest release was built";

  nixConfig = {
    extra-substituters = [ "https://rufin.cachix.org" ];
    extra-trusted-public-keys = [
      "rufin.cachix.org-1:7+XHqna/b9jZpCorYvZIoE0UjLju4IKbXlJGt35+SNc="
    ];
  };

  inputs.rufin.url = "github:rufin-app/rufin/6075f881178e53f570209ef4373c16808fe792a4";

  outputs =
    { rufin, ... }:
    {
      packages = builtins.mapAttrs (_: packages: {
        default = packages.rufin-nightly;
      }) rufin.packages;
    };
}
