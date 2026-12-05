local visual_utils = require("codesnap.utils.visual")
local path_utils = require("codesnap.utils.path")
local string_utils = require("codesnap.utils.string")
local static = require("codesnap.static")
local table_utils = require("codesnap.utils.table")
local module = require("codesnap.module")
local config_module = {}

local function get_file_path(show_workspace)
  local relative_path = path_utils.get_relative_path()

  return show_workspace and path_utils.get_workspace() .. "/" .. relative_path or relative_path
end

-- The codesnap renderer replaces every tab with a fixed 2 spaces. Expand tabs
-- ourselves, column-aware, so the snapshot matches the buffer's tab width.
local function get_tab_size()
  local tab_size = static.config.tab_size or vim.bo.tabstop

  return math.max(tonumber(tab_size) or 8, 1)
end

local function expand_tabs(code, tab_size)
  if not code:find("\t", 1, true) then
    return code
  end

  local lines = vim.split(code, "\n", { plain = true })

  for i, line in ipairs(lines) do
    local parts = vim.split(line, "\t", { plain = true })
    local expanded = parts[1]

    for j = 2, #parts do
      local width = vim.fn.strdisplaywidth(expanded)
      expanded = expanded .. string.rep(" ", tab_size - width % tab_size) .. parts[j]
    end

    lines[i] = expanded
  end

  return table.concat(lines, "\n")
end

function config_module.get_config()
  local code = expand_tabs(visual_utils.get_selected_text(), get_tab_size())
  local start_line_number = static.config.show_line_number and visual_utils.get_start_line_number() or nil

  if string_utils.is_str_empty(code) then
    error("No code is selected", 0)
    return
  end

  local code_content = {
    content = code,
    start_line_number = start_line_number,
    file_path = get_file_path(static.config.show_workspace),
  }

  local config = table_utils.assign(static.config.snapshot_config, {
    content = code_content,
    theme = module.load_generator(true).parse_code_theme(static.config.snapshot_config.theme),
  })

  return config
end

return config_module
