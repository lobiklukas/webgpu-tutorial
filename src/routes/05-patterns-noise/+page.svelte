<script lang="ts">
	import WebGPUCanvas, { type SetupFn } from '$lib/WebGPUCanvas.svelte';
	import { COMMON_UNIFORMS_BYTES, writeCommonUniforms } from '$lib/types';
	import shaderCode from './shader.wgsl?raw';

	const setup: SetupFn = ({ device, format }) => {
		const module = device.createShaderModule({ code: shaderCode, label: '05-patterns-noise' });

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
			pass.draw(3);
			pass.end();
		};
	};
</script>

<h1>05 — Patterns & noise</h1>
<p class="sub">
	Three ingredients power most procedural shader art: a <code>hash</code> (deterministic
	pseudo-random), <code>valueNoise</code> (a smooth field built from hashes), and <code>fbm</code>
	(noise summed at multiple scales). Pipe the scalar field through a palette function and you
	have endless variation.
</p>

<WebGPUCanvas {setup} />

<h2>Goal</h2>
<p>
	Build the holy trinity of procedural shader functions — hash, value noise, FBM — and colorize
	the result with an Inigo-Quilez cosine palette.
</p>

<h2>Concepts introduced</h2>
<ul>
	<li>Hashing without floating-point precision pitfalls (Dave Hoskins' approach)</li>
	<li>Grid-cell interpolation with the <code>3t² - 2t³</code> smoothstep curve</li>
	<li>Octave summation (FBM): self-similar detail at every scale</li>
	<li>IQ cosine palettes: <code>a + b·cos(2π·(c·t + d))</code></li>
</ul>

<h2>TODO</h2>
<ol>
	<li>Implement <code>hash2</code> — see the cheap formula in the shader comments.</li>
	<li>Implement <code>valueNoise</code> using <code>hash2</code> at the 4 grid corners.</li>
	<li>Implement <code>fbm</code> as 5 octaves of <code>valueNoise</code>, normalised.</li>
	<li>
		Make <code>fs_main</code> use <code>fbm</code> and feed the result to <code>palette(...)</code>.
	</li>
	<li>
		Bonus: tweak the four palette vectors and see how the colors shift. Build your own palette by
		eye.
	</li>
</ol>

<h2>Stuck? Read this</h2>
<ul>
	<li>
		<a href="https://thebookofshaders.com/11/" target="_blank" rel="noreferrer">The Book of Shaders — Noise</a>
	</li>
	<li>
		<a href="https://thebookofshaders.com/13/" target="_blank" rel="noreferrer">The Book of Shaders — FBM</a>
	</li>
	<li>
		<a href="https://iquilezles.org/articles/palettes/" target="_blank" rel="noreferrer">Inigo Quilez — Palettes</a>
	</li>
	<li>
		<a
			href="https://www.shadertoy.com/view/4djSRW"
			target="_blank"
			rel="noreferrer">Dave Hoskins — Hash without Sine (Shadertoy)</a
		>
	</li>
</ul>

<style>
	.sub {
		color: #a1a1aa;
		max-width: 50rem;
	}
</style>
