/* _ZN14ScriptCommands13SystemStopSfx6updateEi
 * ScriptCommands::SystemStopSfx::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4102
 * Address: 0x006129a8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4102
 * Status: analysis listing
 */

006129a8 <_ZN14ScriptCommands13SystemStopSfx6updateEi>:
  6129a8:	e92d4010 	push	{r4, lr}
  6129ac:	e1a04000 	mov	r4, r0
  6129b0:	ebf5f8de 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  6129b4:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  6129b8:	e5941010 	ldr	r1, [r4, #16]
  6129bc:	ebfcbad0 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  6129c0:	e3a00001 	mov	r0, #1	; 0x1
  6129c4:	e8bd8010 	pop	{r4, pc}
