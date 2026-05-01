# amiga-installation

Installs `amiga` into a local `.venv` using `uv`.

## Usage

Clone the repo if needed:

```bash
git clone git@github.com:EIT-GBI/amiga-installation.git
cd amiga-installation
```

Then run:

```bash
./install_amiga.sh
```

The script installs `uv` if missing, then runs `uv sync --frozen --python 3.12` against the repo's `pyproject.toml` / `uv.lock`.

## After install

```bash
source .venv/bin/activate
# or
uv run amiga --help
```
