/* _ZN25MissionConditionSneakFromD1Ev
 * MissionConditionSneakFrom::~MissionConditionSneakFrom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27685
 * Address: 0x0047ebf8  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27685
 * Status: analysis listing
 */

0047ebf8 <_ZN25MissionConditionSneakFromD1Ev>:
  47ebf8:	e59f309c 	ldr	r3, [pc, #156]	; 47ec9c <_ZN25MissionConditionSneakFromD1Ev+0xa4>
  47ebfc:	e3a01000 	mov	r1, #0	; 0x0
  47ec00:	e59fc098 	ldr	ip, [pc, #152]	; 47eca0 <_ZN25MissionConditionSneakFromD1Ev+0xa8>
  47ec04:	e3a02001 	mov	r2, #1	; 0x1
  47ec08:	e08f3003 	add	r3, pc, r3
  47ec0c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47ec10:	e793c00c 	ldr	ip, [r3, ip]
  47ec14:	e1a04000 	mov	r4, r0
  47ec18:	e5900004 	ldr	r0, [r0, #4]
  47ec1c:	e28cc008 	add	ip, ip, #8	; 0x8
  47ec20:	e584c000 	str	ip, [r4]
  47ec24:	ebfe8637 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47ec28:	e5943004 	ldr	r3, [r4, #4]
  47ec2c:	e5932008 	ldr	r2, [r3, #8]
  47ec30:	e3c22020 	bic	r2, r2, #32	; 0x20
  47ec34:	e5832008 	str	r2, [r3, #8]
  47ec38:	ebfc4773 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47ec3c:	e5947004 	ldr	r7, [r4, #4]
  47ec40:	e1a06000 	mov	r6, r0
  47ec44:	e5b680fc 	ldr	r8, [r6, #252]!
  47ec48:	e1580006 	cmp	r8, r6
  47ec4c:	0a000007 	beq	47ec70 <_ZN25MissionConditionSneakFromD1Ev+0x78>
  47ec50:	e5983008 	ldr	r3, [r8, #8]
  47ec54:	e5985000 	ldr	r5, [r8]
  47ec58:	e1570003 	cmp	r7, r3
  47ec5c:	0a000008 	beq	47ec84 <_ZN25MissionConditionSneakFromD1Ev+0x8c>
  47ec60:	e1560005 	cmp	r6, r5
  47ec64:	e1a08005 	mov	r8, r5
  47ec68:	1afffff8 	bne	47ec50 <_ZN25MissionConditionSneakFromD1Ev+0x58>
  47ec6c:	e5947004 	ldr	r7, [r4, #4]
  47ec70:	e1a00007 	mov	r0, r7
  47ec74:	e3e01000 	mvn	r1, #0	; 0x0
  47ec78:	ebfd3260 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47ec7c:	e1a00004 	mov	r0, r4
  47ec80:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47ec84:	e1a00008 	mov	r0, r8
  47ec88:	eb1ef1ea 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47ec8c:	e1a00008 	mov	r0, r8
  47ec90:	e3a01000 	mov	r1, #0	; 0x0
  47ec94:	ebfc35b9 	bl	38c380 <_Z10CustomFreePvi>
  47ec98:	eafffff0 	b	47ec60 <_ZN25MissionConditionSneakFromD1Ev+0x68>
  47ec9c:	00a0689c 	.word	0x00a0689c
  47eca0:	00004510 	.word	0x00004510
