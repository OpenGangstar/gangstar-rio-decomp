/* _ZN25MissionConditionSneakFromD2Ev
 * MissionConditionSneakFrom::~MissionConditionSneakFrom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 523
 * Address: 0x0047eb4c  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 523
 * Status: analysis listing
 */

0047eb4c <_ZN25MissionConditionSneakFromD2Ev>:
  47eb4c:	e59f309c 	ldr	r3, [pc, #156]	; 47ebf0 <_ZN25MissionConditionSneakFromD2Ev+0xa4>
  47eb50:	e3a01000 	mov	r1, #0	; 0x0
  47eb54:	e59fc098 	ldr	ip, [pc, #152]	; 47ebf4 <_ZN25MissionConditionSneakFromD2Ev+0xa8>
  47eb58:	e3a02001 	mov	r2, #1	; 0x1
  47eb5c:	e08f3003 	add	r3, pc, r3
  47eb60:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47eb64:	e793c00c 	ldr	ip, [r3, ip]
  47eb68:	e1a04000 	mov	r4, r0
  47eb6c:	e5900004 	ldr	r0, [r0, #4]
  47eb70:	e28cc008 	add	ip, ip, #8	; 0x8
  47eb74:	e584c000 	str	ip, [r4]
  47eb78:	ebfe8662 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47eb7c:	e5943004 	ldr	r3, [r4, #4]
  47eb80:	e5932008 	ldr	r2, [r3, #8]
  47eb84:	e3c22020 	bic	r2, r2, #32	; 0x20
  47eb88:	e5832008 	str	r2, [r3, #8]
  47eb8c:	ebfc479e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47eb90:	e5947004 	ldr	r7, [r4, #4]
  47eb94:	e1a06000 	mov	r6, r0
  47eb98:	e5b680fc 	ldr	r8, [r6, #252]!
  47eb9c:	e1580006 	cmp	r8, r6
  47eba0:	0a000007 	beq	47ebc4 <_ZN25MissionConditionSneakFromD2Ev+0x78>
  47eba4:	e5983008 	ldr	r3, [r8, #8]
  47eba8:	e5985000 	ldr	r5, [r8]
  47ebac:	e1570003 	cmp	r7, r3
  47ebb0:	0a000008 	beq	47ebd8 <_ZN25MissionConditionSneakFromD2Ev+0x8c>
  47ebb4:	e1560005 	cmp	r6, r5
  47ebb8:	e1a08005 	mov	r8, r5
  47ebbc:	1afffff8 	bne	47eba4 <_ZN25MissionConditionSneakFromD2Ev+0x58>
  47ebc0:	e5947004 	ldr	r7, [r4, #4]
  47ebc4:	e1a00007 	mov	r0, r7
  47ebc8:	e3e01000 	mvn	r1, #0	; 0x0
  47ebcc:	ebfd328b 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47ebd0:	e1a00004 	mov	r0, r4
  47ebd4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47ebd8:	e1a00008 	mov	r0, r8
  47ebdc:	eb1ef215 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47ebe0:	e1a00008 	mov	r0, r8
  47ebe4:	e3a01000 	mov	r1, #0	; 0x0
  47ebe8:	ebfc35e4 	bl	38c380 <_Z10CustomFreePvi>
  47ebec:	eafffff0 	b	47ebb4 <_ZN25MissionConditionSneakFromD2Ev+0x68>
  47ebf0:	00a06948 	.word	0x00a06948
  47ebf4:	00004510 	.word	0x00004510
