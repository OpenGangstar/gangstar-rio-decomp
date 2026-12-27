/* _ZN14CStreamTexture18updateAlphaTextureEi
 * CStreamTexture::updateAlphaTexture(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11276
 * Address: 0x004787b0  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 11276
 * Status: analysis listing
 */

004787b0 <_ZN14CStreamTexture18updateAlphaTextureEi>:
  4787b0:	e92d4030 	push	{r4, r5, lr}
  4787b4:	e5d030cc 	ldrb	r3, [r0, #204]
  4787b8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4787bc:	e1a04000 	mov	r4, r0
  4787c0:	e3530000 	cmp	r3, #0	; 0x0
  4787c4:	1a000001 	bne	4787d0 <_ZN14CStreamTexture18updateAlphaTextureEi+0x20>
  4787c8:	e28dd00c 	add	sp, sp, #12	; 0xc
  4787cc:	e8bd8030 	pop	{r4, r5, pc}
  4787d0:	e28000a0 	add	r0, r0, #160	; 0xa0
  4787d4:	e594109c 	ldr	r1, [r4, #156]
  4787d8:	eb005008 	bl	48c800 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSEPS3_>
  4787dc:	e594509c 	ldr	r5, [r4, #156]
  4787e0:	e3550000 	cmp	r5, #0	; 0x0
  4787e4:	0a00000d 	beq	478820 <_ZN14CStreamTexture18updateAlphaTextureEi+0x70>
  4787e8:	e59400a0 	ldr	r0, [r4, #160]
  4787ec:	e3500000 	cmp	r0, #0	; 0x0
  4787f0:	e58d0004 	str	r0, [sp, #4]
  4787f4:	0a000001 	beq	478800 <_ZN14CStreamTexture18updateAlphaTextureEi+0x50>
  4787f8:	e2800004 	add	r0, r0, #4	; 0x4
  4787fc:	ebfc436d 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  478800:	e28d4004 	add	r4, sp, #4	; 0x4
  478804:	e1a00005 	mov	r0, r5
  478808:	e1a01004 	mov	r1, r4
  47880c:	e3a02000 	mov	r2, #0	; 0x0
  478810:	eb0b9784 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  478814:	e1a00004 	mov	r0, r4
  478818:	ebfdf063 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  47881c:	eaffffe9 	b	4787c8 <_ZN14CStreamTexture18updateAlphaTextureEi+0x18>
  478820:	e59f0020 	ldr	r0, [pc, #32]	; 478848 <_ZN14CStreamTexture18updateAlphaTextureEi+0x98>
  478824:	e3a010a6 	mov	r1, #166	; 0xa6
  478828:	e59f201c 	ldr	r2, [pc, #28]	; 47884c <_ZN14CStreamTexture18updateAlphaTextureEi+0x9c>
  47882c:	e59f301c 	ldr	r3, [pc, #28]	; 478850 <_ZN14CStreamTexture18updateAlphaTextureEi+0xa0>
  478830:	e08f0000 	add	r0, pc, r0
  478834:	e08f2002 	add	r2, pc, r2
  478838:	e08f3003 	add	r3, pc, r3
  47883c:	ebfbe2cf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  478840:	e594509c 	ldr	r5, [r4, #156]
  478844:	eaffffe7 	b	4787e8 <_ZN14CStreamTexture18updateAlphaTextureEi+0x38>
  478848:	008b1564 	.word	0x008b1564
  47884c:	008c0fcc 	.word	0x008c0fcc
  478850:	008b1598 	.word	0x008b1598
