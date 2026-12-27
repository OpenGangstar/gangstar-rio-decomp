/* _ZN14ScriptCommands13SystemPlaySfx4skipEv
 * ScriptCommands::SystemPlaySfx::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36143
 * Address: 0x00612290  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 36143
 * Status: analysis listing
 */

00612290 <_ZN14ScriptCommands13SystemPlaySfx4skipEv>:
  612290:	e92d4010 	push	{r4, lr}
  612294:	e1a04000 	mov	r4, r0
  612298:	ebf5fa60 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  61229c:	ebfd23bd 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  6122a0:	e3500000 	cmp	r0, #0	; 0x0
  6122a4:	08bd8010 	popeq	{r4, pc}
  6122a8:	ebf5faa0 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  6122ac:	e5941010 	ldr	r1, [r4, #16]
  6122b0:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  6122b4:	e8bd4010 	pop	{r4, lr}
  6122b8:	eafcbc91 	b	541504 <_ZN12SoundManager4stopEPKcf>
