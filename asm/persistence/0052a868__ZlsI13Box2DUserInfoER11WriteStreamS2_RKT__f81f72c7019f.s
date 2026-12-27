/* _ZlsI13Box2DUserInfoER11WriteStreamS2_RKT_
 * WriteStream& operator<< <Box2DUserInfo>(WriteStream&, Box2DUserInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14719
 * Address: 0x0052a868  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14719
 * Status: analysis listing
 */

0052a868 <_ZlsI13Box2DUserInfoER11WriteStreamS2_RKT_>:
  52a868:	e92d4030 	push	{r4, r5, lr}
  52a86c:	e1a05001 	mov	r5, r1
  52a870:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52a874:	e2811004 	add	r1, r1, #4	; 0x4
  52a878:	e1a04000 	mov	r4, r0
  52a87c:	eb0076b2 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52a880:	e2851008 	add	r1, r5, #8	; 0x8
  52a884:	eb0076b0 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52a888:	e595200c 	ldr	r2, [r5, #12]
  52a88c:	e58d2004 	str	r2, [sp, #4]
  52a890:	e5d01004 	ldrb	r1, [r0, #4]
  52a894:	e1a03000 	mov	r3, r0
  52a898:	e3510000 	cmp	r1, #0	; 0x0
  52a89c:	0a000006 	beq	52a8bc <_ZlsI13Box2DUserInfoER11WriteStreamS2_RKT_+0x54>
  52a8a0:	e1a01c22 	lsr	r1, r2, #24
  52a8a4:	e20208ff 	and	r0, r2, #16711680	; 0xff0000
  52a8a8:	e1811c02 	orr	r1, r1, r2, lsl #24
  52a8ac:	e2022cff 	and	r2, r2, #65280	; 0xff00
  52a8b0:	e1811420 	orr	r1, r1, r0, lsr #8
  52a8b4:	e1812402 	orr	r2, r1, r2, lsl #8
  52a8b8:	e58d2004 	str	r2, [sp, #4]
  52a8bc:	e1a00003 	mov	r0, r3
  52a8c0:	e28d1004 	add	r1, sp, #4	; 0x4
  52a8c4:	e5933000 	ldr	r3, [r3]
  52a8c8:	e3a02004 	mov	r2, #4	; 0x4
  52a8cc:	e1a0e00f 	mov	lr, pc
  52a8d0:	e593f000 	ldr	pc, [r3]
  52a8d4:	e1a00004 	mov	r0, r4
  52a8d8:	e28dd00c 	add	sp, sp, #12	; 0xc
  52a8dc:	e8bd8030 	pop	{r4, r5, pc}
