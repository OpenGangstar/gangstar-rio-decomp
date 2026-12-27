/* _ZN15ShopItemManager13GetRentedBoatEv
 * ShopItemManager::GetRentedBoat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30544
 * Address: 0x003e979c  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30544
 * Status: analysis listing
 */

003e979c <_ZN15ShopItemManager13GetRentedBoatEv>:
  3e979c:	e59f31f8 	ldr	r3, [pc, #504]	; 3e999c <_ZN15ShopItemManager13GetRentedBoatEv+0x200>
  3e97a0:	e59f21f8 	ldr	r2, [pc, #504]	; 3e99a0 <_ZN15ShopItemManager13GetRentedBoatEv+0x204>
  3e97a4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e97a8:	e1a08000 	mov	r8, r0
  3e97ac:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3e97b0:	e59fa1ec 	ldr	sl, [pc, #492]	; 3e99a4 <_ZN15ShopItemManager13GetRentedBoatEv+0x208>
  3e97b4:	e58d2000 	str	r2, [sp]
  3e97b8:	e08fa00a 	add	sl, pc, sl
  3e97bc:	e590403c 	ldr	r4, [r0, #60]
  3e97c0:	e1a0900a 	mov	r9, sl
  3e97c4:	e58d3004 	str	r3, [sp, #4]
  3e97c8:	e5983040 	ldr	r3, [r8, #64]
  3e97cc:	e1530004 	cmp	r3, r4
  3e97d0:	0a000026 	beq	3e9870 <_ZN15ShopItemManager13GetRentedBoatEv+0xd4>
  3e97d4:	e5945038 	ldr	r5, [r4, #56]
  3e97d8:	e245700c 	sub	r7, r5, #12	; 0xc
  3e97dc:	e5973008 	ldr	r3, [r7, #8]
  3e97e0:	e3530000 	cmp	r3, #0	; 0x0
  3e97e4:	ba000024 	blt	3e987c <_ZN15ShopItemManager13GetRentedBoatEv+0xe0>
  3e97e8:	e59d2000 	ldr	r2, [sp]
  3e97ec:	e7995002 	ldr	r5, [r9, r2]
  3e97f0:	e1570005 	cmp	r7, r5
  3e97f4:	1a000058 	bne	3e995c <_ZN15ShopItemManager13GetRentedBoatEv+0x1c0>
  3e97f8:	e287a00c 	add	sl, r7, #12	; 0xc
  3e97fc:	e598304c 	ldr	r3, [r8, #76]
  3e9800:	e1a0000a 	mov	r0, sl
  3e9804:	e51a700c 	ldr	r7, [sl, #-12]
  3e9808:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3e980c:	e1a01003 	mov	r1, r3
  3e9810:	e513600c 	ldr	r6, [r3, #-12]
  3e9814:	e1560007 	cmp	r6, r7
  3e9818:	31a02006 	movcc	r2, r6
  3e981c:	21a02007 	movcs	r2, r7
  3e9820:	ebfe1d3b 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e9824:	e250b000 	subs	fp, r0, #0	; 0x0
  3e9828:	0066b007 	rsbeq	fp, r6, r7
  3e982c:	e155000a 	cmp	r5, sl
  3e9830:	1a00004d 	bne	3e996c <_ZN15ShopItemManager13GetRentedBoatEv+0x1d0>
  3e9834:	e35b0000 	cmp	fp, #0	; 0x0
  3e9838:	1a000008 	bne	3e9860 <_ZN15ShopItemManager13GetRentedBoatEv+0xc4>
  3e983c:	e59d3004 	ldr	r3, [sp, #4]
  3e9840:	e1a00004 	mov	r0, r4
  3e9844:	e7992003 	ldr	r2, [r9, r3]
  3e9848:	e5943000 	ldr	r3, [r4]
  3e984c:	e5921000 	ldr	r1, [r2]
  3e9850:	e1a0e00f 	mov	lr, pc
  3e9854:	e593f018 	ldr	pc, [r3, #24]
  3e9858:	e3500000 	cmp	r0, #0	; 0x0
  3e985c:	1a000038 	bne	3e9944 <_ZN15ShopItemManager13GetRentedBoatEv+0x1a8>
  3e9860:	e5983040 	ldr	r3, [r8, #64]
  3e9864:	e284403c 	add	r4, r4, #60	; 0x3c
  3e9868:	e1530004 	cmp	r3, r4
  3e986c:	1affffd8 	bne	3e97d4 <_ZN15ShopItemManager13GetRentedBoatEv+0x38>
  3e9870:	e3a00000 	mov	r0, #0	; 0x0
  3e9874:	e28dd00c 	add	sp, sp, #12	; 0xc
  3e9878:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e987c:	e515a00c 	ldr	sl, [r5, #-12]
  3e9880:	e5973004 	ldr	r3, [r7, #4]
  3e9884:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  3e9888:	8a000040 	bhi	3e9990 <_ZN15ShopItemManager13GetRentedBoatEv+0x1f4>
  3e988c:	e15a0003 	cmp	sl, r3
  3e9890:	9a000002 	bls	3e98a0 <_ZN15ShopItemManager13GetRentedBoatEv+0x104>
  3e9894:	e1a02083 	lsl	r2, r3, #1
  3e9898:	e15a0002 	cmp	sl, r2
  3e989c:	31a0a002 	movcc	sl, r2
  3e98a0:	e28a201d 	add	r2, sl, #29	; 0x1d
  3e98a4:	e28a000d 	add	r0, sl, #13	; 0xd
  3e98a8:	e3520a01 	cmp	r2, #4096	; 0x1000
  3e98ac:	93a01000 	movls	r1, #0	; 0x0
  3e98b0:	83a01001 	movhi	r1, #1	; 0x1
  3e98b4:	e153000a 	cmp	r3, sl
  3e98b8:	23a01000 	movcs	r1, #0	; 0x0
  3e98bc:	e3510000 	cmp	r1, #0	; 0x0
  3e98c0:	0a000007 	beq	3e98e4 <_ZN15ShopItemManager13GetRentedBoatEv+0x148>
  3e98c4:	e1a02a02 	lsl	r2, r2, #20
  3e98c8:	e28aaa01 	add	sl, sl, #4096	; 0x1000
  3e98cc:	e1a02a22 	lsr	r2, r2, #20
  3e98d0:	e062200a 	rsb	r2, r2, sl
  3e98d4:	e3e0a10f 	mvn	sl, #-1073741821	; 0xc0000003
  3e98d8:	e152000a 	cmp	r2, sl
  3e98dc:	31a0a002 	movcc	sl, r2
  3e98e0:	e28a000d 	add	r0, sl, #13	; 0xd
  3e98e4:	ebfe8a9f 	bl	38c368 <_Z11CustomAllocj>
  3e98e8:	e3a03000 	mov	r3, #0	; 0x0
  3e98ec:	e580a004 	str	sl, [r0, #4]
  3e98f0:	e1a06000 	mov	r6, r0
  3e98f4:	e5803008 	str	r3, [r0, #8]
  3e98f8:	e515200c 	ldr	r2, [r5, #-12]
  3e98fc:	e1520003 	cmp	r2, r3
  3e9900:	0280a00c 	addeq	sl, r0, #12	; 0xc
  3e9904:	1a000006 	bne	3e9924 <_ZN15ShopItemManager13GetRentedBoatEv+0x188>
  3e9908:	e59d2000 	ldr	r2, [sp]
  3e990c:	e5863000 	str	r3, [r6]
  3e9910:	e7995002 	ldr	r5, [r9, r2]
  3e9914:	e3a02000 	mov	r2, #0	; 0x0
  3e9918:	e5862008 	str	r2, [r6, #8]
  3e991c:	e7ca2003 	strb	r2, [sl, r3]
  3e9920:	eaffffb5 	b	3e97fc <_ZN15ShopItemManager13GetRentedBoatEv+0x60>
  3e9924:	e3520001 	cmp	r2, #1	; 0x1
  3e9928:	e280a00c 	add	sl, r0, #12	; 0xc
  3e992c:	e287100c 	add	r1, r7, #12	; 0xc
  3e9930:	0a000005 	beq	3e994c <_ZN15ShopItemManager13GetRentedBoatEv+0x1b0>
  3e9934:	e1a0000a 	mov	r0, sl
  3e9938:	ebfe1d9d 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3e993c:	e515300c 	ldr	r3, [r5, #-12]
  3e9940:	eafffff0 	b	3e9908 <_ZN15ShopItemManager13GetRentedBoatEv+0x16c>
  3e9944:	e1a00004 	mov	r0, r4
  3e9948:	eaffffc9 	b	3e9874 <_ZN15ShopItemManager13GetRentedBoatEv+0xd8>
  3e994c:	e5d7300c 	ldrb	r3, [r7, #12]
  3e9950:	e5c0300c 	strb	r3, [r0, #12]
  3e9954:	e515300c 	ldr	r3, [r5, #-12]
  3e9958:	eaffffea 	b	3e9908 <_ZN15ShopItemManager13GetRentedBoatEv+0x16c>
  3e995c:	e2870008 	add	r0, r7, #8	; 0x8
  3e9960:	e3a01001 	mov	r1, #1	; 0x1
  3e9964:	eb2269a6 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3e9968:	eaffffa2 	b	3e97f8 <_ZN15ShopItemManager13GetRentedBoatEv+0x5c>
  3e996c:	e28a0008 	add	r0, sl, #8	; 0x8
  3e9970:	e3e01000 	mvn	r1, #0	; 0x0
  3e9974:	eb226959 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e9978:	e3500000 	cmp	r0, #0	; 0x0
  3e997c:	caffffac 	bgt	3e9834 <_ZN15ShopItemManager13GetRentedBoatEv+0x98>
  3e9980:	e1a0000a 	mov	r0, sl
  3e9984:	e3a01000 	mov	r1, #0	; 0x0
  3e9988:	ebfe8a7c 	bl	38c380 <_Z10CustomFreePvi>
  3e998c:	eaffffa8 	b	3e9834 <_ZN15ShopItemManager13GetRentedBoatEv+0x98>
  3e9990:	e59f0010 	ldr	r0, [pc, #16]	; 3e99a8 <_ZN15ShopItemManager13GetRentedBoatEv+0x20c>
  3e9994:	e08f0000 	add	r0, pc, r0
  3e9998:	eb213ee4 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3e999c:	00003748 	.word	0x00003748
  3e99a0:	000041b8 	.word	0x000041b8
  3e99a4:	00a9bcec 	.word	0x00a9bcec
  3e99a8:	00944948 	.word	0x00944948
