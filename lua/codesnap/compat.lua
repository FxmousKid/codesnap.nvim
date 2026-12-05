-- Translate the flat v1 setup keys into the v2 schema, so configs written for
-- v1 keep working. v2 keys always win over translated v1 keys.
local compat = {}

-- v1 built-in background themes, as linear gradients from left to right
local BG_THEMES = {
  default = { { 0, "#3A1C71" }, { 0.5, "#D76D77" }, { 0.95, "#FFAF7B" } },
  sea = { { 0, "#1FA2FF" }, { 0.4, "#12D8FA" }, { 0.95, "#A6FFCB" } },
  grape = { { 0.28, "#675AF7" }, { 0.95, "#BD65FA" } },
  peach = { { 0.22, "#DD5E89" }, { 0.95, "#F7BB97" } },
  summer = { { 0.28, "#F8A5C2" }, { 0.95, "#74B9FF" } },
  bamboo = { { 0.22, "#6BCBA5" }, { 0.95, "#CAF4C2" } },
  dusk = { { 0.22, "#FF626E" }, { 0.95, "#FFBE71" } },
}

local V1_KEYS = {
  "has_line_number",
  "has_breadcrumbs",
  "breadcrumbs_separator",
  "watermark",
  "watermark_font_family",
  "code_font_family",
  "bg_theme",
  "bg_color",
  "mac_window_bar",
}

local function background(theme)
  local stops = {}

  for _, stop in ipairs(BG_THEMES[theme] or {}) do
    table.insert(stops, { position = stop[1], color = stop[2] })
  end

  return { start = { x = 0, y = 0 }, ["end"] = { x = "max", y = 0 }, stops = stops }
end

function compat.translate(config)
  if config == nil then
    return {}
  end

  local v1 = {}

  for _, key in ipairs(V1_KEYS) do
    if config[key] ~= nil and not (key == "watermark" and type(config[key]) == "table") then
      v1[key] = config[key]
      config[key] = nil
    end
  end

  if next(v1) == nil then
    return config
  end

  local snapshot = {}

  if v1.mac_window_bar ~= nil then
    snapshot.window = { mac_window_bar = v1.mac_window_bar }
  end

  if v1.code_font_family or v1.has_breadcrumbs ~= nil or v1.breadcrumbs_separator then
    snapshot.code_config = {
      font_family = v1.code_font_family,
      breadcrumbs = { enable = v1.has_breadcrumbs, separator = v1.breadcrumbs_separator },
    }
  end

  if v1.watermark or v1.watermark_font_family then
    snapshot.watermark = { content = v1.watermark, font_family = v1.watermark_font_family }
  end

  if v1.bg_color then
    snapshot.background = v1.bg_color
  elseif v1.bg_theme and BG_THEMES[v1.bg_theme] then
    snapshot.background = background(v1.bg_theme)
  end

  if v1.has_line_number ~= nil and config.show_line_number == nil then
    config.show_line_number = v1.has_line_number
  end

  config.snapshot_config = vim.tbl_deep_extend("force", snapshot, config.snapshot_config or {})

  return config
end

return compat
