# 05 — Patterns & noise

Three ingredients power most procedural shader art: a `hash` (deterministic pseudo-random), `valueNoise` (a smooth field built from hashes), and `fbm` (noise summed at multiple scales). Pipe the scalar field through a palette function and you have endless variation.

## Goal

Build the holy trinity of procedural shader functions — hash, value noise, FBM — and colorize the result with an Inigo-Quilez cosine palette.

## Concepts introduced

- Hashing without floating-point precision pitfalls (Dave Hoskins' approach)
- Grid-cell interpolation with the `3t² - 2t³` smoothstep curve
- Octave summation (FBM): self-similar detail at every scale
- IQ cosine palettes: `a + b·cos(2π·(c·t + d))`

## TODO

- [ ] Implement `hash2` — see the cheap formula in the shader comments.
- [ ] Implement `valueNoise` using `hash2` at the 4 grid corners.
- [ ] Implement `fbm` as 5 octaves of `valueNoise`, normalised.
- [ ] Make `fs_main` use `fbm` and feed the result to `palette(...)`.
- [ ] Bonus: tweak the four palette vectors and see how the colors shift.

## Stuck? Read this

- [The Book of Shaders — Noise](https://thebookofshaders.com/11/)
- [The Book of Shaders — FBM](https://thebookofshaders.com/13/)
- [Inigo Quilez — Palettes](https://iquilezles.org/articles/palettes/)
- [Dave Hoskins — Hash without Sine (Shadertoy)](https://www.shadertoy.com/view/4djSRW)
