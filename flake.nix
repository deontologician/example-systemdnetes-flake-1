{
  description = "info-server pod — minimal example for systemdnetes";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }: {
    pod = {
      name = "info-server";
      resources.cpu = "250m";
      resources.memory = "128Mi";
      replicas = 1;
    };

    nixosModule = { config, pkgs, ... }:
      let
        infoPage = pkgs.writeTextDir "index.html" ''
          <!DOCTYPE html>
          <html lang="en">
          <head>
            <meta charset="utf-8">
            <title>systemdnetes info server</title>
            <style>
              body { font-family: monospace; max-width: 600px; margin: 4em auto; }
              h1 { border-bottom: 2px solid #333; padding-bottom: 0.3em; }
              dt { font-weight: bold; }
              dd { margin-bottom: 0.5em; }
            </style>
          </head>
          <body>
            <h1>systemdnetes info server</h1>
            <p>This pod is running inside a systemdnetes-managed NixOS container.</p>
          </body>
          </html>
        '';
      in
      {
        services.nginx = {
          enable = true;
          virtualHosts.default = {
            default = true;
            root = infoPage;
          };
        };

        networking.firewall.allowedTCPPorts = [ 80 ];
      };
  };
}
