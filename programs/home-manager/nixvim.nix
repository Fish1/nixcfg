{ ... }:
{
  programs.nixvim = {
    enable = true;
    colorschemes.tokyonight.enable = true;
    globals.mapleader = " ";
    globals.loaded_netrwPlugin = 1;
    globals.loaded_netrw = 1;
    opts = {
      number = true;
      relativenumber = true;
      list = true;
      tabstop = 2;
      shiftwidth = 2;
      foldmethod = "manual";
      autoread = true;
      wrap = false;
    };

    keymaps = [
      {
        action = "<cmd>DapToggleBreakpoint<CR>";
        key = "<Leader>db";
      }
      {
        action = "<cmd>Telescope find_files<CR>";
        key = "<Leader>ff";
      }
      {
        action = "<cmd>Telescope buffers<CR>";
        key = "<Leader>fb";
      }
      {
        action = "<cmd>Telescope current_buffer_fuzzy_find<CR>";
        key = "<Leader>fz";
      }
      {
        action = "<cmd>Neotree float<CR>";
        key = "<Leader>e";
      }
      {
        action = "<cmd>lua Snacks.picker.keymaps()<CR>";
        key = "<leader>sk";
      }
    ];

    plugins = {
      lualine.enable = true;
      bufferline.enable = true;
      fidget.enable = true;
      luasnip.enable = true;
      trouble.enable = true;
      web-devicons.enable = true;
      hex.enable = true;
      telescope.enable = true;
      precognition.enable = true;

      snacks = {
        enable = true;
        settings = {
          input.enabled = true;
          picker.enabled = true;
          bigfile.enabled = true;
          toggle.enabled = true;
          notifier.enabled = true;
        };
      };

      neo-tree = {
        enable = true;
      };

      treesitter = {
        enable = true;
        highlight.enable = true;
        indent.enable = true;
      };

      lsp-format.enable = true;
      lsp-lines.enable = true;
      lsp-status.enable = true;

      lsp = {
        enable = true;
        servers = {
          nixd = {
            enable = true;
            onAttach.function = ''
              							require("lsp-format").on_attach(client, bufnr)
              						'';
          };
          gdscript.enable = true;
          gdscript.package = null;
          gdscript.packageFallback = true;
          csharp_ls.enable = true;
          ols.enable = true;
          clangd.enable = true;
          ts_ls.enable = true;
          eslint.enable = true;
          tailwindcss.enable = true;
          lean3ls.enable = true;
          zls = {
            enable = true;
            packageFallback = true;
            # package = nixpkgs-ddogfoodd.legacyPackages.${"x86_64-linux"}.zls;
          };
          rust_analyzer = {
            enable = true;
            packageFallback = true;
            installRustc = false;
            installCargo = false;
            onAttach.function = ''
              							require("lsp-format").on_attach(client, bufnr)
              						'';
          };
          gopls = {
            enable = true;
            onAttach.function = ''
              							require("lsp-format").on_attach(client, bufnr)
              						'';
          };
          html = {
            enable = true;
            filetypes = [ "html" ];
          };
          svelte = {
            enable = true;
            onAttach.function = ''
              							require("lsp-format").on_attach(client, bufnr)
              						'';
          };
          lua_ls = {
            enable = true;
          };
        };

        # keymaps.lspBuf = {
        # K = "hover";
        # gD = "references";
        # gd = "definition";
        # gi = "implementation";
        # this is for goto next tab
        # gt = "type_definition";
        # gr = "rename"; grn is to rename
        # };
      };

      cmp = {
        enable = true;
        autoEnableSources = true;
        settings = {
          snippet.expand = ''
            						function(args)
            							require('luasnip').lsp_expand(args.body)
            						end
            					'';
          sources = [
            { name = "nvim_lsp"; }
            { name = "luasnip"; }
            { name = "path"; }
            { name = "buffer"; }
          ];

          mapping = {
            "<C-Space>" = "cmp.mapping.complete()";
            "<C-d>" = "cmp.mapping.scroll_docs(-4)";
            "<C-e>" = "cmp.mapping.close()";
            "<C-f>" = "cmp.mapping.scroll_docs(4)";
            "<CR>" = "cmp.mapping.confirm({ select = true })";
            "<S-Tab>" = "cmp.mapping(cmp.mapping.select_prev_item(), {'i', 's'})";
            "<Tab>" = "cmp.mapping(cmp.mapping.select_next_item(), {'i', 's'})";
          };
        };
      };
    };
  };
}
