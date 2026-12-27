# Gameplay-area attribution

Functions are grouped into the sixteen areas of the sibling projects: `ai`,
`app`, `audio`, `characters`, `combat`, `core`, `hud`, `input`, `meta`,
`missions`, `persistence`, `rendering`, `scripting`, `ui`, `vehicles` and
`world`. The rules are in config/areas.json. They start from Miami
Vindication's rules for the names that also occur in this library, extended
with names that are new in Rio.

## Evidence and precedence

1. A recognized component namespace or name prefix assigns a library.
2. Named C API families, JNI entry points, stream operators and script
   callbacks have explicit patterns with recorded reasons.
3. `Data::<type>` records use per-type rules. Most are template arguments of
   `ScriptCommand`.
4. An explicitly listed class, namespace or function name assigns an area.
5. Without a matching rule, the function stays `unassigned`. There is no
   default rule.

A class whose name equals one embedded source file name gets that file as a
source candidate. Subsystem labels and source candidates are inferences. They
do not establish original translation units.

Templates belong to the library that defines them, so a `std::vector` of a
game type counts as libstdc++.

## Changing rules

Edit config/areas.json, add a case to tests/test_attribution.py, then run:

```sh
python -m tools record
python -m tools catalogue
python -m tools progress
python -m tools disasm-all
```

disasm-all does not delete listings that leave the index. Remove those by hand;
the repository check rejects unindexed files under asm/.
