/* _ZN14ScriptCommands13SystemStopSfx4skipEv
 * ScriptCommands::SystemStopSfx::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24851
 * Address: 0x006129c8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24851
 * Status: analysis listing
 */

006129c8 <_ZN14ScriptCommands13SystemStopSfx4skipEv>:
  6129c8:	e92d4010 	push	{r4, lr}
  6129cc:	e1a04000 	mov	r4, r0
  6129d0:	ebf5f892 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6129d4:	ebfd21ef 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  6129d8:	e3500000 	cmp	r0, #0	; 0x0
  6129dc:	08bd8010 	popeq	{r4, pc}
  6129e0:	ebf5f8d2 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  6129e4:	e5941010 	ldr	r1, [r4, #16]
  6129e8:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  6129ec:	e8bd4010 	pop	{r4, lr}
  6129f0:	eafcbac3 	b	541504 <_ZN12SoundManager4stopEPKcf>
