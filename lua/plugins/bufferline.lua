return {
  "akinsho/bufferline.nvim",
  opts = {
    options = {
      separator_style = "slant",
      indicator = { style = "none" },
      show_buffer_close_icons = false,
      show_close_icon = false,
    },
    highlights = function(defaults)
      local editor_background = { highlight = "Normal", attribute = "bg" }
      local selected_foreground = { highlight = "CursorLineNr", attribute = "fg" }
      local highlights = defaults.highlights

      for name, highlight in pairs(highlights) do
        highlight.bg = editor_background
        highlight.default = false

        local selected = highlights[name .. "_selected"]
        if selected then
          selected.bold = highlight.bold
          selected.italic = highlight.italic
        end
      end

      -- Slanted separators use their foreground for the area outside the label.
      for _, name in ipairs({
        "separator",
        "separator_visible",
        "separator_selected",
        "tab_separator",
        "tab_separator_selected",
      }) do
        highlights[name].fg = editor_background
      end

      highlights.buffer_visible.fg = highlights.background.fg
      highlights.buffer_selected.fg = selected_foreground
      highlights.tab_selected.fg = selected_foreground
      return highlights
    end,
  },
}
