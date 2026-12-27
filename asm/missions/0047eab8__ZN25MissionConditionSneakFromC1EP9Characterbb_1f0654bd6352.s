/* _ZN25MissionConditionSneakFromC1EP9Characterbb
 * MissionConditionSneakFrom::MissionConditionSneakFrom(Character*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22147
 * Address: 0x0047eab8  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22147
 * Status: analysis listing
 */

0047eab8 <_ZN25MissionConditionSneakFromC1EP9Characterbb>:
  47eab8:	e59fc084 	ldr	ip, [pc, #132]	; 47eb44 <_ZN25MissionConditionSneakFromC1EP9Characterbb+0x8c>
  47eabc:	e92d4070 	push	{r4, r5, r6, lr}
  47eac0:	e59fe080 	ldr	lr, [pc, #128]	; 47eb48 <_ZN25MissionConditionSneakFromC1EP9Characterbb+0x90>
  47eac4:	e08fc00c 	add	ip, pc, ip
  47eac8:	e1a04000 	mov	r4, r0
  47eacc:	e5c0300d 	strb	r3, [r0, #13]
  47ead0:	e3a03000 	mov	r3, #0	; 0x0
  47ead4:	e79ce00e 	ldr	lr, [ip, lr]
  47ead8:	e1a00001 	mov	r0, r1
  47eadc:	e5841004 	str	r1, [r4, #4]
  47eae0:	e3a01002 	mov	r1, #2	; 0x2
  47eae4:	e28ee008 	add	lr, lr, #8	; 0x8
  47eae8:	e5c4300c 	strb	r3, [r4, #12]
  47eaec:	e584e000 	str	lr, [r4]
  47eaf0:	e1a05002 	mov	r5, r2
  47eaf4:	e5843008 	str	r3, [r4, #8]
  47eaf8:	ebfd32c0 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47eafc:	e5943004 	ldr	r3, [r4, #4]
  47eb00:	e3a01001 	mov	r1, #1	; 0x1
  47eb04:	e1a02001 	mov	r2, r1
  47eb08:	e5930008 	ldr	r0, [r3, #8]
  47eb0c:	e3800020 	orr	r0, r0, #32	; 0x20
  47eb10:	e5830008 	str	r0, [r3, #8]
  47eb14:	e5940004 	ldr	r0, [r4, #4]
  47eb18:	ebfe867a 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47eb1c:	ebfc47ba 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47eb20:	e5941004 	ldr	r1, [r4, #4]
  47eb24:	ebff5b76 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47eb28:	e3550000 	cmp	r5, #0	; 0x0
  47eb2c:	1a000002 	bne	47eb3c <_ZN25MissionConditionSneakFromC1EP9Characterbb+0x84>
  47eb30:	e5940004 	ldr	r0, [r4, #4]
  47eb34:	e3e01000 	mvn	r1, #0	; 0x0
  47eb38:	ebfd32b0 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47eb3c:	e1a00004 	mov	r0, r4
  47eb40:	e8bd8070 	pop	{r4, r5, r6, pc}
  47eb44:	00a069e0 	.word	0x00a069e0
  47eb48:	00004510 	.word	0x00004510
