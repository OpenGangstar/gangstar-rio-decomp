"""Evidence-backed subsystem labels for the Gangstar Rio symbol table.

The retail library has no STT_FILE markers or mapping symbols. Exported names
and the source paths embedded in .rodata are the available evidence.
"""

import json
import re
from collections import defaultdict
from dataclasses import dataclass

from .project import ROOT, symbol_table

RULES = json.loads((ROOT / "config/areas.json").read_text(encoding="utf-8"))
SOURCE_PATH = re.compile(rb"(?<=\0)([ -~]*[\\/][ -~]*\.(?:cpp|cc|c|hpp|h|inl))\0", re.I)
AREA_BY_STEM = {}
for area, stems in RULES["areas"].items():
    for stem in stems:
        if stem in AREA_BY_STEM:
            raise ValueError(f"duplicate gameplay stem: {stem}")
        AREA_BY_STEM[stem] = area


def source_name(path):
    return path.replace("\\", "/").rsplit("/", 1)[-1]


def source_stem(path):
    return source_name(path).rsplit(".", 1)[0]


def outer_scope(name):
    """Read the first explicit Itanium name component, including member thunks."""
    if not name.startswith("_Z"):
        return None
    body = name[2:]
    if body.startswith(("TV", "TI", "TS")):
        body = body[2:]
    if body.startswith(("Th", "Tv", "Tc")):
        match = re.search(r"_[NZ]", body)
        if not match:
            return None
        body = body[match.start() + 1:]
    if body.startswith("Z"):
        body = body[1:]
    if body.startswith("N"):
        body = body[1:].lstrip("rVK")
    if body.startswith("L"):
        body = body[1:]
    if body[:2] in ("St", "Sa", "Sb", "Ss", "Si", "So", "Sd"):
        return "std"
    match = re.match(r"(\d+)", body)
    if not match:
        return None
    length = int(match[1])
    begin = match.end()
    return body[begin:begin + length] if length and begin + length <= len(body) else None


@dataclass(frozen=True)
class Attribution:
    area: str = "unassigned"
    source_file: str = ""
    evidence: str = "no matching rule"
    component: str = ""


def rodata_paths(elf):
    """Source paths that assertions and logs left in .rodata, as (address, path)."""
    section = elf.section(".rodata")
    if section is None:
        return []
    blob = elf.data[section.sh_offset:section.sh_offset + section.sh_size]
    return [(section.sh_addr + match.start(1), match[1].decode("ascii"))
            for match in SOURCE_PATH.finditer(blob)]


def attribute_symbols(elf):
    manifest = defaultdict(set)
    for _, path in rodata_paths(elf):
        if path.lower().endswith((".cpp", ".c", ".cc")):
            manifest[source_stem(path)].add(source_name(path))
    result = {}
    for index, symbol in enumerate(symbol_table(elf)):
        if (symbol.is_func or symbol.is_object) and not symbol.is_undefined:
            result[index] = attribute(symbol.name, manifest)
    return result


def attribute(name, manifest):
    scope = outer_scope(name)
    subject = scope or name
    names = manifest.get(scope, ())
    source = next(iter(names)) if len(names) == 1 else ""
    component = RULES["library_scopes"].get(subject)
    if not component:
        component = next((library for prefix, library in RULES["library_prefixes"].items()
                          if subject.startswith(prefix)), None)
    if component:
        return Attribution("libraries", source, f"component scope/prefix:{subject}", component)
    for rule in RULES["symbol_patterns"]:
        if re.search(rule["pattern"], name if rule.get("target") == "symbol" else subject):
            return Attribution(rule["area"], source, rule["evidence"], rule.get("component", ""))
    if scope == "Data":
        match = re.match(r"_ZN[rVK]*4Data(\d+)", name)
        if match:
            typename = name[match.end():match.end() + int(match[1])]
            rule = RULES["data_types"].get(typename)
            if rule:
                return Attribution(rule["area"], "", rule["evidence"] + f":Data::{typename}")
    area = AREA_BY_STEM.get(subject)
    if area:
        evidence = f"symbol scope:{subject}"
        if source:
            evidence += "; source candidate from embedded path"
        return Attribution(area, source, evidence)
    return Attribution(source_file=source)
