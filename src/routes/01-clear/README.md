# 01 — Clear color

The simplest WebGPU program: configure a canvas, begin a render pass that clears it, end the pass. No shaders. No vertex data. Just *setup* and a draw call's worth of plumbing.

## Goal

Understand the minimum WebGPU draw cycle:

```
adapter → device → context → command encoder → render pass → submit
```

Once that loop works, every later exercise just slots a pipeline into the same loop.

## Concepts introduced

- `navigator.gpu.requestAdapter()` and `adapter.requestDevice()`
- `canvas.getContext('webgpu')` and `context.configure(...)`
- `device.createCommandEncoder()` and `encoder.beginRenderPass(...)`
- Color attachments, `loadOp: 'clear'`, `storeOp: 'store'`
- The `device.queue.submit([encoder.finish()])` handoff

## TODO

- [ ] Change the clear color from black to magenta (`{ r: 1, g: 0, b: 1, a: 1 }`).
- [ ] Animate the clear color using the `time` argument — try a 3-channel phased sine:
  ```ts
  r = 0.5 + 0.5 * Math.sin(time)
  g = 0.5 + 0.5 * Math.sin(time + (2 * Math.PI) / 3)
  b = 0.5 + 0.5 * Math.sin(time + (4 * Math.PI) / 3)
  ```
- [ ] Slow the animation by scaling `time` (e.g. `time * 0.3`).

## Stuck? Read this

- [WebGPU Fundamentals — Fundamentals](https://webgpufundamentals.org/webgpu/lessons/webgpu-fundamentals.html) (skim the "first program" section)
- [MDN — WebGPU API overview](https://developer.mozilla.org/en-US/docs/Web/API/WebGPU_API)
