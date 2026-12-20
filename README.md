# maki-index-vala

Vala index support for [maki](https://github.com/maki). It adds a compact
skeleton for `.vala` files, including namespaces, classes, interfaces, structs,
enums, error domains, delegates, methods, properties, fields, and constants.

## Install

Add the package to `~/.config/maki/init.lua`:

```lua
maki.pack.add({
  {
    name = "maki-index-vala",
    src = "https://github.com/clee/maki-index-vala",
    version = "main",
  },
})
```

Then run `/reload` and approve the requested `fs_read` and `run` permissions.
To check the package, run:

```sh
maki index path/to/File.vala
```

## What it indexes

- Namespaces and using directives
- Classes, interfaces, structs, enums, and error domains
- Delegates, methods, properties, fields, and constants
- Enum values and error codes

## License

The bundled `tree-sitter-vala` grammar is distributed under LGPL-2.1. See
`parser/vala.LICENSE`.
