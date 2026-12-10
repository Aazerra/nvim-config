return {
  "nvim-treesitter/nvim-treesitter",
  dependencies = {
    "nvim-treesitter/nvim-treesitter-textobjects",
  },
  config = function()
    require("nvim-treesitter").setup({
      -- Your existing parser/highlight settings go here
      ensure_installed = { "lua", "vim", "vimdoc", "query" },
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true },

      -- Textobjects configuration
      textobjects = {
        -- 1. Select code blocks (works in Visual & Operator-pending modes)
        select = {
          enable = true,
          lookahead = true, -- Automatically jump forward to textobj if cursor isn't inside one
          keymaps = {
            ["af"] = { query = "@function.outer", desc = "Select around function" },
            ["if"] = { query = "@function.inner", desc = "Select inside function" },
            ["ac"] = { query = "@class.outer", desc = "Select around class" },
            ["ic"] = { query = "@class.inner", desc = "Select inside class" },
            ["aa"] = { query = "@parameter.outer", desc = "Select around argument/parameter" },
            ["ia"] = { query = "@parameter.inner", desc = "Select inside argument/parameter" },
            ["ai"] = { query = "@conditional.outer", desc = "Select around conditional (if/else)" },
            ["ii"] = { query = "@conditional.inner", desc = "Select inside conditional (if/else)" },
            ["al"] = { query = "@loop.outer", desc = "Select around loop" },
            ["il"] = { query = "@loop.inner", desc = "Select inside loop" },
          },
        },

        -- 2. Jump between functions, classes, and loops
        move = {
          enable = true,
          set_jumps = true, -- Add jumps to the jumplist (Ctrl-o / Ctrl-i)
          goto_next_start = {
            ["]m"] = { query = "@function.outer", desc = "Next function start" },
            ["]]"] = { query = "@class.outer", desc = "Next class start" },
            ["]a"] = { query = "@parameter.inner", desc = "Next argument" },
          },
          goto_next_end = {
            ["]M"] = { query = "@function.outer", desc = "Next function end" },
            ["]["] = { query = "@class.outer", desc = "Next class end" },
          },
          goto_previous_start = {
            ["[m"] = { query = "@function.outer", desc = "Previous function start" },
            ["[["] = { query = "@class.outer", desc = "Previous class start" },
            ["[a"] = { query = "@parameter.inner", desc = "Previous argument" },
          },
          goto_previous_end = {
            ["[M"] = { query = "@function.outer", desc = "Previous function end" },
            ["[]"] = { query = "@class.outer", desc = "Previous class end" },
          },
        },

        -- 3. Swap arguments or functions in place
        swap = {
          enable = true,
          swap_next = {
            ["<leader>sp"] = { query = "@parameter.inner", desc = "Swap with next parameter" },
            ["<leader>sf"] = { query = "@function.outer", desc = "Swap with next function" },
          },
          swap_previous = {
            ["<leader>sP"] = { query = "@parameter.inner", desc = "Swap with previous parameter" },
            ["<leader>sF"] = { query = "@function.outer", desc = "Swap with previous function" },
          },
        },
      },
    })
  end,
}
