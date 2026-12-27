/* _ZN14ScriptCommands15SystemStopMusic4skipEv
 * ScriptCommands::SystemStopMusic::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34736
 * Address: 0x00612148  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34736
 * Status: analysis listing
 */

00612148 <_ZN14ScriptCommands15SystemStopMusic4skipEv>:
  612148:	e92d4010 	push	{r4, lr}
  61214c:	e1a04000 	mov	r4, r0
  612150:	ebf5faf6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  612154:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  612158:	e5941010 	ldr	r1, [r4, #16]
  61215c:	e8bd4010 	pop	{r4, lr}
  612160:	eafcbce7 	b	541504 <_ZN12SoundManager4stopEPKcf>
