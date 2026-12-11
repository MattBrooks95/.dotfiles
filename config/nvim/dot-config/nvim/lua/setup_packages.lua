local function github_url(username, prj_name)
		return "https://github.com" .. "/" .. username .. "/" .. prj_name
end

vim.pack.add({
		{
				src  = github_url("tpope", "vim-surround"),
				version = "3d188ed2113431cf8dac77be61b842acb64433d9"
		},
		{
				src  = github_url("L3MON4D3", "LuaSnip"),
        version = "v2.4.1"
		},
		-- necessary for lsp completions and snippets
		{
				src  = github_url("hrsh7th", "nvim-cmp"),
				version = "v0.0.2",
		},
		{
				src  = github_url("hrsh7th", "cmp-nvim-lsp"),
				version = "a8912b88ce488f411177fc8aed358b04dc246d7b",
		},
		{
				src  = github_url("neovim", "nvim-lspconfig"),
				version = "v2.5.0",
		},
		{
				src     = github_url("saadparwaiz1", "cmp_luasnip"),
				version = "98d9cb5c2c38532bd9bdb481067b20fea8f32e90",
		},
		{
				src = github_url("nvim-telescope", "telescope.nvim"),
				version = "v0.2.0",
		},
		{
				src = github_url("nvim-lua", "plenary.nvim"),
				version = "50012918b2fc8357b87cff2a7f7f0446e47da174"
		},
		{
        -- git integration
				src = github_url("tpope", "vim-fugitive"),
				version = "96c1009fcf8ce60161cc938d149dd5a66d570756",
		},
		{
				src = github_url("onsails", "lspkind.nvim"),
				version = "d79a1c3299ad0ef94e255d045bed9fa26025dab6",
		},
		{
				src = github_url("nvim-lualine", "lualine.nvim"),
				version = "master",
		},
		-- themes
		{
				src = github_url("mofiqul", "dracula.nvim"),
				version = "94fa7885a06a67f0a8bfa03e064619d05d1ba496",
		},
		{
				src = github_url("catppuccin", "nvim"),
				name = "catpuccin",
				version = "v1.9.0",
		},
		{
				src = github_url("folke", "tokyonight.nvim"),
				version = "v4.8.0",
		},
		{
				src = github_url("tanvirtin", "monokai.nvim"),
				version = "b8bd44d5796503173627d7a1fc51f77ec3a08a63",
		},
		{
				src = github_url("sbdchd", "neoformat"),
				version = "master",
		},
});

--require("vim-surround")
-- require("LuaSnip")
--[[
--
githubSources = {
        rescript-treesitter = pkgs.fetchFromGitHub {
          owner = "rescript-lang";
          repo  = "tree-sitter-rescript";
          rev   = "main";
          hash  = "sha256-yNZrihl4BNvLu0Zqr4lSqvdZCeXU3KnCY7ZYC1U42R0=";
        };
        haskell-treesitter = pkgs.fetchFromGitHub {
          owner = "tree-sitter";
          repo  = "tree-sitter-haskell";
          rev   = "master";
          hash  = "sha256-0wmdbXHZbHkv4pTrB1fCbExx9E83l+zaocGa+SvQsZQ=";
        };
        markdown-treesitter = pkgs.fetchFromGitHub {
          owner = "tree-sitter-grammars";
          repo  = "tree-sitter-markdown";
          rev   = "v0.5.1";
          hash  = "sha256-IYqh6JT74deu1UU4Nyls9Eg88BvQeYEta2UXZAbuZek=";
        };
# TS and TSX
        typescript-treesitter = pkgs.fetchFromGitHub {
          owner = "tree-sitter";
          repo  = "tree-sitter-typescript";
          rev   = "v0.23.2";
          hash  = "sha256-CU55+YoFJb6zWbJnbd38B7iEGkhukSVpBN7sli6GkGY=";
        };
        javascript-treesitter = pkgs.fetchFromGitHub {
          owner = "tree-sitter";
          repo  = "tree-sitter-javascript";
          rev   = "v0.25.0";
          hash  = "sha256-2Jj/SUG+k8lHlGSuPZvHjJojvQFgDiZHZzH8xLu7suE=";
        };
        python-treesitter = pkgs.fetchFromGitHub {
          owner = "tree-sitter";
          repo  = "tree-sitter-python";
          rev   = "v0.25.0";
          hash  = "sha256-F5XH21PjPpbwYylgKdwD3MZ5o0amDt4xf/e5UikPcxY=";
        };
        # my understanding is that tree-sitter comes with neovim,
        # but the treesitter-nvim plugin is necessary to configure it
        # nvim-treesitter = pkgs.fetchFromGitHub {
        #   owner = "nvim-treesitter";
        #   repo = "nvim-treesitter";
        #   rev = "8cdffc6d334731ce3703b6d870a5a34fd878208a";
        #   # idk what's happeninng but the 'master' ranch is read-only, 'main' is
        #   # the new branch to use, and their latest tag (v0.10.0) wouldn't build
        #   # so I pinned it to the latest commit as of 2025-12-21
        #   hash = "sha256-+2PF6Q2uwRs/gbhKvR4jF8rYhe0HoZfwMwZCoZinp/o=";
        # };
        # icons for lualine
        nvim-web-devicons = pkgs.fetchFromGitHub {
          owner = "nvim-tree";
          repo = "nvim-web-devicons";
          rev = "v0.99";
          hash = "sha256-9Z0d15vt4lz1Y8Bj2qeXADH/NleL2zhb2xJvK7EKcHE=";
        };
        vim-rescript = pkgs.fetchFromGitHub {
          hash  = "sha256-l12sg9O5elqWTFRs9asa9xMnKw5GbV7ZB8HmtjcFVps=";
          owner = "rescript-lang";
          repo  = "vim-rescript";
          rev   = "aea571554254ab9da4f997b20d2ebca2fd099c52";
        };

        # TODO this fails with "error processing rule escape_sequence ... u{[0-09...]+}
        # tree-sitter-rescript = pkgs.fetchFromGitHub {
        #   owner = "rescript-lang";
        #   repo = "tree-sitter-rescript";
        #   rev = "v5.0.0";
        #   hash = "sha256-1u+ni5Du7rJqCWwjZzmVAl5G5eJdA6CiqG7b7wpCQJw=";
        # };
      };
--]]
