/* _ZN14ScriptCommands32ObjectPlaySFXWithWeaponCondition5setupEv
 * ScriptCommands::ObjectPlaySFXWithWeaponCondition::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2281
 * Address: 0x0060b490  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2281
 * Status: analysis listing
 */

0060b490 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponCondition5setupEv>:
  60b490:	e92d4070 	push	{r4, r5, r6, lr}
  60b494:	e280101c 	add	r1, r0, #28	; 0x1c
  60b498:	e1a04000 	mov	r4, r0
  60b49c:	e5900004 	ldr	r0, [r0, #4]
  60b4a0:	ebf9dd75 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60b4a4:	e5d43010 	ldrb	r3, [r4, #16]
  60b4a8:	e3530000 	cmp	r3, #0	; 0x0
  60b4ac:	e1a05000 	mov	r5, r0
  60b4b0:	0a00000f 	beq	60b4f4 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponCondition5setupEv+0x64>
  60b4b4:	e5903000 	ldr	r3, [r0]
  60b4b8:	e1a0e00f 	mov	lr, pc
  60b4bc:	e593f124 	ldr	pc, [r3, #292]
  60b4c0:	e5903000 	ldr	r3, [r0]
  60b4c4:	e1a0e00f 	mov	lr, pc
  60b4c8:	e593f164 	ldr	pc, [r3, #356]
  60b4cc:	ebf8fa12 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  60b4d0:	e5943020 	ldr	r3, [r4, #32]
  60b4d4:	e1530000 	cmp	r3, r0
  60b4d8:	e1a00005 	mov	r0, r5
  60b4dc:	e5953000 	ldr	r3, [r5]
  60b4e0:	05941014 	ldreq	r1, [r4, #20]
  60b4e4:	15941018 	ldrne	r1, [r4, #24]
  60b4e8:	e1a0e00f 	mov	lr, pc
  60b4ec:	e593f0d8 	ldr	pc, [r3, #216]
  60b4f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  60b4f4:	e5903000 	ldr	r3, [r0]
  60b4f8:	e1a0e00f 	mov	lr, pc
  60b4fc:	e593f164 	ldr	pc, [r3, #356]
  60b500:	ebf8fa05 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  60b504:	eafffff1 	b	60b4d0 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponCondition5setupEv+0x40>
