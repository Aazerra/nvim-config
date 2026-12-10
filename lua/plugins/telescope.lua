return {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    opts = {
      defaults = {
        layout_strategy = "horizontal",
        sorting_strategy = "ascending",
        layout_config = {
          width = 0.90,
          height = 0.80,
          horizontal = {
            prompt_position = "top",
            preview_width = 0.55,
          },
        },
      },
    },
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Search project text" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find open buffers" },
        { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Find recent files" },
        {
          "<leader>le",
          "<cmd>Telescope diagnostics<cr>",
          desc = "Find diagnostics",
        },
        { "<leader>ft",
            function()
                local in_worktree = vim.fn.system({
                    "git", "rev-parse", "--is-inside-work-tree",
                })

                if vim.v.shell_error ~= 0 or vim.trim(in_worktree) ~= "true" then
                    vim.notify("Current directory is not inside a Git repository", vim.log.levels.INFO)
                    return
                end

                require("telescope.builtin").git_files()
            end,
            desc = "Find Git-tracked files"
        },
    },
}
