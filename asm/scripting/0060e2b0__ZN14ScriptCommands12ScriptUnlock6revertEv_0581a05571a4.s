/* _ZN14ScriptCommands12ScriptUnlock6revertEv
 * ScriptCommands::ScriptUnlock::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33387
 * Address: 0x0060e2b0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33387
 * Status: analysis listing
 */

0060e2b0 <_ZN14ScriptCommands12ScriptUnlock6revertEv>:
  60e2b0:	e92d4010 	push	{r4, lr}
  60e2b4:	e1a04000 	mov	r4, r0
  60e2b8:	ebf60a58 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60e2bc:	e3a02000 	mov	r2, #0	; 0x0
  60e2c0:	e5941010 	ldr	r1, [r4, #16]
  60e2c4:	ebfd210d 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  60e2c8:	e8bd4010 	pop	{r4, lr}
  60e2cc:	eaf9d4db 	b	483640 <_ZN6Script4lockEv>
