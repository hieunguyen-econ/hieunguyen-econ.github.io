-- Used by every page in reports/. Adds, right under the title block:
--   * the tags from the report header
--   * a "Download PDF" button, if `pdf:` names a file that exists
--     in the report's folder (or is a web link)
local function exists(name)
  local dir = pandoc.path.directory(quarto.doc.input_file)
  local file = io.open(pandoc.path.join({ dir, name }), "r")
  if file then file:close() end
  return file ~= nil
end

function Pandoc(doc)
  local meta, top = doc.meta, pandoc.List()
  if meta.pdf then
    local pdf = pandoc.utils.stringify(meta.pdf)
    if pdf:match("^https?://") or (pdf ~= "" and exists(pdf)) then
      top:insert(pandoc.Div(pandoc.Para(pandoc.Link("Download PDF", pdf, "",
        pandoc.Attr("", { "btn", "btn-primary" }))), pandoc.Attr("", { "report-actions" })))
    elseif pdf ~= "" then
      quarto.log.warning("PDF not found, so no download button is shown: " .. pdf)
    end
  end
  local tags = meta["report-tags"] and pandoc.utils.stringify(meta["report-tags"]) or ""
  if tags ~= "" then
    top:insert(pandoc.Div(pandoc.Para({ pandoc.Strong("Tags: "), pandoc.Str(tags) }),
      pandoc.Attr("", { "report-tags" })))
  end
  doc.blocks = top .. doc.blocks
  return doc
end
