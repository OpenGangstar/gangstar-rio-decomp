/* _ZN12ParentMarkerD1Ev
 * ParentMarker::~ParentMarker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14255
 * Address: 0x004abb90  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 14255
 * Status: analysis listing
 */

004abb90 <_ZN12ParentMarkerD1Ev>:
  4abb90:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4abb94:	e59fa0ac 	ldr	sl, [pc, #172]	; 4abc48 <_ZN12ParentMarkerD1Ev+0xb8>
  4abb98:	e59f30ac 	ldr	r3, [pc, #172]	; 4abc4c <_ZN12ParentMarkerD1Ev+0xbc>
  4abb9c:	e1a08000 	mov	r8, r0
  4abba0:	e08fa00a 	add	sl, pc, sl
  4abba4:	e5904088 	ldr	r4, [r0, #136]
  4abba8:	e590608c 	ldr	r6, [r0, #140]
  4abbac:	e79a3003 	ldr	r3, [sl, r3]
  4abbb0:	e1540006 	cmp	r4, r6
  4abbb4:	e2832f46 	add	r2, r3, #280	; 0x118
  4abbb8:	e2833008 	add	r3, r3, #8	; 0x8
  4abbbc:	e5802004 	str	r2, [r0, #4]
  4abbc0:	e5803000 	str	r3, [r0]
  4abbc4:	0a000007 	beq	4abbe8 <_ZN12ParentMarkerD1Ev+0x58>
  4abbc8:	e59f3080 	ldr	r3, [pc, #128]	; 4abc50 <_ZN12ParentMarkerD1Ev+0xc0>
  4abbcc:	e79a7003 	ldr	r7, [sl, r3]
  4abbd0:	e4945004 	ldr	r5, [r4], #4
  4abbd4:	e245500c 	sub	r5, r5, #12	; 0xc
  4abbd8:	e1550007 	cmp	r5, r7
  4abbdc:	1a000010 	bne	4abc24 <_ZN12ParentMarkerD1Ev+0x94>
  4abbe0:	e1560004 	cmp	r6, r4
  4abbe4:	1afffff9 	bne	4abbd0 <_ZN12ParentMarkerD1Ev+0x40>
  4abbe8:	e5980088 	ldr	r0, [r8, #136]
  4abbec:	e3500000 	cmp	r0, #0	; 0x0
  4abbf0:	0a000001 	beq	4abbfc <_ZN12ParentMarkerD1Ev+0x6c>
  4abbf4:	e3a01000 	mov	r1, #0	; 0x0
  4abbf8:	ebfb81e0 	bl	38c380 <_Z10CustomFreePvi>
  4abbfc:	e59f3050 	ldr	r3, [pc, #80]	; 4abc54 <_ZN12ParentMarkerD1Ev+0xc4>
  4abc00:	e1a00008 	mov	r0, r8
  4abc04:	e79a3003 	ldr	r3, [sl, r3]
  4abc08:	e2832f45 	add	r2, r3, #276	; 0x114
  4abc0c:	e2833008 	add	r3, r3, #8	; 0x8
  4abc10:	e5882004 	str	r2, [r8, #4]
  4abc14:	e5883000 	str	r3, [r8]
  4abc18:	ebfc7b51 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4abc1c:	e1a00008 	mov	r0, r8
  4abc20:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4abc24:	e3e01000 	mvn	r1, #0	; 0x0
  4abc28:	e2850008 	add	r0, r5, #8	; 0x8
  4abc2c:	eb1f60ab 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4abc30:	e3500000 	cmp	r0, #0	; 0x0
  4abc34:	caffffe9 	bgt	4abbe0 <_ZN12ParentMarkerD1Ev+0x50>
  4abc38:	e1a00005 	mov	r0, r5
  4abc3c:	e3a01000 	mov	r1, #0	; 0x0
  4abc40:	ebfb81ce 	bl	38c380 <_Z10CustomFreePvi>
  4abc44:	eaffffe5 	b	4abbe0 <_ZN12ParentMarkerD1Ev+0x50>
  4abc48:	009d9904 	.word	0x009d9904
  4abc4c:	00001df4 	.word	0x00001df4
  4abc50:	000041b8 	.word	0x000041b8
  4abc54:	00000824 	.word	0x00000824
