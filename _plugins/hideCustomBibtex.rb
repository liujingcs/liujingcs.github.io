module Jekyll
  module HideCustomBibtex
    def hideCustomBibtex(input)
      keywords = @context.registers[:site].config['filtered_bibtex_keywords']
      input.each_line.filter_map do |line|
        field = line[/^\s*(\w+)\s*=/, 1]
        next if keywords.include?(field)

        # Equal-contribution markers are for display only, not part of a surname.
        field == 'author' ? line.gsub(/\*(?=,)/, '') : line
      end.join
    end
  end
end

Liquid::Template.register_filter(Jekyll::HideCustomBibtex)
