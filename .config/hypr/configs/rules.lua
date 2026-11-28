local function centered_float(name, class, center)
  if center == nil then
    center = true
  end

  hl.window_rule({
    name = name,
    match = { class = class },
    float = true,
    center = true,
  })
end

centered_float("float terminal", "com.mitchellh.ghostty")
centered_float("float annotator", "com.gabm.satty")
centered_float("float helium", "helium")
centered_float("float file-manager", "nemo")
