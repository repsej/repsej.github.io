# Prints the CV page (/cv/) to assets/jesper-rasmussen-cv.pdf after every
# build, including `jekyll serve` rebuilds, so the PDF always matches the site.
# Needs Chrome. In production builds a failure stops the build; locally it
# only warns.
Jekyll::Hooks.register :site, :post_write do |site|
  script = File.join(site.source, "scripts", "build-cv.sh")
  next if system(script, site.dest, out: File::NULL)

  message = "CV PDF: scripts/build-cv.sh failed (is Chrome installed?)"
  raise message if Jekyll.env == "production"
  Jekyll.logger.warn message
end
