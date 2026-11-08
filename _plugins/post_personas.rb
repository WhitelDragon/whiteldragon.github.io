module Jekyll
  # Обратная связь к _data/persona_posts.yml: кладёт в page.persona_refs каждого поста
  # персоналий, которые в нём упоминаются (блок внизу поста в _layouts/post.html).
  # Считается здесь: в Liquid это перебор всех персоналий на каждом из ~3300 постов.
  class PostPersonasGenerator < Generator
    safe true

    def generate(site)
      links = site.data["persona_posts"] || {}
      refs = Hash.new { |hash, slug| hash[slug] = [] }

      # Сначала самые упоминаемые
      Array(site.data["personas"]).sort_by { |persona| -persona["mentions"].to_i }.each do |persona|
        ref = persona.slice("id", "nick", "photo")
        Array(links[persona["id"]]).each { |item| refs[item["slug"]] << ref }
      end

      site.posts.docs.each do |doc|
        slug = doc.data["slug"]
        doc.data["persona_refs"] = refs[slug] if refs.key?(slug)
      end
    end
  end
end
