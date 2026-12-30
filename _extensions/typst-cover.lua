-- A file name is a Typst string, not prose. The Typst writer otherwise
-- escapes the first dot of ../ as markup inside the image argument.
function Meta(meta)
  if FORMAT ~= "typst" or not meta["cover-logo"] then return end
  local path = pandoc.utils.stringify(meta["cover-logo"]):gsub("\\", "/")
  meta["cover-logo-path"] = pandoc.MetaInlines({
    pandoc.RawInline("typst", pandoc.json.encode(path))
  })
  return meta
end
