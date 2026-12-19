-- maki-index-vala: Vala index support for maki.
--
-- Registers the vala tree-sitter grammar and adds an index spec layer so
-- `.vala` files get a compact skeleton (namespaces, classes, interfaces,
-- structs, enums, delegates, methods, properties, fields, and constants).

local function layer(prev, file)
  local specs, err = prev(file)
  specs = specs or { err }
  if file.ext == "vala" then
    local ok, add_err = maki.treesitter.language.add("vala")
    if not ok then
      table.insert(specs, add_err)
    else
      table.insert(specs, function(U)
        local spec = require("vala")(U)
        spec.version, spec.parser = 1, "vala"
        return spec
      end)
    end
  end
  return specs
end

maki.api.set_slot("index.languages", layer)
