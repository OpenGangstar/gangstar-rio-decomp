/* _ZN7MenuMgr8DrawBlurEv
 * MenuMgr::DrawBlur()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21502
 * Address: 0x005c5838  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21502
 * Status: analysis listing
 */

005c5838 <_ZN7MenuMgr8DrawBlurEv>:
  5c5838:	e92d4030 	push	{r4, r5, lr}
  5c583c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5c5840:	e1a05000 	mov	r5, r0
  5c5844:	ebf72f5f 	bl	3915c8 <_Z14GetVideoDriverv>
  5c5848:	e1a04000 	mov	r4, r0
  5c584c:	e28d000c 	add	r0, sp, #12	; 0xc
  5c5850:	e1a01004 	mov	r1, r4
  5c5854:	e5943000 	ldr	r3, [r4]
  5c5858:	e1a0e00f 	mov	lr, pc
  5c585c:	e593f074 	ldr	pc, [r3, #116]
  5c5860:	e59d000c 	ldr	r0, [sp, #12]
  5c5864:	e3500000 	cmp	r0, #0	; 0x0
  5c5868:	0a000000 	beq	5c5870 <_ZN7MenuMgr8DrawBlurEv+0x38>
  5c586c:	ebf70f5a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c5870:	e5950088 	ldr	r0, [r5, #136]
  5c5874:	e2855088 	add	r5, r5, #136	; 0x88
  5c5878:	e3500000 	cmp	r0, #0	; 0x0
  5c587c:	03a020ff 	moveq	r2, #255	; 0xff
  5c5880:	0a000001 	beq	5c588c <_ZN7MenuMgr8DrawBlurEv+0x54>
  5c5884:	eb06186a 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  5c5888:	e1a02000 	mov	r2, r0
  5c588c:	e1a01005 	mov	r1, r5
  5c5890:	e1a00004 	mov	r0, r4
  5c5894:	e3a03000 	mov	r3, #0	; 0x0
  5c5898:	eb06c9d4 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  5c589c:	e3e01000 	mvn	r1, #0	; 0x0
  5c58a0:	e1a00004 	mov	r0, r4
  5c58a4:	e5943000 	ldr	r3, [r4]
  5c58a8:	e1a0e00f 	mov	lr, pc
  5c58ac:	e593f08c 	ldr	pc, [r3, #140]
  5c58b0:	e5943000 	ldr	r3, [r4]
  5c58b4:	e1a00004 	mov	r0, r4
  5c58b8:	e1a0e00f 	mov	lr, pc
  5c58bc:	e593f014 	ldr	pc, [r3, #20]
  5c58c0:	e1a00004 	mov	r0, r4
  5c58c4:	e5943000 	ldr	r3, [r4]
  5c58c8:	e3a01002 	mov	r1, #2	; 0x2
  5c58cc:	e3a02000 	mov	r2, #0	; 0x0
  5c58d0:	e5945078 	ldr	r5, [r4, #120]
  5c58d4:	e1a0e00f 	mov	lr, pc
  5c58d8:	e593f084 	ldr	pc, [r3, #132]
  5c58dc:	e59f305c 	ldr	r3, [pc, #92]	; 5c5940 <_ZN7MenuMgr8DrawBlurEv+0x108>
  5c58e0:	e594c000 	ldr	ip, [r4]
  5c58e4:	e3a0e000 	mov	lr, #0	; 0x0
  5c58e8:	e79f1003 	ldr	r1, [pc, r3]
  5c58ec:	e59f3050 	ldr	r3, [pc, #80]	; 5c5944 <_ZN7MenuMgr8DrawBlurEv+0x10c>
  5c58f0:	e1a00004 	mov	r0, r4
  5c58f4:	e58de000 	str	lr, [sp]
  5c58f8:	e79f2003 	ldr	r2, [pc, r3]
  5c58fc:	e59f3044 	ldr	r3, [pc, #68]	; 5c5948 <_ZN7MenuMgr8DrawBlurEv+0x110>
  5c5900:	e7e050d5 	ubfx	r5, r5, #1, #1
  5c5904:	e08f3003 	add	r3, pc, r3
  5c5908:	e1a0e00f 	mov	lr, pc
  5c590c:	e59cf034 	ldr	pc, [ip, #52]
  5c5910:	e1a00004 	mov	r0, r4
  5c5914:	e5943000 	ldr	r3, [r4]
  5c5918:	e1a02005 	mov	r2, r5
  5c591c:	e3a01002 	mov	r1, #2	; 0x2
  5c5920:	e1a0e00f 	mov	lr, pc
  5c5924:	e593f084 	ldr	pc, [r3, #132]
  5c5928:	e1a00004 	mov	r0, r4
  5c592c:	e5943000 	ldr	r3, [r4]
  5c5930:	e1a0e00f 	mov	lr, pc
  5c5934:	e593f018 	ldr	pc, [r3, #24]
  5c5938:	e28dd014 	add	sp, sp, #20	; 0x14
  5c593c:	e8bd8030 	pop	{r4, r5, pc}
  5c5940:	008c36b0 	.word	0x008c36b0
  5c5944:	008c3fa8 	.word	0x008c3fa8
  5c5948:	00a6ae28 	.word	0x00a6ae28
