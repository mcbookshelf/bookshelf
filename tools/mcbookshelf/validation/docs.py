import re
from collections.abc import Iterator
from pathlib import Path

from mcbookshelf import constants
from mcbookshelf.meta import MetadataError
from mcbookshelf.references import scan
from mcbookshelf.validation.issue import Issue
from mcbookshelf.workspace import Workspace, ownership

DIRECTIVE = re.compile(r"^`{3,}\{feature\}[ \t]+(?:(\S+)[ \t]+)?#?(\S+)[ \t]*$", re.MULTILINE)
HELP = "help"


def check_documentation(ws: Workspace, name: str) -> Iterator[Issue]:
    """The docs page exists, and every feature has a directive."""
    page = _page(ws, name)
    if page is None:
        return
    if not page.is_file():
        yield Issue("documentation page is missing", _path(page))
        return

    module = ws.load_module(name)
    documented = set()
    text = page.read_text("utf-8")
    for match in DIRECTIVE.finditer(text):
        resource, reference = match.groups()
        namespace, _, feature_name = reference.partition(":")
        if namespace != name:
            continue
        line = text.count("\n", 0, match.start()) + 1
        try:
            feature = module.find(feature_name, resource)
        except LookupError as error:
            yield Issue(str(error), _path(page), line)
            continue
        documented.add(feature)

    for feature in module.features:
        if feature not in documented:
            anchor = f"#{feature.anchor} resolves to nothing"
            message = f"'{feature.name}' has no {{feature}} directive: {anchor}"
            yield Issue(message, _path(page))


def check_references(ws: Workspace, name: str) -> Iterator[Issue]:
    """Every reference of the docs page names a feature that exists."""
    page = _page(ws, name)
    if page is not None and page.is_file():
        yield from page_references(ws, page)


def page_references(ws: Workspace, page: Path) -> Iterator[Issue]:
    """The references of a page that name no feature, shared storage, or help tag of a module."""
    modules = ownership.index(ws).modules
    for reference in scan(page.read_text("utf-8")):
        module = modules.get(reference.namespace)
        if module is None and reference.namespace in ws.unported():
            continue
        if module is None:
            message = f"'{reference.id}': {reference.namespace} is not a module"
        elif reference.path in {
            HELP,
            *module.features,
            *module.aliases,
            *module.groups,
            *_storages(ws, reference.namespace),
        }:
            continue
        else:
            message = f"'{reference.id}' is not a feature of {reference.namespace}"
        yield Issue(message, _path(page), reference.line)


def _storages(ws: Workspace, name: str) -> frozenset[str]:
    """The paths of the storages the features of a module read or write."""
    try:
        features = ws.load_module(name).features
    except MetadataError:
        return frozenset()
    return frozenset(
        slot.target.id.partition(":")[2]
        for feature in features
        for slot in feature.slots
        if slot.target and slot.target.id.startswith(f"{name}:")
    )


def _page(ws: Workspace, name: str) -> Path | None:
    """The docs page of a module, when its documentation is on the docs site."""
    documentation = ws.load_module(name).documentation
    if not documentation.startswith(f"{constants.DOCS_PAGES_URL}/"):
        return None
    page = constants.DOCS_DIR / documentation.removeprefix(f"{constants.DOCS_PAGES_URL}/")
    return page.with_suffix(".md")


def _path(page: Path) -> str:
    return page.relative_to(constants.ROOT_DIR).as_posix()
