# tstogd shared package monorepo

This pnpm workspace shows how a Godot application uses a shared tstogd package.
The same package layout works after the package is published and installed from
a registry.

The sample installs the official `typescript-to-gdscript` package from npm.
Its CLI is `tstogd`. See the [upstream shared package guide](https://github.com/nnn3d/typescript-to-gdscript/blob/v0.1.15/site/src/content/docs/guide/shared-packages.md).

To install the tools and verify the demo, run the following commands.

```sh
mise trust
mise install
pnpm install
pnpm verify
```

`@tstogd-example/shared` has `"lib": true` in its `tstogd.json`. Its build
writes the complete GDScript package to `packages/shared/scripts/`. Internal
imports use relative `preload()` paths, so the package can move without changes.

`@tstogd-example/game` declares the shared package as a normal npm dependency.
tstogd discovers that dependency and links the complete package into:

```text
packages/game/tstogd_modules/@tstogd-example/shared/
```

The application script in `packages/game/scripts/Main.gd` preloads the linked
package script. Godot scans the full linked package and resolves its UID files.
The shared package build runs first because applications consume generated
package files; they do not convert dependency sources.

`pnpm verify` converts both packages, checks their TypeScript, and runs the
application in headless Godot. The runtime check must print
`Shared package runtime result: 42.0`.
