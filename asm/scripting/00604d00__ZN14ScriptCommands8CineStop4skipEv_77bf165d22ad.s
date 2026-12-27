/* _ZN14ScriptCommands8CineStop4skipEv
 * ScriptCommands::CineStop::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22983
 * Address: 0x00604d00  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22983
 * Status: analysis listing
 */

00604d00 <_ZN14ScriptCommands8CineStop4skipEv>:
  604d00:	e92d4010 	push	{r4, lr}
  604d04:	ebf62fc5 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604d08:	e3a01003 	mov	r1, #3	; 0x3
  604d0c:	ebfd4742 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  604d10:	ebf62fc2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604d14:	e3a01000 	mov	r1, #0	; 0x0
  604d18:	e8bd4010 	pop	{r4, lr}
  604d1c:	eafd473e 	b	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
