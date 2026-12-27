/* _ZN15ShopItemManager12GetRentedCarEv
 * ShopItemManager::GetRentedCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11938
 * Address: 0x003e958c  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11938
 * Status: analysis listing
 */

003e958c <_ZN15ShopItemManager12GetRentedCarEv>:
  3e958c:	e59f31f8 	ldr	r3, [pc, #504]	; 3e978c <_ZN15ShopItemManager12GetRentedCarEv+0x200>
  3e9590:	e59f21f8 	ldr	r2, [pc, #504]	; 3e9790 <_ZN15ShopItemManager12GetRentedCarEv+0x204>
  3e9594:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e9598:	e1a08000 	mov	r8, r0
  3e959c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3e95a0:	e59fa1ec 	ldr	sl, [pc, #492]	; 3e9794 <_ZN15ShopItemManager12GetRentedCarEv+0x208>
  3e95a4:	e58d2000 	str	r2, [sp]
  3e95a8:	e08fa00a 	add	sl, pc, sl
  3e95ac:	e590403c 	ldr	r4, [r0, #60]
  3e95b0:	e1a0900a 	mov	r9, sl
  3e95b4:	e58d3004 	str	r3, [sp, #4]
  3e95b8:	e5983040 	ldr	r3, [r8, #64]
  3e95bc:	e1530004 	cmp	r3, r4
  3e95c0:	0a000026 	beq	3e9660 <_ZN15ShopItemManager12GetRentedCarEv+0xd4>
  3e95c4:	e5945038 	ldr	r5, [r4, #56]
  3e95c8:	e245700c 	sub	r7, r5, #12	; 0xc
  3e95cc:	e5973008 	ldr	r3, [r7, #8]
  3e95d0:	e3530000 	cmp	r3, #0	; 0x0
  3e95d4:	ba000024 	blt	3e966c <_ZN15ShopItemManager12GetRentedCarEv+0xe0>
  3e95d8:	e59d2000 	ldr	r2, [sp]
  3e95dc:	e7995002 	ldr	r5, [r9, r2]
  3e95e0:	e1570005 	cmp	r7, r5
  3e95e4:	1a000058 	bne	3e974c <_ZN15ShopItemManager12GetRentedCarEv+0x1c0>
  3e95e8:	e287a00c 	add	sl, r7, #12	; 0xc
  3e95ec:	e5983050 	ldr	r3, [r8, #80]
  3e95f0:	e1a0000a 	mov	r0, sl
  3e95f4:	e51a700c 	ldr	r7, [sl, #-12]
  3e95f8:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3e95fc:	e1a01003 	mov	r1, r3
  3e9600:	e513600c 	ldr	r6, [r3, #-12]
  3e9604:	e1560007 	cmp	r6, r7
  3e9608:	31a02006 	movcc	r2, r6
  3e960c:	21a02007 	movcs	r2, r7
  3e9610:	ebfe1dbf 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e9614:	e250b000 	subs	fp, r0, #0	; 0x0
  3e9618:	0066b007 	rsbeq	fp, r6, r7
  3e961c:	e155000a 	cmp	r5, sl
  3e9620:	1a00004d 	bne	3e975c <_ZN15ShopItemManager12GetRentedCarEv+0x1d0>
  3e9624:	e35b0000 	cmp	fp, #0	; 0x0
  3e9628:	1a000008 	bne	3e9650 <_ZN15ShopItemManager12GetRentedCarEv+0xc4>
  3e962c:	e59d3004 	ldr	r3, [sp, #4]
  3e9630:	e1a00004 	mov	r0, r4
  3e9634:	e7992003 	ldr	r2, [r9, r3]
  3e9638:	e5943000 	ldr	r3, [r4]
  3e963c:	e5921000 	ldr	r1, [r2]
  3e9640:	e1a0e00f 	mov	lr, pc
  3e9644:	e593f018 	ldr	pc, [r3, #24]
  3e9648:	e3500000 	cmp	r0, #0	; 0x0
  3e964c:	1a000038 	bne	3e9734 <_ZN15ShopItemManager12GetRentedCarEv+0x1a8>
  3e9650:	e5983040 	ldr	r3, [r8, #64]
  3e9654:	e284403c 	add	r4, r4, #60	; 0x3c
  3e9658:	e1530004 	cmp	r3, r4
  3e965c:	1affffd8 	bne	3e95c4 <_ZN15ShopItemManager12GetRentedCarEv+0x38>
  3e9660:	e3a00000 	mov	r0, #0	; 0x0
  3e9664:	e28dd00c 	add	sp, sp, #12	; 0xc
  3e9668:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e966c:	e515a00c 	ldr	sl, [r5, #-12]
  3e9670:	e5973004 	ldr	r3, [r7, #4]
  3e9674:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  3e9678:	8a000040 	bhi	3e9780 <_ZN15ShopItemManager12GetRentedCarEv+0x1f4>
  3e967c:	e15a0003 	cmp	sl, r3
  3e9680:	9a000002 	bls	3e9690 <_ZN15ShopItemManager12GetRentedCarEv+0x104>
  3e9684:	e1a02083 	lsl	r2, r3, #1
  3e9688:	e15a0002 	cmp	sl, r2
  3e968c:	31a0a002 	movcc	sl, r2
  3e9690:	e28a201d 	add	r2, sl, #29	; 0x1d
  3e9694:	e28a000d 	add	r0, sl, #13	; 0xd
  3e9698:	e3520a01 	cmp	r2, #4096	; 0x1000
  3e969c:	93a01000 	movls	r1, #0	; 0x0
  3e96a0:	83a01001 	movhi	r1, #1	; 0x1
  3e96a4:	e153000a 	cmp	r3, sl
  3e96a8:	23a01000 	movcs	r1, #0	; 0x0
  3e96ac:	e3510000 	cmp	r1, #0	; 0x0
  3e96b0:	0a000007 	beq	3e96d4 <_ZN15ShopItemManager12GetRentedCarEv+0x148>
  3e96b4:	e1a02a02 	lsl	r2, r2, #20
  3e96b8:	e28aaa01 	add	sl, sl, #4096	; 0x1000
  3e96bc:	e1a02a22 	lsr	r2, r2, #20
  3e96c0:	e062200a 	rsb	r2, r2, sl
  3e96c4:	e3e0a10f 	mvn	sl, #-1073741821	; 0xc0000003
  3e96c8:	e152000a 	cmp	r2, sl
  3e96cc:	31a0a002 	movcc	sl, r2
  3e96d0:	e28a000d 	add	r0, sl, #13	; 0xd
  3e96d4:	ebfe8b23 	bl	38c368 <_Z11CustomAllocj>
  3e96d8:	e3a03000 	mov	r3, #0	; 0x0
  3e96dc:	e580a004 	str	sl, [r0, #4]
  3e96e0:	e1a06000 	mov	r6, r0
  3e96e4:	e5803008 	str	r3, [r0, #8]
  3e96e8:	e515200c 	ldr	r2, [r5, #-12]
  3e96ec:	e1520003 	cmp	r2, r3
  3e96f0:	0280a00c 	addeq	sl, r0, #12	; 0xc
  3e96f4:	1a000006 	bne	3e9714 <_ZN15ShopItemManager12GetRentedCarEv+0x188>
  3e96f8:	e59d2000 	ldr	r2, [sp]
  3e96fc:	e5863000 	str	r3, [r6]
  3e9700:	e7995002 	ldr	r5, [r9, r2]
  3e9704:	e3a02000 	mov	r2, #0	; 0x0
  3e9708:	e5862008 	str	r2, [r6, #8]
  3e970c:	e7ca2003 	strb	r2, [sl, r3]
  3e9710:	eaffffb5 	b	3e95ec <_ZN15ShopItemManager12GetRentedCarEv+0x60>
  3e9714:	e3520001 	cmp	r2, #1	; 0x1
  3e9718:	e280a00c 	add	sl, r0, #12	; 0xc
  3e971c:	e287100c 	add	r1, r7, #12	; 0xc
  3e9720:	0a000005 	beq	3e973c <_ZN15ShopItemManager12GetRentedCarEv+0x1b0>
  3e9724:	e1a0000a 	mov	r0, sl
  3e9728:	ebfe1e21 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3e972c:	e515300c 	ldr	r3, [r5, #-12]
  3e9730:	eafffff0 	b	3e96f8 <_ZN15ShopItemManager12GetRentedCarEv+0x16c>
  3e9734:	e1a00004 	mov	r0, r4
  3e9738:	eaffffc9 	b	3e9664 <_ZN15ShopItemManager12GetRentedCarEv+0xd8>
  3e973c:	e5d7300c 	ldrb	r3, [r7, #12]
  3e9740:	e5c0300c 	strb	r3, [r0, #12]
  3e9744:	e515300c 	ldr	r3, [r5, #-12]
  3e9748:	eaffffea 	b	3e96f8 <_ZN15ShopItemManager12GetRentedCarEv+0x16c>
  3e974c:	e2870008 	add	r0, r7, #8	; 0x8
  3e9750:	e3a01001 	mov	r1, #1	; 0x1
  3e9754:	eb226a2a 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3e9758:	eaffffa2 	b	3e95e8 <_ZN15ShopItemManager12GetRentedCarEv+0x5c>
  3e975c:	e28a0008 	add	r0, sl, #8	; 0x8
  3e9760:	e3e01000 	mvn	r1, #0	; 0x0
  3e9764:	eb2269dd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e9768:	e3500000 	cmp	r0, #0	; 0x0
  3e976c:	caffffac 	bgt	3e9624 <_ZN15ShopItemManager12GetRentedCarEv+0x98>
  3e9770:	e1a0000a 	mov	r0, sl
  3e9774:	e3a01000 	mov	r1, #0	; 0x0
  3e9778:	ebfe8b00 	bl	38c380 <_Z10CustomFreePvi>
  3e977c:	eaffffa8 	b	3e9624 <_ZN15ShopItemManager12GetRentedCarEv+0x98>
  3e9780:	e59f0010 	ldr	r0, [pc, #16]	; 3e9798 <_ZN15ShopItemManager12GetRentedCarEv+0x20c>
  3e9784:	e08f0000 	add	r0, pc, r0
  3e9788:	eb213f68 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3e978c:	00003748 	.word	0x00003748
  3e9790:	000041b8 	.word	0x000041b8
  3e9794:	00a9befc 	.word	0x00a9befc
  3e9798:	00944b58 	.word	0x00944b58
