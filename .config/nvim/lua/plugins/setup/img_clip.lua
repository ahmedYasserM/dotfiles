-- img-clip configuration
local img_clip = require("img-clip")
img_clip.setup({
  default = {
    dir_path = "assets/img",
    extension = "png",
    embed_image_as_markdown = true,
    prompt_for_file_name = true,
  },
})
