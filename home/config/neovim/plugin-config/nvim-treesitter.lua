require 'nvim-treesitter'.setup {
  ensure_installed = {},
  -- ensure_installed = { "bash", "bibtex", "c", "c_sharp", "clojure", "cmake",
  -- "comment", "commonlisp", "cpp", "css", "dart", "dockerfile", "dot", "erlang", "fish",
  -- "go", "gomod", "graphql", "hcl", "html", "java",
  -- "javascript",
  -- "jsdoc", "json", "json5", "jsonc", "latex", "lua", "nix", "ocaml",
  --"ocaml_interface", "python", "query", "regex", "rst", "ruby", "rust",
  --"scss", "sparql", "tlaplus", "toml", "tsx", "turtle", "typescript", "vim",
  --"vue", "yaml", },

  highlight = {
    enable = true,                                      -- false will disable the whole extension
    disable = { "kotlin", "swift", "verilog", "help" }, -- currently out of date
    -- disable = { "c", "rust" },  -- list of language that will be disabled
    additional_vim_regex_highlighting = false,
  },
  incremental_selection = { enable = true },
  indent = {
    enable = true,
    disable = { "yaml" },
  },
}

require("nvim-treesitter-textobjects").setup {
  move = {
    set_jumps = true,
  },
  select = {
    lookahead = true,

    selection_modes = {
      ["@function.outer"] = "V",
      ["@function.inner"] = "V",
      ["@class.outer"] = "V",
      ["@class.inner"] = "V",
      ["@parameter.outer"] = "v",
      ["@parameter.inner"] = "v",
    },


  }
}

vim.keymap.set({ "x", "o" }, "af", function()
  require "nvim-treesitter-textobjects.select".select_textobject("@function.outer", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "if", function()
  require "nvim-treesitter-textobjects.select".select_textobject("@function.inner", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "ac", function()
  require "nvim-treesitter-textobjects.select".select_textobject("@class.outer", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "ic", function()
  require "nvim-treesitter-textobjects.select".select_textobject("@class.inner", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "ap", function()
  require "nvim-treesitter-textobjects.select".select_textobject("@parameter.outer", "textobjects")
end)
vim.keymap.set({ "x", "o" }, "ip", function()
  require "nvim-treesitter-textobjects.select".select_textobject("@parameter.inner", "textobjects")
end)

vim.keymap.set("n", "<C-X>", function()
  require("nvim-treesitter-textobjects.swap").swap_next "@parameter.inner"
end)
vim.keymap.set("n", "<C-Z>", function()
  require("nvim-treesitter-textobjects.swap").swap_previous "@parameter.inner"
end)

vim.keymap.set({ "n", "x", "o" }, "]m", function()
  require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects")
end)
vim.keymap.set({ "n", "x", "o" }, "]]", function()
  require("nvim-treesitter-textobjects.move").goto_next_start("@class.outer", "textobjects")
end)
vim.keymap.set({ "n", "x", "o" }, "]a", function()
  require("nvim-treesitter-textobjects.move").goto_next_start("@parameter.inner", "textobjects")
end)
-- You can also pass a list to group multiple queries.
vim.keymap.set({ "n", "x", "o" }, "]o", function()
  require("nvim_treesitter.textobjects.move").goto_next_start({ "@loop.inner", "@loop.outer" }, "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "]s", function()
  require("nvim-treesitter-textobjects.move").goto_next_start("@local.scope", "locals")
end)
vim.keymap.set({ "n", "x", "o" }, "]z", function()
  require("nvim-treesitter-textobjects.move").goto_next_start("@fold", "folds")
end)

vim.keymap.set({ "n", "x", "o" }, "]M", function()
  require("nvim-treesitter-textobjects.move").goto_next_end("@function.outer", "textobjects")
end)
vim.keymap.set({ "n", "x", "o" }, "][", function()
  require("nvim-treesitter-textobjects.move").goto_next_end("@class.outer", "textobjects")
end)
vim.keymap.set({ "n", "x", "o" }, "]A", function()
  require("nvim-treesitter-textobjects.move").goto_next_end("@parameter.inner", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "[m", function()
  require("nvim-treesitter-textobjects.move").goto_previous_start("@function.outer", "textobjects")
end)
vim.keymap.set({ "n", "x", "o" }, "[[", function()
  require("nvim-treesitter-textobjects.move").goto_previous_start("@class.outer", "textobjects")
end)
vim.keymap.set({ "n", "x", "o" }, "[a", function()
  require("nvim-treesitter-textobjects.move").goto_previous_start("@parameter.innter", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "[M", function()
  require("nvim-treesitter-textobjects.move").goto_previous_end("@function.outer", "textobjects")
end)
vim.keymap.set({ "n", "x", "o" }, "[]", function()
  require("nvim-treesitter-textobjects.move").goto_previous_end("@class.outer", "textobjects")
end)
vim.keymap.set({ "n", "x", "o" }, "[A", function()
  require("nvim-treesitter-textobjects.move").goto_previous_end("@parameter.inner", "textobjects")
end)

-- Go to either the start or the end, whichever is closer.
vim.keymap.set({ "n", "x", "o" }, "]d", function()
  require("nvim-treesitter-textobjects.move").goto_next("@conditional.outer", "textobjects")
end)
vim.keymap.set({ "n", "x", "o" }, "[d", function()
  require("nvim-treesitter-textobjects.move").goto_previous("@conditional.outer", "textobjects")
end)

vim.o.foldmethod = 'expr'
vim.o.foldexpr = 'nvim_treesitter#foldexpr()'

vim.treesitter.language.register("bash", "shell")
