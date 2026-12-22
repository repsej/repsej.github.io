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

// Swaps a game's poster for the game itself when it's clicked. On touch
// screens the poster stays a link to the game's own page, because a game in
// the page would stop the page from scrolling under your finger.
(function () {
  var touch = window.matchMedia && window.matchMedia("(pointer: coarse)").matches;
  if (touch) return;
  Array.prototype.forEach.call(document.querySelectorAll(".game-link[data-game]"), function (link) {
    link.addEventListener("click", function (event) {
      if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
      event.preventDefault();
      var frame = document.createElement("iframe");
      frame.src = link.getAttribute("href");
      frame.title = link.getAttribute("aria-label").replace(/^Play /, "");
      frame.allow = "autoplay; fullscreen";
      frame.allowFullscreen = true;
      // Focus the game, so the keyboard works without clicking it first, and
      // stop arrow keys and space from also scrolling this page.
      frame.addEventListener("load", function () {
        var game = frame.contentWindow;
        game.addEventListener("keydown", function (event) {
          if (/^(Arrow|Page)|^( |Home|End)$/.test(event.key)) event.preventDefault();
        });
        game.focus();
      });
      link.replaceWith(frame);
      frame.focus();
    });
  });
})();

// Short looping clips: click (or Enter/Space) pauses and resumes. Visitors who
// prefer reduced motion get the clips paused on their poster. Without this
// script the clips just autoplay.
(function () {
  var reduceMotion = window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  Array.prototype.forEach.call(document.querySelectorAll(".clip-media"), function (media) {
    var video = media.querySelector("video");
    if (!video) return;
    var name = video.getAttribute("aria-label") || "clip";
    var button = document.createElement("button");
    button.type = "button";
    button.className = "clip-toggle";
    media.appendChild(button);

    function update() {
      media.classList.toggle("is-paused", video.paused);
      button.setAttribute("aria-label", (video.paused ? "Play: " : "Pause: ") + name);
    }
    button.addEventListener("click", function () {
      if (video.paused) video.play(); else video.pause();
    });
    video.addEventListener("play", update);
    video.addEventListener("pause", update);

    if (reduceMotion) {
      video.removeAttribute("autoplay");
      video.pause();
    }
    update();
  });
})();
