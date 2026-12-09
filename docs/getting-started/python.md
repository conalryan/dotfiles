# Python (uv + ruff + pyright + pytest)

**uv** manages Python versions, virtualenvs, dependencies, lockfiles and global CLIs. Don't `pip install` into the system Python. Projects are described by `pyproject.toml` + `uv.lock`.

## Daily commands

```sh
uv python install 3.13               # install an interpreter (project-local, no sudo)
uv python list --only-installed
uv init myapp                        # new project (pyproject.toml, src/myapp, .python-version)
uv add requests                      # add a dependency (edits pyproject + lock)
uv add --dev pytest ruff pyright     # dev dependencies
uv remove requests
uv sync                              # create/update .venv from uv.lock
uv sync --frozen                     # CI: install exactly what the lock says
uv run <cmd>                         # run inside the project env (no activate needed)
uv lock --upgrade-package requests   # bump one dependency
uv tree --depth 1                    # dependency tree
uv export --no-hashes > requirements.txt     # for tools that need requirements.txt
```

```sh
uv tool install ruff                 # global CLI (replaces pipx); uv tool list | uv tool upgrade --all
uvx pycowsay "hi"                    # run a tool once without installing (like npx)
uv run --with rich python -c "import rich; print(rich.__version__)"    # temporary dependency
uv init --script tool.py && uv add --script tool.py httpx    # single-file script with inline deps (PEP 723); run: uv run tool.py
```

```sh
uv run ruff check . --fix            # lint + autofix (imports, bugs, style)
uv run ruff format .                 # format
uv run pyright                       # type-check
uv run pytest -q -x                  # stop at first failure
uv run pytest -k add -vv             # select by name, verbose
uv run pytest --lf                   # only last failures
uvx pre-commit install               # run checks on every commit (needs .pre-commit-config.yaml)
```

Debug: `breakpoint()` in code, or `<leader>Dc` in Neovim (debugpy launches the current file with `.venv`).

## Practice (10 min)

```sh
cd "$(mktemp -d)" && uv init demo && cd demo
uv add requests
uv add --dev pytest ruff pyright

cat > src/demo/__init__.py <<'EOF'
import requests


def add(a: int, b: int) -> int:
    return a + b


def status(url: str) -> int:
    return requests.get(url, timeout=10).status_code


def main() -> None:
    print(add(1, 2))
EOF
mkdir tests && cat > tests/test_demo.py <<'EOF'
from demo import add


def test_add():
    assert add(2, 3) == 5
EOF

uv run demo                          # prints 3 (script entry point from pyproject)
uv run pytest -q                     # 1 passed
uv run ruff check . && uv run ruff format .
uv run pyright                       # 0 errors
```

Break it: change `5` to `6` in the test and re-run pytest; add `add("a", 1)` to `main` and run `uv run pyright` to see the type error. Then:

```sh
uv tree --depth 1
uvx pycowsay "uv is fast"
```

## Learn more

- [uv docs](https://docs.astral.sh/uv/) · [projects](https://docs.astral.sh/uv/guides/projects/) · [scripts](https://docs.astral.sh/uv/guides/scripts/) · [tools](https://docs.astral.sh/uv/guides/tools/)
- [ruff](https://docs.astral.sh/ruff/) · [pyright](https://microsoft.github.io/pyright/) · [pytest](https://docs.pytest.org/) · [pre-commit](https://pre-commit.com/)
