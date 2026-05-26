// Exercise 04 — SDF shapes
//
// The "fullscreen triangle" trick: three vertices forming a triangle larger
// than the canvas, automatically clipped to fill the screen. With this
// pattern, vs_main is boilerplate and all the interesting work happens in
// fs_main. We can think of fs_main as a function from (uv) -> color.
//
// A Signed Distance Function (SDF) returns the signed distance from a point
// to a shape: negative inside, zero on the boundary, positive outside.
// `smoothstep` turns that distance into an antialiased edge; `smin`
// (smooth minimum) blends two shapes together.
//
// TODO 1 — Draw a circle using `sdCircle`. Use `smoothstep` to convert the
//           signed distance into a 0..1 mask: a small smoothstep window over
//           the screen-space pixel size gives antialiased edges.
// TODO 2 — Add a box using `sdBox`. Combine the circle and the box with
//           min(d_circle, d_box) — what does the union look like?
// TODO 3 — Replace the hard `min` with `smin(d_circle, d_box, 0.15)`. This
//           is where SDFs really shine.
// TODO 4 — Move one of the shapes using `uniforms.time` (e.g. shift its
//           center by `vec2f(0.4 * sin(uniforms.time), 0.0)`).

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

fn sdCircle(p: vec2f, r: f32) -> f32 {
	return length(p) - r;
}

fn sdBox(p: vec2f, b: vec2f) -> f32 {
	let d = abs(p) - b;
	return length(max(d, vec2f(0.0))) + min(max(d.x, d.y), 0.0);
}

fn smin(a: f32, b: f32, k: f32) -> f32 {
	let h = max(k - abs(a - b), 0.0) / k;
	return min(a, b) - h * h * k * 0.25;
}

@fragment
fn fs_main(@location(0) uv: vec2f) -> @location(0) vec4f {
	// 0..1 -> -1..1 and aspect-correct so a "circle" really looks round.
	let aspect = uniforms.resolution.x / uniforms.resolution.y;
	let p = vec2f((uv.x * 2.0 - 1.0) * aspect, uv.y * 2.0 - 1.0);

	// TODO 1: replace `d` with the circle SDF.
	let d = 1.0;

	// Convert distance to a 0..1 fill mask with smoothstep for AA edges.
	// `fwidth(d)` would be ideal here (it gives screen-space derivative);
	// for now use a small fixed window so the exercise has fewer moving parts.
	let mask = 1.0 - smoothstep(-0.005, 0.005, d);

	let color = vec3f(mask);
	return vec4f(color, 1.0);
}
