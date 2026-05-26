<script lang="ts">
	import { page } from '$app/state';

	interface Props {
		children: import('svelte').Snippet;
	}

	const { children }: Props = $props();

	const exercises = [
		{ slug: '01-clear', title: '01 — Clear color' },
		{ slug: '02-triangle', title: '02 — Hello triangle' },
		{ slug: '03-uniforms', title: '03 — Uniforms & animation' },
		{ slug: '04-sdf-shapes', title: '04 — SDF shapes' },
		{ slug: '05-patterns-noise', title: '05 — Patterns & noise' },
		{ slug: '06-raymarching', title: '06 — Raymarching primer' }
	];
</script>

<div class="app">
	<aside>
		<a class="brand" href="/">
			<span class="logo"></span>
			Web Shaders
		</a>
		<nav>
			<ul>
				{#each exercises as ex (ex.slug)}
					<li>
						<a
							href="/{ex.slug}"
							class:active={page.url.pathname.startsWith(`/${ex.slug}`)}
						>
							{ex.title}
						</a>
					</li>
				{/each}
			</ul>
		</nav>
		<footer>
			<a href="https://github.com/" target="_blank" rel="noreferrer">source</a>
		</footer>
	</aside>
	<main>
		{@render children()}
	</main>
</div>

<style>
	:global(html, body) {
		margin: 0;
		padding: 0;
		background: #0a0a0a;
		color: #e5e5e5;
		font-family:
			ui-sans-serif,
			system-ui,
			-apple-system,
			Segoe UI,
			Roboto,
			sans-serif;
		min-height: 100vh;
	}
	:global(*, *::before, *::after) {
		box-sizing: border-box;
	}
	:global(a) {
		color: #7dd3fc;
		text-decoration: none;
	}
	:global(a:hover) {
		text-decoration: underline;
	}
	:global(code) {
		font-family: ui-monospace, SFMono-Regular, Menlo, monospace;
		background: #18181b;
		padding: 0.05em 0.35em;
		border-radius: 4px;
		font-size: 0.9em;
	}
	:global(pre) {
		background: #111114;
		border: 1px solid #27272a;
		padding: 1rem;
		border-radius: 6px;
		overflow-x: auto;
		font-size: 0.85rem;
		line-height: 1.5;
	}
	:global(h1, h2, h3) {
		color: #f4f4f5;
	}
	.app {
		display: grid;
		grid-template-columns: 240px 1fr;
		min-height: 100vh;
	}
	aside {
		background: #0f0f10;
		border-right: 1px solid #1f1f23;
		padding: 1.25rem 1rem;
		display: flex;
		flex-direction: column;
	}
	.brand {
		display: flex;
		align-items: center;
		gap: 0.5rem;
		font-weight: 600;
		color: #f4f4f5;
		font-size: 1rem;
		margin-bottom: 1.5rem;
	}
	.brand:hover {
		text-decoration: none;
	}
	.logo {
		display: inline-block;
		width: 14px;
		height: 14px;
		background: conic-gradient(from 0deg, #38bdf8, #f472b6, #facc15, #38bdf8);
		border-radius: 3px;
	}
	nav ul {
		list-style: none;
		padding: 0;
		margin: 0;
		display: flex;
		flex-direction: column;
		gap: 2px;
	}
	nav a {
		display: block;
		padding: 0.45rem 0.6rem;
		color: #a1a1aa;
		border-radius: 5px;
		font-size: 0.92rem;
	}
	nav a:hover {
		background: #18181b;
		color: #e5e5e5;
		text-decoration: none;
	}
	nav a.active {
		background: #1e293b;
		color: #f0f9ff;
	}
	footer {
		margin-top: auto;
		font-size: 0.8rem;
		color: #71717a;
	}
	main {
		padding: 2rem 2.5rem;
		max-width: 1100px;
	}
	@media (max-width: 720px) {
		.app {
			grid-template-columns: 1fr;
		}
		aside {
			border-right: none;
			border-bottom: 1px solid #1f1f23;
		}
		main {
			padding: 1.25rem;
		}
	}
</style>
