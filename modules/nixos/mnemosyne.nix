{ inputs, username, ... }:
{
  imports = [ inputs.mnemosyne.nixosModules.default ];

  # Mnemosyne (/run/media/ssd2/self/projects/ephen/memory): REST + MCP on
  # 127.0.0.1:7810, web UI on http://127.0.0.1:7811, Telegram bot push endpoint
  # on 127.0.0.1:7812. Nix only runs it: models, reminder channels and entry
  # types live in /var/lib/mnemosyne and are changed from the web UI (Admin),
  # `mnemosyne-cli admin`, or MCP. One user, one vault
  # (/var/lib/mnemosyne/vault). The first start writes the owner token to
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
    telegram = {
      enable = true;
      listenAddress = "127.0.0.1:7812";
      botTokenFile = "/home/${username}/.config/mnemosyne-telegram/bot-token";
      pushSecretFile = "/home/${username}/.config/mnemosyne-telegram/push-secret";
    };
  };

  users.users.${username}.extraGroups = [ "mnemosyne" ];
}
