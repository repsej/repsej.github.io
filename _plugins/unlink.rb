# Liquid filter that removes links but keeps their text: {{ html | unlink }}.
# The CV uses it so only the contact details are links.
module Unlink
  def unlink(input)
    input.to_s.gsub(%r{<a\b[^>]*>|</a>}, "")
  end
end
Liquid::Template.register_filter(Unlink)
