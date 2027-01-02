# Parallel matching workers

One coordinator manages up to sixteen workers in this checkout. Each worker has
an owner name, `w01` to `w16`.

## Ownership

`config/leases.tsv` gives every game function one owner. All functions of a
class have the same owner. Work only on functions leased to you. Never edit
another worker's files, even to fix them.

A worker may write only:

- `src/game/<area>/<Class>.cpp` and `.h` for its own classes;
- `nonmatching/<area>/<Class>.cpp` for its unfinished candidates;
- `build/workers/<owner>/` for all scratch files, variants and notes. `trial`
  accepts sources there. Never put experiments under `src/game`, even briefly.

Only the coordinator runs Git, `record`, `catalogue`, `progress`, `build`,
`tools.integrate` and `tools.assign`, or edits `config/`, `docs/`, `tools/`,
`asm/`, README and objdiff.json. Report tool problems instead of fixing them.

## Commands

Put the toolchain on PATH in every shell (Git Bash, repository root):

```sh
export PATH="$PWD/toolchain/android-ndk-r8e/toolchains/arm-linux-androideabi-4.4.3/prebuilt/windows/bin:$PATH"
python -m tools.worklist w01                 # open classes
python -m tools.worklist w01 --class Vehicle # its functions and listings
python -m tools.siblings w01 --class Vehicle # reusable source, check it first
python -m tools.trial src/game/ai/Foo.cpp    # compile and compare
```

`trial` finds every game function that the file defines, compares each one with
retail at its address, and prints instruction differences. It writes nothing
shared. `--symbol NAME` limits the output and `--flags "-O3"` tries a flag. A
line `// FLAGS: -O3` in the source makes a flag permanent for that file.

`trial` also compares every named game object that the file defines, such as a
vtable or a table, and prints it as a `DATA` line. A `DATA` difference does not
count against a function, but it shows a wrong declaration: a missing, invented
or misplaced virtual function. Correct it if the task is about data. An object
counts only if its size, its words and its dynamic relocations equal retail's.

## Evidence

Using Ghidra's MCP server is required for every open function, not optional:

1. Load the tools once with ToolSearch:
   `select:mcp__ghidra__decompile_function_by_address,mcp__ghidra__get_function_calls,mcp__ghidra__get_xrefs_to,mcp__ghidra__read_memory`.
2. Before writing or revising a function, call
   `decompile_function_by_address` for it. Use `get_function_calls`,
   `get_xrefs_to` and `read_memory` for callees, callers, globals and strings.
3. Then read the annotated listing in `asm/` and write the source.

If the server does not answer after a retry, tell the coordinator at once and
continue from the listings meanwhile. State in the report how many functions were
examined with Ghidra.

Ghidra addresses equal retail addresses. Use Ghidra for reading only: do not
rename, comment or retype. Decompiler output is guidance; the retail bytes decide.

## Reuse existing source first

Before writing any function, check both sibling projects for it. This step is
required for every function, not optional:

```sh
python -m tools.siblings w01                 # what exists, by class
python -m tools.siblings w01 --class Vehicle # the source file for each function
python -m tools.siblings --symbol _ZN7Vehicle4stopEv
```

The projects are `../gangstar-mv-decomp` (gangstar-mv-decomp, Miami Vindication)
and `../gangstar-wch` (gangstar-wch-decomp, West Coast Hustle). They are
read-only: never write there.

- When source exists, start from it and reuse it whenever possible. Copy it to
  your own file, including the class declarations it needs, and run `trial`.
- When it does not match, change only what Rio's bytes require: offsets, sizes,
  constants, fields and changed logic. Those games are mostly Thumb code from
  other compiler versions, so drop workarounds that Rio does not need.
- `signature` and `nonmatching` results are starting points too.
- Write a function from scratch only when neither project has it, or when Rio's
  version is materially different.

## Source rules

- Write readable C++ that a person could maintain: real control flow and named
  members where the meaning is known, `unknown_1c` where it is not.
- No inline assembly, no byte arrays posing as code, no copied instruction
  sequences, no hard-coded retail addresses.
- Make `src/game` files self-contained: declare only what they use. Include
  another class's header only if its owner has already written it; otherwise
  declare the minimum locally.
- Keep only matching functions in `src/game`. Move a function that does not
  match to `nonmatching/` with a comment giving the exact difference.
- Do not invent facts. Comment uncertain names or layouts as uncertain.
- Some retail functions have no symbol. When you call one, look its address up in
  `build/verified/unnamed-callees.tsv` and use the name given there. If it is not
  listed, infer a name and say in a comment that it is inferred, with the address.

## Matching notes

- Default flags are `default_flags` in config/android-arm.json.
- Start every file with `// FLAGS: -O3 -fno-strict-aliasing -fsigned-char`. In a
  sample of 400 matching sources, `-O3` kept every match that `-O2` gave and
  added 51. One unfinished function, `AchievementManager::load`, matched only
  with `-O2`, so try `-O2` when `-O3` fails. A typical sign that `-O3` is needed:
  only the operand order of a loop comparison differs (`cmp r4, r0; blt` in
  retail, `cmp r0, r4; bgt` in the candidate).
- An inline virtual function shares a section with its `_ZThn` thunk, thunk
  first. `trial` accepts that layout and checks both.
- Inline functions are emitted only when used. Add `__attribute__((used))` to
  the inline definition to emit one. Function-local statics whose names appear
  in retail `.dynsym` (`_ZZ...`, `_ZGV...`) need an inline function.
- Constructors and destructors emit C1/C2 and D0/D1/D2 variants together, and
  virtual overrides in secondary bases emit `_ZThn` thunks together with them.
  Retail contains only the variants it kept.
- Retail reached GCC's inlining limits in large source files, so a callee can be
  inlined in one function and called in the next. If only that differs, put the
  functions in separate files of the class (`CharacterInlined.cpp`), or tune
  `--param large-unit-insns` and `--param inline-unit-growth` in `// FLAGS:`.
  Explain the reason in the file. Every function has one definition.
- A 4-byte function is normally an empty body (`bx lr`) or a tail call.

- When only the block order of a switch differs and reordering the cases does not
  help, try a separate first label that does nothing (`case 0: break;`). GCC
  drops it from the jump table, but the blocks move. `Predicate::evaluate` in
  `src/game/ai/Predicate.cpp` matches this way.
- The source order of `return a * f();` and `return a + f();` cases sets the
  order in which GCC initialises the two tail-call accumulators.
- `__builtin_expect` belongs in the libstdc++ string helpers, where the original
  headers have it. Elsewhere it is a last resort: try natural source forms first,
  and say in a comment that the hint only reproduces retail's block order.
  Never let an automated search insert hints, and never use more than one in a
  function: several hints in one condition are a sign of wrong source, so park
  such a candidate in `nonmatching/`. The same limit holds for its disguises:
  an inline `equals(condition, true)`, `switch (condition) { case false: }`, and
  a null test of `this` or of a pointer that cannot be null.
- Write `!(a <= b)` instead of `a > b` when retail has the unordered float branch.
- Pass flags to `trial` with an equals sign: `--flags="-O3 -fno-early-inlining"`.
- When vector or string code has the right words but swapped `cmp` operands or a
  different branch layout, explicitly instantiate the library member in that
  file, for example `template void std::vector<int>::resize(size_t, int);`, or
  build the containers from the allocator bases and helper calls that libstdc++
  4.4.3 uses. `src/game/core/LibraryContainers.h` (w16, read only for others)
  shows the second form.
- Retail was surely built with one set of flags, so a flag fitted to one function
  is a stand-in for source that is still wrong. The usual set is `-O2`/`-O3`,
  `-fno-strict-aliasing`, `-fsigned-char`, `-fstack-protector`, the two inlining
  limits and `-fno-early-inlining`. Any other flag (`-fno-tree-*`, `-fno-ipa-cp`,
  `-fira-*`, `-fno-guess-branch-probability` and so on) is a last resort after the
  source attempts. Add a comment that the flag is fitted and only the matching
  bytes support it, and never sweep flags before you have written proper source.
- `glot::TrackingManager::AddEvent` is inlined in Application (`Init`,
  `suspendGame`, `resumeGame`, `OnEventDisplay`), `GSMain::update`,
  `GSWeaponShopMenu::dtor`, `AchievementManager::checkAchievement`,
  `NativeHighlightShopItem` and `InGameAppStore::Update`. Copy its exact form from
  `src/game/ui/NativeResetGameInfo.cpp` (w14, read only for others).
- A `switch` with an empty case in place of an `if` avoids GCC's prediction that a
  branch with calls is cold, so that block stays in line without
  `__builtin_expect`. Try it before any hint.
- When only the order of the `px != 0` assertion blocks differs, try two forms from
  `src/game/world/TrailMesh.cpp` (w14, read only for others) before
  `-fno-early-inlining`. First, explicitly instantiate
  `boost::intrusive_ptr<T>::operator->() const` for each type whose copy retail
  has out of line. Second, let `intrusive_ptr_add_ref` take a
  `const ReferenceCounter *`, the counter base class of `IReferenceCounted`: the
  implicit conversion adds a null test that changes the order of cold blocks.
- `trial` checks each function alone. The coordinator also links whole files: an
  unfinished function of the wrong size can make its neighbours fail, and a
  function that uses another file's copy of a string needs its own source file.

## Procedure

Take the smallest functions of a class first: they reveal its layout. Then work
upwards. Leave every file compiling at all times.

Write open functions that have no source yet before you return to near misses. A
new function often matches within a few attempts; an old near miss rarely does.

Spend at most six materially different attempts on a function. Variants made by an
automated search count too: one search of at most 50 variants is one attempt.
Never exceed that by script: a search of hundreds of variants, or one that picks
variants at random, proves nothing about the source and takes the computer from
fifteen others. Understand the difference first, then change the source by hand.
After the sixth, park the candidate in `nonmatching/` with its differences and what
was tried, and move on.

Do not leave long functions for last forever: they hold most of the open bytes.
For a function over about 2,000 bytes, work section by section from the top, and
apply the six-attempt limit to each section. Never pad a file with dummy code or
dummy strings to shift registers or stack slots; only real functions count.

A `switch` on a condition with `case false:` and a redundant `!this` test only
steer the branch estimate, so they count as hints: natural source first, at most
one hint of any kind per function, with a comment that names it as one.

`__attribute__((used))` on an inline helper is not a hint in this sense, because it only
says when GCC expands the helper, but it is a stand-in all the same: it stands for a copy or
a second caller that the original file had. Prefer an explicit instance of a library member
or a real neighbour. Where `used` stays, a comment says what it does and that the name of an
inferred helper is inferred.

Before creating a file under `src/game/`, check that the name is free. Never
overwrite a file that holds matching functions; choose another name.

Never delete a file in `src/game`. If a match needs another function of an existing file,
edit that file and keep every match in it. If a file looks unused or unknown, report it.

GCC decides which calls it expands for a whole compiled file, and retail's files
held many classes each; read [UNITS.md](UNITS.md). A function that expands other
calls than retail may only miss its neighbours. Try it once in a scratch file
together with the matching functions of its class, in retail address order. If
that does not settle it, fit `--param` values. Source forms that helped before
are listed in [PATTERNS.md](PATTERNS.md); report new ones to the orchestrator,
who adds them.

If inlining depends on another caller, the file may show the body of that caller
as `extern inline __attribute__((gnu_inline, used))`, which emits no code. The
caller must be a named retail function whose source already matches elsewhere,
with the same body, and a comment must say why it is there.

## Denied commands

A command that is denied or blocked stays undone. Do not reach the same result
another way, for example with a script that holds the same command, even on your
own scratch files. Leave it, go on with other work and name it in your report.

## Reporting and verification

Every worker reports to the coordinator when it is done. A report is a claim,
not proof. Workers never commit or push. The coordinator commits or pushes
nothing until it has verified the work itself:

1. `python -m tools.integrate` rebuilds and compares every source with retail.
2. `python -m tools record`, `catalogue`, `progress` and `build` pass.
3. The unit tests, `python -m tools.check_repository` and
   `python -m tools progress --check` pass.
4. The new sources follow the source rules above.

## Fitted source forms

These rules apply to every file in `src/game`. A function that needs more than they allow stays a draft, even if it matches.

- No invented functions, classes or calls without real code. That includes empty ones and checks whose only purpose is a change of the
  branch estimates.
- No new tests of `this` as a fitted form. Write a null test of the pointer at the place of the call, where the source may have had one.
- At most two fitted tests that the compiler removes, each at a place where the source would have one, each with a comment that calls it
  fitted. Each comparison counts by itself, also when one is nested in another.
  That holds for a comparison from the library too, if it stands in a place where the library does not have it.
  Exception: the null test of a null-safe helper that is called on a pointer that is known already does not count, if retail shows the
  same test of the same helper at another call in the function. The comment names that other call.
  A flag that is set where a search succeeds and that ends its loops is ordinary source and does not count, as long as the program would
  do something else without it. If retail has no trace of its test, the comment says so.
- A `switch` in place of an `if` is a fitted form as well: at most two in a function, each on a test that is really there, each with a
  comment. One on a condition, such as `switch (pointer != 0)`, is a disguised branch hint and counts as the one hint below. After a
  match, try the plain `if` again.
- At most one branch hint for each function, with a comment that says what it does. A helper that returns an unused constant, or an enum
  that stands for a plain true or false, is a disguised hint and counts as that one. The hints that
  libstdc++ itself has, as in `_M_dispose()`, do not count.
- A copy of an operand inside an operator of a vector may stay as a fitted form if its comment says so, at most three in a file.
- Another type for an operand, such as a sum on `void *`, may stay as a fitted form if it adds no test, call or hint. Each place needs
  its comment.
- A flag that one path leaves without a value may stay if retail shows it, such as a register that GCC sets to zero only for that reason.
  At most one in a function, written as the plain omission, with a comment that names the proof. Only if the
  plain omissions have been tried and fail may a separate local stand for the missing value, and its comment says that its source is unknown.
- `#pragma interface` in front of a class whose code stands in another file is a stand-in and needs its comment.
- `used`, explicit instances, `extern template` on inferred helpers and fitted compiler flags need a comment that calls them stand-ins.
- After a match, try the file without each of its older fitted forms and stand-ins, one by one, and remove those that it does not
  need.

## Library headers

A file in `src/game` must build from the repository and the toolchain alone. `build/ndk-headers` is ignored by Git, so neither CI nor
ByteMatch has it. A function that matches only with these headers stays a draft in `nonmatching/` and is not counted.

## Closing rules of every round

These hold for each round unless its brief says otherwise.

- Six attempts per round. One search of at most 50 variants counts as one and holds one kind of change. Probe a single form first.
- Save the best draft after each difference that is solved.
- A function moves to `src/game` only on MATCH and within the limits for fitted forms; then remove its draft if nothing else stands in it.
  Notes of the rounds do not go into `src/game`.
- Never delete a file in `src/game` and change no shared header. Give the orchestrator the lines.
- A denied command stays undone.
- No header text from the NDK goes into the repository. No Git, no downloads, no sub-agents, at most two processes, each command under
  ten minutes.
- Finish with a report of at most 200 words: matched functions and bytes, new files, open differences with words and attempts, new
  patterns, and any deviation from the rules.
