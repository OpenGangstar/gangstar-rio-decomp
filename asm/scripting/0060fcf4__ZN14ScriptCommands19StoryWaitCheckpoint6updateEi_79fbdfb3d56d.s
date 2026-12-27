/* _ZN14ScriptCommands19StoryWaitCheckpoint6updateEi
 * ScriptCommands::StoryWaitCheckpoint::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28154
 * Address: 0x0060fcf4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28154
 * Status: analysis listing
 */

0060fcf4 <_ZN14ScriptCommands19StoryWaitCheckpoint6updateEi>:
  60fcf4:	e5d0301c 	ldrb	r3, [r0, #28]
  60fcf8:	e1a01000 	mov	r1, r0
  60fcfc:	e5900004 	ldr	r0, [r0, #4]
  60fd00:	e3530000 	cmp	r3, #0	; 0x0
  60fd04:	e5912018 	ldr	r2, [r1, #24]
  60fd08:	15d1301d 	ldrbne	r3, [r1, #29]
  60fd0c:	e3a01001 	mov	r1, #1	; 0x1
  60fd10:	e5900018 	ldr	r0, [r0, #24]
  60fd14:	eaffffff 	b	60fd18 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointbib>
