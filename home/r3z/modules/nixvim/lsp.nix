{ ... }:
{
  programs.nixvim.lsp = {
    servers = {
      lua_ls.enable = true;
      marksman.enable = true;
      nixd.enable = true;
      ts_ls.enable = true;
    };

    keymaps = [
      {
        key = "gd";
        lspBufAction = "definition";
      }
      {
        key = "gD";
        lspBufAction = "references";
      }
      {
        key = "K";
        lspBufAction = "hover";
      }
      {
        key = "<leader>rn";
        lspBufAction = "rename";
      }
      {
        key = "<leader>ca";
        lspBufAction = "code_action";
      }
      {
        key = "<leader>d";
        action = "<cmd>lua vim.diagnostic.open_float()<cr>";
      }
    ];
  };
}
