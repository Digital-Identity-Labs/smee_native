defmodule SmeeNative do

  @moduledoc """
  
  SmeeNative is an extension to [Smee](https://github.com/Digital-Identity-Labs/smee) that provides an XML processing
  backend via a Rust NIF, compiled native code. Smee is using this package to accelerate the processing of SAML XML metadata.
  It is responsible for tidying, verify and validating metadata XML, applying stylesheets and extracting reports. 

  SmeeNative was extracted from Smee 0.8.2 to make maintenance and updates easier.

  SmeeNative is based on the excellent new Rust libraries Uppsala and Bergshamra by
  [Kushal Das](https://github.com/kushaldas) at [SUNET](https://www.sunet.se/en). Uppsala and Bergshamra are used by
  [PyFF](https://github.com/IdentityPython/pyFF) and a few other academic SAML projects. They are actively developed, 
  well-supported and very capable libraries. When using the Uppsala backend no external tools are required,
  so Smee can work with normal LiveBooks and other systems lacking UNIX tools.

  At present this package is not intended to be used directly, and so has no public documentation. Please use it by 
  installing [Smee](https://github.com/Digital-Identity-Labs/smee).
  
  ## Compiling
  Precompiled Rust NIFs should be downloaded automatically on most platforms but if that fails you can compile one 
    locally by setting `UPPSALA_BUILD=true` before running `mix`. You'll need the basic Rust toolchain to be installed.
  
  """
  
  version = Mix.Project.config()[:version]

  use RustlerPrecompiled,
      otp_app: :smee_native,
      crate: "uppsala_xml_processor",
      base_url: "https://github.com/Digital-Identity-Labs/smee_native/releases/download/#{version}",
      version: version,
      force_build: System.get_env("UPPSALA_BUILD") in ["1", "true", "TRUE"],
      targets: [
        "aarch64-apple-darwin",
        "aarch64-unknown-linux-gnu",
        #"aarch64-unknown-linux-musl",
        "arm-unknown-linux-gnueabihf",
        "riscv64gc-unknown-linux-gnu",
        "x86_64-apple-darwin",
        "x86_64-pc-windows-gnu",
        "x86_64-pc-windows-msvc",
        "x86_64-unknown-linux-gnu",
        #"x86_64-unknown-linux-musl"
      ]

  ## When the NIF is loaded these functions will be overloaded with native equivalents
  @doc false
  def well_formed(_string), do: :erlang.nif_error(:nif_not_loaded)
  @doc false
  def tidy(_xml), do: :erlang.nif_error(:nif_not_loaded)
  @doc false
  def validate(_xml, _schema), do: :erlang.nif_error(:nif_not_loaded)
  @doc false
  def validate(_xml, _schema, _schema_base_path), do: :erlang.nif_error(:nif_not_loaded)
  @doc false
  def verify(_xml, _cert), do: :erlang.nif_error(:nif_not_loaded)
  @doc false
  def transform(_xml, _xslt), do: :erlang.nif_error(:nif_not_loaded)
  @doc false
  def transform(_xml, _xslt, _params), do: :erlang.nif_error(:nif_not_loaded)
  @doc false
  def list_ids(_xml), do: :erlang.nif_error(:nif_not_loaded)
  @doc false
  def extract_entities(_xml, _entity_id), do: :erlang.nif_error(:nif_not_loaded)

end
