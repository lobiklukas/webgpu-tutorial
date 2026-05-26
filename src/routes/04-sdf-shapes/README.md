# 04 — SDF shapes

The "fullscreen triangle" trick: a single oversized triangle clipped to the screen, so the vertex stage is trivial and the entire pixel grid runs through `fs_main`. Shape math now lives in the fragment shader.

## Goal

Draw shapes by asking "how far am I from the boundary?" — a signed distance function — and turning that distance into a color with `smoothstep`. Then blend two shapes smoothly with `smin`.

## Concepts introduced

- Fullscreen triangle: 3 vertices, no vertex buffer needed
- Aspect-correcting UV → centered, square coordinates
- Signed distance functions for circle and box
- `smoothstep` for antialiased edges
- Smooth minimum (`smin`) for shape blending

## TODO

- [ ] Replace the placeholder distance with `sdCircle(p, 0.4)`.
- [ ] Add a box with `sdBox(p, vec2f(0.3, 0.2))` and take the `min` of the two.
- [ ] Swap `min` for `smin(..., 0.15)` and watch them melt together.
- [ ] Move one shape with `uniforms.time`.
- [ ] Bonus: replace the gray fill with a 2-color gradient using `mix(colorA, colorB, mask)`.

## Stuck? Read this

- [The Book of Shaders — Shapes](https://thebookofshaders.com/07/)
- [Inigo Quilez — 2D distance functions](https://iquilezles.org/articles/distfunctions2d/)
- [Inigo Quilez — smin](https://iquilezles.org/articles/smin/)
