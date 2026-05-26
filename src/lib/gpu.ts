/**
 * WebGPU device acquisition. Returns the adapter + device or throws with a
 * human-readable error pointing at the most likely cause.
 */
export interface DeviceBundle {
	adapter: GPUAdapter;
	device: GPUDevice;
}

export async function requestDevice(): Promise<DeviceBundle> {
	if (!('gpu' in navigator)) {
		throw new Error(
			'navigator.gpu is undefined — this browser does not expose WebGPU. Try a recent Chrome, Edge, Safari, or Firefox on a modern OS.'
		);
	}
	const adapter = await navigator.gpu.requestAdapter();
	if (!adapter) {
		throw new Error(
			'No GPUAdapter available — the browser exposes WebGPU but no compatible adapter was found.'
		);
	}
	const device = await adapter.requestDevice();
	if (!device) {
		throw new Error('Failed to acquire a GPUDevice from the adapter.');
	}
	return { adapter, device };
}
