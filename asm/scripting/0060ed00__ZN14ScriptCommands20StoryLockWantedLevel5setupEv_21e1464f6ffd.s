/* _ZN14ScriptCommands20StoryLockWantedLevel5setupEv
 * ScriptCommands::StoryLockWantedLevel::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32944
 * Address: 0x0060ed00  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32944
 * Status: analysis listing
 */

0060ed00 <_ZN14ScriptCommands20StoryLockWantedLevel5setupEv>:
  60ed00:	e92d4010 	push	{r4, lr}
  60ed04:	e1a04000 	mov	r4, r0
  60ed08:	ebf607c4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60ed0c:	e5d43010 	ldrb	r3, [r4, #16]
  60ed10:	e5941018 	ldr	r1, [r4, #24]
  60ed14:	e5942014 	ldr	r2, [r4, #20]
  60ed18:	e8bd4010 	pop	{r4, lr}
  60ed1c:	eafd2527 	b	5581c0 <_ZN13ScriptManager15lockWantedLevelEiib>
