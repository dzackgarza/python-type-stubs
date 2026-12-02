set shell := ["bash", "-eu", "-o", "pipefail", "-c"]

sympy-stubs := "stubs/sympy-stubs"
assumptions-file := "stubs/sympy-stubs/assumptions/assume.pyi"

[private]
default:
    @just --list

[private]
sympy-mypy-file:
    uvx --with sympy --with numpy --with pytest --from mypy \
        mypy --config-file pyproject.toml {{assumptions-file}}

[private]
sympy-mypy:
    uvx --with sympy --with numpy --with pytest --from mypy \
        mypy --config-file pyproject.toml {{sympy-stubs}}

[private]
sympy-pyright:
    uvx --from pyright pyright {{sympy-stubs}}

[private]
sympy-check:
    just sympy-mypy
    just sympy-pyright

[private]
test-commit:
    @just -f ~/ai-review-ci/justfiles/python.just -d . test-commit

[private]
test-push:
    @just -f ~/ai-review-ci/justfiles/python.just -d . test-push
