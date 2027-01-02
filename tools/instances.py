"""List the library functions that retail's compiled file around an address emitted out of line.
Usage (from the repository root): python -m tools.instances ADDRESS [WORD ...]
Each WORD must occur in the demangled name. Presence proves that the unit keeps a copy. Absence proves nothing: the
linker keeps only the copy of the first unit, so a later unit's copy is missing."""
import csv, re, subprocess, sys
address = int(sys.argv[1], 16)
ends = [int(x, 16) for x in re.findall(r'^\| \d+ \| `(0x[0-9a-f]+)`', open('docs/UNITS.md', encoding='utf-8').read(), re.M)]
unit = next(i for i, end in enumerate(ends) if address <= end)
low = ends[unit - 1] if unit else 0
rows = sorted({(int(r[3], 16), r[4], r[1]) for r in csv.reader(open('config/symbols.tsv', encoding='utf-8'), delimiter='\t')
               if len(r) > 6 and r[5] == '2' and r[6] == '2' and low < int(r[3], 16) <= ends[unit]})
names = subprocess.run(['arm-linux-androideabi-c++filt'], input='\n'.join(r[2] for r in rows), capture_output=True,
                       text=True).stdout.splitlines()
print(f'unit {unit + 1}: {low:#x} to {ends[unit]:#x}, {len(rows)} weak functions')
for (place, size, _), name in zip(rows, names):
    if re.match(r'(.* )?(std|boost|glitch::core|__gnu_cxx)::', name.split('(')[0]) and all(w in name for w in sys.argv[2:]):
        print(hex(place), size, name[:230])
