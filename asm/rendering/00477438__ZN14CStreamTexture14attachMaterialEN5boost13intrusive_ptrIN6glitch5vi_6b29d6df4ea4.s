/* _ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh
 * CStreamTexture::attachMaterial(boost::intrusive_ptr<glitch::video::CMaterial>, unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19936
 * Address: 0x00477438  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 19936
 * Status: analysis listing
 */

00477438 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh>:
  477438:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  47743c:	e1a07001 	mov	r7, r1
  477440:	e2808048 	add	r8, r0, #72	; 0x48
  477444:	e24dd00c 	sub	sp, sp, #12	; 0xc
  477448:	e1a04000 	mov	r4, r0
  47744c:	e1a00008 	mov	r0, r8
  477450:	e1a06002 	mov	r6, r2
  477454:	eb120f7a 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  477458:	e597a000 	ldr	sl, [r7]
  47745c:	e35a0000 	cmp	sl, #0	; 0x0
  477460:	e1a0500a 	mov	r5, sl
  477464:	0a000008 	beq	47748c <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x54>
  477468:	e1a0000a 	mov	r0, sl
  47746c:	e3a01001 	mov	r1, #1	; 0x1
  477470:	ebfc3df2 	bl	386c40 <__aeabi_uwrite8+0x610>
  477474:	e1a0000a 	mov	r0, sl
  477478:	e3a01001 	mov	r1, #1	; 0x1
  47747c:	ebfc3def 	bl	386c40 <__aeabi_uwrite8+0x610>
  477480:	e1a0000a 	mov	r0, sl
  477484:	ebfe9e26 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  477488:	e597a000 	ldr	sl, [r7]
  47748c:	e25a0000 	subs	r0, sl, #0	; 0x0
  477490:	e3a03000 	mov	r3, #0	; 0x0
  477494:	e58d3004 	str	r3, [sp, #4]
  477498:	0a00002f 	beq	47755c <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x124>
  47749c:	e28d7004 	add	r7, sp, #4	; 0x4
  4774a0:	e1a01006 	mov	r1, r6
  4774a4:	e1a03007 	mov	r3, r7
  4774a8:	e3a02000 	mov	r2, #0	; 0x0
  4774ac:	eb0c3bab 	bl	786360 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  4774b0:	e5b430b0 	ldr	r3, [r4, #176]!
  4774b4:	e1530004 	cmp	r3, r4
  4774b8:	1a000003 	bne	4774cc <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x94>
  4774bc:	ea000008 	b	4774e4 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xac>
  4774c0:	e5933000 	ldr	r3, [r3]
  4774c4:	e1540003 	cmp	r4, r3
  4774c8:	0a000011 	beq	477514 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xdc>
  4774cc:	e5932008 	ldr	r2, [r3, #8]
  4774d0:	e1550002 	cmp	r5, r2
  4774d4:	1afffff9 	bne	4774c0 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x88>
  4774d8:	e5d3200c 	ldrb	r2, [r3, #12]
  4774dc:	e1520006 	cmp	r2, r6
  4774e0:	1afffff6 	bne	4774c0 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x88>
  4774e4:	e1540003 	cmp	r4, r3
  4774e8:	0a00000c 	beq	477520 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xe8>
  4774ec:	e1a00007 	mov	r0, r7
  4774f0:	ebfdf52d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  4774f4:	e3550000 	cmp	r5, #0	; 0x0
  4774f8:	0a000001 	beq	477504 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xcc>
  4774fc:	e1a00005 	mov	r0, r5
  477500:	ebfe9e07 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  477504:	e1a00008 	mov	r0, r8
  477508:	eb120f55 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  47750c:	e28dd00c 	add	sp, sp, #12	; 0xc
  477510:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  477514:	e1a03004 	mov	r3, r4
  477518:	e1540003 	cmp	r4, r3
  47751c:	1afffff2 	bne	4774ec <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xb4>
  477520:	e3a00010 	mov	r0, #16	; 0x10
  477524:	ebfc544c 	bl	38c65c <_Znwj>
  477528:	e3700008 	cmn	r0, #8	; 0x8
  47752c:	e1a0a000 	mov	sl, r0
  477530:	0a000005 	beq	47754c <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x114>
  477534:	e3550000 	cmp	r5, #0	; 0x0
  477538:	e5805008 	str	r5, [r0, #8]
  47753c:	0a000001 	beq	477548 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x110>
  477540:	e1a00005 	mov	r0, r5
  477544:	ebfc481b 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  477548:	e5ca600c 	strb	r6, [sl, #12]
  47754c:	e1a0000a 	mov	r0, sl
  477550:	e1a01004 	mov	r1, r4
  477554:	eb1f0fb1 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  477558:	eaffffe3 	b	4774ec <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0xb4>
  47755c:	e59f0020 	ldr	r0, [pc, #32]	; 477584 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x14c>
  477560:	e3a010a6 	mov	r1, #166	; 0xa6
  477564:	e59f201c 	ldr	r2, [pc, #28]	; 477588 <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x150>
  477568:	e59f301c 	ldr	r3, [pc, #28]	; 47758c <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x154>
  47756c:	e08f0000 	add	r0, pc, r0
  477570:	e08f2002 	add	r2, pc, r2
  477574:	e08f3003 	add	r3, pc, r3
  477578:	ebfbe780 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47757c:	e5970000 	ldr	r0, [r7]
  477580:	eaffffc5 	b	47749c <_ZN14CStreamTexture14attachMaterialEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEh+0x64>
  477584:	008b2828 	.word	0x008b2828
  477588:	008c21c4 	.word	0x008c21c4
  47758c:	008b285c 	.word	0x008b285c
