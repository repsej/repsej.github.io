// Lets the game open offline: network first, last saved copy as fallback.
onfetch = e => e.respondWith(
  fetch(e.request).then(r => {
    const copy = r.clone();
    e.waitUntil(caches.open('jotun').then(c => c.put(e.request, copy)));
    return r;
  }).catch(() => caches.match(e.request))
);
