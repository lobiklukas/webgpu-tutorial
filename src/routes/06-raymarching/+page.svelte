<script lang="ts">
	import WebGPUCanvas, { type SetupFn } from '$lib/WebGPUCanvas.svelte';
	import { COMMON_UNIFORMS_BYTES, writeCommonUniforms } from '$lib/types';
	import shaderCode from './shader.wgsl?raw';

	const setup: SetupFn = ({ device, format }) => {
		const module = device.createShaderModule({ code: shaderCode, label: '06-raymarching' });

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

<h1>06 — Raymarching primer</h1>
<p class="sub">
	The fragment shader becomes a tiny 3D renderer. For each pixel: build a ray from a virtual
	camera, march it forward in steps proportional to the scene's SDF, then shade the surface where
	the ray lands.
</p>

<WebGPUCanvas {setup} />

<h2>Goal</h2>
<p>
	Render a lit sphere using nothing but a fullscreen fragment shader, a sphere SDF, and a
	hand-rolled marching loop. This is the entry point into the Inigo-Quilez / Shadertoy universe.
</p>

<h2>Concepts introduced</h2>
<ul>
	<li>Camera-space ray construction from screen UVs</li>
	<li>Sphere tracing: stepping along the ray by the SDF distance</li>
	<li>Numerical normals via the tetrahedron gradient trick</li>
	<li>Lambert diffuse lighting + a touch of ambient</li>
</ul>

<h2>TODO</h2>
<ol>
	<li>Implement <code>map(p)</code> as a single sphere of radius 1.</li>
	<li>Implement <code>raymarch(ro, rd)</code> with ~96 iterations and a hit threshold of 0.001.</li>
	<li>Implement <code>calcNormal(p)</code> using the tetrahedron gradient (see comments).</li>
	<li>Replace the normal-as-color placeholder with Lambert lighting.</li>
	<li>Bonus 1: orbit the camera with <code>uniforms.time</code> — see Inigo Quilez "useful little functions".</li>
	<li>Bonus 2: blend two spheres with <code>smin</code> for a metaball effect.</li>
	<li>Bonus 3: add a plane SDF (<code>p.y + 1.0</code>) as the floor, with checkerboard color.</li>
</ol>

<h2>Stuck? Read this</h2>
<ul>
	<li>
		<a
			href="https://iquilezles.org/articles/raymarchingdf/"
			target="_blank"
			rel="noreferrer">Inigo Quilez — Raymarching distance fields</a
		>
	</li>
	<li>
		<a href="https://iquilezles.org/articles/distfunctions/" target="_blank" rel="noreferrer"
			>Inigo Quilez — 3D SDFs</a
		>
	</li>
	<li>
		<a
			href="https://blog.maximeheckel.com/posts/painting-with-math-a-gentle-study-of-raymarching/"
			target="_blank"
			rel="noreferrer">Maxime Heckel — Painting with Math: A Gentle Study of Raymarching</a
		>
	</li>
</ul>

<style>
	.sub {
		color: #a1a1aa;
		max-width: 50rem;
	}
</style>
