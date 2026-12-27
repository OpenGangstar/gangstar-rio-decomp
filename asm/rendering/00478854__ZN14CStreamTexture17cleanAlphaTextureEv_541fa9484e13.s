/* _ZN14CStreamTexture17cleanAlphaTextureEv
 * CStreamTexture::cleanAlphaTexture()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7756
 * Address: 0x00478854  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 7756
 * Status: analysis listing
 */

00478854 <_ZN14CStreamTexture17cleanAlphaTextureEv>:
  478854:	e92d4030 	push	{r4, r5, lr}
  478858:	e5d03094 	ldrb	r3, [r0, #148]
  47885c:	e59020a4 	ldr	r2, [r0, #164]
  478860:	e1a04000 	mov	r4, r0
  478864:	e3530000 	cmp	r3, #0	; 0x0
  478868:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47886c:	12433001 	subne	r3, r3, #1	; 0x1
  478870:	03a0300c 	moveq	r3, #12	; 0xc
  478874:	11a03103 	lslne	r3, r3, #2
  478878:	e7920003 	ldr	r0, [r2, r3]
  47887c:	e3500000 	cmp	r0, #0	; 0x0
  478880:	e58d0000 	str	r0, [sp]
  478884:	01a02000 	moveq	r2, r0
  478888:	0a000003 	beq	47889c <_ZN14CStreamTexture17cleanAlphaTextureEv+0x48>
  47888c:	e2800004 	add	r0, r0, #4	; 0x4
  478890:	e3a01001 	mov	r1, #1	; 0x1
  478894:	ebfc38e9 	bl	386c40 <__aeabi_uwrite8+0x610>
  478898:	e59d2000 	ldr	r2, [sp]
  47889c:	e59430a0 	ldr	r3, [r4, #160]
  4788a0:	e28d0008 	add	r0, sp, #8	; 0x8
  4788a4:	e58420a0 	str	r2, [r4, #160]
  4788a8:	e5203008 	str	r3, [r0, #-8]!
  4788ac:	e1a0000d 	mov	r0, sp
  4788b0:	ebfdf03d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  4788b4:	e594509c 	ldr	r5, [r4, #156]
  4788b8:	e3550000 	cmp	r5, #0	; 0x0
  4788bc:	0a00000f 	beq	478900 <_ZN14CStreamTexture17cleanAlphaTextureEv+0xac>
  4788c0:	e59400a0 	ldr	r0, [r4, #160]
  4788c4:	e3500000 	cmp	r0, #0	; 0x0
  4788c8:	e58d0004 	str	r0, [sp, #4]
  4788cc:	0a000002 	beq	4788dc <_ZN14CStreamTexture17cleanAlphaTextureEv+0x88>
  4788d0:	e2800004 	add	r0, r0, #4	; 0x4
  4788d4:	e3a01001 	mov	r1, #1	; 0x1
  4788d8:	ebfc38d8 	bl	386c40 <__aeabi_uwrite8+0x610>
  4788dc:	e28d4004 	add	r4, sp, #4	; 0x4
  4788e0:	e1a00005 	mov	r0, r5
  4788e4:	e1a01004 	mov	r1, r4
  4788e8:	e3a02000 	mov	r2, #0	; 0x0
  4788ec:	eb0b974d 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  4788f0:	e1a00004 	mov	r0, r4
  4788f4:	ebfdf02c 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  4788f8:	e28dd00c 	add	sp, sp, #12	; 0xc
  4788fc:	e8bd8030 	pop	{r4, r5, pc}
  478900:	e59f0020 	ldr	r0, [pc, #32]	; 478928 <_ZN14CStreamTexture17cleanAlphaTextureEv+0xd4>
  478904:	e3a010a6 	mov	r1, #166	; 0xa6
  478908:	e59f201c 	ldr	r2, [pc, #28]	; 47892c <_ZN14CStreamTexture17cleanAlphaTextureEv+0xd8>
  47890c:	e59f301c 	ldr	r3, [pc, #28]	; 478930 <_ZN14CStreamTexture17cleanAlphaTextureEv+0xdc>
  478910:	e08f0000 	add	r0, pc, r0
  478914:	e08f2002 	add	r2, pc, r2
  478918:	e08f3003 	add	r3, pc, r3
  47891c:	ebfbe297 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  478920:	e594509c 	ldr	r5, [r4, #156]
  478924:	eaffffe5 	b	4788c0 <_ZN14CStreamTexture17cleanAlphaTextureEv+0x6c>
  478928:	008b1484 	.word	0x008b1484
  47892c:	008c0eec 	.word	0x008c0eec
  478930:	008b14b8 	.word	0x008b14b8
