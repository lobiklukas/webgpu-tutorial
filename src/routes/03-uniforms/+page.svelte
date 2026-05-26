<script lang="ts">
	import WebGPUCanvas, { type SetupFn } from '$lib/WebGPUCanvas.svelte';
	import { COMMON_UNIFORMS_BYTES, writeCommonUniforms } from '$lib/types';
	import shaderCode from './shader.wgsl?raw';

	const setup: SetupFn = ({ device, format }) => {
		const module = device.createShaderModule({ code: shaderCode, label: '03-uniforms' });

		const pipeline = device.createRenderPipeline({
			layout: 'auto',
			vertex: { module, entryPoint: 'vs_main' },
			fragment: { module, entryPoint: 'fs_main', targets: [{ format }] },
			primitive: { topology: 'triangle-list' }
		});

		const uniformBuffer = device.createBuffer({
			size: COMMON_UNIFORMS_BYTES,
			usage: GPUBufferUsage.UNIFORM | GPUBufferUsage.COPY_DST,
			label: 'common uniforms'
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
						clearValue: { r: 0.04, g: 0.05, b: 0.08, a: 1 },
						loadOp: 'clear',
						storeOp: 'store'
					}
				]
			});
			pass.setPipeline(pipeline);
			pass.setBindGroup(0, bindGroup);
			pass.draw(3);
			pass.end();
		};
	};
</script>

<h1>03 — Uniforms & animation</h1>
<p class="sub">
	The shader is no longer a closed box — JS now feeds it <code>time</code> and
	<code>resolution</code> through a uniform buffer. The vertex stage also passes UV coordinates to
	the fragment stage; the GPU interpolates them across the triangle for free.
</p>

<WebGPUCanvas {setup} />

<h2>Goal</h2>
<p>
	Push data from JS into WGSL and animate. Once uniforms work, every later exercise builds on this
	exact pattern.
</p>

<h2>Concepts introduced</h2>
<ul>
	<li>WGSL <code>struct</code> + <code>@group(0) @binding(0) var&lt;uniform&gt;</code></li>
	<li>JS side: <code>createBuffer</code> with <code>UNIFORM | COPY_DST</code> usage</li>
	<li><code>createBindGroup</code> wiring a buffer to a binding slot</li>
	<li><code>device.queue.writeBuffer</code> to push fresh values each frame</li>
	<li>Inter-stage variables: <code>@location(N)</code> attributes flowing vs → fs</li>
	<li>Buffer alignment: why a stray <code>_pad</code> field exists in the struct</li>
</ul>

<h2>TODO</h2>
<ol>
	<li>In <code>fs_main</code>, animate at least one color channel with <code>uniforms.time</code>.</li>
	<li>Use <code>sin(uniforms.time + uv.x * 6.283)</code> to make a stripe travel across the triangle.</li>
	<li>Scale <code>uv</code> by <code>uniforms.resolution</code> to think in pixel space.</li>
</ol>

<h2>Stuck? Read this</h2>
<ul>
	<li>
		<a
			href="https://webgpufundamentals.org/webgpu/lessons/webgpu-uniforms.html"
			target="_blank"
			rel="noreferrer">WebGPU Fundamentals — Uniforms</a
		>
	</li>
	<li>
		<a href="https://google.github.io/tour-of-wgsl/" target="_blank" rel="noreferrer"
			>Tour of WGSL — structs and bindings</a
		>
	</li>
	<li>
		<a
			href="https://webgpufundamentals.org/webgpu/lessons/webgpu-inter-stage-variables.html"
			target="_blank"
			rel="noreferrer">WebGPU Fundamentals — Inter-stage variables</a
		>
	</li>
</ul>

<style>
	.sub {
		color: #a1a1aa;
		max-width: 50rem;
	}
</style>
