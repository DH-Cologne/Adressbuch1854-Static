Jekyll::Hooks.register :site, :pre_render do |_, drop|
  drop["i18n"] = drop.site.data["i18n"][drop.site["active_lang"]]
end

Jekyll::Hooks.register :documents, :pre_render do |_, drop|
  drop.page["data"] = drop.site.data[drop.page.collection].find{
    |item| item["id"] === drop.page["_id"]
  }
end
