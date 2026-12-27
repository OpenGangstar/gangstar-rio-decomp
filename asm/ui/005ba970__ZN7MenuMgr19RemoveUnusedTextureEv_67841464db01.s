/* _ZN7MenuMgr19RemoveUnusedTextureEv
 * MenuMgr::RemoveUnusedTexture()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17344
 * Address: 0x005ba970  Size: 0x230
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17344
 * Status: analysis listing
 */

005ba970 <_ZN7MenuMgr19RemoveUnusedTextureEv>:
  5ba970:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5ba974:	e5907078 	ldr	r7, [r0, #120]
  5ba978:	e590b074 	ldr	fp, [r0, #116]
  5ba97c:	e24dd024 	sub	sp, sp, #36	; 0x24
  5ba980:	e1a08000 	mov	r8, r0
  5ba984:	e06b6007 	rsb	r6, fp, r7
  5ba988:	e1a06146 	asr	r6, r6, #2
  5ba98c:	e3560000 	cmp	r6, #0	; 0x0
  5ba990:	da00004e 	ble	5baad0 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x160>
  5ba994:	e59f31f8 	ldr	r3, [pc, #504]	; 5bab94 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x224>
  5ba998:	e3a04000 	mov	r4, #0	; 0x0
  5ba99c:	e28da018 	add	sl, sp, #24	; 0x18
  5ba9a0:	e28d9014 	add	r9, sp, #20	; 0x14
  5ba9a4:	e08f3003 	add	r3, pc, r3
  5ba9a8:	e58d3004 	str	r3, [sp, #4]
  5ba9ac:	e59f31e4 	ldr	r3, [pc, #484]	; 5bab98 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x228>
  5ba9b0:	e08f3003 	add	r3, pc, r3
  5ba9b4:	e58d3008 	str	r3, [sp, #8]
  5ba9b8:	e59f31dc 	ldr	r3, [pc, #476]	; 5bab9c <_ZN7MenuMgr19RemoveUnusedTextureEv+0x22c>
  5ba9bc:	e08f3003 	add	r3, pc, r3
  5ba9c0:	e58d300c 	str	r3, [sp, #12]
  5ba9c4:	e28d3010 	add	r3, sp, #16	; 0x10
  5ba9c8:	e58d3000 	str	r3, [sp]
  5ba9cc:	ea000002 	b	5ba9dc <_ZN7MenuMgr19RemoveUnusedTextureEv+0x6c>
  5ba9d0:	e2844001 	add	r4, r4, #1	; 0x1
  5ba9d4:	e1540006 	cmp	r4, r6
  5ba9d8:	aa00003b 	bge	5baacc <_ZN7MenuMgr19RemoveUnusedTextureEv+0x15c>
  5ba9dc:	e79b3104 	ldr	r3, [fp, r4, lsl #2]
  5ba9e0:	e1a05104 	lsl	r5, r4, #2
  5ba9e4:	e08b7005 	add	r7, fp, r5
  5ba9e8:	e3530000 	cmp	r3, #0	; 0x0
  5ba9ec:	0a000061 	beq	5bab78 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x208>
  5ba9f0:	e5933004 	ldr	r3, [r3, #4]
  5ba9f4:	e3530002 	cmp	r3, #2	; 0x2
  5ba9f8:	1afffff4 	bne	5ba9d0 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x60>
  5ba9fc:	e79b0005 	ldr	r0, [fp, r5]
  5baa00:	e2466001 	sub	r6, r6, #1	; 0x1
  5baa04:	e08b5005 	add	r5, fp, r5
  5baa08:	e3500000 	cmp	r0, #0	; 0x0
  5baa0c:	e1a07106 	lsl	r7, r6, #2
  5baa10:	e58d0010 	str	r0, [sp, #16]
  5baa14:	e08bb007 	add	fp, fp, r7
  5baa18:	0a000002 	beq	5baa28 <_ZN7MenuMgr19RemoveUnusedTextureEv+0xb8>
  5baa1c:	e2800004 	add	r0, r0, #4	; 0x4
  5baa20:	e3a01001 	mov	r1, #1	; 0x1
  5baa24:	ebf73085 	bl	386c40 <__aeabi_uwrite8+0x610>
  5baa28:	e59b2000 	ldr	r2, [fp]
  5baa2c:	e3520000 	cmp	r2, #0	; 0x0
  5baa30:	e58d2018 	str	r2, [sp, #24]
  5baa34:	0a000003 	beq	5baa48 <_ZN7MenuMgr19RemoveUnusedTextureEv+0xd8>
  5baa38:	e2820004 	add	r0, r2, #4	; 0x4
  5baa3c:	e3a01001 	mov	r1, #1	; 0x1
  5baa40:	ebf7307e 	bl	386c40 <__aeabi_uwrite8+0x610>
  5baa44:	e59d2018 	ldr	r2, [sp, #24]
  5baa48:	e5953000 	ldr	r3, [r5]
  5baa4c:	e1a0000a 	mov	r0, sl
  5baa50:	e58d3018 	str	r3, [sp, #24]
  5baa54:	e5852000 	str	r2, [r5]
  5baa58:	ebf8e7d3 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5baa5c:	e59d2010 	ldr	r2, [sp, #16]
  5baa60:	e3520000 	cmp	r2, #0	; 0x0
  5baa64:	e58d2014 	str	r2, [sp, #20]
  5baa68:	0a000003 	beq	5baa7c <_ZN7MenuMgr19RemoveUnusedTextureEv+0x10c>
  5baa6c:	e2820004 	add	r0, r2, #4	; 0x4
  5baa70:	e3a01001 	mov	r1, #1	; 0x1
  5baa74:	ebf73071 	bl	386c40 <__aeabi_uwrite8+0x610>
  5baa78:	e59d2014 	ldr	r2, [sp, #20]
  5baa7c:	e59b3000 	ldr	r3, [fp]
  5baa80:	e1a00009 	mov	r0, r9
  5baa84:	e2444001 	sub	r4, r4, #1	; 0x1
  5baa88:	e2844001 	add	r4, r4, #1	; 0x1
  5baa8c:	e58d3014 	str	r3, [sp, #20]
  5baa90:	e58b2000 	str	r2, [fp]
  5baa94:	ebf8e7c4 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5baa98:	e59d0000 	ldr	r0, [sp]
  5baa9c:	ebf8e7c2 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5baaa0:	e5983074 	ldr	r3, [r8, #116]
  5baaa4:	e3a02000 	mov	r2, #0	; 0x0
  5baaa8:	e58d201c 	str	r2, [sp, #28]
  5baaac:	e28d0020 	add	r0, sp, #32	; 0x20
  5baab0:	e7931007 	ldr	r1, [r3, r7]
  5baab4:	e5201004 	str	r1, [r0, #-4]!
  5baab8:	e7832007 	str	r2, [r3, r7]
  5baabc:	ebf8e7ba 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5baac0:	e1540006 	cmp	r4, r6
  5baac4:	e598b074 	ldr	fp, [r8, #116]
  5baac8:	baffffc3 	blt	5ba9dc <_ZN7MenuMgr19RemoveUnusedTextureEv+0x6c>
  5baacc:	e5987078 	ldr	r7, [r8, #120]
  5baad0:	e08bb106 	add	fp, fp, r6, lsl #2
  5baad4:	e15b0007 	cmp	fp, r7
  5baad8:	0a00001f 	beq	5bab5c <_ZN7MenuMgr19RemoveUnusedTextureEv+0x1ec>
  5baadc:	e1a0500b 	mov	r5, fp
  5baae0:	e28d6010 	add	r6, sp, #16	; 0x10
  5baae4:	ea000004 	b	5baafc <_ZN7MenuMgr19RemoveUnusedTextureEv+0x18c>
  5baae8:	e5943000 	ldr	r3, [r4]
  5baaec:	e1a0e00f 	mov	lr, pc
  5baaf0:	e593f004 	ldr	pc, [r3, #4]
  5baaf4:	e1570005 	cmp	r7, r5
  5baaf8:	0a000017 	beq	5bab5c <_ZN7MenuMgr19RemoveUnusedTextureEv+0x1ec>
  5baafc:	e4954004 	ldr	r4, [r5], #4
  5bab00:	e3a01001 	mov	r1, #1	; 0x1
  5bab04:	e3540000 	cmp	r4, #0	; 0x0
  5bab08:	e2840004 	add	r0, r4, #4	; 0x4
  5bab0c:	0afffff8 	beq	5baaf4 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x184>
  5bab10:	ebf73058 	bl	386c78 <__aeabi_uwrite8+0x648>
  5bab14:	e3500000 	cmp	r0, #0	; 0x0
  5bab18:	e1a00004 	mov	r0, r4
  5bab1c:	0afffff1 	beq	5baae8 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x178>
  5bab20:	e5941004 	ldr	r1, [r4, #4]
  5bab24:	e3510001 	cmp	r1, #1	; 0x1
  5bab28:	1afffff1 	bne	5baaf4 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x184>
  5bab2c:	e5943050 	ldr	r3, [r4, #80]
  5bab30:	e3530000 	cmp	r3, #0	; 0x0
  5bab34:	e2830004 	add	r0, r3, #4	; 0x4
  5bab38:	e58d3010 	str	r3, [sp, #16]
  5bab3c:	0a000000 	beq	5bab44 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x1d4>
  5bab40:	ebf7303e 	bl	386c40 <__aeabi_uwrite8+0x610>
  5bab44:	e1a00004 	mov	r0, r4
  5bab48:	eb06937c 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5bab4c:	e1a00006 	mov	r0, r6
  5bab50:	ebf8e795 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5bab54:	e1570005 	cmp	r7, r5
  5bab58:	1affffe7 	bne	5baafc <_ZN7MenuMgr19RemoveUnusedTextureEv+0x18c>
  5bab5c:	e588b078 	str	fp, [r8, #120]
  5bab60:	ebf75a98 	bl	3915c8 <_Z14GetVideoDriverv>
  5bab64:	e5903000 	ldr	r3, [r0]
  5bab68:	e1a0e00f 	mov	lr, pc
  5bab6c:	e593f090 	ldr	pc, [r3, #144]
  5bab70:	e28dd024 	add	sp, sp, #36	; 0x24
  5bab74:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5bab78:	e59d300c 	ldr	r3, [sp, #12]
  5bab7c:	e3a010a6 	mov	r1, #166	; 0xa6
  5bab80:	e99d0005 	ldmib	sp, {r0, r2}
  5bab84:	ebf6d9fd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5bab88:	e5973000 	ldr	r3, [r7]
  5bab8c:	e598b074 	ldr	fp, [r8, #116]
  5bab90:	eaffff96 	b	5ba9f0 <_ZN7MenuMgr19RemoveUnusedTextureEv+0x80>
  5bab94:	0076f3f0 	.word	0x0076f3f0
  5bab98:	00797594 	.word	0x00797594
  5bab9c:	0076f414 	.word	0x0076f414
