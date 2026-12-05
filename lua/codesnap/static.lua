local path_utils = require("codesnap.utils.path")
local plugin_root = path_utils.back(path_utils.back(debug.getinfo(1, "S").source:sub(2):match("(.*[/\\])")))

return {
  config = {
    show_line_number = true,
    diff_config = {
      add_color = "#98C37960",
      delete_color = "#E06C7550",
    },
    highlight_color = "#ffffff20",
    show_workspace = true,
    -- Used by :CodeSnapSave without an argument; a directory gets a generated name
    save_path = "~/Pictures",
    -- Tab width in the snapshot; nil means the buffer's 'tabstop'
    tab_size = nil,
    snapshot_config = {
      theme = "candy",
      window = {
        mac_window_bar = true,
        shadow = {
          radius = 20,
          color = "#00000040",
        },
        margin = {
          x = 82,
          y = 82,
        },
        border = {
          width = 1,
          color = "#ffffff30",
        },
        title_config = {
          color = "#ffffff",
          font_family = "Pacifico",
        },
        radius = 12,
      },
      themes_folders = {},
      -- The plugin's bundled fonts (JetBrainsMono Nerd Font)
      fonts_folders = { plugin_root .. "/assets/fonts" },
      line_number_color = "#495162",
      command_output_config = {
        prompt = "❯",
        font_family = "CaskaydiaCove Nerd Font",
        prompt_color = "#F78FB3",
        command_color = "#98C379",
        string_arg_color = "#ff0000",
      },
      code_config = {
        font_family = "CaskaydiaCove Nerd Font",
        breadcrumbs = {
          enable = true,
          separator = "/",
          color = "#80848b",
          font_family = "CaskaydiaCove Nerd Font",
        },
      },
      watermark = {
        content = "CodeSnap.nvim",
        font_family = "Pacifico",
        color = "#ffffff",
      },
      background = {
        start = {
          x = 0,
          y = 0,
        },
        ["end"] = {
          x = "max",
          y = 0,
        },
        stops = {
          {
            position = 0,
            color = "#6bcba5",
          },
          {
            position = 1,
            color = "#caf4c2",
          },
        },
      },
    },
  },
  cwd = plugin_root,
}
