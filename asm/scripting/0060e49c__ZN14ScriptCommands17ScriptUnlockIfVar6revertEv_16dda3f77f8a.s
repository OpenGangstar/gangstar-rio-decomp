/* _ZN14ScriptCommands17ScriptUnlockIfVar6revertEv
 * ScriptCommands::ScriptUnlockIfVar::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27072
 * Address: 0x0060e49c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27072
 * Status: analysis listing
 */

0060e49c <_ZN14ScriptCommands17ScriptUnlockIfVar6revertEv>:
  60e49c:	e92d4010 	push	{r4, lr}
  60e4a0:	e1a04000 	mov	r4, r0
  60e4a4:	ebf609dd 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60e4a8:	e3a02000 	mov	r2, #0	; 0x0
  60e4ac:	e5941014 	ldr	r1, [r4, #20]
  60e4b0:	ebfd2092 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  60e4b4:	e8bd4010 	pop	{r4, lr}
  60e4b8:	eaf9d460 	b	483640 <_ZN6Script4lockEv>
