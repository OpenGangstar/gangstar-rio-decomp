/* _ZN14CStreamTexture19updateLowResTextureEi
 * CStreamTexture::updateLowResTexture(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16383
 * Address: 0x0047869c  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 16383
 * Status: analysis listing
 */

0047869c <_ZN14CStreamTexture19updateLowResTextureEi>:
  47869c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4786a0:	e5d030cc 	ldrb	r3, [r0, #204]
  4786a4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4786a8:	e1a04000 	mov	r4, r0
  4786ac:	e3530000 	cmp	r3, #0	; 0x0
  4786b0:	e1a05001 	mov	r5, r1
  4786b4:	1a000001 	bne	4786c0 <_ZN14CStreamTexture19updateLowResTextureEi+0x24>
  4786b8:	e28dd00c 	add	sp, sp, #12	; 0xc
  4786bc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4786c0:	e59010a4 	ldr	r1, [r0, #164]
  4786c4:	e2800098 	add	r0, r0, #152	; 0x98
  4786c8:	e0811105 	add	r1, r1, r5, lsl #2
  4786cc:	eb004f3a 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  4786d0:	e5947098 	ldr	r7, [r4, #152]
  4786d4:	e3570000 	cmp	r7, #0	; 0x0
  4786d8:	0a000027 	beq	47877c <_ZN14CStreamTexture19updateLowResTextureEi+0xe0>
  4786dc:	e3550000 	cmp	r5, #0	; 0x0
  4786e0:	e59430a4 	ldr	r3, [r4, #164]
  4786e4:	12452001 	subne	r2, r5, #1	; 0x1
  4786e8:	03a0200c 	moveq	r2, #12	; 0xc
  4786ec:	11a02102 	lslne	r2, r2, #2
  4786f0:	e7930002 	ldr	r0, [r3, r2]
  4786f4:	e3500000 	cmp	r0, #0	; 0x0
  4786f8:	e58d0004 	str	r0, [sp, #4]
  4786fc:	0a000001 	beq	478708 <_ZN14CStreamTexture19updateLowResTextureEi+0x6c>
  478700:	e2800004 	add	r0, r0, #4	; 0x4
  478704:	ebfc43ab 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  478708:	e28d6004 	add	r6, sp, #4	; 0x4
  47870c:	e3a02000 	mov	r2, #0	; 0x0
  478710:	e1a01006 	mov	r1, r6
  478714:	e1a00007 	mov	r0, r7
  478718:	eb0b97c2 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  47871c:	e1a00006 	mov	r0, r6
  478720:	ebfdf0a1 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  478724:	e594609c 	ldr	r6, [r4, #156]
  478728:	e3560000 	cmp	r6, #0	; 0x0
  47872c:	0affffe1 	beq	4786b8 <_ZN14CStreamTexture19updateLowResTextureEi+0x1c>
  478730:	e3550000 	cmp	r5, #0	; 0x0
  478734:	e59430a4 	ldr	r3, [r4, #164]
  478738:	12455001 	subne	r5, r5, #1	; 0x1
  47873c:	03a0500c 	moveq	r5, #12	; 0xc
  478740:	11a05105 	lslne	r5, r5, #2
  478744:	e7930005 	ldr	r0, [r3, r5]
  478748:	e3500000 	cmp	r0, #0	; 0x0
  47874c:	e58d0000 	str	r0, [sp]
  478750:	0a000001 	beq	47875c <_ZN14CStreamTexture19updateLowResTextureEi+0xc0>
  478754:	e2800004 	add	r0, r0, #4	; 0x4
  478758:	ebfc4396 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  47875c:	e1a00006 	mov	r0, r6
  478760:	e1a0100d 	mov	r1, sp
  478764:	e3a02000 	mov	r2, #0	; 0x0
  478768:	e1a0400d 	mov	r4, sp
  47876c:	eb0b97ad 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  478770:	e1a0000d 	mov	r0, sp
  478774:	ebfdf08c 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  478778:	eaffffce 	b	4786b8 <_ZN14CStreamTexture19updateLowResTextureEi+0x1c>
  47877c:	e59f0020 	ldr	r0, [pc, #32]	; 4787a4 <_ZN14CStreamTexture19updateLowResTextureEi+0x108>
  478780:	e3a010a6 	mov	r1, #166	; 0xa6
  478784:	e59f201c 	ldr	r2, [pc, #28]	; 4787a8 <_ZN14CStreamTexture19updateLowResTextureEi+0x10c>
  478788:	e59f301c 	ldr	r3, [pc, #28]	; 4787ac <_ZN14CStreamTexture19updateLowResTextureEi+0x110>
  47878c:	e08f0000 	add	r0, pc, r0
  478790:	e08f2002 	add	r2, pc, r2
  478794:	e08f3003 	add	r3, pc, r3
  478798:	ebfbe2f8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47879c:	e5947098 	ldr	r7, [r4, #152]
  4787a0:	eaffffcd 	b	4786dc <_ZN14CStreamTexture19updateLowResTextureEi+0x40>
  4787a4:	008b1608 	.word	0x008b1608
  4787a8:	008c1070 	.word	0x008c1070
  4787ac:	008b163c 	.word	0x008b163c
