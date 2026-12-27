/* _ZN14ScriptCommands10ScriptPlay4skipEv
 * ScriptCommands::ScriptPlay::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12603
 * Address: 0x0060de88  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12603
 * Status: analysis listing
 */

0060de88 <_ZN14ScriptCommands10ScriptPlay4skipEv>:
  60de88:	e92d4010 	push	{r4, lr}
  60de8c:	e1a04000 	mov	r4, r0
  60de90:	ebf60b62 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60de94:	e3a02000 	mov	r2, #0	; 0x0
  60de98:	e5941010 	ldr	r1, [r4, #16]
  60de9c:	ebfd2217 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  60dea0:	e3a03000 	mov	r3, #0	; 0x0
  60dea4:	e3a01002 	mov	r1, #2	; 0x2
  60dea8:	e3e02000 	mvn	r2, #0	; 0x0
  60deac:	e5803020 	str	r3, [r0, #32]
  60deb0:	e5940004 	ldr	r0, [r4, #4]
  60deb4:	e8bd4010 	pop	{r4, lr}
  60deb8:	eaf9d58c 	b	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
