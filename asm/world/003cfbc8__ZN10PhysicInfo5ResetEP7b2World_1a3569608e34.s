/* _ZN10PhysicInfo5ResetEP7b2World
 * PhysicInfo::Reset(b2World*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36272
 * Address: 0x003cfbc8  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36272
 * Status: analysis listing
 */

003cfbc8 <_ZN10PhysicInfo5ResetEP7b2World>:
  3cfbc8:	eebf7a00 	fconsts	s14, #240
  3cfbcc:	e3510000 	cmp	r1, #0	; 0x0
  3cfbd0:	e92d4070 	push	{r4, r5, r6, lr}
  3cfbd4:	eddf7a2c 	flds	s15, [pc, #176]
  3cfbd8:	e3a03001 	mov	r3, #1	; 0x1
  3cfbdc:	edc07a97 	fsts	s15, [r0, #604]
  3cfbe0:	e3e02000 	mvn	r2, #0	; 0x0
  3cfbe4:	e3a04000 	mov	r4, #0	; 0x0
  3cfbe8:	edc07a01 	fsts	s15, [r0, #4]
  3cfbec:	edc07a02 	fsts	s15, [r0, #8]
  3cfbf0:	edc07a03 	fsts	s15, [r0, #12]
  3cfbf4:	edc07a04 	fsts	s15, [r0, #16]
  3cfbf8:	edc07a05 	fsts	s15, [r0, #20]
  3cfbfc:	edc07a06 	fsts	s15, [r0, #24]
  3cfc00:	edc07a07 	fsts	s15, [r0, #28]
  3cfc04:	edc07a08 	fsts	s15, [r0, #32]
  3cfc08:	edc07a09 	fsts	s15, [r0, #36]
  3cfc0c:	edc07a0a 	fsts	s15, [r0, #40]
  3cfc10:	edc07a0b 	fsts	s15, [r0, #44]
  3cfc14:	edc07a0c 	fsts	s15, [r0, #48]
  3cfc18:	edc07a11 	fsts	s15, [r0, #68]
  3cfc1c:	edc07a12 	fsts	s15, [r0, #72]
  3cfc20:	edc07a13 	fsts	s15, [r0, #76]
  3cfc24:	edc07a96 	fsts	s15, [r0, #600]
  3cfc28:	e1a05000 	mov	r5, r0
  3cfc2c:	eddf7a17 	flds	s15, [pc, #92]
  3cfc30:	ed807a98 	fsts	s14, [r0, #608]
  3cfc34:	e5c03251 	strb	r3, [r0, #593]
  3cfc38:	e1c035b8 	strh	r3, [r0, #88]
  3cfc3c:	edc07a95 	fsts	s15, [r0, #596]
  3cfc40:	e5802054 	str	r2, [r0, #84]
  3cfc44:	e5802000 	str	r2, [r0]
  3cfc48:	e5c04034 	strb	r4, [r0, #52]
  3cfc4c:	e1c025b0 	strh	r2, [r0, #80]
  3cfc50:	e1c035ba 	strh	r3, [r0, #90]
  3cfc54:	e5c0405c 	strb	r4, [r0, #92]
  3cfc58:	e5c03250 	strb	r3, [r0, #592]
  3cfc5c:	08bd8070 	popeq	{r4, r5, r6, pc}
  3cfc60:	e59f302c 	ldr	r3, [pc, #44]	; 3cfc94 <_ZN10PhysicInfo5ResetEP7b2World+0xcc>
  3cfc64:	e79f6003 	ldr	r6, [pc, r3]
  3cfc68:	e284101c 	add	r1, r4, #28	; 0x1c
  3cfc6c:	e5960000 	ldr	r0, [r6]
  3cfc70:	e2844001 	add	r4, r4, #1	; 0x1
  3cfc74:	e3a02001 	mov	r2, #1	; 0x1
  3cfc78:	e0851101 	add	r1, r5, r1, lsl #2
  3cfc7c:	ebfffedf 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  3cfc80:	e3540078 	cmp	r4, #120	; 0x78
  3cfc84:	1afffff7 	bne	3cfc68 <_ZN10PhysicInfo5ResetEP7b2World+0xa0>
  3cfc88:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cfc8c:	00000000 	.word	0x00000000
  3cfc90:	497423f0 	.word	0x497423f0
  3cfc94:	00ab716c 	.word	0x00ab716c
