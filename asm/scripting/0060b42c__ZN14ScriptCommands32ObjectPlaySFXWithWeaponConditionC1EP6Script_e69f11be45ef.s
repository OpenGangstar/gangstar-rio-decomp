/* _ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC1EP6Script
 * ScriptCommands::ObjectPlaySFXWithWeaponCondition::ObjectPlaySFXWithWeaponCondition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22602
 * Address: 0x0060b42c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22602
 * Status: analysis listing
 */

0060b42c <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC1EP6Script>:
  60b42c:	e59fc050 	ldr	ip, [pc, #80]	; 60b484 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC1EP6Script+0x58>
  60b430:	e3a02000 	mov	r2, #0	; 0x0
  60b434:	e92d0030 	push	{r4, r5}
  60b438:	e59f5048 	ldr	r5, [pc, #72]	; 60b488 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC1EP6Script+0x5c>
  60b43c:	e59f4048 	ldr	r4, [pc, #72]	; 60b48c <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC1EP6Script+0x60>
  60b440:	e08fc00c 	add	ip, pc, ip
  60b444:	e5801004 	str	r1, [r0, #4]
  60b448:	e79c5005 	ldr	r5, [ip, r5]
  60b44c:	e79c4004 	ldr	r4, [ip, r4]
  60b450:	e285500c 	add	r5, r5, #12	; 0xc
  60b454:	e5802020 	str	r2, [r0, #32]
  60b458:	e2841040 	add	r1, r4, #64	; 0x40
  60b45c:	e580501c 	str	r5, [r0, #28]
  60b460:	e2844008 	add	r4, r4, #8	; 0x8
  60b464:	e5801008 	str	r1, [r0, #8]
  60b468:	e5804000 	str	r4, [r0]
  60b46c:	e580200c 	str	r2, [r0, #12]
  60b470:	e5c02010 	strb	r2, [r0, #16]
  60b474:	e5802014 	str	r2, [r0, #20]
  60b478:	e5802018 	str	r2, [r0, #24]
  60b47c:	e8bd0030 	pop	{r4, r5}
  60b480:	e12fff1e 	bx	lr
  60b484:	0087a064 	.word	0x0087a064
  60b488:	000041b8 	.word	0x000041b8
  60b48c:	00000bec 	.word	0x00000bec
