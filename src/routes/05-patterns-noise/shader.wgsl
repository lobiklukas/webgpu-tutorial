// Exercise 05 — Patterns & noise
//
// Everything pretty in procedural shaders boils down to three ingredients:
//   1. A `hash`        — deterministic pseudo-random per-point value
//   2. A `valueNoise`  — smoothly interpolated hash over a grid
//   3. `fbm`           — fractal Brownian motion = noise summed at multiple scales
// Plus a color palette to map your scalar field into hues.
//
// TODO 1 — Implement `hash2`. A classic cheap hash:
//             let p3 = fract(vec3f(p.xyx) * 0.1031);
//             let q  = p3 + dot(p3, p3.yzx + 33.33);
//             return fract((q.x + q.y) * q.z);
//
// TODO 2 — Implement `valueNoise`. Per-cell:
//             let i = floor(p);
//             let f = fract(p);
//             let u = f * f * (3.0 - 2.0 * f);            // smoothstep
//             let a = hash2(i);
//             let b = hash2(i + vec2f(1.0, 0.0));
//             let c = hash2(i + vec2f(0.0, 1.0));
//             let d = hash2(i + vec2f(1.0, 1.0));
//             return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
//
// TODO 3 — Implement `fbm`: sum 5 octaves of valueNoise, doubling frequency
//           and halving amplitude each step. Normalise so the output stays in 0..1.
//
// TODO 4 — In `fs_main`, sample fbm at `p + uniforms.time * 0.2` and feed
//           the result into `palette(...)`. Try the IQ defaults below.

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
		vec2f(-1.0, -1.0),
		vec2f( 3.0, -1.0),
		vec2f(-1.0,  3.0),
	);
	let p = positions[vi];
	var out: VsOut;
	out.pos = vec4f(p, 0.0, 1.0);
	out.uv = p * 0.5 + 0.5;
	return out;
}

fn hash2(p: vec2f) -> f32 {
	// TODO 1: cheap deterministic 0..1 hash from a 2D point.
	return 0.0;
}

fn valueNoise(p: vec2f) -> f32 {
	// TODO 2: smooth interpolation of hash2 at the 4 grid corners.
	return 0.0;
}

fn fbm(p_in: vec2f) -> f32 {
	// TODO 3: sum 5 octaves of valueNoise with doubling frequency
	// and halving amplitude. Keep a running total of amplitude so
	// you can normalize at the end.
	var p = p_in;
	var amplitude = 0.5;
	var total = 0.0;
	var norm = 0.0;
	// loop here…
	return 0.0;
}

// Inigo Quilez's cosine palette — see https://iquilezles.org/articles/palettes/
fn palette(t: f32, a: vec3f, b: vec3f, c: vec3f, d: vec3f) -> vec3f {
	return a + b * cos(6.28318 * (c * t + d));
}

@fragment
fn fs_main(@location(0) uv: vec2f) -> @location(0) vec4f {
	let aspect = uniforms.resolution.x / uniforms.resolution.y;
	let p = vec2f((uv.x * 2.0 - 1.0) * aspect, uv.y * 2.0 - 1.0);

	// TODO 4: sample fbm with time-driven offset, then map to a palette.
	let n = fbm(p * 3.0 + vec2f(uniforms.time * 0.2, 0.0));

	let color = palette(
		n,
		vec3f(0.5, 0.5, 0.5),
		vec3f(0.5, 0.5, 0.5),
		vec3f(1.0, 1.0, 1.0),
		vec3f(0.00, 0.10, 0.20),
	);

	return vec4f(color, 1.0);
}
