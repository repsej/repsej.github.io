// Swaps a YouTube thumbnail for the real player when it's clicked, so the
// player only loads for people who want to watch. Without this script the
// thumbnail is a plain link to YouTube.
(function () {
  Array.prototype.forEach.call(document.querySelectorAll(".video-link[data-video]"), function (link) {
    link.addEventListener("click", function (event) {
      if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
      event.preventDefault();
      var frame = document.createElement("iframe");
      frame.src = "https://www.youtube-nocookie.com/embed/" + link.dataset.video + "?autoplay=1";
      frame.title = link.getAttribute("aria-label").replace(/^Play video: /, "");
      frame.allow = "autoplay; encrypted-media; picture-in-picture; fullscreen";
      frame.allowFullscreen = true;
      link.replaceWith(frame);
    });
  });
})();
