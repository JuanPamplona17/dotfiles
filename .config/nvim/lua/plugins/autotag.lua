return {
  "windwp/nvim-ts-autotag",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    opts = {
      enable_close = true,          -- Auto cerrar etiquetas
      enable_rename = true,         -- Auto renombrar pares de etiquetas
      enable_close_on_slash = true, -- Auto cerrar al tipear </
    },
  },
}
