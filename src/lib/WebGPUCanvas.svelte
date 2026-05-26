<script lang="ts" module>
	export interface SetupContext {
		device: GPUDevice;
		canvas: HTMLCanvasElement;
		context: GPUCanvasContext;
		format: GPUTextureFormat;
	}
	export interface FrameContext {
		device: GPUDevice;
		context: GPUCanvasContext;
		encoder: GPUCommandEncoder;
		view: GPUTextureView;
		width: number;
		height: number;
		time: number;
		dt: number;
	}
	export type FrameFn = (ctx: FrameContext) => void;
	export type SetupFn = (ctx: SetupContext) => FrameFn | Promise<FrameFn>;
</script>

<script lang="ts">
	import { onMount } from 'svelte';
	import { requestDevice } from './gpu';

	interface Props {
		setup: SetupFn;
	}

	const { setup }: Props = $props();

	let canvasEl: HTMLCanvasElement | undefined = $state();
	let errorMessage: string | null = $state(null);
	let ready = $state(false);

	onMount(() => {
		let cancelled = false;
		let raf = 0;
		let ro: ResizeObserver | null = null;

		(async () => {
			try {
				const { device } = await requestDevice();
				if (cancelled) return;
				if (!canvasEl) throw new Error('Canvas element not mounted.');

				const context = canvasEl.getContext('webgpu') as GPUCanvasContext | null;
				if (!context) throw new Error('Failed to obtain a webgpu canvas context.');

				const format = navigator.gpu.getPreferredCanvasFormat();
				context.configure({ device, format, alphaMode: 'premultiplied' });

				const resize = () => {
					if (!canvasEl) return;
					const dpr = Math.min(window.devicePixelRatio || 1, 2);
					const w = Math.max(1, Math.floor(canvasEl.clientWidth * dpr));
					const h = Math.max(1, Math.floor(canvasEl.clientHeight * dpr));
					if (canvasEl.width !== w || canvasEl.height !== h) {
						canvasEl.width = w;
						canvasEl.height = h;
					}
				};
				ro = new ResizeObserver(resize);
				ro.observe(canvasEl);
				resize();

				device.addEventListener('uncapturederror', (event) => {
					const err = (event as GPUUncapturedErrorEvent).error;
					errorMessage = `GPU error: ${err.message}`;
					console.error(err);
				});
				device.lost.then((info) => {
					if (cancelled) return;
					errorMessage = `GPU device lost: ${info.message}`;
				});

				const frame = await setup({ device, canvas: canvasEl, context, format });
				if (cancelled) return;
				ready = true;

				let start = 0;
				let last = 0;
				const tick = (t: number) => {
					if (cancelled) return;
					if (!start) start = t;
					const time = (t - start) / 1000;
					const dt = last ? (t - last) / 1000 : 0;
					last = t;

					const view = context.getCurrentTexture().createView();
					const encoder = device.createCommandEncoder();
					try {
						frame({
							device,
							context,
							encoder,
							view,
							width: canvasEl!.width,
							height: canvasEl!.height,
							time,
							dt
						});
						device.queue.submit([encoder.finish()]);
					} catch (e) {
						errorMessage = (e as Error).message;
						console.error(e);
						cancelled = true;
						return;
					}
					raf = requestAnimationFrame(tick);
				};
				raf = requestAnimationFrame(tick);
			} catch (e) {
				errorMessage = (e as Error).message;
				console.error(e);
			}
		})();

		return () => {
			cancelled = true;
			if (raf) cancelAnimationFrame(raf);
			ro?.disconnect();
		};
	});
</script>

<div class="wrap">
	<canvas bind:this={canvasEl}></canvas>
	{#if errorMessage}
		<div class="overlay error">
			<strong>WebGPU error</strong>
			<p>{errorMessage}</p>
		</div>
	{:else if !ready}
		<div class="overlay">
			<span>Initialising WebGPU…</span>
		</div>
	{/if}
</div>

<style>
	.wrap {
		position: relative;
		width: 100%;
		aspect-ratio: 16 / 10;
		background: #050505;
		border-radius: 8px;
		overflow: hidden;
	}
	canvas {
		display: block;
		width: 100%;
		height: 100%;
	}
	.overlay {
		position: absolute;
		inset: 0;
		display: grid;
		place-items: center;
		padding: 1rem;
		color: #d4d4d8;
		font: 0.9rem/1.4 ui-monospace, monospace;
		background: rgba(0, 0, 0, 0.45);
		text-align: center;
	}
	.overlay.error {
		background: rgba(127, 29, 29, 0.7);
		color: #fee2e2;
	}
	.overlay p {
		max-width: 36rem;
		margin: 0.5rem 0 0;
	}
</style>
