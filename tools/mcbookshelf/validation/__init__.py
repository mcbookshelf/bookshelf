from mcbookshelf import constants, workspace
from mcbookshelf.meta import MetadataError
from mcbookshelf.validation import changelog, docs, guides, layout
from mcbookshelf.validation.issue import Issue

__all__ = ["Issue", "check_guide", "check_module"]


def check_module(name: str) -> list[Issue]:
    """Run every check on a module; one that does not load has only what keeps it from loading."""
    ws = workspace.current()
    try:
        ws.load_module(name)
    except MetadataError as error:
        return [Issue(d.message, constants.MODULE_FILE, d.line) for d in error.diagnostics]
    checks = (
        layout.check_files,
        layout.check_headers,
        layout.check_entries,
        layout.check_references,
        layout.check_private,
        layout.check_requirements,
        changelog.check_changelog,
        docs.check_documentation,
        docs.check_references,
    )
    return [issue for check in checks for issue in check(ws, name)]


def check_guide(name: str) -> list[Issue]:
    """Run every check on a guide; one that uses a module not ported yet has none."""
    ws = workspace.current()
    if guides.unported(ws, name):
        return []
    checks = (guides.check_references, guides.check_build)
    return [issue for check in checks for issue in check(ws, name)]
