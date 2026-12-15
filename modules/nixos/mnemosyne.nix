{ inputs, username, ... }:
{
  imports = [ inputs.mnemosyne.nixosModules.default ];

  # Mnemosyne (/run/media/ssd2/self/projects/ephen/memory): REST + MCP on
  # 127.0.0.1:7810, web UI on http://127.0.0.1:7811. Nix only runs it: spaces,
  # people, roles, tokens, models and reminder channels live in
  # /var/lib/mnemosyne and are changed from the web UI (Admin),
  # `mnemosyne-cli admin`, or MCP. The first start writes an admin token to
  # /var/lib/mnemosyne/admin.token (readable by the `mnemosyne` group, which I
  # am in). If it is lost:
  #   sudo systemctl stop mnemosyne
  #   sudo -u mnemosyne mnemosyne-server --state-dir /var/lib/mnemosyne reset-admin-token
  services.mnemosyne = {
    enable = true;
    listenAddress = "127.0.0.1:7810";
    web = {
      enable = true;
      listenAddress = "127.0.0.1:7811";
    };
  };

  users.users.${username}.extraGroups = [ "mnemosyne" ];
}
