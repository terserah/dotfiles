{ ... }:
{
  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "<leader>ff";
      action = "<cmd>Telescope find_files<cr>";
      options.desc = "Find files";
    }
    {
      mode = "n";
      key = "<leader>fg";
      action = "<cmd>Telescope live_grep<cr>";
      options.desc = "Live grep";
    }
    {
      mode = "n";
      key = "<leader>fb";
      action = "<cmd>Telescope buffers<cr>";
      options.desc = "Buffers";
    }
    {
      mode = "n";
      key = "<leader>fh";
      action = "<cmd>Telescope help_tags<cr>";
      options.desc = "Help tags";
    }
    {
      mode = "n";
      key = "<leader>e";
      action = "<cmd>Telescope file_browser<cr>";
      options.desc = "File browser (c: create, r: rename, d: delete)";
    }
    {
      mode = "n";
      key = "<leader>E";
      action = "<cmd>Telescope file_browser path=%:p:h select_buffer=true<cr>";
      options.desc = "File browser at current file";
    }
    {
      mode = "n";
      key = "<leader>tt";
      action = "<cmd>ToggleTerm direction=float<cr>";
      options.desc = "Toggle floating terminal";
    }
    {
      mode = "n";
      key = "<leader>th";
      action = "<cmd>ToggleTerm direction=horizontal<cr>";
      options.desc = "Toggle horizontal terminal";
    }
    {
      mode = "n";
      key = "<leader>tv";
      action = "<cmd>ToggleTerm direction=vertical<cr>";
      options.desc = "Toggle vertical terminal";
    }
    {
      mode = "n";
      key = "<leader>gg";
      action = "<cmd>LazyGit<cr>";
      options.desc = "Lazygit (commit, push, pull, branch)";
    }
    {
      mode = "n";
      key = "<leader>gf";
      action = "<cmd>LazyGitCurrentFile<cr>";
      options.desc = "Lazygit for current file";
    }
    {
      mode = "n";
      key = "<leader>gl";
      action = "<cmd>LazyGitFilter<cr>";
      options.desc = "Lazygit log";
    }
    {
      mode = "n";
      key = "<leader>mi";
      action = "<cmd>PasteImage<cr>";
      options.desc = "Paste image from clipboard";
    }
    {
      mode = "n";
      key = "<leader>mp";
      action = "<cmd>MdToPdf<cr>";
      options.desc = "Convert Markdown to PDF";
    }
    {
      mode = "n";
      key = "<leader>mr";
      action = "<cmd>RenderMarkdown toggle<cr>";
      options.desc = "Toggle Markdown rendering";
    }
    {
      mode = "n";
      key = "<leader>bd";
      action = "<cmd>bdelete<cr>";
      options.desc = "Delete buffer";
    }
    {
      mode = "n";
      key = "<Esc>";
      action = "<cmd>nohlsearch<cr>";
      options.desc = "Clear search highlight";
    }
  ];
}
