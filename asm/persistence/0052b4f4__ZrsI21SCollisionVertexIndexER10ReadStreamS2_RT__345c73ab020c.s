/* _ZrsI21SCollisionVertexIndexER10ReadStreamS2_RT_
 * ReadStream& operator>><SCollisionVertexIndex>(ReadStream&, SCollisionVertexIndex&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4797
 * Address: 0x0052b4f4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4797
 * Status: analysis listing
 */

0052b4f4 <_ZrsI21SCollisionVertexIndexER10ReadStreamS2_RT_>:
  52b4f4:	e92d4070 	push	{r4, r5, r6, lr}
  52b4f8:	e3a02002 	mov	r2, #2	; 0x2
  52b4fc:	e5903000 	ldr	r3, [r0]
  52b500:	e1a04000 	mov	r4, r0
  52b504:	e1a05001 	mov	r5, r1
  52b508:	e1a0e00f 	mov	lr, pc
  52b50c:	e593f000 	ldr	pc, [r3]
  52b510:	e5d43008 	ldrb	r3, [r4, #8]
  52b514:	e2851002 	add	r1, r5, #2	; 0x2
  52b518:	e1a00004 	mov	r0, r4
  52b51c:	e3530000 	cmp	r3, #0	; 0x0
  52b520:	11d530b0 	ldrhne	r3, [r5]
  52b524:	11a02443 	asrne	r2, r3, #8
  52b528:	11823403 	orrne	r3, r2, r3, lsl #8
  52b52c:	e3a02002 	mov	r2, #2	; 0x2
  52b530:	11c530b0 	strhne	r3, [r5]
  52b534:	e5943000 	ldr	r3, [r4]
  52b538:	e1a0e00f 	mov	lr, pc
  52b53c:	e593f000 	ldr	pc, [r3]
  52b540:	e5d43008 	ldrb	r3, [r4, #8]
  52b544:	e2851004 	add	r1, r5, #4	; 0x4
  52b548:	e1a00004 	mov	r0, r4
  52b54c:	e3530000 	cmp	r3, #0	; 0x0
  52b550:	11d530b2 	ldrhne	r3, [r5, #2]
  52b554:	11a02443 	asrne	r2, r3, #8
  52b558:	11823403 	orrne	r3, r2, r3, lsl #8
  52b55c:	e3a02002 	mov	r2, #2	; 0x2
  52b560:	11c530b2 	strhne	r3, [r5, #2]
  52b564:	e5943000 	ldr	r3, [r4]
  52b568:	e1a0e00f 	mov	lr, pc
  52b56c:	e593f000 	ldr	pc, [r3]
  52b570:	e5d43008 	ldrb	r3, [r4, #8]
  52b574:	e2851006 	add	r1, r5, #6	; 0x6
  52b578:	e1a00004 	mov	r0, r4
  52b57c:	e3530000 	cmp	r3, #0	; 0x0
  52b580:	11d530b4 	ldrhne	r3, [r5, #4]
  52b584:	11a02443 	asrne	r2, r3, #8
  52b588:	11823403 	orrne	r3, r2, r3, lsl #8
  52b58c:	e3a02002 	mov	r2, #2	; 0x2
  52b590:	11c530b4 	strhne	r3, [r5, #4]
  52b594:	e5943000 	ldr	r3, [r4]
  52b598:	e1a0e00f 	mov	lr, pc
  52b59c:	e593f000 	ldr	pc, [r3]
  52b5a0:	e5d43008 	ldrb	r3, [r4, #8]
  52b5a4:	e2851008 	add	r1, r5, #8	; 0x8
  52b5a8:	e1a00004 	mov	r0, r4
  52b5ac:	e3530000 	cmp	r3, #0	; 0x0
  52b5b0:	11d530b6 	ldrhne	r3, [r5, #6]
  52b5b4:	11a02443 	asrne	r2, r3, #8
  52b5b8:	11823403 	orrne	r3, r2, r3, lsl #8
  52b5bc:	11c530b6 	strhne	r3, [r5, #6]
  52b5c0:	ebfffc89 	bl	52a7ec <_ZrsIbER10ReadStreamS1_RT_>
  52b5c4:	e1a00004 	mov	r0, r4
  52b5c8:	e8bd8070 	pop	{r4, r5, r6, pc}
