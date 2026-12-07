from collections.abc import Iterator
from pathlib import Path

from mcbookshelf import constants, pipeline
from mcbookshelf.pipeline import Build
from mcbookshelf.references import scan
from mcbookshelf.validation import docs
from mcbookshelf.validation.issue import Issue
from mcbookshelf.workspace import Workspace


def unported(ws: Workspace, name: str) -> bool:
    """Whether a guide uses a module that is not ported yet: it cannot build."""
    used = {reference.namespace for reference in scan(_page(name).read_text("utf-8"))}
    return not used.isdisjoint(ws.unported())


def check_references(ws: Workspace, name: str) -> Iterator[Issue]:
    """Every reference names a feature that exists."""
    yield from docs.page_references(ws, _page(name))


def check_build(_ws: Workspace, name: str) -> Iterator[Issue]:
    """The guide builds into a pack, with the features it references."""
    errors: list[str | None] = []
    pipeline.build(name, Build(tests=False), lambda _, error: errors.append(error))
    path = _page(name).relative_to(constants.ROOT_DIR).as_posix()
    yield from (Issue(error, path) for error in errors if error)


def _page(name: str) -> Path:
    return constants.GUIDES_DIR / f"{name}.md"
