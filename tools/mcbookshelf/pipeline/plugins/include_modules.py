from collections.abc import Iterable
from functools import cached_property
from pathlib import Path

from beet import Context, DataPack

from mcbookshelf.downloads import read_json
from mcbookshelf.manifest import ModuleEntry
from mcbookshelf.packs import load_pack
from mcbookshelf.releases import Releases


class LocalReleases(Releases):
    """The modules of the working tree, built as a release, in place of the published ones."""

    def __init__(self, ctx: Context) -> None:
        super().__init__(ctx)
        self.folder = Path(ctx.meta["release"])

    @cached_property
    def modules(self) -> dict[str, ModuleEntry]:
        return read_json(self.folder / "manifest.json")["modules"]

    def module(self, name: str, paths: Iterable[str] | None = None) -> DataPack:
        return load_pack(self.folder / self.modules[name]["file"], paths)


def beet_default(ctx: Context) -> None:
    """Import the features the project references, from the modules of the working tree."""
    ctx._container[Releases] = LocalReleases(ctx)  # noqa: SLF001
    ctx.require("mcbookshelf.auto")
