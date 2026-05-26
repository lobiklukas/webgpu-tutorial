// Exercise 02 — Hello triangle
//
// Your first WGSL shader. Two entry points: a vertex stage and a fragment
// stage. The render pipeline calls vs_main once per vertex (3 times, because
// our draw call asks for 3 vertices), then calls fs_main once per pixel
// inside the triangle.
//
// TODO 1 — Replace the body of `vs_main` so that it returns one of three
//           positions in Normalized Device Coordinates (NDC) based on
//           vertex_index. NDC ranges from -1 to +1 in x and y; the center
//           of the screen is (0, 0). Try:
//             positions[0] = vec2f( 0.0,  0.6)   // top
//             positions[1] = vec2f(-0.6, -0.6)   // bottom-left
//             positions[2] = vec2f( 0.6, -0.6)   // bottom-right
//
// TODO 2 — Return a non-black RGBA color from `fs_main`. WGSL colors are
//           in 0..1, not 0..255. Try vec4f(1.0, 0.4, 0.7, 1.0).

@vertex
fn vs_main(@builtin(vertex_index) vertex_index: u32) -> @builtin(position) vec4f {
	// TODO 1: build an array<vec2f, 3> and index it with vertex_index
	let placeholder = vec2f(0.0, 0.0);
	return vec4f(placeholder, 0.0, 1.0);
}

@fragment
fn fs_main() -> @location(0) vec4f {
	// TODO 2: return a non-black color
	return vec4f(0.0, 0.0, 0.0, 1.0);
}
