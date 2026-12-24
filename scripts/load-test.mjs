import { createAppServer, createDefaultDependencies } from '../apps/api/dist/server.js';

const CONCURRENCY = Number.parseInt(process.env['LOAD_CONCURRENCY'] ?? '25', 10);
const TOTAL_REQUESTS = Number.parseInt(process.env['LOAD_REQUESTS'] ?? '250', 10);

function percentile(sorted, p) {
  const idx = Math.min(sorted.length - 1, Math.max(0, Math.ceil((p / 100) * sorted.length) - 1));
  return sorted[idx] ?? 0;
}

const deps = createDefaultDependencies();
deps.catalogService.seedCategory({ id: 'cat-load', slug: 'coffee', name: 'Coffee', nameAm: 'ቡና' });
const sellerActor = {
  sub: 'load-seller',
  role: 'seller',
  sellerId: 'load-seller',
  sid: 'load',
  mfaVerified: true,
  iat: 0,
  exp: 9999999999,
};
for (let i = 0; i < 200; i += 1) {
  deps.catalogService.createListing(sellerActor, {
    categoryId: 'cat-load',
    title: `Holiday Coffee Gift ${String(i)}`,
    titleAm: `የበዓል ቡና ስጦታ ${String(i)}`,
    description: 'Roasted Ethiopian beans',
    priceSantim: 85000 + i * 100,
    areaName: i % 2 === 0 ? 'Bole' : 'Yeka',
  });
}

const server = createAppServer(deps);
await new Promise((resolve) => server.listen(0, resolve));
const addr = server.address();
const baseUrl = `http://127.0.0.1:${String(addr.port)}`;

const latencies = [];
let errors = 0;
let completed = 0;
const startedAt = performance.now();

async function worker() {
  while (true) {
    const idx = completed;
    completed += 1;
    if (idx >= TOTAL_REQUESTS) break;
    const t0 = performance.now();
    try {
      const path = idx % 4 === 0 ? '/healthz' : `/listings?q=${encodeURIComponent('ቡና')}&area=Bole`;
      const simulatedIp = `196.188.${String(Math.floor(idx / 25))}.${String((idx % 25) + 1)}`;
      const res = await fetch(`${baseUrl}${path}`, {
        headers: { 'X-Forwarded-For': simulatedIp },
      });
      if (res.status !== 200) errors += 1;
      await res.text();
    } catch {
      errors += 1;
    } finally {
      latencies.push(performance.now() - t0);
    }
  }
}

await Promise.all(Array.from({ length: CONCURRENCY }, () => worker()));
const elapsedMs = performance.now() - startedAt;

await new Promise((resolve, reject) => server.close((err) => (err ? reject(err) : resolve())));

latencies.sort((a, b) => a - b);
const rps = (TOTAL_REQUESTS / (elapsedMs / 1000)).toFixed(1);

console.log(
  JSON.stringify(
    {
      requests: TOTAL_REQUESTS,
      concurrency: CONCURRENCY,
      errors,
      elapsedMs: Number(elapsedMs.toFixed(1)),
      rps: Number(rps),
      p50Ms: Number(percentile(latencies, 50).toFixed(2)),
      p95Ms: Number(percentile(latencies, 95).toFixed(2)),
      p99Ms: Number(percentile(latencies, 99).toFixed(2)),
    },
    null,
    2,
  ),
);

if (errors > 0 || percentile(latencies, 95) > 1000) {
  process.exit(1);
}
