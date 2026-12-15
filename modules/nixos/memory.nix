{ inputs, username, ... }:
{
  imports = [ inputs.memory.nixosModules.default ];

  # Memory service (/run/media/ssd2/self/projects/ephen/memory): REST + MCP on
  # 127.0.0.1:7810, web UI on http://127.0.0.1:7811. Nix only runs it: spaces,
  # people, tokens, models and reminder channels live in /var/lib/memory and
  # are changed from the web UI (Admin), `memory-cli admin`, or MCP. The first
  # start writes an admin token to /var/lib/memory/admin.token (readable by the
  # `memory` group, which I am in). If it is lost:
  #   sudo systemctl stop memory
  #   sudo -u memory memory-server --state-dir /var/lib/memory reset-admin-token
  services.memory = {
    enable = true;
    listenAddress = "127.0.0.1:7810";
    web = {
      enable = true;
      listenAddress = "127.0.0.1:7811";
    };
  };

  users.users.${username}.extraGroups = [ "memory" ];
}
