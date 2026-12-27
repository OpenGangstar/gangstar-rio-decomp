/* _ZN25MissionConditionSneakFromC2EP9Characterbb
 * MissionConditionSneakFrom::MissionConditionSneakFrom(Character*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28309
 * Address: 0x0047ea24  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28309
 * Status: analysis listing
 */

0047ea24 <_ZN25MissionConditionSneakFromC2EP9Characterbb>:
  47ea24:	e59fc084 	ldr	ip, [pc, #132]	; 47eab0 <_ZN25MissionConditionSneakFromC2EP9Characterbb+0x8c>
  47ea28:	e92d4070 	push	{r4, r5, r6, lr}
  47ea2c:	e59fe080 	ldr	lr, [pc, #128]	; 47eab4 <_ZN25MissionConditionSneakFromC2EP9Characterbb+0x90>
  47ea30:	e08fc00c 	add	ip, pc, ip
  47ea34:	e1a04000 	mov	r4, r0
  47ea38:	e5c0300d 	strb	r3, [r0, #13]
  47ea3c:	e3a03000 	mov	r3, #0	; 0x0
  47ea40:	e79ce00e 	ldr	lr, [ip, lr]
  47ea44:	e1a00001 	mov	r0, r1
  47ea48:	e5841004 	str	r1, [r4, #4]
  47ea4c:	e3a01002 	mov	r1, #2	; 0x2
  47ea50:	e28ee008 	add	lr, lr, #8	; 0x8
  47ea54:	e5c4300c 	strb	r3, [r4, #12]
  47ea58:	e584e000 	str	lr, [r4]
  47ea5c:	e1a05002 	mov	r5, r2
  47ea60:	e5843008 	str	r3, [r4, #8]
  47ea64:	ebfd32e5 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47ea68:	e5943004 	ldr	r3, [r4, #4]
  47ea6c:	e3a01001 	mov	r1, #1	; 0x1
  47ea70:	e1a02001 	mov	r2, r1
  47ea74:	e5930008 	ldr	r0, [r3, #8]
  47ea78:	e3800020 	orr	r0, r0, #32	; 0x20
  47ea7c:	e5830008 	str	r0, [r3, #8]
  47ea80:	e5940004 	ldr	r0, [r4, #4]
  47ea84:	ebfe869f 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47ea88:	ebfc47df 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47ea8c:	e5941004 	ldr	r1, [r4, #4]
  47ea90:	ebff5b9b 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47ea94:	e3550000 	cmp	r5, #0	; 0x0
  47ea98:	1a000002 	bne	47eaa8 <_ZN25MissionConditionSneakFromC2EP9Characterbb+0x84>
  47ea9c:	e5940004 	ldr	r0, [r4, #4]
  47eaa0:	e3e01000 	mvn	r1, #0	; 0x0
  47eaa4:	ebfd32d5 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47eaa8:	e1a00004 	mov	r0, r4
  47eaac:	e8bd8070 	pop	{r4, r5, r6, pc}
  47eab0:	00a06a74 	.word	0x00a06a74
  47eab4:	00004510 	.word	0x00004510
