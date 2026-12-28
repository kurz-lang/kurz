// Adds the two headers that a browser wants before a page may share memory with its worker, for servers that do not send them
addEventListener("install", () => skipWaiting());
addEventListener("activate", event => event.waitUntil(clients.claim()));
addEventListener("fetch", event => {
  if (new URL(event.request.url).origin != location.origin) return;
  event.respondWith(fetch(event.request).then(answer => {
    const headers = new Headers(answer.headers);
    headers.set("Cross-Origin-Opener-Policy", "same-origin");
    headers.set("Cross-Origin-Embedder-Policy", "require-corp");
    headers.set("Cross-Origin-Resource-Policy", "same-origin");
    return new Response([204, 304].includes(answer.status) ? null : answer.body, {status: answer.status, statusText: answer.statusText, headers});
  }));
});
