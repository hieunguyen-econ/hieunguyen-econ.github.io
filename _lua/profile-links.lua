-- {{< profile-links >}}  prints the icon links set in _links.yml.
-- An empty value is shown greyed out instead of as a broken link.
local items = {
  { key = "email",    label = "Email" },
  { key = "linkedin", label = "LinkedIn" },
  { key = "orcid",    label = "ORCID" },
  { key = "ssrn",     label = "SSRN" },
  { key = "scholar",  label = "Google Scholar" },
  { key = "github",   label = "GitHub" },
}

local function escape(s)
  return (s:gsub("&", "&amp;"):gsub('"', "&quot;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end

local function icon(key)
  local path = pandoc.path.join({ quarto.project.directory, "assets", "icons", key .. ".svg" })
  local file = assert(io.open(path, "r"), "Missing icon file: " .. path)
  local svg = file:read("a")
  file:close()
  svg = svg:gsub("<title>.-</title>", ""):gsub("%s+", " ")
  return (svg:gsub("<svg", '<svg aria-hidden="true" fill="currentColor"', 1))
end

-- Pandoc reads YAML text as markdown, which turns "--" into a dash. Undo that.
local function plain(value)
  if value == nil then return "" end
  local s = pandoc.utils.stringify(value)
  s = s:gsub("\u{2014}", "---"):gsub("\u{2013}", "--"):gsub("\u{2026}", "...")
  return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

return {
  ["profile-links"] = function(_, _, meta)
    local profile = meta["contact-links"] or {}
    local out = { '<ul class="profile-links">' }
    for _, item in ipairs(items) do
      local value = plain(profile[item.key])
      local inner = icon(item.key) .. "<span>" .. item.label .. "</span>"
      if value == "" then
        table.insert(out, '<li><span class="profile-link is-empty" title="Link coming soon">'
          .. inner .. '<span class="visually-hidden"> (coming soon)</span></span></li>')
      else
        if item.key == "email" and not value:match("^mailto:") then value = "mailto:" .. value end
        table.insert(out, '<li><a class="profile-link" href="' .. escape(value) .. '">' .. inner .. "</a></li>")
      end
    end
    table.insert(out, "</ul>")
    return pandoc.RawBlock("html", table.concat(out, "\n"))
  end,
}
