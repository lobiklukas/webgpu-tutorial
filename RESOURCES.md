# Resources

A grouped reading list — each exercise's `README.md` links into the relevant chapter here. If you only read one thing per group, read the **first** entry.

## WebGPU + WGSL fundamentals

- [WebGPU Fundamentals](https://webgpufundamentals.org/) — the canonical hands-on tutorial site. Start with "Fundamentals", then "Inter-stage variables", "Uniforms".
- [Tour of WGSL](https://google.github.io/tour-of-wgsl/) (Google) — short runnable WGSL samples; great for syntax lookups.
- [WGSL spec (W3C)](https://www.w3.org/TR/WGSL/) — reference, not tutorial. Look up `@builtin`, `var<uniform>`, and built-in functions when you need ground truth.
- [MDN WebGPU API](https://developer.mozilla.org/en-US/docs/Web/API/WebGPU_API) — authoritative JS-side API docs.
- [From WebGL to WebGPU (Chrome team)](https://developer.chrome.com/docs/web-platform/webgpu/from-webgl-to-webgpu) — useful even if you've never written WebGL: explains the *why* of the new pipeline-based model.

## Shader-art math (written in GLSL, but the math is 1:1 in WGSL)

- [The Book of Shaders](https://thebookofshaders.com/) — the standard intro to fragment-shader art. Chapters 5–13 cover shapes, colors, randomness, noise, FBM.
- [Inigo Quilez articles](https://iquilezles.org/articles/) — the canonical source for:
  - [2D distance functions](https://iquilezles.org/articles/distfunctions2d/)
  - [3D distance functions](https://iquilezles.org/articles/distfunctions/)
  - [Smooth minimum (`smin`)](https://iquilezles.org/articles/smin/)
  - [Palettes](https://iquilezles.org/articles/palettes/)
  - [Raymarching distance fields](https://iquilezles.org/articles/raymarchingdf/)
  - [Useful little functions](https://iquilezles.org/articles/functions/)
- [Shadertoy](https://www.shadertoy.com/) — read other people's fragment shaders. Sort by "Hot" or browse the "How To" tag.
- [Maxime Heckel — Painting with Math: A Gentle Study of Raymarching](https://blog.maximeheckel.com/posts/painting-with-math-a-gentle-study-of-raymarching/) — long-form walkthrough.

## Svelte / Vite specifics

- [SvelteKit `adapter-static` docs](https://svelte.dev/docs/kit/adapter-static)
- [Vite asset import (`?raw`)](https://vite.dev/guide/assets.html#importing-asset-as-string)
- [`@webgpu/types` on npm](https://www.npmjs.com/package/@webgpu/types)

## Debugging WebGPU

When something doesn't draw, work down this list:

1. **Open the browser console.** Validation errors show up there with helpful messages — the WebGPU implementations are very chatty.
2. **Check `device.lost`.** If you see "GPU device lost" overlay, the driver crashed — usually a buffer-size or alignment mistake.
3. **Wrap suspicious code in `pushErrorScope('validation')` / `popErrorScope().then(...)`** to capture the exact validation error from a specific call.
4. **Use Chrome DevTools' WebGPU panel.** It can record a frame, inspect command buffers, and show the actual bound resources.
5. **Print from WGSL.** WGSL doesn't have `printf`. Instead, encode the value you want to see as a color: `return vec4f(value, 0, 0, 1)`. The pixel color *is* your `printf`.

## A few "must-read" cards

- **NDC**: `(-1, -1)` is the bottom-left, `(1, 1)` is the top-right. The center is `(0, 0)`. The viewport flips y in screen pixels — but in NDC, y points up.
- **Uniform buffer alignment**: a `vec3f` *occupies* 12 bytes but is *aligned* to 16. The easiest workaround is to pack `vec3f + f32` together, or pad to `vec4f`.
- **Inter-stage variables** are interpolated for free — this is the *only* way data crosses from `vs_main` to `fs_main`.
- **`pass.draw(N)`** with no vertex buffer runs the vertex shader N times with `@builtin(vertex_index) = 0..N-1`. The classic fullscreen-triangle trick relies on this.
