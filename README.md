# Web Shaders — SvelteKit + WebGPU

A learn-by-doing curriculum for writing modern web shaders. Six self-contained exercises take you from "what is a render pass" to a tiny WGSL raymarcher.

Stack: **SvelteKit 2 + Svelte 5 + Vite + TypeScript + WebGPU (WGSL)**.

## Browser requirements

You need a browser that exposes `navigator.gpu`. In 2026 that's:

- Chrome / Edge / Opera 113+ on Windows, macOS, ChromeOS
- Safari 17.4+ on macOS 14+ / iOS 17.4+
- Firefox 141+ on Windows; recent nightly on macOS/Linux

If WebGPU is missing, each exercise shows a clear error overlay rather than silently failing.

## Run it

```bash
npm install
npm run dev
```

Open `http://localhost:5173`. The landing page lists all six exercises.

```bash
npm run build && npm run preview   # static SPA build
```

## Curriculum

| # | Exercise | What you'll learn |
|---|---|---|
| 1 | [Clear color](src/routes/01-clear/README.md) | WebGPU plumbing: adapter → device → render pass. No shaders yet. |
| 2 | [Hello triangle](src/routes/02-triangle/README.md) | Your first WGSL: vertex + fragment entry points, hardcoded positions. |
| 3 | [Uniforms & animation](src/routes/03-uniforms/README.md) | Uniform buffers, bind groups, inter-stage variables. |
| 4 | [SDF shapes](src/routes/04-sdf-shapes/README.md) | Fullscreen triangle, signed distance functions, `smoothstep`, `smin`. |
| 5 | [Patterns & noise](src/routes/05-patterns-noise/README.md) | Hash, value noise, FBM, IQ palettes. |
| 6 | [Raymarching primer](src/routes/06-raymarching/README.md) | Camera rays, sphere tracing, normals, Lambert lighting. |

Each exercise has a `+page.svelte` (the JS scaffolding), a `shader.wgsl` from #2 onwards (where the TODOs live), and a `README.md` with goals and a checklist.

## How the project is laid out

```
src/
├── lib/
│   ├── WebGPUCanvas.svelte   # shared: device init, RAF loop, resize, fallback
│   ├── gpu.ts                # requestDevice() helper
│   └── types.ts              # shared TS mirrors of WGSL uniform structs
└── routes/
    ├── +layout.{svelte,ts}   # nav + disable SSR
    ├── +page.svelte          # landing
    ├── 01-clear/
    ├── 02-triangle/
    │   ├── +page.svelte
    │   ├── shader.wgsl
    │   └── README.md
    └── …
```

WGSL files are imported as strings via Vite's built-in `?raw` suffix, so editing a `.wgsl` file triggers HMR and the shader pipeline rebuilds automatically.

## When you get stuck

See [`RESOURCES.md`](RESOURCES.md) for grouped links to WebGPU references, shader-art math primers, and Svelte/Vite specifics. Every exercise's README links to the specific chapter relevant to that exercise.
