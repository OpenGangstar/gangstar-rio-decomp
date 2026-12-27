/* _ZN14ScriptCommands20StoryLockWantedLevel6revertEv
 * ScriptCommands::StoryLockWantedLevel::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11802
 * Address: 0x0060ed20  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11802
 * Status: analysis listing
 */

0060ed20 <_ZN14ScriptCommands20StoryLockWantedLevel6revertEv>:
  60ed20:	e92d4010 	push	{r4, lr}
  60ed24:	e1a04000 	mov	r4, r0
  60ed28:	ebf607bc 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60ed2c:	e3a03000 	mov	r3, #0	; 0x0
  60ed30:	e5942014 	ldr	r2, [r4, #20]
  60ed34:	e5941018 	ldr	r1, [r4, #24]
  60ed38:	e8bd4010 	pop	{r4, lr}
  60ed3c:	eafd251f 	b	5581c0 <_ZN13ScriptManager15lockWantedLevelEiib>
