/* _Z18NativeShopGetItemsRKN7gameswf12FunctionCallE
 * NativeShopGetItems(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2434
 * Address: 0x005a3680  Size: 0x280
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2434
 * Status: analysis listing
 */

005a3680 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE>:
  5a3680:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5a3684:	e590300c 	ldr	r3, [r0, #12]
  5a3688:	e1a05000 	mov	r5, r0
  5a368c:	e5900014 	ldr	r0, [r0, #20]
  5a3690:	e59f4254 	ldr	r4, [pc, #596]	; 5a38ec <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x26c>
  5a3694:	e24dd040 	sub	sp, sp, #64	; 0x40
  5a3698:	e5933000 	ldr	r3, [r3]
  5a369c:	e0800080 	add	r0, r0, r0, lsl #1
  5a36a0:	e08f4004 	add	r4, pc, r4
  5a36a4:	e7d32100 	ldrb	r2, [r3, r0, lsl #2]
  5a36a8:	e0830100 	add	r0, r3, r0, lsl #2
  5a36ac:	e2422003 	sub	r2, r2, #3	; 0x3
  5a36b0:	e6ef2072 	uxtb	r2, r2
  5a36b4:	e3520001 	cmp	r2, #1	; 0x1
  5a36b8:	9a000085 	bls	5a38d4 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x254>
  5a36bc:	e3a06000 	mov	r6, #0	; 0x0
  5a36c0:	e3e01000 	mvn	r1, #0	; 0x0
  5a36c4:	e1a00006 	mov	r0, r6
  5a36c8:	e28d203c 	add	r2, sp, #60	; 0x3c
  5a36cc:	ebfbb882 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  5a36d0:	e5953014 	ldr	r3, [r5, #20]
  5a36d4:	e595100c 	ldr	r1, [r5, #12]
  5a36d8:	e2432001 	sub	r2, r3, #1	; 0x1
  5a36dc:	e2433002 	sub	r3, r3, #2	; 0x2
  5a36e0:	e0822082 	add	r2, r2, r2, lsl #1
  5a36e4:	e0833083 	add	r3, r3, r3, lsl #1
  5a36e8:	e1a02102 	lsl	r2, r2, #2
  5a36ec:	e1a03103 	lsl	r3, r3, #2
  5a36f0:	e58d0034 	str	r0, [sp, #52]
  5a36f4:	e5911000 	ldr	r1, [r1]
  5a36f8:	e0810002 	add	r0, r1, r2
  5a36fc:	e19120d2 	ldrsb	r2, [r1, r2]
  5a3700:	e3520005 	cmp	r2, #5	; 0x5
  5a3704:	e0812003 	add	r2, r1, r3
  5a3708:	e19130d3 	ldrsb	r3, [r1, r3]
  5a370c:	13a07000 	movne	r7, #0	; 0x0
  5a3710:	05907004 	ldreq	r7, [r0, #4]
  5a3714:	e3530005 	cmp	r3, #5	; 0x5
  5a3718:	13a06000 	movne	r6, #0	; 0x0
  5a371c:	05926004 	ldreq	r6, [r2, #4]
  5a3720:	eb1a353e 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a3724:	e59f31c4 	ldr	r3, [pc, #452]	; 5a38f0 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x270>
  5a3728:	e30213c7 	movw	r1, #9159	; 0x23c7
  5a372c:	e7943003 	ldr	r3, [r4, r3]
  5a3730:	e5933000 	ldr	r3, [r3]
  5a3734:	e593267c 	ldr	r2, [r3, #1660]
  5a3738:	e2822001 	add	r2, r2, #1	; 0x1
  5a373c:	eb00459e 	bl	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5a3740:	e59f21ac 	ldr	r2, [pc, #428]	; 5a38f4 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x274>
  5a3744:	e3073afc 	movw	r3, #31484	; 0x7afc
  5a3748:	e3403001 	movt	r3, #1	; 0x1
  5a374c:	e7942002 	ldr	r2, [r4, r2]
  5a3750:	e5922000 	ldr	r2, [r2]
  5a3754:	e7921003 	ldr	r1, [r2, r3]
  5a3758:	e591300c 	ldr	r3, [r1, #12]
  5a375c:	e3730002 	cmn	r3, #2	; 0x2
  5a3760:	0a000034 	beq	5a3838 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x1b8>
  5a3764:	e3730003 	cmn	r3, #3	; 0x3
  5a3768:	0a000032 	beq	5a3838 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x1b8>
  5a376c:	e3530002 	cmp	r3, #2	; 0x2
  5a3770:	ca000047 	bgt	5a3894 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x214>
  5a3774:	e59f317c 	ldr	r3, [pc, #380]	; 5a38f8 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x278>
  5a3778:	e7943003 	ldr	r3, [r4, r3]
  5a377c:	e5933000 	ldr	r3, [r3]
  5a3780:	e3530000 	cmp	r3, #0	; 0x0
  5a3784:	1a000028 	bne	5a382c <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x1ac>
  5a3788:	e301014a 	movw	r0, #4426	; 0x114a
  5a378c:	eb003c2c 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5a3790:	ebf7b49d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a3794:	e5d010c8 	ldrb	r1, [r0, #200]
  5a3798:	e3510000 	cmp	r1, #0	; 0x0
  5a379c:	0a00002b 	beq	5a3850 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x1d0>
  5a37a0:	e5955000 	ldr	r5, [r5]
  5a37a4:	ebf7b5cc 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a37a8:	ebf7b5c5 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a37ac:	e28d4010 	add	r4, sp, #16	; 0x10
  5a37b0:	eb003dc0 	bl	5b2eb8 <_ZN3glf11DynamicCastI14GSCashShopMenu9StateBaseEEPT_PT0_>
  5a37b4:	e1a06000 	mov	r6, r0
  5a37b8:	ebf7b493 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a37bc:	e59070f0 	ldr	r7, [r0, #240]
  5a37c0:	ebf7b491 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a37c4:	e1a01007 	mov	r1, r7
  5a37c8:	e59020f4 	ldr	r2, [r0, #244]
  5a37cc:	e1a00006 	mov	r0, r6
  5a37d0:	ebf86d4e 	bl	3bed10 <_ZN14GSCashShopMenu12GetBestCheatEii>
  5a37d4:	e28d2028 	add	r2, sp, #40	; 0x28
  5a37d8:	e3a01002 	mov	r1, #2	; 0x2
  5a37dc:	e5cd1010 	strb	r1, [sp, #16]
  5a37e0:	e3a01000 	mov	r1, #0	; 0x0
  5a37e4:	e5cd1011 	strb	r1, [sp, #17]
  5a37e8:	e2843004 	add	r3, r4, #4	; 0x4
  5a37ec:	ee060a90 	fmsr	s13, r0
  5a37f0:	eeb87be6 	fsitod	d7, s13
  5a37f4:	ed8d7b0a 	vstr	d7, [sp, #40]
  5a37f8:	e8920003 	ldm	r2, {r0, r1}
  5a37fc:	e8830003 	stm	r3, {r0, r1}
  5a3800:	e1a00005 	mov	r0, r5
  5a3804:	e1a01004 	mov	r1, r4
  5a3808:	eb11d353 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a380c:	e1a00004 	mov	r0, r4
  5a3810:	eb11d42c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a3814:	e59d0034 	ldr	r0, [sp, #52]
  5a3818:	e28d1038 	add	r1, sp, #56	; 0x38
  5a381c:	e240000c 	sub	r0, r0, #12	; 0xc
  5a3820:	ebf9860e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a3824:	e28dd040 	add	sp, sp, #64	; 0x40
  5a3828:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5a382c:	ebf73a19 	bl	372098 <_ZN3glf19AndroidGetWifiStateEv>
  5a3830:	e3500000 	cmp	r0, #0	; 0x0
  5a3834:	1affffd5 	bne	5a3790 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x110>
  5a3838:	e301014b 	movw	r0, #4427	; 0x114b
  5a383c:	eb003c00 	bl	5b2844 <_Z25InAppShopDisplayedMessagei>
  5a3840:	ebf7b471 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a3844:	e5d010c8 	ldrb	r1, [r0, #200]
  5a3848:	e3510000 	cmp	r1, #0	; 0x0
  5a384c:	1affffd3 	bne	5a37a0 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x120>
  5a3850:	eebf7b00 	fconstd	d7, #240
  5a3854:	e28d0028 	add	r0, sp, #40	; 0x28
  5a3858:	e5952000 	ldr	r2, [r5]
  5a385c:	e28d4004 	add	r4, sp, #4	; 0x4
  5a3860:	e5cd1005 	strb	r1, [sp, #5]
  5a3864:	e3a01002 	mov	r1, #2	; 0x2
  5a3868:	e5cd1004 	strb	r1, [sp, #4]
  5a386c:	e2843004 	add	r3, r4, #4	; 0x4
  5a3870:	ed8d7b0a 	vstr	d7, [sp, #40]
  5a3874:	e8900003 	ldm	r0, {r0, r1}
  5a3878:	e8830003 	stm	r3, {r0, r1}
  5a387c:	e1a00002 	mov	r0, r2
  5a3880:	e1a01004 	mov	r1, r4
  5a3884:	eb11d334 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a3888:	e1a00004 	mov	r0, r4
  5a388c:	eb11d40d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a3890:	eaffffdf 	b	5a3814 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x194>
  5a3894:	e28d801c 	add	r8, sp, #28	; 0x1c
  5a3898:	e1a00008 	mov	r0, r8
  5a389c:	ebfe882a 	bl	54594c <_ZN14InGameAppStore11GetAllItemsEv>
  5a38a0:	e1a00007 	mov	r0, r7
  5a38a4:	e1a01008 	mov	r1, r8
  5a38a8:	e28d2034 	add	r2, sp, #52	; 0x34
  5a38ac:	ebffd8e9 	bl	599c58 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a38b0:	e59f3044 	ldr	r3, [pc, #68]	; 5a38fc <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x27c>
  5a38b4:	e1a00008 	mov	r0, r8
  5a38b8:	e7943003 	ldr	r3, [r4, r3]
  5a38bc:	e2833008 	add	r3, r3, #8	; 0x8
  5a38c0:	e58d301c 	str	r3, [sp, #28]
  5a38c4:	eb0d40c0 	bl	8f3bcc <_ZN4glwt12ReferencableD2Ev>
  5a38c8:	e1a00006 	mov	r0, r6
  5a38cc:	ebfffd79 	bl	5a2eb8 <_Z12SetPromotionPN7gameswf8ASObjectE>
  5a38d0:	eaffffae 	b	5a3790 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x110>
  5a38d4:	eb11d10e 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  5a38d8:	e2506000 	subs	r6, r0, #0	; 0x0
  5a38dc:	0affff76 	beq	5a36bc <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x3c>
  5a38e0:	ebf7331f 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5a38e4:	e0861000 	add	r1, r6, r0
  5a38e8:	eaffff75 	b	5a36c4 <_Z18NativeShopGetItemsRKN7gameswf12FunctionCallE+0x44>
  5a38ec:	008e1e04 	.word	0x008e1e04
  5a38f0:	00003748 	.word	0x00003748
  5a38f4:	000047e0 	.word	0x000047e0
  5a38f8:	0000197c 	.word	0x0000197c
  5a38fc:	000044d0 	.word	0x000044d0
