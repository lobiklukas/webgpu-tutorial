/**
 * Shared TypeScript mirrors of common WGSL uniform structs.
 *
 * WebGPU uniform buffers are written byte-by-byte from a Float32Array (or
 * similar). These constants tell you how many floats / bytes each struct uses
 * so the JS side stays in sync with the WGSL side.
 */

/**
 * Mirrors:
 *   struct Uniforms {
 *     resolution: vec2f,  // 8 bytes
 *     time: f32,          // 4 bytes
 *     _pad: f32,          // 4 bytes (std140-style alignment)
 *   }
 * Total: 16 bytes / 4 floats.
 */
export const COMMON_UNIFORMS_FLOATS = 4;
export const COMMON_UNIFORMS_BYTES = COMMON_UNIFORMS_FLOATS * 4;

export function writeCommonUniforms(
	device: GPUDevice,
	buffer: GPUBuffer,
	width: number,
	height: number,
	time: number
): void {
	const data = new Float32Array(COMMON_UNIFORMS_FLOATS);
	data[0] = width;
	data[1] = height;
	data[2] = time;
	data[3] = 0; // padding
	device.queue.writeBuffer(buffer, 0, data.buffer, data.byteOffset, data.byteLength);
}
