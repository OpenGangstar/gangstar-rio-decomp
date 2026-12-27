/* _ZN4Data8Behavior8finalizeEv
 * Data::Behavior::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7751
 * Address: 0x0044e900  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::Behavior
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7751
 * Status: analysis listing
 */

0044e900 <_ZN4Data8Behavior8finalizeEv>:
  44e900:	e92d4070 	push	{r4, r5, r6, lr}
  44e904:	e5903010 	ldr	r3, [r0, #16]
  44e908:	e1a05000 	mov	r5, r0
  44e90c:	e3530000 	cmp	r3, #0	; 0x0
  44e910:	0a000013 	beq	44e964 <_ZN4Data8Behavior8finalizeEv+0x64>
  44e914:	e5130004 	ldr	r0, [r3, #-4]
  44e918:	e0800080 	add	r0, r0, r0, lsl #1
  44e91c:	e0830180 	add	r0, r3, r0, lsl #3
  44e920:	e1530000 	cmp	r3, r0
  44e924:	1a000001 	bne	44e930 <_ZN4Data8Behavior8finalizeEv+0x30>
  44e928:	ea000008 	b	44e950 <_ZN4Data8Behavior8finalizeEv+0x50>
  44e92c:	e1a00004 	mov	r0, r4
  44e930:	e2404018 	sub	r4, r0, #24	; 0x18
  44e934:	e5103018 	ldr	r3, [r0, #-24]
  44e938:	e1a00004 	mov	r0, r4
  44e93c:	e1a0e00f 	mov	lr, pc
  44e940:	e593f000 	ldr	pc, [r3]
  44e944:	e5950010 	ldr	r0, [r5, #16]
  44e948:	e1500004 	cmp	r0, r4
  44e94c:	1afffff6 	bne	44e92c <_ZN4Data8Behavior8finalizeEv+0x2c>
  44e950:	e2400008 	sub	r0, r0, #8	; 0x8
  44e954:	ebfcf744 	bl	38c66c <_ZdaPv>
  44e958:	e3a03000 	mov	r3, #0	; 0x0
  44e95c:	e585300c 	str	r3, [r5, #12]
  44e960:	e5853010 	str	r3, [r5, #16]
  44e964:	e595001c 	ldr	r0, [r5, #28]
  44e968:	e3500000 	cmp	r0, #0	; 0x0
  44e96c:	0a000003 	beq	44e980 <_ZN4Data8Behavior8finalizeEv+0x80>
  44e970:	ebfcf73d 	bl	38c66c <_ZdaPv>
  44e974:	e3a03000 	mov	r3, #0	; 0x0
  44e978:	e5853018 	str	r3, [r5, #24]
  44e97c:	e585301c 	str	r3, [r5, #28]
  44e980:	e5950024 	ldr	r0, [r5, #36]
  44e984:	e3500000 	cmp	r0, #0	; 0x0
  44e988:	08bd8070 	popeq	{r4, r5, r6, pc}
  44e98c:	ebfcf736 	bl	38c66c <_ZdaPv>
  44e990:	e3a03000 	mov	r3, #0	; 0x0
  44e994:	e5853020 	str	r3, [r5, #32]
  44e998:	e5853024 	str	r3, [r5, #36]
  44e99c:	e8bd8070 	pop	{r4, r5, r6, pc}
