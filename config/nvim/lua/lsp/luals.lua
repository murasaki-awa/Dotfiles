-- ┌──────────────────────────────┐
-- │ LUA_LS                       │
-- └──────────────────────────────┘

return {
  on_init = function(client)
    -- Disable formatting (formatting is done by stylua)
    client.server_capabilities.documentFormattingProvider = false

    if client.workspace_folders then
      local cfg_path = vim.uv.fs_realpath(vim.fn.stdpath("config"))
      local ws_path = vim.uv.fs_realpath(client.workspace_folders[1].name)
      local is_nvim_cfg_path = cfg_path ~= nil
        and ws_path ~= nil
        and cfg_path == ws_path

      if is_nvim_cfg_path then
        -- Plugins whose types/docs LuaLS should know about
        local plugin_spec_names = {
          "LuaSnip",
          "mini.icons",
          "nvim-dap",
          "indent-blankline.nvim",
        }
        local library = { vim.env.VIMRUNTIME }
        local ok, plugins =
          pcall(vim.pack.get, plugin_spec_names, { info = false })
        if ok then
          -- _ is a convention to say the variable is unused
          for _, plugin in ipairs(plugins) do
            table.insert(library, plugin.path)
          end
        else
          vim.notify(
            "Skipped adding paths for plugins to the library in lua_ls.lua file. Check if the appropriate plugin has been installed or not.",
            vim.log.levels.WARN
          )
        end

        -- Provide the combined settings from `current_settings` and below
        --  settings.
        local current_settings = client.config.settings
        local nvim_settings = {
          diagnostics = {
            globals = { "vim", "MiniIcons" },
          },
          runtime = {
            version = "LuaJIT",
            path = { "lua/?.lua", "lua/?/init.lua" },
          },
          workspace = {
            checkThirdParty = false,
            library = library,
          },
        }
        client.config.settings.Lua =
          vim.tbl_deep_extend("force", current_settings.Lua, nvim_settings)
      end
    end
  end,
  root_markers = {
    ".stylua.toml",
    ".luarc.json",
    ".luarc.jsonc",
    ".luacheckrc",
  },
  settings = {
    Lua = {
      format = { enable = false },
    },
  },
}
