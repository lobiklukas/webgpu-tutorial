# 03 — Uniforms & animation

The shader is no longer a closed box — JS now feeds it `time` and `resolution` through a uniform buffer. The vertex stage also passes UV coordinates to the fragment stage; the GPU interpolates them across the triangle for free.

## Goal

Push data from JS into WGSL and animate. Once uniforms work, every later exercise builds on this exact pattern.

## Concepts introduced

- WGSL `struct` + `@group(0) @binding(0) var<uniform>`
- JS side: `createBuffer` with `UNIFORM | COPY_DST` usage
- `createBindGroup` wiring a buffer to a binding slot
- `device.queue.writeBuffer` to push fresh values each frame
- Inter-stage variables: `@location(N)` attributes flowing vs → fs
- Buffer alignment: why a stray `_pad` field exists in the struct

## TODO

- [ ] In `fs_main`, animate at least one color channel with `uniforms.time`.
- [ ] Use `sin(uniforms.time + uv.x * 6.283)` to make a stripe travel across the triangle.
- [ ] Scale `uv` by `uniforms.resolution` to think in pixel space.

## Stuck? Read this

- [WebGPU Fundamentals — Uniforms](https://webgpufundamentals.org/webgpu/lessons/webgpu-uniforms.html)
- [Tour of WGSL — structs and bindings](https://google.github.io/tour-of-wgsl/)
- [WebGPU Fundamentals — Inter-stage variables](https://webgpufundamentals.org/webgpu/lessons/webgpu-inter-stage-variables.html)
