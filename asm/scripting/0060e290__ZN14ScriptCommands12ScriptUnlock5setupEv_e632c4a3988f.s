/* _ZN14ScriptCommands12ScriptUnlock5setupEv
 * ScriptCommands::ScriptUnlock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29856
 * Address: 0x0060e290  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29856
 * Status: analysis listing
 */

0060e290 <_ZN14ScriptCommands12ScriptUnlock5setupEv>:
  60e290:	e92d4010 	push	{r4, lr}
  60e294:	e1a04000 	mov	r4, r0
  60e298:	ebf60a60 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60e29c:	e3a02000 	mov	r2, #0	; 0x0
  60e2a0:	e5941010 	ldr	r1, [r4, #16]
  60e2a4:	ebfd2115 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  60e2a8:	e8bd4010 	pop	{r4, lr}
  60e2ac:	eaf9d4f6 	b	48368c <_ZN6Script3runEv>
