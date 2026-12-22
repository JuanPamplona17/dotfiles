return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
  },
  cmd = "Telescope",
  keys = {
    {
      mode = "n",
      "<leader>ff",
      function() require('telescope.builtin').find_files() end,
      desc = "telescope find files"
    },
    {
      mode = "n",
      "<leader>fo",
      function() require('telescope.builtin').find_files({ hidden = true }) end,
      desc = "telescope find hidden files"
    },
    {
      mode = "n",
      "<leader>fg",
      function() require('telescope.builtin').live_grep() end,
      desc = "telescope live grep"
    },
    {
      mode = "n",
      "<leader>fb",
      function() require('telescope.builtin').buffers() end,
      desc = "telescope find buffers"
    },
    {
      mode = "n",
      "<leader>fh",
      function() require('telescope.builtin').help_tags() end,
      desc = "telescope help tags"
    }
  },
  config = function()
    require('telescope').setup {
      defaults = {
        sorting_strategy = "ascending",
        layout_config = {
          preview_width = 0.5,
          prompt_position = "top",
        },
      },
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = "ignore_case",
        }
      }
    }
    require('telescope').load_extension('fzf')
  end
}
