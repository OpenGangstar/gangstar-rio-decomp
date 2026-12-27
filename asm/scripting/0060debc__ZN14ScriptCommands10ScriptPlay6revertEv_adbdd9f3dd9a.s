/* _ZN14ScriptCommands10ScriptPlay6revertEv
 * ScriptCommands::ScriptPlay::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32344
 * Address: 0x0060debc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32344
 * Status: analysis listing
 */

0060debc <_ZN14ScriptCommands10ScriptPlay6revertEv>:
  60debc:	e92d4010 	push	{r4, lr}
  60dec0:	e1a04000 	mov	r4, r0
  60dec4:	ebf60b55 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60dec8:	e3a02000 	mov	r2, #0	; 0x0
  60decc:	e5941010 	ldr	r1, [r4, #16]
  60ded0:	ebfd220a 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  60ded4:	e3e01000 	mvn	r1, #0	; 0x0
  60ded8:	e3a02001 	mov	r2, #1	; 0x1
  60dedc:	e8bd4010 	pop	{r4, lr}
  60dee0:	eaf9d47e 	b	4830e0 <_ZN6Script6rewindEib>
