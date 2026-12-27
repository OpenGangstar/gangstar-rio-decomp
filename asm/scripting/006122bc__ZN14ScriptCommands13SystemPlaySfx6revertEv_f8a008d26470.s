/* _ZN14ScriptCommands13SystemPlaySfx6revertEv
 * ScriptCommands::SystemPlaySfx::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29174
 * Address: 0x006122bc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29174
 * Status: analysis listing
 */

006122bc <_ZN14ScriptCommands13SystemPlaySfx6revertEv>:
  6122bc:	e92d4010 	push	{r4, lr}
  6122c0:	e1a04000 	mov	r4, r0
  6122c4:	ebf5fa99 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  6122c8:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  6122cc:	e5941010 	ldr	r1, [r4, #16]
  6122d0:	e8bd4010 	pop	{r4, lr}
  6122d4:	eafcbc8a 	b	541504 <_ZN12SoundManager4stopEPKcf>
