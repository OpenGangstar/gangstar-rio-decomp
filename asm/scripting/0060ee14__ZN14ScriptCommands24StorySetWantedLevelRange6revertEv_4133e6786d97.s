/* _ZN14ScriptCommands24StorySetWantedLevelRange6revertEv
 * ScriptCommands::StorySetWantedLevelRange::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10772
 * Address: 0x0060ee14  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10772
 * Status: analysis listing
 */

0060ee14 <_ZN14ScriptCommands24StorySetWantedLevelRange6revertEv>:
  60ee14:	e59f3044 	ldr	r3, [pc, #68]	; 60ee60 <_ZN14ScriptCommands24StorySetWantedLevelRange6revertEv+0x4c>
  60ee18:	e92d4070 	push	{r4, r5, r6, lr}
  60ee1c:	e79f4003 	ldr	r4, [pc, r3]
  60ee20:	e5945000 	ldr	r5, [r4]
  60ee24:	e3550000 	cmp	r5, #0	; 0x0
  60ee28:	0a000002 	beq	60ee38 <_ZN14ScriptCommands24StorySetWantedLevelRange6revertEv+0x24>
  60ee2c:	e1a00005 	mov	r0, r5
  60ee30:	e8bd4070 	pop	{r4, r5, r6, lr}
  60ee34:	eaf90b79 	b	451c20 <_ZN18WantedLevelManager21resetWantedLevelRangeEv>
  60ee38:	e59f1024 	ldr	r1, [pc, #36]	; 60ee64 <_ZN14ScriptCommands24StorySetWantedLevelRange6revertEv+0x50>
  60ee3c:	e3a02085 	mov	r2, #133	; 0x85
  60ee40:	e3a03001 	mov	r3, #1	; 0x1
  60ee44:	e3a00080 	mov	r0, #128	; 0x80
  60ee48:	e08f1001 	add	r1, pc, r1
  60ee4c:	ebf5f516 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60ee50:	e1a05000 	mov	r5, r0
  60ee54:	ebf9080d 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  60ee58:	e5845000 	str	r5, [r4]
  60ee5c:	eafffff2 	b	60ee2c <_ZN14ScriptCommands24StorySetWantedLevelRange6revertEv+0x18>
  60ee60:	008792dc 	.word	0x008792dc
  60ee64:	0071b11c 	.word	0x0071b11c
