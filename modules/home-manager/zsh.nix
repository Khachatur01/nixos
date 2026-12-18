{ ... }:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 10000;
      ignoreDups = true;
      share = true;
    };

    shellAliases = {
      claude-atg-khachatur = "CLAUDE_CONFIG_DIR=$HOME/.claude-atg-khachatur claude";
      claude-atg-susanna = "CLAUDE_CONFIG_DIR=$HOME/.claude-atg-susanna claude";
    };

    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "robbyrussell";
    };
  };
}
