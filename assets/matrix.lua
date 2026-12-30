-- Embed the specification at render time so the viewer works offline.
function RawBlock(block)
  if block.format ~= "html" or not block.text:find("DECK_MATRIX") then return end
  local cards = {}
  for line in io.lines("docs/en/decksharp_specs.md") do
    local rank, suit, edges, primary, modifier =
      line:match("^| ([^ |]+) | ([^ |]+) | ([^ |]+) | ([^ |]+) | ([^ |]+) |")
    if suit and (("♥♦♣♠"):find(suit, 1, true) or rank == "Joker") then
      table.insert(cards, {rank, suit, edges, primary, modifier})
    end
  end
  assert(#cards == 54, "Check the DECK# annotation matrix")
  block.text = block.text:gsub("DECK_MATRIX", function() return pandoc.json.encode(cards) end)
  return block
end
