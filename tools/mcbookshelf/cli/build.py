from collections.abc import Iterable, Iterator
from pathlib import Path

import click
import watchfiles

from mcbookshelf import constants, pipeline, workspace
from mcbookshelf.pipeline import Build
from mcbookshelf.pipeline.fingerprint import is_stale, is_stub_stale
from mcbookshelf.pipeline.livereload import livereload

from . import ui

LINKED = Build(link=True)
STUB = Build(stub=True)
EVERY = watchfiles.DefaultFilter()


class StubFilter(watchfiles.DefaultFilter):
    """The changes a stub can follow: a file added or removed, metadata or a plugin edited."""

    def __call__(self, change: watchfiles.Change, path: str) -> bool:
        if not super().__call__(change, path):
            return False
        name = Path(path).name
        edited = name == constants.MODULE_FILE or name.endswith(".py")
        return change != watchfiles.Change.modified or edited


@click.command()
@click.argument("names", default=lambda: workspace.current().modules(), nargs=-1)
def build(names: tuple[str, ...]) -> None:
    """Build modules, bundles, or guides."""
    ui.heading("🔨 BUILDING…")
    ui.summary(run(names, LINKED, constants.BUILD_DIR))


@click.command()
@click.argument("names", default=lambda: workspace.current().modules(), nargs=-1)
def watch(names: tuple[str, ...]) -> None:
    """Build, then rebuild what changed when a module or guide changes, reloading the world."""
    ui.heading("👀 WATCHING…")
    try:
        with livereload() as reload:
            run(names, LINKED, constants.BUILD_DIR)
            reload()
            for _ in changes(constants.MODULES_DIR, constants.GUIDES_DIR):
                run([name for name in names if is_stale(name, LINKED)], LINKED, constants.BUILD_DIR)
                reload()
    except KeyboardInterrupt:
        raise SystemExit(130) from None


@click.command()
@click.argument("names", default=lambda: workspace.current().modules(), nargs=-1)
@click.option(
    "--watch",
    is_flag=True,
    help="Update it again when a module adds or removes a file, or edits metadata or a plugin.",
)
def stub(names: tuple[str, ...], *, watch: bool) -> None:
    """Write the files the modules generate, for the editor to know them, without their packs."""
    ui.heading("🧩 UPDATING THE STUB…")
    if not watch:
        if stale := [name for name in names if is_stub_stale(name)]:
            ui.summary(run(stale, STUB))
        else:
            ui.dim("Every module is up to date.")
        return
    try:
        run([name for name in names if is_stub_stale(name)], STUB)
        ui.dim("Watching the modules…")
        for _ in changes(constants.MODULES_DIR, watch_filter=StubFilter()):
            run([name for name in names if is_stub_stale(name)], STUB)
    except KeyboardInterrupt:
        raise SystemExit(130) from None


def changes(*directories: Path, watch_filter: watchfiles.BaseFilter = EVERY) -> Iterator[None]:
    """Wait for each change of the directories and read the workspace again."""
    for _ in watchfiles.watch(*directories, watch_filter=watch_filter):
        workspace.current.cache_clear()
        yield


def run(names: Iterable[str], options: Build, output: Path | None = None) -> int:
    """Build each name with a progress line, and count the failures."""
    with ui.tracking(names) as tracker:
        for name in names:
            pipeline.build(name, options, tracker.done, output)
    return tracker.errors
