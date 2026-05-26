# 02 — Hello triangle

Your first WGSL shader. The vertex stage runs 3 times (once per vertex) and the fragment stage runs once per pixel inside the triangle. Edit `shader.wgsl` and watch HMR.

## Goal

Get a single triangle on screen by writing the smallest possible vertex + fragment shader, then driving it with a render pipeline.

## Concepts introduced

- WGSL entry points: `@vertex` and `@fragment`
- Builtins: `@builtin(vertex_index)` and `@builtin(position)`
- `device.createShaderModule(...)` and `createRenderPipeline(...)`
- Normalized Device Coordinates (NDC: -1..1 in x and y)
- The `pass.setPipeline()` + `pass.draw(vertexCount)` sequence

## TODO

- [ ] Fill in `vs_main` in `shader.wgsl` so each of the 3 vertices returns a different NDC position.
- [ ] Return a non-black color from `fs_main`.
- [ ] Bonus: change `pass.draw(3)` to `pass.draw(6)` and extend the position array to 6 — what shape can you draw with two triangles?

## Stuck? Read this

- [WebGPU Fundamentals — Fundamentals (triangle section)](https://webgpufundamentals.org/webgpu/lessons/webgpu-fundamentals.html)
- [Tour of WGSL — §1 and §2](https://google.github.io/tour-of-wgsl/)
- [WGSL spec — built-in values](https://www.w3.org/TR/WGSL/#built-in-values)
