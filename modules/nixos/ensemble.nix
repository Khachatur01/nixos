{ inputs, pkgs, username, ... }:
{
  imports = [ inputs.ensemble.nixosModules.default ];

  services.ensemble = {
    ui = {
      enable = true;
      # Bind all interfaces so 127.0.0.1 and wg0 (10.77.0.3) both work without
      # racing wg0 at boot; the firewall only opens 7701 on wg0 below.
      listenAddress = "0.0.0.0";
    };

    # A hub of my own, run as me from ~/.local/state/ensemble/hub/, listening on
    # 127.0.0.1:7700. Nix only runs it: its settings and the keys of its
    # providers are kept in hub/core/database.db (keys sealed by master.key
    # beside it; back up the folder), and changed with `ensemble-hub setup`,
    # `ensemble-hub provider …`, `ensemble-hub settings …` and the web UI.
    hub = {
      enable = true;
      user = username;
    };

    # This computer's worker, a systemd user service of mine, connected to my
    # hub. Nix only runs it: its settings, provider keys, harnesses and hub
    # tokens are kept in ~/.local/state/ensemble/worker/core/database.db and
    # changed with `ensemble-worker setup`, `ensemble-worker join` / `login`,
    # `ensemble-worker harness …`, or from the hub's web UI.
    worker = {
      enable = true;
      user = username;
      # The agent CLIs its harnesses run.
      extraPackages = [
        pkgs.claude-code
        pkgs.opencode
      ];
    };
  };

  # Expose the web UI on the WireGuard interface alone.
  networking.firewall.interfaces.wg0.allowedTCPPorts = [ 7701 ];
}
