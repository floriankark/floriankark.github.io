# Tufte-style Liquid tags for Jekyll.
#
# All tags that wrap text are *block* tags, so note text can contain any
# characters (quotes, commas, apostrophes) plus Markdown: links, *italics*,
# `code`, even other Liquid tags.
#
#   {% sidenote %}Numbered note in the margin.{% endsidenote %}
#   {% marginnote %}Unnumbered note in the margin.{% endmarginnote %}
#   {% citenote smith2024 %}            numbered sidenote holding a reference from papers.bib
#   {% marginfigure /assets/img/a.svg %}Caption.{% endmarginfigure %}
#   {% figure /assets/img/a.svg %}Caption (shown in the margin).{% endfigure %}
#   {% fullwidth /assets/img/a.svg %}Caption.{% endfullwidth %}
#   {% newthought %}Opening words{% endnewthought %}
#   {% epigraph Author, Source %}Quote text.{% endepigraph %}
#
# See WRITING.md for usage examples.

require "kramdown"

module Tufte
  # --- helpers ------------------------------------------------------------
  module Helpers
    # Unique, per-page ids for the checkbox toggles used on small screens.
    def next_id(context, prefix)
      reg = (context.registers[:tufte_ids] ||= Hash.new(0))
      page = context.registers[:page] ? context.registers[:page]["url"].to_s : ""
      key = "#{page}#{prefix}"
      reg[key] += 1
      "#{prefix}-#{reg[key]}"
    end

    # Render Markdown to a single line of inline HTML (no wrapping <p>, no
    # newlines), so the output can sit safely inside a paragraph.
    def inline_md(text, context)
      site = context.registers[:site]
      opts = site ? (site.config["kramdown"] || {}) : {}
      html = Kramdown::Document.new(
        text.to_s.strip,
        input: "GFM",
        hard_wrap: false,
        math_engine: opts["math_engine"] || "mathjax",
        auto_ids: false
      ).to_html
      html = html.strip
      html = html.sub(/\A<p>/, "").sub(%r{</p>\z}, "")
      # Several paragraphs inside one note: keep them visually separate
      html = html.gsub(%r{</p>\s*<p>}, "<br><br>")
      html.gsub(/\s*\n\s*/, " ")
    end

    # Prefix site-relative paths ("/assets/...") with baseurl.
    def url_for(path, context)
      path = path.to_s.strip
      return path if path =~ %r{\A[a-z]+://}i || !path.start_with?("/")
      site = context.registers[:site]
      base = site ? site.config["baseurl"].to_s.chomp("/") : ""
      "#{base}#{path}"
    end

    def alt_from(caption_html)
      caption_html.gsub(/<[^>]+>/, "").gsub('"', "&quot;")[0, 200]
    end
  end

  # --- text notes ---------------------------------------------------------
  class SideNote < Liquid::Block
    include Helpers
    def render(context)
      id = next_id(context, "sn")
      body = inline_md(super, context)
      %(<label for="#{id}" class="margin-toggle sidenote-number"></label>) +
        %(<input type="checkbox" id="#{id}" class="margin-toggle"/>) +
        %(<span class="sidenote">#{body}</span>)
    end
  end

  class MarginNote < Liquid::Block
    include Helpers
    def render(context)
      id = next_id(context, "mn")
      body = inline_md(super, context)
      %(<label for="#{id}" class="margin-toggle">&#8853;</label>) +
        %(<input type="checkbox" id="#{id}" class="margin-toggle"/>) +
        %(<span class="marginnote">#{body}</span>)
    end
  end

  # {% citenote key %} -> numbered sidenote with the formatted reference.
  class CiteNote < Liquid::Tag
    include Helpers
    def initialize(tag_name, markup, tokens)
      super
      @key = markup.strip
    end

    def render(context)
      id = next_id(context, "sn")
      ref = Liquid::Template.parse("{% reference #{@key} %}").render!(context)
      # make bare URLs/DOIs in the formatted reference clickable
      ref = ref.gsub(%r{(?<![">=])(https?://[^\s<]+?)(\.?)(?=\s|<|\z)}) { %(<a href="#{$1}">#{$1}</a>#{$2}) }
      %(<label for="#{id}" class="margin-toggle sidenote-number"></label>) +
        %(<input type="checkbox" id="#{id}" class="margin-toggle"/>) +
        %(<span class="sidenote cite">#{ref.gsub(/\s*\n\s*/, " ")}</span>)
    end
  end

  # --- figures ------------------------------------------------------------
  class FigureBase < Liquid::Block
    include Helpers
    def initialize(tag_name, markup, tokens)
      super
      @src = markup.strip
    end
  end

  # Small figure in the margin, sits inside a paragraph.
  class MarginFigure < FigureBase
    def render(context)
      id = next_id(context, "mf")
      cap = inline_md(super, context)
      %(<label for="#{id}" class="margin-toggle">&#8853;</label>) +
        %(<input type="checkbox" id="#{id}" class="margin-toggle"/>) +
        %(<span class="marginnote"><img class="marginfig" src="#{url_for(@src, context)}" alt="#{alt_from(cap)}"><br>#{cap}</span>)
    end
  end

  # Figure in the main text column, caption in the margin. Put it on its own
  # line with blank lines around it.
  class MainFigure < FigureBase
    def render(context)
      id = next_id(context, "mn")
      cap = inline_md(super, context)
      %(<figure><label for="#{id}" class="margin-toggle">&#8853;</label>) +
        %(<input type="checkbox" id="#{id}" class="margin-toggle"/>) +
        %(<span class="marginnote">#{cap}</span>) +
        %(<img src="#{url_for(@src, context)}" alt="#{alt_from(cap)}"></figure>)
    end
  end

  # Figure spanning text column and margin. Own line, blank lines around.
  class FullWidth < FigureBase
    def render(context)
      cap = inline_md(super, context)
      %(<figure class="fullwidth"><img src="#{url_for(@src, context)}" alt="#{alt_from(cap)}">) +
        %(<figcaption>#{cap}</figcaption></figure>)
    end
  end

  # --- typography ---------------------------------------------------------
  class NewThought < Liquid::Block
    def render(context)
      %(<span class="newthought">#{super.strip}</span>)
    end
  end

  # Chapter-style quote. Own line, blank lines around.
  class Epigraph < Liquid::Block
    include Helpers
    def initialize(tag_name, markup, tokens)
      super
      @attribution = markup.strip
    end

    def render(context)
      quote = inline_md(super, context)
      foot = @attribution.empty? ? "" : %(<footer>#{inline_md(@attribution, context)}</footer>)
      %(<div class="epigraph"><blockquote><p>#{quote}</p>#{foot}</blockquote></div>)
    end
  end

  # --- filter: wrap the page into <section>s at every <h2> ---------------
  # tufte.css sizes paragraphs, lists and figures only inside <section>.
  module Filters
    def sectionize(html)
      # kramdown leaves display math (\[ ... \]) outside any <p>; wrap it
      # so it gets the text column's width.
      html = html.to_s.gsub(/^(\\\[.*?\\\])$/m) { %(<p class="math">#{$1}</p>) }
      parts = html.split(/(?=<h2[\s>])/)
      parts.reject { |p| p.strip.empty? }
           .map { |p| "<section>\n#{p}\n</section>" }
           .join("\n")
    end
  end
end

Liquid::Template.register_tag("sidenote", Tufte::SideNote)
Liquid::Template.register_tag("marginnote", Tufte::MarginNote)
Liquid::Template.register_tag("citenote", Tufte::CiteNote)
Liquid::Template.register_tag("marginfigure", Tufte::MarginFigure)
Liquid::Template.register_tag("figure", Tufte::MainFigure)
Liquid::Template.register_tag("fullwidth", Tufte::FullWidth)
Liquid::Template.register_tag("newthought", Tufte::NewThought)
Liquid::Template.register_tag("epigraph", Tufte::Epigraph)
Liquid::Template.register_filter(Tufte::Filters)
