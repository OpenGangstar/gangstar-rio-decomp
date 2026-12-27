/* _ZN14ScriptCommands15SystemPlayMusic6revertEv
 * ScriptCommands::SystemPlayMusic::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3584
 * Address: 0x0061201c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3584
 * Status: analysis listing
 */

0061201c <_ZN14ScriptCommands15SystemPlayMusic6revertEv>:
  61201c:	e92d4010 	push	{r4, lr}
  612020:	e1a04000 	mov	r4, r0
  612024:	ebf5fb41 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  612028:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  61202c:	e5941014 	ldr	r1, [r4, #20]
  612030:	e8bd4010 	pop	{r4, lr}
  612034:	eafcbd32 	b	541504 <_ZN12SoundManager4stopEPKcf>
