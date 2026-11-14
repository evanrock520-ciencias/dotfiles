-- Minimal viewer: browse the opened image's folder in natural order.
swayimg.mode = "viewer"
swayimg.overlay = false
swayimg.text.visible = false
swayimg.imagelist.order = "numeric"
swayimg.imagelist.adjacent = true
swayimg.imagelist.recursive = false
swayimg.viewer.default_scale = "optimal"
swayimg.viewer.default_position = "center"
swayimg.viewer.preload = 1
swayimg.viewer.history = 1

swayimg.viewer.on_key("left", function()
  swayimg.viewer.open("prev")
end)
swayimg.viewer.on_key("right", function()
  swayimg.viewer.open("next")
end)
swayimg.viewer.on_key("Escape", function()
  swayimg.exit()
end)
