// Exercise 03 — Uniforms & animation
//
// Now the JS side feeds data into the shader through a uniform buffer.
// The struct here mirrors what `writeCommonUniforms` writes from JS.
// You can also pass values from vs_main to fs_main using a struct with
// @location() fields — these are called "inter-stage variables" and are
// automatically interpolated across the triangle for each fragment.
//
// TODO 1 — In fs_main, animate the color using uniforms.time. A clean start:
//             let r = 0.5 + 0.5 * sin(uniforms.time);
//             let g = uv.x;
//             let b = uv.y;
// TODO 2 — Try `sin(uniforms.time + uv.x * 6.283)` for a moving stripe.
// TODO 3 — Use uniforms.resolution to scale uv into pixel space:
//             let pixel = uv * uniforms.resolution;

struct Uniforms {
	resolution: vec2f,
	time: f32,
	_pad: f32,
}

@group(0) @binding(0) var<uniform> uniforms: Uniforms;

struct VsOut {
	@builtin(position) pos: vec4f,
	@location(0) uv: vec2f,
}

@vertex
fn vs_main(@builtin(vertex_index) vi: u32) -> VsOut {
	let positions = array<vec2f, 3>(
		vec2f( 0.0,  0.7),
		vec2f(-0.7, -0.6),
		vec2f( 0.7, -0.6),
	);
	let p = positions[vi];

	var out: VsOut;
	out.pos = vec4f(p, 0.0, 1.0);
	// remap -1..1 NDC -> 0..1 so the fragment shader has handy "uv" coordinates
	out.uv = p * 0.5 + 0.5;
	return out;
}

@fragment
fn fs_main(@location(0) uv: vec2f) -> @location(0) vec4f {
	// TODO 1: use uniforms.time to animate at least one channel
	let color = vec3f(uv.x, uv.y, 0.0);
	return vec4f(color, 1.0);
}
