return {
  "mrjones2014/smart-splits.nvim",
  keys = {
    {
      mode = "n",
      "<A-h>",
      function() require('smart-splits').resize_left() end,
      desc = "resize split to left"
    },
    {
      mode = "n",
      "<A-j>",
      function() require('smart-splits').resize_down() end,
      desc = "resize split to down"
    },
    {
      mode = "n",
      "<A-k>",
      function() require('smart-splits').resize_up() end,
      desc = "resize split to up"
    },
    {
      mode = "n",
      "<A-l>",
      function() require('smart-splits').resize_right() end,
      desc = "resize split to right"
    }
  },
  opts = {},
}
