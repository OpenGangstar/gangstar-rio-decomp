/* _ZN14ScriptCommands20ObjectSetInteraction5setupEv
 * ScriptCommands::ObjectSetInteraction::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26382
 * Address: 0x006098e4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26382
 * Status: analysis listing
 */

006098e4 <_ZN14ScriptCommands20ObjectSetInteraction5setupEv>:
  6098e4:	e92d4010 	push	{r4, lr}
  6098e8:	e2801020 	add	r1, r0, #32	; 0x20
  6098ec:	e1a04000 	mov	r4, r0
  6098f0:	e24dd010 	sub	sp, sp, #16	; 0x10
  6098f4:	e5900004 	ldr	r0, [r0, #4]
  6098f8:	ebf9e45f 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6098fc:	edd47a04 	flds	s15, [r4, #16]
  609900:	eef87ae7 	fsitos	s15, s15
  609904:	e594e014 	ldr	lr, [r4, #20]
  609908:	e594c024 	ldr	ip, [r4, #36]
  60990c:	e594201c 	ldr	r2, [r4, #28]
  609910:	e5943018 	ldr	r3, [r4, #24]
  609914:	e58de000 	str	lr, [sp]
  609918:	e58dc004 	str	ip, [sp, #4]
  60991c:	edcd7a02 	fsts	s15, [sp, #8]
  609920:	e1a01000 	mov	r1, r0
  609924:	e59f000c 	ldr	r0, [pc, #12]	; 609938 <_ZN14ScriptCommands20ObjectSetInteraction5setupEv+0x54>
  609928:	e79f0000 	ldr	r0, [pc, r0]
  60992c:	ebff54cb 	bl	5dec60 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif>
  609930:	e28dd010 	add	sp, sp, #16	; 0x10
  609934:	e8bd8010 	pop	{r4, pc}
  609938:	0087f17c 	.word	0x0087f17c
