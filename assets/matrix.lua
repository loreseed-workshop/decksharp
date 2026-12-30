-- Fixed five-field CSV (validated before rendering).
function RawBlock(block)
  if block.format ~= "html" or not block.text:find("DECK_MATRIX") then return end
  local cards = {}
  for line in io.lines("decksharp_matrix.csv") do
    local rank, suit, edges, primary, modifier =
      line:match("^([^,]+),([^,]+),([^,]+),([^,]+),([^,\r]+)")
    if rank and rank ~= "Valore" then
      if rank == "Jolly" then rank = "Joker" end
      table.insert(cards, {rank, suit, edges, primary, modifier})
    end
  end
  assert(#cards == 54, "Check decksharp_matrix.csv")
  block.text = block.text:gsub("DECK_MATRIX", function() return pandoc.json.encode(cards) end)
  return block
end
