<script lang="ts">
	import WebGPUCanvas, { type SetupFn } from '$lib/WebGPUCanvas.svelte';
	import { COMMON_UNIFORMS_BYTES, writeCommonUniforms } from '$lib/types';
	import shaderCode from './shader.wgsl?raw';

	const setup: SetupFn = ({ device, format }) => {
		const module = device.createShaderModule({ code: shaderCode, label: '04-sdf-shapes' });

		const pipeline = device.createRenderPipeline({
			layout: 'auto',
			vertex: { module, entryPoint: 'vs_main' },
			fragment: { module, entryPoint: 'fs_main', targets: [{ format }] },
			primitive: { topology: 'triangle-list' }
		});

		const uniformBuffer = device.createBuffer({
			size: COMMON_UNIFORMS_BYTES,
			usage: GPUBufferUsage.UNIFORM | GPUBufferUsage.COPY_DST
		});

		const bindGroup = device.createBindGroup({
			layout: pipeline.getBindGroupLayout(0),
			entries: [{ binding: 0, resource: { buffer: uniformBuffer } }]
		});

		return ({ encoder, view, width, height, time }) => {
			writeCommonUniforms(device, uniformBuffer, width, height, time);
			const pass = encoder.beginRenderPass({
				colorAttachments: [
					{
						view,
						clearValue: { r: 0, g: 0, b: 0, a: 1 },
						loadOp: 'clear',
						storeOp: 'store'
					}
				]
			});
			pass.setPipeline(pipeline);
			pass.setBindGroup(0, bindGroup);
			pass.draw(3); // fullscreen triangle
			pass.end();
		};
	};
</script>

<h1>04 — SDF shapes</h1>
<p class="sub">
	The "fullscreen triangle" trick: a single oversized triangle clipped to the screen, so the
	vertex stage is trivial and the entire pixel grid runs through <code>fs_main</code>. Shape math
	now lives in the fragment shader.
</p>

<WebGPUCanvas {setup} />

<h2>Goal</h2>
<p>
	Draw shapes by asking "how far am I from the boundary?" — a signed distance function — and
	turning that distance into a color with <code>smoothstep</code>. Then blend two shapes smoothly
	with <code>smin</code>.
</p>

<h2>Concepts introduced</h2>
<ul>
	<li>Fullscreen triangle: 3 vertices, no vertex buffer needed</li>
	<li>Aspect-correcting UV → centered, square coordinates</li>
	<li>Signed distance functions for circle and box</li>
	<li><code>smoothstep</code> for antialiased edges</li>
	<li>Smooth minimum (<code>smin</code>) for shape blending</li>
</ul>

<h2>TODO</h2>
<ol>
	<li>Replace the placeholder distance with <code>sdCircle(p, 0.4)</code>.</li>
	<li>Add a box with <code>sdBox(p, vec2f(0.3, 0.2))</code> and take the <code>min</code> of the two.</li>
	<li>Swap <code>min</code> for <code>smin(..., 0.15)</code> and watch them melt together.</li>
	<li>Move one shape with <code>uniforms.time</code>.</li>
	<li>
		Bonus: replace the gray fill with a 2-color gradient using <code>mix(colorA, colorB, mask)</code>.
	</li>
</ol>

<h2>Stuck? Read this</h2>
<ul>
	<li>
		<a href="https://thebookofshaders.com/07/" target="_blank" rel="noreferrer">The Book of Shaders — Shapes</a>
	</li>
	<li>
		<a href="https://iquilezles.org/articles/distfunctions2d/" target="_blank" rel="noreferrer">Inigo Quilez — 2D distance functions</a>
	</li>
	<li>
		<a href="https://iquilezles.org/articles/smin/" target="_blank" rel="noreferrer">Inigo Quilez — smin</a>
	</li>
</ul>

<style>
	.sub {
		color: #a1a1aa;
		max-width: 50rem;
	}
</style>
