/* _ZN16InGameTextLayout12showBribeBoxEii
 * InGameTextLayout::showBribeBox(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11429
 * Address: 0x005be718  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11429
 * Status: analysis listing
 */

005be718 <_ZN16InGameTextLayout12showBribeBoxEii>:
  5be718:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5be71c:	e59f419c 	ldr	r4, [pc, #412]	; 5be8c0 <_ZN16InGameTextLayout12showBribeBoxEii+0x1a8>
  5be720:	e59f819c 	ldr	r8, [pc, #412]	; 5be8c4 <_ZN16InGameTextLayout12showBribeBoxEii+0x1ac>
  5be724:	e1a07002 	mov	r7, r2
  5be728:	e59f2198 	ldr	r2, [pc, #408]	; 5be8c8 <_ZN16InGameTextLayout12showBribeBoxEii+0x1b0>
  5be72c:	e08f4004 	add	r4, pc, r4
  5be730:	e1a0a000 	mov	sl, r0
  5be734:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5be738:	e7940008 	ldr	r0, [r4, r8]
  5be73c:	e24dd060 	sub	sp, sp, #96	; 0x60
  5be740:	e7942002 	ldr	r2, [r4, r2]
  5be744:	e3403001 	movt	r3, #1	; 0x1
  5be748:	e3710001 	cmn	r1, #1	; 0x1
  5be74c:	e5900000 	ldr	r0, [r0]
  5be750:	e5922000 	ldr	r2, [r2]
  5be754:	e58d005c 	str	r0, [sp, #92]
  5be758:	e7926003 	ldr	r6, [r2, r3]
  5be75c:	0a00004a 	beq	5be88c <_ZN16InGameTextLayout12showBribeBoxEii+0x174>
  5be760:	e1a00006 	mov	r0, r6
  5be764:	ebfd9777 	bl	524548 <_ZNK13StringManager9getStringEi>
  5be768:	e1a01000 	mov	r1, r0
  5be76c:	e28d5030 	add	r5, sp, #48	; 0x30
  5be770:	e28d2034 	add	r2, sp, #52	; 0x34
  5be774:	e1a00005 	mov	r0, r5
  5be778:	ebf8da32 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5be77c:	e59d1030 	ldr	r1, [sp, #48]
  5be780:	e511300c 	ldr	r3, [r1, #-12]
  5be784:	e3530000 	cmp	r3, #0	; 0x0
  5be788:	0a00000e 	beq	5be7c8 <_ZN16InGameTextLayout12showBribeBoxEii+0xb0>
  5be78c:	e3570000 	cmp	r7, #0	; 0x0
  5be790:	ba00000c 	blt	5be7c8 <_ZN16InGameTextLayout12showBribeBoxEii+0xb0>
  5be794:	e59f1130 	ldr	r1, [pc, #304]	; 5be8cc <_ZN16InGameTextLayout12showBribeBoxEii+0x1b4>
  5be798:	e1a00005 	mov	r0, r5
  5be79c:	e08f1001 	add	r1, pc, r1
  5be7a0:	ebff5da9 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  5be7a4:	e3a02001 	mov	r2, #1	; 0x1
  5be7a8:	e1a01007 	mov	r1, r7
  5be7ac:	e1a03002 	mov	r3, r2
  5be7b0:	e1a00006 	mov	r0, r6
  5be7b4:	ebfd9812 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  5be7b8:	e1a01000 	mov	r1, r0
  5be7bc:	e1a00005 	mov	r0, r5
  5be7c0:	ebff5da1 	bl	595e4c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEpLEPKc>
  5be7c4:	e59d1030 	ldr	r1, [sp, #48]
  5be7c8:	e28d5004 	add	r5, sp, #4	; 0x4
  5be7cc:	e3a06000 	mov	r6, #0	; 0x0
  5be7d0:	e1a00005 	mov	r0, r5
  5be7d4:	e5cd6004 	strb	r6, [sp, #4]
  5be7d8:	e5cd6005 	strb	r6, [sp, #5]
  5be7dc:	eb116ab2 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be7e0:	eeb27b0c 	fconstd	d7, #44
  5be7e4:	e28d2060 	add	r2, sp, #96	; 0x60
  5be7e8:	e5cd6011 	strb	r6, [sp, #17]
  5be7ec:	e3a09002 	mov	r9, #2	; 0x2
  5be7f0:	e5cd9010 	strb	r9, [sp, #16]
  5be7f4:	e2853010 	add	r3, r5, #16	; 0x10
  5be7f8:	e28d7038 	add	r7, sp, #56	; 0x38
  5be7fc:	ec510b17 	vmov	r0, r1, d7
  5be800:	e16203f8 	strd	r0, [r2, #-56]!
  5be804:	e8920003 	ldm	r2, {r0, r1}
  5be808:	e5cd601c 	strb	r6, [sp, #28]
  5be80c:	e5cd601d 	strb	r6, [sp, #29]
  5be810:	e8830003 	stm	r3, {r0, r1}
  5be814:	e1a00007 	mov	r0, r7
  5be818:	e59a1004 	ldr	r1, [sl, #4]
  5be81c:	eb117ef9 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5be820:	e59f10a8 	ldr	r1, [pc, #168]	; 5be8d0 <_ZN16InGameTextLayout12showBribeBoxEii+0x1b8>
  5be824:	e1a03009 	mov	r3, r9
  5be828:	e1a02005 	mov	r2, r5
  5be82c:	e08f1001 	add	r1, pc, r1
  5be830:	e1a00007 	mov	r0, r7
  5be834:	eb0f70bc 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5be838:	e1a00007 	mov	r0, r7
  5be83c:	eb0f6c69 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5be840:	e2850018 	add	r0, r5, #24	; 0x18
  5be844:	eb11681f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be848:	e285000c 	add	r0, r5, #12	; 0xc
  5be84c:	eb11681d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be850:	e1a00005 	mov	r0, r5
  5be854:	eb11681b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be858:	e59f3074 	ldr	r3, [pc, #116]	; 5be8d4 <_ZN16InGameTextLayout12showBribeBoxEii+0x1bc>
  5be85c:	e59d5030 	ldr	r5, [sp, #48]
  5be860:	e7943003 	ldr	r3, [r4, r3]
  5be864:	e245500c 	sub	r5, r5, #12	; 0xc
  5be868:	e1550003 	cmp	r5, r3
  5be86c:	1a00000a 	bne	5be89c <_ZN16InGameTextLayout12showBribeBoxEii+0x184>
  5be870:	e7943008 	ldr	r3, [r4, r8]
  5be874:	e59d205c 	ldr	r2, [sp, #92]
  5be878:	e5933000 	ldr	r3, [r3]
  5be87c:	e1520003 	cmp	r2, r3
  5be880:	1a000004 	bne	5be898 <_ZN16InGameTextLayout12showBribeBoxEii+0x180>
  5be884:	e28dd060 	add	sp, sp, #96	; 0x60
  5be888:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5be88c:	e59f1044 	ldr	r1, [pc, #68]	; 5be8d8 <_ZN16InGameTextLayout12showBribeBoxEii+0x1c0>
  5be890:	e08f1001 	add	r1, pc, r1
  5be894:	eaffffb4 	b	5be76c <_ZN16InGameTextLayout12showBribeBoxEii+0x54>
  5be898:	ebf6c863 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5be89c:	e2850008 	add	r0, r5, #8	; 0x8
  5be8a0:	e3e01000 	mvn	r1, #0	; 0x0
  5be8a4:	eb1b158d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5be8a8:	e1500006 	cmp	r0, r6
  5be8ac:	caffffef 	bgt	5be870 <_ZN16InGameTextLayout12showBribeBoxEii+0x158>
  5be8b0:	e1a00005 	mov	r0, r5
  5be8b4:	e1a01006 	mov	r1, r6
  5be8b8:	ebf736b0 	bl	38c380 <_Z10CustomFreePvi>
  5be8bc:	eaffffeb 	b	5be870 <_ZN16InGameTextLayout12showBribeBoxEii+0x158>
  5be8c0:	008c6d78 	.word	0x008c6d78
  5be8c4:	00004038 	.word	0x00004038
  5be8c8:	000047e0 	.word	0x000047e0
  5be8cc:	007e7d80 	.word	0x007e7d80
  5be8d0:	0079311c 	.word	0x0079311c
  5be8d4:	000041b8 	.word	0x000041b8
  5be8d8:	007b5c54 	.word	0x007b5c54
