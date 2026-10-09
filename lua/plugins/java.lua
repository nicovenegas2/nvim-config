return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      opts.project_name = function(root_dir)
        if not root_dir then
          return nil
        end

        -- Convierte la ruta absoluta en un nombre seguro y único.
        -- Ejemplo:
        -- /home/user/work/client-a/cardbeneficiary
        -- -> home-user-work-client-a-cardbeneficiary
        local path = vim.fs.normalize(root_dir)

        return path
          :gsub("^/", "")
          :gsub("[/\\:]", "-")
          :gsub("[^%w%._%-]", "_")
      end

      return opts
    end,
  },
}
