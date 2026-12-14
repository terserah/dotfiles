local SENTINEL = "\u{E000}"
local CHUNK = 16

local function escape_code(text)
  local doc = pandoc.Pandoc({ pandoc.Plain({ pandoc.Code(text) }) })
  local tex = pandoc.write(doc, "latex")
  return tex:match("^\\texttt{(.*)}%s*$")
end

local function add_breaks(text)
  return (text:gsub("%S+", function(run)
    if #run <= CHUNK then
      return run
    end
    local out = {}
    local n = 0
    for ch in run:gmatch(utf8.charpattern) do
      out[#out + 1] = ch
      n = n + 1
      if n % CHUNK == 0 then
        out[#out + 1] = SENTINEL
      end
    end
    return table.concat(out)
  end))
end

function Code(el)
  if not el.text:find("%S") then
    return nil
  end
  local body = escape_code(add_breaks(el.text))
  if not body then
    return nil
  end
  body = body:gsub(SENTINEL, "\\allowbreak{}")
  return pandoc.RawInline("latex", "\\texttt{" .. body .. "}")
end
