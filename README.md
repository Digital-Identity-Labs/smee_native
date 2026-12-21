# SmeeNative
<img src="logo.png" width="128px" alt="SmeeNative Logo" style="float: right; margin: 6px;">

SmeeNative is an extension to [Smee](https://github.com/Digital-Identity-Labs/smee) that provides an XML processing backend via a Rust NIF, compiled native code. Smee is using this package to accelerate the processing of SAML XML metadata. It is responsible for tidying, verify and validating metadata XML, applying stylesheets and extracting reports. 

SmeeNative has been extracted from Smee 0.8.2 to make maintenance and updates easier.

SmeeNative is based on the excellent new Rust libraries Uppsala and Bergshamra by
[Kushal Das](https://github.com/kushaldas) at [SUNET](https://www.sunet.se/en). Uppsala and Bergshamra are used by
[PyFF](https://github.com/IdentityPython/pyFF) and a few other academic SAML projects. They are actively developed,
well-supported and very capable libraries. When using the Uppsala backend no external tools are required,
so Smee can work with normal LiveBooks and other systems lacking UNIX tools.

At present this package is not intended to be used directly, and so has no public documentation. Please use it by installing [Smee](https://github.com/Digital-Identity-Labs/smee).

## Installation

If [available in Hex](https://hex.pm/docs/publish), the package can be installed
by adding `SmeeNative` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:smee_native, ">= 0.1.0"}
  ]
end
```
SmeeNative is installed whenever you install Smee, so there is unlikely to be a reason to install it directly.

Precompiled Rust NIFs should be downloaded automatically on most platforms but if that fails you can compile one locally by setting `UPPSALA_BUILD=true` before running `mix`. You'll need the basic rust toolchain to be installed.

MUSL builds (suitable for Alpine Linux) are **not** currently precompiled. I can't work out how to do it. If you know how
to do this please let me know, I'm baffled.

## Documentation

Documentation can be generated with [ExDoc](https://github.com/elixir-lang/ex_doc)
and published on [HexDocs](https://hexdocs.pm). Once published, the docs can
be found at <https://hexdocs.pm/smee_native>. That said, there probably isn't any.

## Contributing

You can request new features by creating an [issue](https://github.com/Digital-Identity-Labs/smee_native/issues),
or submit a [pull request](https://github.com/Digital-Identity-Labs/smee_native/pulls) with your contribution.

This software was produced without generative AI and no contributions from generative AI will be accepted.

## Copyright and License

Copyright 2026 Digital Identity Ltd, UK

SmeeNative is Apache 2.0 licensed.