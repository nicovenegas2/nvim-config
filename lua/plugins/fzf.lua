return {
  {
    "ibhagwan/fzf-lua",
    opts = function(_, opts)
      opts = opts or {}

      opts.winopts = opts.winopts or {}
      opts.winopts.preview = vim.tbl_deep_extend("force", opts.winopts.preview or {}, {
        hidden = false,
      })

      opts.colorschemes = vim.tbl_deep_extend("force", opts.colorschemes or {}, {
        live_preview = true,
      })

      opts.awesome_colorschemes = vim.tbl_deep_extend("force", opts.awesome_colorschemes or {}, {
        live_preview = true,
      })

      return opts
    end,
  },
}
