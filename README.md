# Wasm4 Binding for MoonBit

This is an opinionated binding for [Wasm4](https://wasm4.org) in MoonBit.

## Prerequisites

- MoonBit toolchain
- [Node.js](https://nodejs.org/en)

## Usage

- Add this package: `moon add moonbitlang/wasm4`
- Develop with this package as other packages
- Optionally export a function called `start` that will be executed once on
  initialization and export a function called `update` that will be executed at
  60Hz for the expected backend
- Declare `pkgtype(kind: "foreign_library")` and import `env.memory` as in
  [the example package](example/snake/moon.pkg). For `wasm`, start the heap at
  6560 to leave the WASM-4 registers and framebuffer untouched.
- Use `#export_name("start")` and `#export_name("update")` as in
  [the example entry points](example/snake/main.mbt). Avoid WASI imports;
  for example, use `@random.Rand::chacha8()` instead of platform entropy.
- Build with `moon build --release --target wasm` or `--target wasm-gc`.
- Execute `npx wasm4 run <target>.wasm`. The target should be located in
  `_build/wasm/release/build/<package path>/<package name>.wasm` for wasm
  backend, or `_build/wasm-gc/release/build/<package path>/<package name>.wasm`
  for wasm-gc backend. The browser should open automatically and display the
  game. Enjoy

## Examples

The snake example (adapted from the Wasm4 documentation) demonstrates the usage. You may execute

```bash
moon build example/snake --release --target wasm
npx wasm4 run _build/wasm/release/build/example/snake/snake.wasm
```

## References

- For more information about MoonBit, visit:
  [MoonBit official website](https://www.moonbitlang.com/docs/syntax)
- For more information about Wasm4 and how to play, visit:
  [WASM-4 Documentation](https://wasm4.org/docs/)
