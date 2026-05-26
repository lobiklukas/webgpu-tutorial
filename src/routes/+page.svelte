<script lang="ts">
	const exercises = [
		{
			slug: '01-clear',
			title: 'Clear color',
			summary:
				'Adapter, device, context, command encoder, render pass. No shaders yet — just the WebGPU plumbing.'
		},
		{
			slug: '02-triangle',
			title: 'Hello triangle',
			summary:
				'Your first WGSL shader. Vertex + fragment entry points, hardcoded positions, the render pipeline.'
		},
		{
			slug: '03-uniforms',
			title: 'Uniforms & animation',
			summary:
				'Uniform buffer + bind group. Pass `time` and `resolution` from JS to WGSL; animate fragment color.'
		},
		{
			slug: '04-sdf-shapes',
			title: 'SDF shapes',
			summary:
				'Fullscreen quad, signed distance functions, smoothstep edges, smooth-min blending.'
		},
		{
			slug: '05-patterns-noise',
			title: 'Patterns & noise',
			summary:
				'Hashes, value noise, FBM, IQ palettes — the building blocks of procedural shader art.'
		},
		{
			slug: '06-raymarching',
			title: 'Raymarching primer',
			summary:
				'Render a 3D scene from a fragment shader. Camera rays, sphere SDF, gradient normals, lighting.'
		}
	];
</script>

<section>
	<h1>Web Shaders — SvelteKit + WebGPU</h1>
	<p class="lead">
		Six self-contained exercises that take you from "what is a render pass" to writing a tiny
		raymarcher in WGSL. Each exercise ships with stub shaders and a <code>// TODO</code> checklist —
		you fill in the logic and watch the result update with HMR.
	</p>
	<p>
		<strong>Browser:</strong> latest Chrome, Edge, Safari, or Firefox on a modern OS. If WebGPU is
		missing you'll see a clear error overlay on each exercise.
	</p>

	<h2>Exercises</h2>
	<ol class="exercises">
		{#each exercises as ex, i (ex.slug)}
			<li>
				<a href="/{ex.slug}">
					<span class="num">{String(i + 1).padStart(2, '0')}</span>
					<span class="body">
						<strong>{ex.title}</strong>
						<small>{ex.summary}</small>
					</span>
				</a>
			</li>
		{/each}
	</ol>

	<p class="hint">
		Start with <a href="/01-clear">Clear color</a>, then read the README on each page before diving
		into the WGSL. Stuck? Each exercise links to the relevant chapters of
		<a href="https://webgpufundamentals.org/" target="_blank" rel="noreferrer"
			>WebGPU Fundamentals</a
		>,
		<a href="https://thebookofshaders.com/" target="_blank" rel="noreferrer">The Book of Shaders</a
		>, and
		<a href="https://iquilezles.org/articles/" target="_blank" rel="noreferrer"
			>Inigo Quilez's articles</a
		>.
	</p>
</section>

<style>
	.lead {
		font-size: 1.05rem;
		color: #d4d4d8;
		max-width: 50rem;
	}
	.exercises {
		list-style: none;
		padding: 0;
		display: grid;
		gap: 0.5rem;
		grid-template-columns: repeat(auto-fill, minmax(20rem, 1fr));
	}
	.exercises a {
		display: flex;
		gap: 0.85rem;
		padding: 1rem;
		border: 1px solid #27272a;
		border-radius: 8px;
		background: #111114;
		color: inherit;
		text-decoration: none;
		transition: border-color 120ms ease, transform 120ms ease;
	}
	.exercises a:hover {
		border-color: #38bdf8;
		transform: translateY(-1px);
	}
	.num {
		font: 600 1.25rem/1 ui-monospace, SFMono-Regular, Menlo, monospace;
		color: #38bdf8;
	}
	.body {
		display: flex;
		flex-direction: column;
		gap: 0.25rem;
	}
	.body strong {
		color: #f4f4f5;
	}
	.body small {
		color: #a1a1aa;
		font-size: 0.85rem;
		line-height: 1.4;
	}
	.hint {
		color: #a1a1aa;
		font-size: 0.9rem;
		max-width: 50rem;
	}
</style>
