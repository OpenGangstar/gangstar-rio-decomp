/* _ZlsI11SSegmentExtER11WriteStreamS2_RKT_
 * WriteStream& operator<< <SSegmentExt>(WriteStream&, SSegmentExt const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6024
 * Address: 0x0052b5cc  Size: 0x180
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6024
 * Status: analysis listing
 */

0052b5cc <_ZlsI11SSegmentExtER11WriteStreamS2_RKT_>:
  52b5cc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  52b5d0:	e5d02004 	ldrb	r2, [r0, #4]
  52b5d4:	e1d130b0 	ldrh	r3, [r1]
  52b5d8:	e24dd008 	sub	sp, sp, #8	; 0x8
  52b5dc:	e3520000 	cmp	r2, #0	; 0x0
  52b5e0:	e1a04000 	mov	r4, r0
  52b5e4:	e28d7004 	add	r7, sp, #4	; 0x4
  52b5e8:	e1d160b2 	ldrh	r6, [r1, #2]
  52b5ec:	11a02443 	asrne	r2, r3, #8
  52b5f0:	e1cd30b4 	strh	r3, [sp, #4]
  52b5f4:	e1a05001 	mov	r5, r1
  52b5f8:	11823403 	orrne	r3, r2, r3, lsl #8
  52b5fc:	e1a01007 	mov	r1, r7
  52b600:	11cd30b4 	strhne	r3, [sp, #4]
  52b604:	e3a02002 	mov	r2, #2	; 0x2
  52b608:	e5903000 	ldr	r3, [r0]
  52b60c:	e1a0e00f 	mov	lr, pc
  52b610:	e593f000 	ldr	pc, [r3]
  52b614:	e5d43004 	ldrb	r3, [r4, #4]
  52b618:	e3a02002 	mov	r2, #2	; 0x2
  52b61c:	e1cd60b4 	strh	r6, [sp, #4]
  52b620:	e3530000 	cmp	r3, #0	; 0x0
  52b624:	e1a01007 	mov	r1, r7
  52b628:	11a03446 	asrne	r3, r6, #8
  52b62c:	e1a00004 	mov	r0, r4
  52b630:	11836406 	orrne	r6, r3, r6, lsl #8
  52b634:	11cd60b4 	strhne	r6, [sp, #4]
  52b638:	e5943000 	ldr	r3, [r4]
  52b63c:	e1a0e00f 	mov	lr, pc
  52b640:	e593f000 	ldr	pc, [r3]
  52b644:	e2851010 	add	r1, r5, #16	; 0x10
  52b648:	e1a00004 	mov	r0, r4
  52b64c:	eb00013d 	bl	52bb48 <_ZlsI13SegmentHandleER11WriteStreamS2_RKT_>
  52b650:	e595301c 	ldr	r3, [r5, #28]
  52b654:	e28d1008 	add	r1, sp, #8	; 0x8
  52b658:	e1a00004 	mov	r0, r4
  52b65c:	e2533000 	subs	r3, r3, #0	; 0x0
  52b660:	13a03001 	movne	r3, #1	; 0x1
  52b664:	e5613001 	strb	r3, [r1, #-1]!
  52b668:	ebfffc6f 	bl	52a82c <_ZlsIbER11WriteStreamS1_RKT_>
  52b66c:	e5dd3007 	ldrb	r3, [sp, #7]
  52b670:	e3530000 	cmp	r3, #0	; 0x0
  52b674:	1a000030 	bne	52b73c <_ZlsI11SSegmentExtER11WriteStreamS2_RKT_+0x170>
  52b678:	e5952004 	ldr	r2, [r5, #4]
  52b67c:	e28d1008 	add	r1, sp, #8	; 0x8
  52b680:	e5953008 	ldr	r3, [r5, #8]
  52b684:	e1a00004 	mov	r0, r4
  52b688:	e0523003 	subs	r3, r2, r3
  52b68c:	13a03001 	movne	r3, #1	; 0x1
  52b690:	e5613002 	strb	r3, [r1, #-2]!
  52b694:	ebfffc64 	bl	52a82c <_ZlsIbER11WriteStreamS1_RKT_>
  52b698:	e5dd3006 	ldrb	r3, [sp, #6]
  52b69c:	e3530000 	cmp	r3, #0	; 0x0
  52b6a0:	1a000002 	bne	52b6b0 <_ZlsI11SSegmentExtER11WriteStreamS2_RKT_+0xe4>
  52b6a4:	e1a00004 	mov	r0, r4
  52b6a8:	e28dd008 	add	sp, sp, #8	; 0x8
  52b6ac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  52b6b0:	e5951008 	ldr	r1, [r5, #8]
  52b6b4:	e1a00004 	mov	r0, r4
  52b6b8:	e5953004 	ldr	r3, [r5, #4]
  52b6bc:	e5d42004 	ldrb	r2, [r4, #4]
  52b6c0:	e0633001 	rsb	r3, r3, r1
  52b6c4:	e1a01007 	mov	r1, r7
  52b6c8:	e3520000 	cmp	r2, #0	; 0x0
  52b6cc:	e3a02002 	mov	r2, #2	; 0x2
  52b6d0:	e1a030c3 	asr	r3, r3, #1
  52b6d4:	e0836083 	add	r6, r3, r3, lsl #1
  52b6d8:	e0866206 	add	r6, r6, r6, lsl #4
  52b6dc:	e0866406 	add	r6, r6, r6, lsl #8
  52b6e0:	e0866806 	add	r6, r6, r6, lsl #16
  52b6e4:	e0836106 	add	r6, r3, r6, lsl #2
  52b6e8:	e6ff6076 	uxth	r6, r6
  52b6ec:	e1cd60b4 	strh	r6, [sp, #4]
  52b6f0:	11a03446 	asrne	r3, r6, #8
  52b6f4:	11833406 	orrne	r3, r3, r6, lsl #8
  52b6f8:	11cd30b4 	strhne	r3, [sp, #4]
  52b6fc:	e5943000 	ldr	r3, [r4]
  52b700:	e1a0e00f 	mov	lr, pc
  52b704:	e593f000 	ldr	pc, [r3]
  52b708:	e3560000 	cmp	r6, #0	; 0x0
  52b70c:	0affffe4 	beq	52b6a4 <_ZlsI11SSegmentExtER11WriteStreamS2_RKT_+0xd8>
  52b710:	e3a07000 	mov	r7, #0	; 0x0
  52b714:	e1a08007 	mov	r8, r7
  52b718:	e5951004 	ldr	r1, [r5, #4]
  52b71c:	e2888001 	add	r8, r8, #1	; 0x1
  52b720:	e1a00004 	mov	r0, r4
  52b724:	e0811007 	add	r1, r1, r7
  52b728:	e287700a 	add	r7, r7, #10	; 0xa
  52b72c:	ebffff32 	bl	52b3fc <_ZlsI21SCollisionVertexIndexER11WriteStreamS2_RKT_>
  52b730:	e1580006 	cmp	r8, r6
  52b734:	3afffff7 	bcc	52b718 <_ZlsI11SSegmentExtER11WriteStreamS2_RKT_+0x14c>
  52b738:	eaffffd9 	b	52b6a4 <_ZlsI11SSegmentExtER11WriteStreamS2_RKT_+0xd8>
  52b73c:	e1a00004 	mov	r0, r4
  52b740:	e595101c 	ldr	r1, [r5, #28]
  52b744:	ebfffd2d 	bl	52ac00 <_ZlsI16CollisionBodyDefER11WriteStreamS2_RKT_>
  52b748:	eaffffca 	b	52b678 <_ZlsI11SSegmentExtER11WriteStreamS2_RKT_+0xac>
