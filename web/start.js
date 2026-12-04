async function start() {
  if ('serviceWorker' in navigator) {
    try {
      await navigator.serviceWorker.register('offline_worker.js');
      await navigator.serviceWorker.ready;
      if (!navigator.serviceWorker.controller) {
        await new Promise(resolve => navigator.serviceWorker.addEventListener(
          'controllerchange', resolve, {once: true}));
      }
      const cache = await caches.open('character-catalog-shell-v1');
      await cache.addAll(['./', 'index.html', 'start.js']);
    } catch (_) {}
  }
  const script = document.createElement('script');
  script.src = 'flutter_bootstrap.js';
  document.body.appendChild(script);
}
start();
