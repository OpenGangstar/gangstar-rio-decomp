# Gangstar Rio research

Read AGENTS.md and DECOMPILATION-AGENT.md before working. Use
CONTRIBUTING.md for setup, regeneration and pull-request requirements.
The current task determines selected functions and the stopping condition.

The target is the SHA-256-pinned Android libgl2jni.so in
config/android-arm.json. It has no static symbol table: names come from
.dynsym, and file-local functions are unnamed. Nearly all code is ARM mode,
unlike Miami Vindication's Thumb. Compiler flags, addresses and layouts of
the sibling projects require independent Rio verification before reuse.

Keep retail inputs local and count only verified game bytes.
