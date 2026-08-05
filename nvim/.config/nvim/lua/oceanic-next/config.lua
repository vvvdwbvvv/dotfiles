local palette = {
  base00 = "#1D2129",
  base01 = "#14171d",
  base02 = "#292e39",
  base03 = "#4c566a",
  base04 = "#8d929c",
  base05 = "#d8dee9",
  base06 = "#e5e9f0",
  base07 = "#eceff4",
  red = "#bf616a",
  orange = "#d08770",
  yellow = "#ebcb8b",
  green = "#a3be8c",
  cyan = "#88c0d0",
  blue = "#81a1c1",
  purple = "#b48ead",
  brown = "#8fbcbb",
}

for name, color in pairs(palette) do
  if vim.g[name] == nil then
    vim.g[name] = color
  end
end

return { colors = palette }
