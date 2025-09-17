venv := ".venv"
venv_path := absolute_path(venv)
venv_bin := venv_path / "bin"

export VIRTUAL_ENV := absolute_path(venv_path)

[private]
default:
    @just --list --justfile {{justfile()}}

# Initiate python venv (in order to use pio)
[group('tooling')]
venv:
    #!/usr/bin/env bash 
    [[ -d .venv ]] || (python -m venv .venv --prompt rezoleo-ansible-playbooks && {{venv_bin}}/pip install -r requirements.txt)

# lsp for boards defined in platformio.ini
[group('tooling')]
lsp:
    echo "Make sure to have clangd installed"
    {{venv_bin}}/pio run -t compiledb

# Find TODOs and comments silencing lints
[group('tooling')]
todo:
    grep --recursive --extended-regexp --ignore-case --line-number --color=always 'noqa|todo' --exclude-dir {{venv}}
