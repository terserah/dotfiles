{ config, ... }:
{
  programs.nixvim.plugins = {
    lualine.enable = true;
    gitsigns.enable = true;
    which-key.enable = true;
    telescope = {
      enable = true;
      extensions.file-browser = {
        enable = true;
        settings = {
          hijack_netrw = true;
          hidden = true;
          respect_gitignore = true;
        };
      };
    };

    toggleterm = {
      enable = true;
      settings = {
        direction = "float";
        size = 20;
        open_mapping = "[[<c-\\>]]";
        start_in_insert = true;
        shade_terminals = false;
        persist_size = true;
        persist_mode = true;
        float_opts = {
          border = "curved";
          width = 120;
          height = 30;
          winblend = 0;
        };
      };
    };

    lazygit.enable = true;

    # Paste gambar dari clipboard langsung jadi file di ./assets + embed markdown.
    img-clip = {
      enable = true;
      settings.default = {
        dir_path = "assets";
        relative_to_current_file = true;
        prompt_for_file_name = false;
        copy_images = true;
      };
    };

    # Render heading, list, tabel, code block, dsb. langsung di buffer.
    render-markdown.enable = true;

    treesitter = {
      enable = true;
      highlight.enable = true;
      indent.enable = true;
      folding.enable = true;

      # Parser dipasang lewat Nix (reproducible, tanpa compile saat runtime).
      grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
        bash
        c
        cpp
        css
        go
        html
        javascript
        json
        latex
        lua
        make
        markdown
        markdown_inline
        nix
        python
        regex
        rust
        toml
        tsx
        typescript
        vim
        vimdoc
        xml
        yaml
      ];
    };

    cmp = {
      enable = true;
      autoEnableSources = true;
      settings = {
        sources = [
          { name = "nvim_lsp"; }
          { name = "path"; }
          { name = "buffer"; }
        ];
        mapping = {
          "<C-Space>" = "cmp.mapping.complete()";
          "<C-e>" = "cmp.mapping.abort()";
          "<CR>" = "cmp.mapping.confirm({ select = true })";
          "<C-j>" = "cmp.mapping.select_next_item()";
          "<C-k>" = "cmp.mapping.select_prev_item()";
        };
      };
    };
  };

  # nvim-lspconfig menyediakan default config; server diaktifkan lewat modul lsp.
  programs.nixvim.plugins.lspconfig.enable = true;
}
