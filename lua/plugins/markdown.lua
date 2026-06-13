return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  opts = {
    preset = "lazy",
    heading = {
      icons = { "# ", "## ", "### ", "#### ", "##### ", "###### " },
    },
    code = {
      language_icon = false,
    },
    link = {
      image = "↗ ",
      email = "✉ ",
      hyperlink = "↗ ",
      wiki = { icon = "↗ " },
    },
  },
}
