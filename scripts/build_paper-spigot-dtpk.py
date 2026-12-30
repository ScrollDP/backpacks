#!/usr/bin/env python3
"""Build a paper/spigot datapack with namespaced item commands."""
#"python3 build_paper-spigot-dtpk.py 1.3.5-backpacks_dtpk-26.4.x-non-vanilla.zip"

import argparse
import re
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="path for the new datapack zip")
    output = parser.parse_args().output.resolve()
    source = Path(__file__).resolve().parent.parent / "datapack"
    if output.is_relative_to(source):
        parser.error("output must be outside the datapack directory")

    commands = re.compile(r"(?m)(^\$?|(?<=run ))item (?=(?:replace|modify)\b)")
    files = sorted(path for path in source.rglob("*") if path.is_file())
    with ZipFile(output, "x", ZIP_DEFLATED) as archive:
        for path in files:
            data = path.read_bytes()
            if path.suffix == ".mcfunction":
                text = data.decode("utf-8")
                data = commands.sub(r"\1minecraft:item ", text).encode("utf-8")
            archive.writestr(path.relative_to(source).as_posix(), data)

    print(f"Created {output}")


if __name__ == "__main__":
    main()
