{
  # Snowfall Lib provides a customized `lib` instance with access to your flake's library
  # as well as the libraries available from your flake's inputs.
  lib
, # You also have access to your flake's inputs.
  inputs
, # All other arguments come from NixPkgs. You can use `pkgs` to pull shells or helpers
  # programmatically or you may add the named attributes as arguments here.
  pkgs
, stdenv
, ...
}:

let
  python = pkgs.python313;
in
pkgs.mkShell {
  # Create your shell
  # Lets prebuilt Python wheels (and some node native modules) find libstdc++, zlib etc.
  LD_LIBRARY_PATH = lib.makeLibraryPath [
    pkgs.stdenv.cc.cc
    pkgs.zlib
    pkgs.openldap
    pkgs.cyrus_sasl
  ];
  # Headers/libs for Python packages built from source (python-ldap needs lber.h, ldap.h, sasl.h)
  buildInputs = with pkgs; [
    openldap
    cyrus_sasl
  ];
  packages = with pkgs; [
    # Node
    nodejs
    yarn-berry

    # Python
    python
    poetry
  ];
  shellHook = ''
    if [ -f pyproject.toml ]; then
      # Make poetry use the nix python, not the one bundled with poetry
      poetry env use ${python}/bin/python >/dev/null
      poetry install --no-root
      source "$(poetry env info --path)/bin/activate"
    fi

    echo "Personal Page development environment is ready."
    echo -e "\e[1;32mTo start the dev server, run: npm run docs:dev\e[0m"
    echo -e "\e[1;32mTo start the Python dev server, run: flask run\e[0m"
  '';
}
