# Scientific Python type-stub architecture

Source revision: [`3bb6ad03a720f296dad15564071973c7f68c883f`](https://github.com/dzackgarza/python-type-stubs/tree/3bb6ad03a720f296dad15564071973c7f68c883f) · inspected 2026-12-11. This describes the implemented source at that revision.

[Browse diagrams](docs/architecture/README.md) · [Machine-readable model](docs/architecture/model.json) · [Source ownership census](docs/architecture/source-files.csv)

## Implemented boundary

The implementation is a collection of **static type declarations**, plus Python/shell maintenance and validation programs. Runtime numerical, symbolic, machine-learning and rendering algorithms belong to the separately installed libraries. `pyproject.toml` installs four stub sidecars: `skimage-stubs`, `sklearn-stubs`, `sympy-stubs` and `vispy-stubs`. The retained Matplotlib declarations remain source inputs for checking/editor use but are absent from that setuptools mapping and explicitly skipped by `run_stubtest.py`. [Packaging and checker configuration](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/pyproject.toml), [stubtest selection](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/tests/run_stubtest.py).

## Declaration architecture

The canonical model decomposes each provider into the following semantic families. Each census row assigns its declaration to the family that owns it; the table gives the complete top-level module partition, including supporting/internal APIs. Ellipsis bodies in `.pyi` files describe callable/class contracts and do not implement runtime behavior.

| Package | Modeled families and complete module scope | Source evidence |
|---|---|---|
| SymPy | Public exports; **core** (`core`, `assumptions`, `logic`, `sets`); **algebra** (`polys`, `matrices`, `algebras`, `liealgebras`); **calculus** (`functions`, `calculus`, `concrete`, `integrals`, `series`, `solvers`, `simplify`, `holonomic`); **geometry** (`geometry`, `diffgeom`, `tensor`, `vector`, `physics`); **discrete** (`combinatorics`, `ntheory`, `discrete`, `crypto`, `categories`); **statistics** (`stats`); **presentation** (`printing`, `plotting`, `codegen`, `interactive`, `parsing`); **support** (`utilities`, `strategies`, `multipledispatch`, `unify`, `external`, `testing`). Root `conftest` and public exports reside with package contracts. | [exports](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sympy-stubs/__init__.pyi), [expression inheritance](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sympy-stubs/core/expr.pyi), [assumptions](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sympy-stubs/assumptions/assume.pyi), [polynomial types](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sympy-stubs/polys/polytools.pyi) |
| scikit-learn | **Contracts**: base estimator/mixins, configuration, exceptions and aliases. **Estimators**: linear models, ensemble/tree, cluster/neighbors, neural/mixture/SVM/Gaussian-process/semi-supervised/covariance plus standalone classifier/regressor/meta-estimator modules. **Transforms**: preprocessing, extraction/selection, decomposition/cross-decomposition, impute, manifold and projection/approximation modules. **Modeling**: pipeline/compose, model selection, metrics, inspection and loss. **Support**: utilities/metadata routing, datasets, externals, experimental/build/test modules and distributor/dependency helpers. | [base contracts](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sklearn/base.pyi), [pipeline](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sklearn/pipeline.pyi), [generic search](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sklearn/model_selection/_search.pyi), [preprocessing](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sklearn/preprocessing/_data.pyi) |
| VisPy | **Contracts**: root exports/type aliases. **Application**: `app` canvas and events. **Rendering**: `gloo`, `glsl` resources. **Scene**: `scene`, `plot`. **Visuals**: `visuals`, `geometry`, `color`. **Support**: `util`, `io`, `testing`, `ext`. | [Canvas](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/vispy/app/canvas.pyi), [SceneCanvas](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/vispy/scene/canvas.pyi), [GPU programs](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/vispy/gloo/program.pyi) |
| scikit-image | **Contracts**: root/type aliases. **Features**: `feature`, `measure`. **Image operations**: `morphology`, `transform`, `draw`. **Support**: `_shared`, `future`, `data`, `scripts`. | [region measurements](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/skimage/measure/_regionprops.pyi), [morphology](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/skimage/morphology/binary.pyi), [shared helpers](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/skimage/_shared/utils.pyi) |
| Matplotlib | **Contracts**: root configuration and shared/internal utility aliases. **Plotting**: pyplot, Figure, axes/projections, grids/layout. **Artists**: Artist, line/patch/collection/image/contour/container/legend/table/annotation-like objects, animation/widgets and interaction. **Coordinates**: transforms, paths/Bezier/triangulation, axes/ticks/scales/dates/units and color mapping. **Rendering**: backends/canvas/renderer, fonts, text/mathtext/TeX, text paths and font-format helpers. | [figure](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/matplotlib/figure.pyi), [artist](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/matplotlib/artist.pyi), [transforms](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/matplotlib/transforms.pyi), [backend](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/matplotlib/backend_bases.pyi) |

Relationships in these views are **declaration dependencies**: for example `Expr` inherits `Basic`, `Poly` inherits `Basic`, estimator families inherit base estimator interfaces, `SceneCanvas` inherits `app.Canvas`, and Artist declarations refer to renderer and transform types. They are not claims that this repository executes those algorithms. Shared external annotations include NumPy arrays, typing/typing_extensions and third-party scientific types; configured test dependencies supply missing runtime/type surfaces. [Expression bases](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sympy-stubs/core/expr.pyi), [estimator bases](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/sklearn/base.pyi), [scene bases](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/stubs/vispy/scene/canvas.pyi), [dependency group](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/pyproject.toml).

## Executable tooling and flows

| Owner | Entrypoint and behavior | Evidence |
|---|---|---|
| `project.validation` | `tests/run_tests.py` installs the declared test dependency group, selects the Pylance-matched Pyright version, then launches mypy and Pyright. Test snippets exercise Matplotlib figure/pyplot and sklearn preprocessing types. `run_stubtest.py` compares installed libraries with declaration trees and applies per-provider allowlists. | [static runner](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/tests/run_tests.py), [stubtest runner](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/tests/run_stubtest.py), [type fixture](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/tests/sklearn/preprocessing_tests.py) |
| `project.maintenance` | `utils/count_ids.py` traverses requested text paths and counts regex-matched identifiers. `remove_private_re_exports.py` temporarily renames selected private `.pyi` files to `.py`, invokes Ruff fix rules, restores extensions and runs hygiene commands. `tests/run_hygiene.py` installs the hygiene group and invokes Ruff fixing/formatting. | [identifier utility](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/utils/count_ids.py), [rewrite utility](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/utils/remove_private_re_exports.py), [hygiene runner](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/tests/run_hygiene.py) |
| `project.packaging` | Setuptools maps the four sidecars; mypy/Pyright/Ruff settings and dependency groups define the checking environment. GitHub CI installs test dependencies and runs Pyright, mypy and stubtest across its declared Python/OS matrix, plus a separate hygiene job. `justfile` adds focused SymPy commands and shared QC delegation. | [configuration](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/pyproject.toml), [CI](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/.github/workflows/test.yml), [recipes](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/justfile) |
| `project.workflow` | Bundled SpecKit shell/Python helpers resolve feature paths/templates, create plan/task artifacts and replace bounded Markdown sections; JSON/YAML files configure the development integration. These are development tooling, separate from type-checker consumption. | [plan helper](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/.specify/scripts/bash/setup-plan.sh), [section helper](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/.specify/scripts/bash/markdown_sections.py) |

The stubtest runner strips a `-stubs` suffix when choosing the runtime module. For such a directory it creates a temporary runtime-named copy and passes `--ignore-missing-stub`; for ordinary names it runs from `stubs/`. Its accumulated subprocess return codes become the process exit status. The static and hygiene runners report results on stdout. [Runner control flow](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/tests/run_stubtest.py).

## State and source scope

Declaration files are the persistent product. Test runners use installed Python packages, checker caches and temporary directories; the explicit maintenance program mutates declaration source when invoked. No application database, service or mathematical runtime is implemented here. The map was derived from declarations, imports, executable tools and build/test configuration; existing README claims, planning records and upstream issues were not used as architecture evidence. All four stubtest allowlists are retained as executable test configuration, and the legacy Matplotlib surface remains fully represented even though packaging/runtime-contract tests select other providers. [Temporary copy](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/tests/run_stubtest.py), [source mutation](https://github.com/dzackgarza/python-type-stubs/blob/3bb6ad03a720f296dad15564071973c7f68c883f/utils/remove_private_re_exports.py).

## Source-tree coverage

The pinned Git tree contains **1,335 tracked entries**. The [source census](docs/architecture/source-files.csv) assigns **1,310 implementation, configuration, build, and test files** to model elements; **25 entries** are classified below. Git blob IDs and byte counts identify the inspected snapshot. File classification checks ownership coverage; it does not assert that every line of every file was semantically read.

| Source role | Files |
|---|---:|
| configuration | 6 |
| test | 5 |
| test-configuration | 4 |
| tooling | 18 |
| type-declaration | 1,277 |

| Owning model element | Census files |
|---|---:|
| `project.maintenance` | 3 |
| `project.matplotlib.artists` | 22 |
| `project.matplotlib.contracts` | 19 |
| `project.matplotlib.coordinates` | 22 |
| `project.matplotlib.plotting` | 18 |
| `project.matplotlib.rendering` | 37 |
| `project.packaging` | 6 |
| `project.skimage.contracts` | 2 |
| `project.skimage.features` | 37 |
| `project.skimage.image` | 29 |
| `project.skimage.support` | 26 |
| `project.sklearn.contracts` | 6 |
| `project.sklearn.estimators` | 113 |
| `project.sklearn.modeling` | 44 |
| `project.sklearn.support` | 80 |
| `project.sklearn.transforms` | 50 |
| `project.sympy.algebra` | 135 |
| `project.sympy.calculus` | 99 |
| `project.sympy.contracts` | 3 |
| `project.sympy.core` | 81 |
| `project.sympy.discrete` | 43 |
| `project.sympy.geometry` | 57 |
| `project.sympy.presentation` | 72 |
| `project.sympy.stats` | 23 |
| `project.sympy.support` | 36 |
| `project.validation` | 9 |
| `project.vispy.app` | 6 |
| `project.vispy.contracts` | 2 |
| `project.vispy.rendering` | 22 |
| `project.vispy.scene` | 27 |
| `project.vispy.support` | 52 |
| `project.vispy.visuals` | 114 |
| `project.workflow` | 15 |

The following counts concern excluded entries within the named prefixes or exact root paths. Implementation files under the same prefix remain in the census. These exclusions do not omit implementation based on a generic filename filter.

| Prefix or exact path | Excluded entries | Classification |
|---|---:|---|
| `.specify/` | 15 | Narrative/reference text or stored data; implementation/configuration files are retained separately |
| `CODE_OF_CONDUCT.md` | 1 | Narrative/reference text or stored data; implementation/configuration files are retained separately |
| `CONTRIBUTING.md` | 1 | Repository instructions or narrative documentation |
| `LICENSE` | 1 | Non-code assets or stored data; not implementation |
| `README.md` | 1 | Repository instructions or narrative documentation |
| `SECURITY.md` | 1 | Narrative/reference text or stored data; implementation/configuration files are retained separately |
| `stubs/` | 4 | Repository instructions or narrative documentation |
| `utils/` | 1 | Repository instructions or narrative documentation |

## Regenerating the standard model exports

The canonical model is [model.c4](docs/architecture/model.c4). [Rendered views](docs/architecture/README.md) and [native model JSON](docs/architecture/model.json) are generated by LikeC4 1.61.1. From the repository root, with Node >=22.23.3:

```sh
npx --yes likec4@1.61.1 validate --max-warnings 0 docs/architecture
npx --yes likec4@1.61.1 export markdown docs/architecture
npx --yes likec4@1.61.1 export json --pretty --skip-layout -o docs/architecture/model.json docs/architecture
```

The model was validated and both exports were regenerated. This documentation change does not execute mathematical workloads or claim runtime test results.
