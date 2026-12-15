from collections.abc import Callable, Iterable
from pathlib import Path

from beet import Context, Project, ProjectBuilder, ProjectCache, ProjectConfig, WrappedException

from mcbookshelf import constants, workspace
from mcbookshelf.workspace import Workspace

from .artifacts import write_manifest, write_stub
from .config import Build, bundle_config, guide_config, module_config
from .fingerprint import fingerprint, stub_fingerprint

type Report = Callable[[str, str | None], None]

LOCAL = Build(tests=False, zipped=True)


def build(
    name: str,
    options: Build,
    report: Report,
    output: Path | None = None,
) -> Context | None:
    """Build one module, bundle or guide and report the outcome."""
    try:
        ws = workspace.current()
        config = config_for(name, options, output=output)
        if name in ws.modules() and options.stub:
            config.meta["fingerprint"] = stub_fingerprint(ws, name)
        elif name in ws.modules() and output and not options.zipped:
            config.meta["fingerprint"] = fingerprint(ws, name, options)
        if name in ws.guides():
            config.meta["release"] = str(local_release(ws))
        with ProjectBuilder(project(config), root=True).build() as ctx:
            pass
    except Exception as error:  # noqa: BLE001
        report(name, describe(error))
        return None
    report(name, None)
    return ctx


def describe(error: BaseException) -> str:
    """The message of an error under the ones beet wraps it in: alone for a ValueError, expected."""
    while isinstance(error, WrappedException) and error.__cause__ is not None:
        error = error.__cause__
    message = str(error)
    return message if isinstance(error, ValueError) else f"{type(error).__name__}: {message}"


def release(
    names: Iterable[str],
    options: Build,
    report: Report,
    output: Path,
) -> None:
    """Build modules, bundles, stubs, and write the manifest."""
    ws = workspace.current()
    built = {}
    for name in (*names, *ws.bundles()):
        if ctx := build(name, options, report, output=output):
            built[name] = ctx
            write_stub(name, ctx, output)
    modules = {name: ctx for name, ctx in built.items() if name in ws.modules()}
    bundles = {name: ctx for name, ctx in built.items() if name in ws.bundles()}
    write_manifest(modules, bundles, output)


def local_release(ws: Workspace) -> Path:
    """Build every module as a release into the cache, once per state of their sources."""
    folder = constants.BEET_CACHE_DIR / "release"
    file = folder / constants.FINGERPRINT_FILE
    stamp = "\n".join(fingerprint(ws, name, LOCAL) for name in ws.modules())
    if not file.is_file() or file.read_text("utf-8") != stamp:
        errors: dict[str, str | None] = {}
        built = {
            name: ctx
            for name in ws.modules()
            if (ctx := build(name, LOCAL, errors.__setitem__, folder))
        }
        if failed := [f"{name}: {error}" for name, error in errors.items() if error]:
            raise ValueError("\n".join(failed))
        write_manifest(built, {}, folder)
        file.write_text(stamp, "utf-8")
    return folder


def project(config: ProjectConfig) -> Project:
    """Make a root project whose cache lives at the repository root."""
    cache = ProjectCache(
        directory=constants.BEET_CACHE_DIR,
        generated_directory=Path(config.directory) / "generated",
    )
    return Project(resolved_config=config, resolved_cache=cache)


def config_for(name: str, options: Build, *, output: Path | None = None) -> ProjectConfig:
    """The configuration of a module, a bundle or a guide, whichever `name` is."""
    ws = workspace.current()
    if name in ws.modules():
        return module_config(name, options, output=output)
    if name in ws.bundles():
        return bundle_config(name, options, output=output)
    if name in ws.guides():
        return guide_config(name, options, output=output)
    raise ValueError(f"Unknown module, bundle, or guide: {name}")
