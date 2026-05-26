// Exercise 06 — Raymarching primer
//
// Up to now the fragment shader has been 2D. Raymarching lets you render a
// 3D scene from inside the fragment shader: for every pixel, build a ray
// from a virtual camera, march it forward in steps proportional to the
// scene's SDF, and shade the surface where the ray hits.
//
// TODO 1 — `map(p)`: return the SDF of the whole scene. Start with a single
//           sphere at the origin: `return sdSphere(p, 1.0);`. Once that
//           works, animate the sphere center using `uniforms.time`.
//
// TODO 2 — `raymarch(ro, rd)`: step along the ray. Standard sphere-trace:
//             var t = 0.0;
//             for (var i = 0; i < 96; i = i + 1) {
//                 let p = ro + rd * t;
//                 let d = map(p);
//                 if (d < 0.001) { break; }
//                 t = t + d;
//                 if (t > 50.0) { break; }
//             }
//             return t;
//
// TODO 3 — `calcNormal(p)`: numerical gradient of `map`. The "tetrahedron"
//           trick uses 4 nearby samples — easier to get right than the
//           naive 6-tap central difference.
//
// TODO 4 — In `fs_main`, do simple Lambert lighting:
//             let lightDir = normalize(vec3f(0.4, 0.8, 0.6));
//             let diffuse = max(dot(n, lightDir), 0.0);
//           Add a touch of ambient (e.g. 0.15) so the dark side isn't black.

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

fn sdSphere(p: vec3f, r: f32) -> f32 {
	return length(p) - r;
}

fn map(p: vec3f) -> f32 {
	// TODO 1: define the scene. Start with one sphere; then animate it.
	return sdSphere(p, 0.0); // placeholder — sphere of radius 0 = nothing
}

fn raymarch(ro: vec3f, rd: vec3f) -> f32 {
	// TODO 2: sphere-trace and return the hit distance (or a large value if missed).
	return 50.0;
}

fn calcNormal(p: vec3f) -> vec3f {
	// TODO 3: numerical gradient of `map`. Tetrahedron offsets:
	//   k1 = ( 1,-1,-1), k2 = (-1,-1, 1), k3 = (-1, 1,-1), k4 = ( 1, 1, 1)
	// normal = normalize(k1*map(p+k1*e) + k2*map(p+k2*e) + ... )
	return vec3f(0.0, 1.0, 0.0);
}

@fragment
fn fs_main(@location(0) uv: vec2f) -> @location(0) vec4f {
	// Convert uv to a centered, aspect-corrected screen coordinate.
	let aspect = uniforms.resolution.x / uniforms.resolution.y;
	let p = vec2f((uv.x * 2.0 - 1.0) * aspect, uv.y * 2.0 - 1.0);

	// Camera setup: a fixed eye looking at the origin. Feel free to orbit
	// it with uniforms.time later.
	let ro = vec3f(0.0, 0.0, 3.0);                  // ray origin (camera)
	let rd = normalize(vec3f(p.x, p.y, -1.5));      // ray direction (through the pixel)

	let t = raymarch(ro, rd);

	// Background — a soft vertical gradient.
	let bg = mix(vec3f(0.08, 0.08, 0.12), vec3f(0.02, 0.02, 0.04), uv.y);

	if (t >= 50.0) {
		return vec4f(bg, 1.0);
	}

	let hit = ro + rd * t;
	let n = calcNormal(hit);

	// TODO 4: Lambert + ambient
	let color = n * 0.5 + 0.5; // placeholder: show the normal as RGB

	return vec4f(color, 1.0);
}
