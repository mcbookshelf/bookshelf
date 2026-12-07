import click

from mcbookshelf import validation, workspace

from . import ui


def everything() -> tuple[str, ...]:
    ws = workspace.current()
    return (*ws.modules(), *ws.guides())


@click.command()
@click.argument("names", default=everything, nargs=-1)
def check(names: tuple[str, ...]) -> None:
    """Check modules and guides, and report every issue."""
    ui.heading("🔍 CHECKING…")
    guides = workspace.current().guides()
    issues = {}
    with ui.tracking(names) as tracker:
        for name in names:
            check_one = validation.check_guide if name in guides else validation.check_module
            issues[name] = check_one(name)
            count = len(issues[name])
            tracker.done(name, f"found {count} issue{'s' if count > 1 else ''}" if count else None)
    for name, module_issues in issues.items():
        if module_issues:
            ui.console.print(f"\n[bold]{name}[/]")
        for issue in module_issues:
            ui.dim(str(issue))
    ui.summary(tracker.errors)
