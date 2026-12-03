{pkgs, ...}: {
  vim = {
    assistant.copilot = {
      enable = true;

      mappings = {
        suggestion = {
          accept = "<C-f>";
          acceptWord = "<C-j>";
          dismiss = "<C-]>";
        };
      };
    };
    autocomplete.blink-cmp.sourcePlugins.copilot = {
      enable = true;
      package = pkgs.vimPlugins.blink-copilot;
      module = "blink-copilot";
    };
    utility.vim-wakatime.enable = true;

    presence.neocord = {
      enable = true;
      setupOpts = {
        logo = "https://pics.xhos.dev/u/ns8jGz.png";
      };
    };
    mini.indentscope = {
      enable = true;
      setupOpts = {
        symbol = "│";
        options.try_as_border = true;
      };
    };
  };
}
