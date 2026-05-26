<script lang="ts">
  import WebGPUCanvas, { type SetupFn } from "$lib/WebGPUCanvas.svelte";

  let value = $state(0.2);

  /*
   * Exercise 01 — Clear color
   *
   * No shaders yet. Your job is to drive the *clear color* of the render pass.
   * Read the README below, then edit this file.
   *
   * TODO 1 — Change the clearValue below from black to magenta ({ r: 1, g: 0, b: 1, a: 1 }).
   * TODO 2 — Animate it using the `time` argument: try a 3-channel phased sine.
   *           r = 0.5 + 0.5 * Math.sin(time)
   *           g = 0.5 + 0.5 * Math.sin(time + (2 * Math.PI) / 3)
   *           b = 0.5 + 0.5 * Math.sin(time + (4 * Math.PI) / 3)
   * TODO 3 — Bonus: slow the animation by scaling `time` (e.g. `time * 0.3`).
   */

  const setup: SetupFn = () => {
    return ({ encoder, view, time }) => {
      // --- edit me ---
      time *= value;
      const clearValue: GPUColor = {
        r: 0.5 + 0.5 * Math.sin(time),
        g: 0.5 + 0.5 * Math.sin(time + (2 * Math.PI) / 3),
        b: 0.5 + 0.5 * Math.sin(time + (4 * Math.PI) / 3),
        a: 1,
      };
      // --- /edit ---

      const pass = encoder.beginRenderPass({
        colorAttachments: [
          {
            view,
            clearValue,
            loadOp: "clear",
            storeOp: "store",
          },
        ],
      });
      pass.end();
    };
  };
</script>

<h1>01 — Clear color</h1>
<p class="sub">
  The simplest WebGPU program: configure a canvas, begin a render pass that
  clears it, end the pass. No shaders. No vertex data. Just <em>setup</em> and a
  draw call's worth of plumbing.
</p>

<WebGPUCanvas {setup} />

<label>
  Slowdown 0
  <input type="range" min={0} max={1} step={0.1} bind:value />
  1
</label>

<span>Current value: {value}</span>

<h2>Goal</h2>
<p>
  Understand the minimum WebGPU draw cycle: <code
    >adapter → device → context → command encoder → render pass → submit</code
  >. Once that loop works, every later exercise just slots a pipeline into the
  same loop.
</p>

<h2>Concepts introduced</h2>
<ul>
  <li>
    <code>navigator.gpu.requestAdapter()</code> and
    <code>adapter.requestDevice()</code>
  </li>
  <li>
    <code>canvas.getContext('webgpu')</code> and
    <code>context.configure(...)</code>
  </li>
  <li>
    <code>device.createCommandEncoder()</code> and
    <code>encoder.beginRenderPass(...)</code>
  </li>
  <li>
    Color attachments, <code>loadOp: 'clear'</code>,
    <code>storeOp: 'store'</code>
  </li>
  <li>The <code>device.queue.submit([encoder.finish()])</code> handoff</li>
</ul>

<h2>TODO</h2>
<ol>
  <li>Change the clear color from black to magenta.</li>
  <li>
    Animate the clear color using the <code>time</code> argument (3-channel phased
    sine).
  </li>
  <li>Slow the animation by scaling <code>time</code>.</li>
</ol>

<h2>Stuck? Read this</h2>
<ul>
  <li>
    <a
      href="https://webgpufundamentals.org/webgpu/lessons/webgpu-fundamentals.html"
      target="_blank"
      rel="noreferrer">WebGPU Fundamentals — Fundamentals</a
    > (skim the "first program" section)
  </li>
  <li>
    <a
      href="https://developer.mozilla.org/en-US/docs/Web/API/WebGPU_API"
      target="_blank"
      rel="noreferrer">MDN — WebGPU API overview</a
    >
  </li>
</ul>

<style>
  .sub {
    color: #a1a1aa;
    max-width: 50rem;
  }
</style>
