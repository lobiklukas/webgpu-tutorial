<script lang="ts">
	import WebGPUCanvas, { type SetupFn } from '$lib/WebGPUCanvas.svelte';
	import shaderCode from './shader.wgsl?raw';

	const setup: SetupFn = ({ device, format }) => {
		const module = device.createShaderModule({ code: shaderCode, label: '02-triangle' });

		const pipeline = device.createRenderPipeline({
			layout: 'auto',
			vertex: { module, entryPoint: 'vs_main' },
			fragment: {
				module,
				entryPoint: 'fs_main',
				targets: [{ format }]
			},
			primitive: { topology: 'triangle-list' }
		});

		return ({ encoder, view }) => {
			const pass = encoder.beginRenderPass({
				colorAttachments: [
					{
						view,
						clearValue: { r: 0.04, g: 0.05, b: 0.08, a: 1 },
						loadOp: 'clear',
						storeOp: 'store'
					}
				]
			});
			pass.setPipeline(pipeline);
			pass.draw(3); // 3 vertices => one triangle
			pass.end();
		};
	};
</script>

<h1>02 — Hello triangle</h1>
<p class="sub">
	Your first WGSL shader. The vertex stage runs 3 times (once per vertex) and the fragment stage
	runs once per pixel inside the triangle. Edit <code>shader.wgsl</code> and watch HMR.
</p>

<WebGPUCanvas {setup} />

<h2>Goal</h2>
<p>
	Get a single triangle on screen by writing the smallest possible vertex + fragment shader, then
	driving it with a render pipeline.
</p>

<h2>Concepts introduced</h2>
<ul>
	<li>WGSL entry points: <code>@vertex</code> and <code>@fragment</code></li>
	<li>Builtins: <code>@builtin(vertex_index)</code> and <code>@builtin(position)</code></li>
	<li><code>device.createShaderModule(...)</code> and <code>createRenderPipeline(...)</code></li>
	<li>Normalized Device Coordinates (NDC: -1..1 in x and y)</li>
	<li>The <code>pass.setPipeline()</code> + <code>pass.draw(vertexCount)</code> sequence</li>
</ul>

<h2>TODO</h2>
<ol>
	<li>
		Fill in <code>vs_main</code> in <code>shader.wgsl</code> so each of the 3 vertices returns a
		different NDC position.
	</li>
	<li>Return a non-black color from <code>fs_main</code>.</li>
	<li>
		Bonus: change <code>pass.draw(3)</code> to <code>pass.draw(6)</code> and extend the position
		array to 6 — what shape can you draw with two triangles?
	</li>
</ol>

<h2>Stuck? Read this</h2>
<ul>
	<li>
		<a
			href="https://webgpufundamentals.org/webgpu/lessons/webgpu-fundamentals.html"
			target="_blank"
			rel="noreferrer">WebGPU Fundamentals — Fundamentals (triangle section)</a
		>
	</li>
	<li>
		<a href="https://google.github.io/tour-of-wgsl/" target="_blank" rel="noreferrer"
			>Tour of WGSL — §1 and §2</a
		>
	</li>
	<li>
		<a href="https://www.w3.org/TR/WGSL/#built-in-values" target="_blank" rel="noreferrer"
			>WGSL spec — built-in values</a
		>
	</li>
</ul>

<style>
	.sub {
		color: #a1a1aa;
		max-width: 50rem;
	}
</style>
