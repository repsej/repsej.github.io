# Prints the CV (/cv/) and the FFCAI article (/ffcai/) to PDFs in assets/
# after every build, including `jekyll serve` rebuilds, so the PDFs always
# match the site. See scripts/build-pdfs.sh. Needs Chrome and Python 3.
# In production builds a failure stops the build; locally it only warns.
Jekyll::Hooks.register :site, :post_write do |site|
  script = File.join(site.source, "scripts", "build-pdfs.sh")
  next if system(script, site.dest, out: File::NULL)

  message = "PDFs: scripts/build-pdfs.sh failed (are Chrome and Python 3 installed?)"
  raise message if Jekyll.env == "production"
  Jekyll.logger.warn message
end
