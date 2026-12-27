/* _Z10grabAnyOnev
 * grabAnyOne()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31774
 * Address: 0x0056279c  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:grabAnyOne
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31774
 * Status: analysis listing
 */

0056279c <_Z10grabAnyOnev>:
  56279c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5627a0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5627a4:	e1a05000 	mov	r5, r0
  5627a8:	e3a01000 	mov	r1, #0	; 0x0
  5627ac:	e28d0004 	add	r0, sp, #4	; 0x4
  5627b0:	ebffffa9 	bl	56265c <_Z10grabAnyOneb>
  5627b4:	e59d3004 	ldr	r3, [sp, #4]
  5627b8:	e3530000 	cmp	r3, #0	; 0x0
  5627bc:	0a00001d 	beq	562838 <_Z10grabAnyOnev+0x9c>
  5627c0:	e5853000 	str	r3, [r5]
  5627c4:	e3a01001 	mov	r1, #1	; 0x1
  5627c8:	e5932000 	ldr	r2, [r3]
  5627cc:	e512000c 	ldr	r0, [r2, #-12]
  5627d0:	e2800004 	add	r0, r0, #4	; 0x4
  5627d4:	e0830000 	add	r0, r3, r0
  5627d8:	ebf89118 	bl	386c40 <__aeabi_uwrite8+0x610>
  5627dc:	e59d4004 	ldr	r4, [sp, #4]
  5627e0:	e3540000 	cmp	r4, #0	; 0x0
  5627e4:	0a000007 	beq	562808 <_Z10grabAnyOnev+0x6c>
  5627e8:	e5943000 	ldr	r3, [r4]
  5627ec:	e3a01001 	mov	r1, #1	; 0x1
  5627f0:	e513700c 	ldr	r7, [r3, #-12]
  5627f4:	e0846007 	add	r6, r4, r7
  5627f8:	e2860004 	add	r0, r6, #4	; 0x4
  5627fc:	ebf8911d 	bl	386c78 <__aeabi_uwrite8+0x648>
  562800:	e3500000 	cmp	r0, #0	; 0x0
  562804:	0a000002 	beq	562814 <_Z10grabAnyOnev+0x78>
  562808:	e1a00005 	mov	r0, r5
  56280c:	e28dd00c 	add	sp, sp, #12	; 0xc
  562810:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  562814:	e1a00006 	mov	r0, r6
  562818:	e7943007 	ldr	r3, [r4, r7]
  56281c:	e1a0e00f 	mov	lr, pc
  562820:	e593f008 	ldr	pc, [r3, #8]
  562824:	e7943007 	ldr	r3, [r4, r7]
  562828:	e1a00006 	mov	r0, r6
  56282c:	e1a0e00f 	mov	lr, pc
  562830:	e593f004 	ldr	pc, [r3, #4]
  562834:	eafffff3 	b	562808 <_Z10grabAnyOnev+0x6c>
  562838:	e1a00005 	mov	r0, r5
  56283c:	e3a01001 	mov	r1, #1	; 0x1
  562840:	ebffff85 	bl	56265c <_Z10grabAnyOneb>
  562844:	eaffffe4 	b	5627dc <_Z10grabAnyOnev+0x40>
