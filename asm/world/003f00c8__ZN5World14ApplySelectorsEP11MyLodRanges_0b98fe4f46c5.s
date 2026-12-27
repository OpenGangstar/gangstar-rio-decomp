/* _ZN5World14ApplySelectorsEP11MyLodRanges
 * World::ApplySelectors(MyLodRanges*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34224
 * Address: 0x003f00c8  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 34224
 * Status: analysis listing
 */

003f00c8 <_ZN5World14ApplySelectorsEP11MyLodRanges>:
  3f00c8:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3f00cc:	ed2d8b02 	vstmdb	sp!, {d8}
  3f00d0:	e2517000 	subs	r7, r1, #0	; 0x0
  3f00d4:	e1a08000 	mov	r8, r0
  3f00d8:	0a00002c 	beq	3f0190 <_ZN5World14ApplySelectorsEP11MyLodRanges+0xc8>
  3f00dc:	e5973004 	ldr	r3, [r7, #4]
  3f00e0:	e5972008 	ldr	r2, [r7, #8]
  3f00e4:	e0632002 	rsb	r2, r3, r2
  3f00e8:	e1b02122 	lsrs	r2, r2, #2
  3f00ec:	0a000027 	beq	3f0190 <_ZN5World14ApplySelectorsEP11MyLodRanges+0xc8>
  3f00f0:	e3a02000 	mov	r2, #0	; 0x0
  3f00f4:	e2879034 	add	r9, r7, #52	; 0x34
  3f00f8:	e1a06002 	mov	r6, r2
  3f00fc:	e287a05c 	add	sl, r7, #92	; 0x5c
  3f0100:	ed9f8a41 	flds	s16, [pc, #260]
  3f0104:	e5d85014 	ldrb	r5, [r8, #20]
  3f0108:	e7934102 	ldr	r4, [r3, r2, lsl #2]
  3f010c:	e3550000 	cmp	r5, #0	; 0x0
  3f0110:	11a0b00a 	movne	fp, sl
  3f0114:	13a05000 	movne	r5, #0	; 0x0
  3f0118:	1a00001e 	bne	3f0198 <_ZN5World14ApplySelectorsEP11MyLodRanges+0xd0>
  3f011c:	e5943000 	ldr	r3, [r4]
  3f0120:	e1a00004 	mov	r0, r4
  3f0124:	e1a0e00f 	mov	lr, pc
  3f0128:	e593f010 	ldr	pc, [r3, #16]
  3f012c:	e1a0b009 	mov	fp, r9
  3f0130:	e2400001 	sub	r0, r0, #1	; 0x1
  3f0134:	e1500005 	cmp	r0, r5
  3f0138:	9a00000d 	bls	3f0174 <_ZN5World14ApplySelectorsEP11MyLodRanges+0xac>
  3f013c:	e28bb004 	add	fp, fp, #4	; 0x4
  3f0140:	eddb7a00 	flds	s15, [fp]
  3f0144:	ee677a88 	fmuls	s15, s15, s16
  3f0148:	e594300c 	ldr	r3, [r4, #12]
  3f014c:	e1a00004 	mov	r0, r4
  3f0150:	ee172a90 	fmrs	r2, s15
  3f0154:	e7832105 	str	r2, [r3, r5, lsl #2]
  3f0158:	e5943000 	ldr	r3, [r4]
  3f015c:	e2855001 	add	r5, r5, #1	; 0x1
  3f0160:	e1a0e00f 	mov	lr, pc
  3f0164:	e593f010 	ldr	pc, [r3, #16]
  3f0168:	e2400001 	sub	r0, r0, #1	; 0x1
  3f016c:	e1500005 	cmp	r0, r5
  3f0170:	8afffff1 	bhi	3f013c <_ZN5World14ApplySelectorsEP11MyLodRanges+0x74>
  3f0174:	e5973004 	ldr	r3, [r7, #4]
  3f0178:	e2866001 	add	r6, r6, #1	; 0x1
  3f017c:	e5971008 	ldr	r1, [r7, #8]
  3f0180:	e1a02006 	mov	r2, r6
  3f0184:	e0631001 	rsb	r1, r3, r1
  3f0188:	e1560141 	cmp	r6, r1, asr #2
  3f018c:	3affffdc 	bcc	3f0104 <_ZN5World14ApplySelectorsEP11MyLodRanges+0x3c>
  3f0190:	ecbd8b02 	vldmia	sp!, {d8}
  3f0194:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3f0198:	e5943000 	ldr	r3, [r4]
  3f019c:	e1a00004 	mov	r0, r4
  3f01a0:	e1a0e00f 	mov	lr, pc
  3f01a4:	e593f010 	ldr	pc, [r3, #16]
  3f01a8:	e2400001 	sub	r0, r0, #1	; 0x1
  3f01ac:	e1500005 	cmp	r0, r5
  3f01b0:	9affffef 	bls	3f0174 <_ZN5World14ApplySelectorsEP11MyLodRanges+0xac>
  3f01b4:	e28bb004 	add	fp, fp, #4	; 0x4
  3f01b8:	eddb7a00 	flds	s15, [fp]
  3f01bc:	ee677a88 	fmuls	s15, s15, s16
  3f01c0:	e594300c 	ldr	r3, [r4, #12]
  3f01c4:	e1a00004 	mov	r0, r4
  3f01c8:	ee172a90 	fmrs	r2, s15
  3f01cc:	e7832105 	str	r2, [r3, r5, lsl #2]
  3f01d0:	e5943000 	ldr	r3, [r4]
  3f01d4:	e2855001 	add	r5, r5, #1	; 0x1
  3f01d8:	e1a0e00f 	mov	lr, pc
  3f01dc:	e593f010 	ldr	pc, [r3, #16]
  3f01e0:	e2400001 	sub	r0, r0, #1	; 0x1
  3f01e4:	e1500005 	cmp	r0, r5
  3f01e8:	8afffff1 	bhi	3f01b4 <_ZN5World14ApplySelectorsEP11MyLodRanges+0xec>
  3f01ec:	e5973004 	ldr	r3, [r7, #4]
  3f01f0:	e2866001 	add	r6, r6, #1	; 0x1
  3f01f4:	e5971008 	ldr	r1, [r7, #8]
  3f01f8:	e1a02006 	mov	r2, r6
  3f01fc:	e0631001 	rsb	r1, r3, r1
  3f0200:	e1560141 	cmp	r6, r1, asr #2
  3f0204:	3affffbe 	bcc	3f0104 <_ZN5World14ApplySelectorsEP11MyLodRanges+0x3c>
  3f0208:	eaffffe0 	b	3f0190 <_ZN5World14ApplySelectorsEP11MyLodRanges+0xc8>
  3f020c:	42c80000 	.word	0x42c80000
