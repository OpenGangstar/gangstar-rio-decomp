/* _ZlsI21SCollisionVertexIndexER11WriteStreamS2_RKT_
 * WriteStream& operator<< <SCollisionVertexIndex>(WriteStream&, SCollisionVertexIndex const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5690
 * Address: 0x0052b3fc  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5690
 * Status: analysis listing
 */

0052b3fc <_ZlsI21SCollisionVertexIndexER11WriteStreamS2_RKT_>:
  52b3fc:	e92d4070 	push	{r4, r5, r6, lr}
  52b400:	e5d02004 	ldrb	r2, [r0, #4]
  52b404:	e1d130b0 	ldrh	r3, [r1]
  52b408:	e24dd008 	sub	sp, sp, #8	; 0x8
  52b40c:	e3520000 	cmp	r2, #0	; 0x0
  52b410:	e1a04000 	mov	r4, r0
  52b414:	e1a05001 	mov	r5, r1
  52b418:	e28d6006 	add	r6, sp, #6	; 0x6
  52b41c:	11a02443 	asrne	r2, r3, #8
  52b420:	e1cd30b6 	strh	r3, [sp, #6]
  52b424:	e1a01006 	mov	r1, r6
  52b428:	11823403 	orrne	r3, r2, r3, lsl #8
  52b42c:	e3a02002 	mov	r2, #2	; 0x2
  52b430:	11cd30b6 	strhne	r3, [sp, #6]
  52b434:	e5903000 	ldr	r3, [r0]
  52b438:	e1a0e00f 	mov	lr, pc
  52b43c:	e593f000 	ldr	pc, [r3]
  52b440:	e5d42004 	ldrb	r2, [r4, #4]
  52b444:	e1d530b2 	ldrh	r3, [r5, #2]
  52b448:	e1a01006 	mov	r1, r6
  52b44c:	e3520000 	cmp	r2, #0	; 0x0
  52b450:	e1a00004 	mov	r0, r4
  52b454:	11a02443 	asrne	r2, r3, #8
  52b458:	e1cd30b6 	strh	r3, [sp, #6]
  52b45c:	11823403 	orrne	r3, r2, r3, lsl #8
  52b460:	e3a02002 	mov	r2, #2	; 0x2
  52b464:	11cd30b6 	strhne	r3, [sp, #6]
  52b468:	e5943000 	ldr	r3, [r4]
  52b46c:	e1a0e00f 	mov	lr, pc
  52b470:	e593f000 	ldr	pc, [r3]
  52b474:	e5d42004 	ldrb	r2, [r4, #4]
  52b478:	e1d530b4 	ldrh	r3, [r5, #4]
  52b47c:	e1a01006 	mov	r1, r6
  52b480:	e3520000 	cmp	r2, #0	; 0x0
  52b484:	e1a00004 	mov	r0, r4
  52b488:	11a02443 	asrne	r2, r3, #8
  52b48c:	e1cd30b6 	strh	r3, [sp, #6]
  52b490:	11823403 	orrne	r3, r2, r3, lsl #8
  52b494:	e3a02002 	mov	r2, #2	; 0x2
  52b498:	11cd30b6 	strhne	r3, [sp, #6]
  52b49c:	e5943000 	ldr	r3, [r4]
  52b4a0:	e1a0e00f 	mov	lr, pc
  52b4a4:	e593f000 	ldr	pc, [r3]
  52b4a8:	e5d42004 	ldrb	r2, [r4, #4]
  52b4ac:	e1d530b6 	ldrh	r3, [r5, #6]
  52b4b0:	e1a01006 	mov	r1, r6
  52b4b4:	e3520000 	cmp	r2, #0	; 0x0
  52b4b8:	e1a00004 	mov	r0, r4
  52b4bc:	11a02443 	asrne	r2, r3, #8
  52b4c0:	e1cd30b6 	strh	r3, [sp, #6]
  52b4c4:	11823403 	orrne	r3, r2, r3, lsl #8
  52b4c8:	e3a02002 	mov	r2, #2	; 0x2
  52b4cc:	11cd30b6 	strhne	r3, [sp, #6]
  52b4d0:	e5943000 	ldr	r3, [r4]
  52b4d4:	e1a0e00f 	mov	lr, pc
  52b4d8:	e593f000 	ldr	pc, [r3]
  52b4dc:	e1a00004 	mov	r0, r4
  52b4e0:	e2851008 	add	r1, r5, #8	; 0x8
  52b4e4:	ebfffcd0 	bl	52a82c <_ZlsIbER11WriteStreamS1_RKT_>
  52b4e8:	e1a00004 	mov	r0, r4
  52b4ec:	e28dd008 	add	sp, sp, #8	; 0x8
  52b4f0:	e8bd8070 	pop	{r4, r5, r6, pc}
