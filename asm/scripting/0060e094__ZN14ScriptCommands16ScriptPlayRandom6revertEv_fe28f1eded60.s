/* _ZN14ScriptCommands16ScriptPlayRandom6revertEv
 * ScriptCommands::ScriptPlayRandom::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16869
 * Address: 0x0060e094  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16869
 * Status: analysis listing
 */

0060e094 <_ZN14ScriptCommands16ScriptPlayRandom6revertEv>:
  60e094:	e92d4010 	push	{r4, lr}
  60e098:	e1a04000 	mov	r4, r0
  60e09c:	ebf60adf 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60e0a0:	e3a02000 	mov	r2, #0	; 0x0
  60e0a4:	e5941018 	ldr	r1, [r4, #24]
  60e0a8:	ebfd2194 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  60e0ac:	e8bd4010 	pop	{r4, lr}
  60e0b0:	eaf9d562 	b	483640 <_ZN6Script4lockEv>
