# 06 — Raymarching primer

The fragment shader becomes a tiny 3D renderer. For each pixel: build a ray from a virtual camera, march it forward in steps proportional to the scene's SDF, then shade the surface where the ray lands.

## Goal

Render a lit sphere using nothing but a fullscreen fragment shader, a sphere SDF, and a hand-rolled marching loop. This is the entry point into the Inigo-Quilez / Shadertoy universe.

## Concepts introduced

- Camera-space ray construction from screen UVs
- Sphere tracing: stepping along the ray by the SDF distance
- Numerical normals via the tetrahedron gradient trick
- Lambert diffuse lighting + a touch of ambient

## TODO

- [ ] Implement `map(p)` as a single sphere of radius 1.
- [ ] Implement `raymarch(ro, rd)` with ~96 iterations and a hit threshold of 0.001.
- [ ] Implement `calcNormal(p)` using the tetrahedron gradient (see shader comments).
- [ ] Replace the normal-as-color placeholder with Lambert lighting.
- [ ] Bonus 1: orbit the camera with `uniforms.time`.
- [ ] Bonus 2: blend two spheres with `smin` for a metaball effect.
- [ ] Bonus 3: add a plane SDF (`p.y + 1.0`) as the floor with checkerboard color.

## Stuck? Read this

- [Inigo Quilez — Raymarching distance fields](https://iquilezles.org/articles/raymarchingdf/)
- [Inigo Quilez — 3D SDFs](https://iquilezles.org/articles/distfunctions/)
- [Maxime Heckel — Painting with Math: A Gentle Study of Raymarching](https://blog.maximeheckel.com/posts/painting-with-math-a-gentle-study-of-raymarching/)
