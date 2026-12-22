return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("gitsigns").setup {
        signcolumn = true,
        numhl = false,
        linehl = false,
        on_attach = function(bufnr)
          local gitsigns = require('gitsigns')

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Navigation
          map('n', ']c', function()
            if vim.wo.diff then
              vim.cmd.normal({ ']c', bang = true })
            else
              gitsigns.nav_hunk('next')
            end
          end, { desc = "next hunk" })

          map('n', '[c', function()
            if vim.wo.diff then
              vim.cmd.normal({ '[c', bang = true })
            else
              gitsigns.nav_hunk('prev')
            end
          end, { desc = "prev hunk" })

          -- Actions
          map('n', '<leader>hs', gitsigns.stage_hunk, { desc = "stage hunk" })
          map('n', '<leader>hr', gitsigns.reset_hunk, { desc = "reset hunk" })

          map('v', '<leader>hs', function()
            gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
          end, { desc = "stage hunk" })

          map('v', '<leader>hr', function()
            gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
          end, { desc = "reset hunk" })

          map('n', '<leader>hS', gitsigns.stage_buffer, { desc = "stage buffer" })
          map('n', '<leader>hR', gitsigns.reset_buffer, { desc = "reset buffer" })
          map('n', '<leader>hp', gitsigns.preview_hunk, { desc = "preview hunk" })
          map('n', '<leader>hi', gitsigns.preview_hunk_inline, { desc = "preview hunk inline" })

          map('n', '<leader>hb', function()
            gitsigns.blame_line({ full = true })
          end, { desc = "blame line" })

          map('n', '<leader>hd', gitsigns.diffthis, { desc = "diff" })

          map('n', '<leader>hQ', function() gitsigns.setqflist('all') end, { desc = "view list all changes" })
          map('n', '<leader>hq', gitsigns.setqflist, { desc = "view list buffer changes" })

          -- Toggles
          map('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = "toggle current line blame" })
          map('n', '<leader>td', gitsigns.toggle_word_diff, { desc = "toggle word diff" })

          -- Text object
          map({ 'o', 'x' }, 'ih', gitsigns.select_hunk, { desc = "select hunk" })
        end
      }
    end
  },
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
    },
    cmd = "Neogit",
    keys = {
      {
        mode = "n",
        "<leader>gg",
        function() require("neogit").open() end,
        desc = "open neogit"
      }
    },
    config = function()
      require("neogit").setup {
        disable_hint = true,
        kind = "split",
        commit_editor = {
          kind = "split"
        }
      }
    end,
  }
}
