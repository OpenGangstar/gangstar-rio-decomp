/* _ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b
 * Trail::Update(glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1584
 * Address: 0x00465228  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 1584
 * Status: analysis listing
 */

00465228 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b>:
  465228:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  46522c:	e1a07003 	mov	r7, r3
  465230:	e590302c 	ldr	r3, [r0, #44]
  465234:	e1a04000 	mov	r4, r0
  465238:	e1a05001 	mov	r5, r1
  46523c:	e1a06002 	mov	r6, r2
  465240:	e3530001 	cmp	r3, #1	; 0x1
  465244:	da000041 	ble	465350 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0x128>
  465248:	e3570000 	cmp	r7, #0	; 0x0
  46524c:	edd16a00 	flds	s13, [r1]
  465250:	ed916a01 	flds	s12, [r1, #4]
  465254:	ed907a0c 	flds	s14, [r0, #48]
  465258:	edd07a0d 	flds	s15, [r0, #52]
  46525c:	1a000009 	bne	465288 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0x60>
  465260:	ee767a67 	fsubs	s15, s12, s15
  465264:	ed906a0f 	flds	s12, [r0, #60]
  465268:	ee677aa7 	fmuls	s15, s15, s15
  46526c:	ee367ac7 	fsubs	s14, s13, s14
  465270:	ee477a07 	fmacs	s15, s14, s14
  465274:	ed9f7a39 	flds	s14, [pc, #228]
  465278:	ee777a87 	fadds	s15, s15, s14
  46527c:	eeb46ae7 	fcmpes	s12, s15
  465280:	eef1fa10 	fmstat
  465284:	5a00001b 	bpl	4652f8 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0xd0>
  465288:	e5d43044 	ldrb	r3, [r4, #68]
  46528c:	e3530000 	cmp	r3, #0	; 0x0
  465290:	0a000012 	beq	4652e0 <_ZN5Trail6UpdateERN6glitch4core8vector3dIfEES4_b+0xb8>
  465294:	e3a03001 	mov	r3, #1	; 0x1
  465298:	e1a00004 	mov	r0, r4
  46529c:	e2841030 	add	r1, r4, #48	; 0x30
  4652a0:	e1a02006 	mov	r2, r6
  4652a4:	eb0000d2 	bl	4655f4 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>
  4652a8:	e1a00004 	mov	r0, r4
  4652ac:	e1a01005 	mov	r1, r5
  4652b0:	e1a02006 	mov	r2, r6
  4652b4:	e3a03001 	mov	r3, #1	; 0x1
  4652b8:	eb0000cd 	bl	4655f4 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>
  4652bc:	e1a00004 	mov	r0, r4
  4652c0:	e3a03000 	mov	r3, #0	; 0x0
  4652c4:	e1a01005 	mov	r1, r5
  4652c8:	e1a02006 	mov	r2, r6
  4652cc:	eb0000c8 	bl	4655f4 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>
  4652d0:	e3a03000 	mov	r3, #0	; 0x0
  4652d4:	e3a00001 	mov	r0, #1	; 0x1
  4652d8:	e5c43044 	strb	r3, [r4, #68]
  4652dc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4652e0:	e1a00004 	mov	r0, r4
  4652e4:	e1a01005 	mov	r1, r5
  4652e8:	e1a02006 	mov	r2, r6
  4652ec:	eb0000c0 	bl	4655f4 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>
  4652f0:	e3a00001 	mov	r0, #1	; 0x1
  4652f4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4652f8:	e5903024 	ldr	r3, [r0, #36]
  4652fc:	e1a01007 	mov	r1, r7
  465300:	e590c004 	ldr	ip, [r0, #4]
  465304:	e1a02007 	mov	r2, r7
  465308:	e583c018 	str	ip, [r3, #24]
  46530c:	edd57a00 	flds	s15, [r5]
  465310:	e5903024 	ldr	r3, [r0, #36]
  465314:	edc37a00 	fsts	s15, [r3]
  465318:	edd57a01 	flds	s15, [r5, #4]
  46531c:	edc37a01 	fsts	s15, [r3, #4]
  465320:	edd57a02 	flds	s15, [r5, #8]
  465324:	edc37a02 	fsts	s15, [r3, #8]
  465328:	e5903024 	ldr	r3, [r0, #36]
  46532c:	edd67a00 	flds	s15, [r6]
  465330:	edc37a03 	fsts	s15, [r3, #12]
  465334:	edd67a01 	flds	s15, [r6, #4]
  465338:	edc37a04 	fsts	s15, [r3, #16]
  46533c:	edd67a02 	flds	s15, [r6, #8]
  465340:	edc37a05 	fsts	s15, [r3, #20]
  465344:	eb00013a 	bl	465834 <_ZN5Trail10BuildPointEib>
  465348:	e1a00007 	mov	r0, r7
  46534c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  465350:	e3a03000 	mov	r3, #0	; 0x0
  465354:	eb0000a6 	bl	4655f4 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>
  465358:	e3a00001 	mov	r0, #1	; 0x1
  46535c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  465360:	00000000 	.word	0x00000000
