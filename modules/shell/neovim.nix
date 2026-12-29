{ inputs, ... }:
{
  flake.nixosModules.core =
    { config, pkgs, ... }:
    let
      inherit (config.preferences.system) user host;

      neovim = inputs.nix-wrapper-modules.wrappers.neovim.wrap {
        inherit pkgs;
        imports = [
          lua
          nix
          web
          intellij
        ];

        settings.config_directory = "/home/${user}/nixos/modules/shell/nvim";

        specs.general = with pkgs.vimPlugins; [
          (pkgs.vimUtils.buildVimPlugin {
            pname = "vesper-nvim";
            version = "1717b1a";
            src = pkgs.fetchFromGitHub {
              owner = "datsfilipe";
              repo = "vesper.nvim";
              rev = "1717b1ad657c94bec3fc2bdebb0c55452d9fe46d";
              sha256 = "1xs73vqmcs022hggyn1gcsgxkanbi7v2hmyb5pfysknz4kbvc7jg";
            };
            postPatch = "rm init.lua";
          })

          lz-n
          which-key-nvim
          lualine-nvim
          gitsigns-nvim
          flash-nvim
          mini-nvim
          neo-tree-nvim

          nvim-lspconfig
          nvim-treesitter.withAllGrammars
          blink-cmp
          friendly-snippets
          conform-nvim
        ];

        specs.lazyPlugins = {
          lazy = true;
          data = with pkgs.vimPlugins; [
            telescope-nvim
            yazi-nvim
            lazygit-nvim
            harpoon2
          ];
        };

        runtimePkgs = [ pkgs.ripgrep ];
      };

      lua = {
        runtimePkgs = with pkgs; [
          lua-language-server
          stylua
        ];

        specs.lua = {
          data = null;
          config = /* lua */ ''
            vim.lsp.enable('lua_ls')
            vim.lsp.config('lua_ls', {
              settings = {
                Lua = {
                  workspace = { library = { vim.env.VIMRUNTIME } },
                },
              },
            })
            require('conform').formatters_by_ft.lua = { 'stylua' }
          '';
        };
      };

      nix = {
        runtimePkgs = with pkgs; [
          nixd
          nixfmt
        ];

        specs.nix = {
          data = null;
          config = /* lua */ ''
            vim.lsp.config('nixd', {
              root_markers = { { 'flake.nix', '.git' }, 'devenv.nix' },

              before_init = function(_, config)
                local root = config.root_dir

                if root == '/home/${user}/nixos' then
                  local system = '(builtins.getFlake "git+file:///home/${user}/nixos").nixosConfigurations.${host}'
                  config.settings = {
                    nixd = {
                      nixpkgs = { expr = system .. '.pkgs' },
                      options = { nixos = { expr = system .. '.options' } },
                    },
                  }
                elseif root and vim.fn.filereadable(root .. '/devenv.nix') == 1 then
                  local result = vim.system({ 'devenv', 'lsp', '--print-config' }, { cwd = root }):wait()
                  if result.code == 0 then
                    config.settings = vim.json.decode(result.stdout)
                  end
                end
              end,
            })

            vim.lsp.enable('nixd')
            require('conform').formatters_by_ft.nix = { 'nixfmt' }
          '';
        };
      };

      web = {
        runtimePkgs = with pkgs; [
          typescript-language-server
          vscode-langservers-extracted
          prettier
        ];

        specs.web = {
          data = null;
          config = /* lua */ ''
            vim.lsp.enable({ 'ts_ls', 'cssls', 'html', 'jsonls' })

            local formatters = require('conform').formatters_by_ft
            for _, ft in ipairs({ 'javascript', 'typescript', 'css', 'html', 'json' }) do
              formatters[ft] = { 'prettier' }
            end
          '';
        };
      };

      intellij = {
        specs.intellij = {
          data = pkgs.vimPlugins.intellij-lsp-nvim;
          config = /* lua */ ''
            require('intellij-lsp').setup()
          '';
        };
      };
    in
    {
      environment.variables.EDITOR = "nvim";
      environment.systemPackages = [ neovim ];

      preferences.persist.home.directories = [ ".local/state/nvim" ];
    };
}
