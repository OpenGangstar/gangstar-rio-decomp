/* _ZN14ScriptCommands15StoryRemAllFail5setupEv
 * ScriptCommands::StoryRemAllFail::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30775
 * Address: 0x0060ef20  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30775
 * Status: analysis listing
 */

0060ef20 <_ZN14ScriptCommands15StoryRemAllFail5setupEv>:
  60ef20:	e59f302c 	ldr	r3, [pc, #44]	; 60ef54 <_ZN14ScriptCommands15StoryRemAllFail5setupEv+0x34>
  60ef24:	e92d4010 	push	{r4, lr}
  60ef28:	e79f3003 	ldr	r3, [pc, r3]
  60ef2c:	e5d33000 	ldrb	r3, [r3]
  60ef30:	e3530000 	cmp	r3, #0	; 0x0
  60ef34:	0a000003 	beq	60ef48 <_ZN14ScriptCommands15StoryRemAllFail5setupEv+0x28>
  60ef38:	e1a01000 	mov	r1, r0
  60ef3c:	e59f0014 	ldr	r0, [pc, #20]	; 60ef58 <_ZN14ScriptCommands15StoryRemAllFail5setupEv+0x38>
  60ef40:	e08f0000 	add	r0, pc, r0
  60ef44:	eb0bd7ef 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60ef48:	ebf947d3 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60ef4c:	e8bd4010 	pop	{r4, lr}
  60ef50:	eaf94b6d 	b	461d0c <_ZN12StoryManager19clearFailConditionsEv>
  60ef54:	0087aa60 	.word	0x0087aa60
  60ef58:	007459e8 	.word	0x007459e8
