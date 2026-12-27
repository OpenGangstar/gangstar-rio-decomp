/* _ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC2EP6Script
 * ScriptCommands::ObjectPlaySFXWithWeaponCondition::ObjectPlaySFXWithWeaponCondition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11387
 * Address: 0x0060b3c8  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11387
 * Status: analysis listing
 */

0060b3c8 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC2EP6Script>:
  60b3c8:	e59fc050 	ldr	ip, [pc, #80]	; 60b420 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC2EP6Script+0x58>
  60b3cc:	e3a02000 	mov	r2, #0	; 0x0
  60b3d0:	e92d0030 	push	{r4, r5}
  60b3d4:	e59f5048 	ldr	r5, [pc, #72]	; 60b424 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC2EP6Script+0x5c>
  60b3d8:	e59f4048 	ldr	r4, [pc, #72]	; 60b428 <_ZN14ScriptCommands32ObjectPlaySFXWithWeaponConditionC2EP6Script+0x60>
  60b3dc:	e08fc00c 	add	ip, pc, ip
  60b3e0:	e5801004 	str	r1, [r0, #4]
  60b3e4:	e79c5005 	ldr	r5, [ip, r5]
  60b3e8:	e79c4004 	ldr	r4, [ip, r4]
  60b3ec:	e285500c 	add	r5, r5, #12	; 0xc
  60b3f0:	e5802020 	str	r2, [r0, #32]
  60b3f4:	e2841040 	add	r1, r4, #64	; 0x40
  60b3f8:	e580501c 	str	r5, [r0, #28]
  60b3fc:	e2844008 	add	r4, r4, #8	; 0x8
  60b400:	e5801008 	str	r1, [r0, #8]
  60b404:	e5804000 	str	r4, [r0]
  60b408:	e580200c 	str	r2, [r0, #12]
  60b40c:	e5c02010 	strb	r2, [r0, #16]
  60b410:	e5802014 	str	r2, [r0, #20]
  60b414:	e5802018 	str	r2, [r0, #24]
  60b418:	e8bd0030 	pop	{r4, r5}
  60b41c:	e12fff1e 	bx	lr
  60b420:	0087a0c8 	.word	0x0087a0c8
  60b424:	000041b8 	.word	0x000041b8
  60b428:	00000bec 	.word	0x00000bec
