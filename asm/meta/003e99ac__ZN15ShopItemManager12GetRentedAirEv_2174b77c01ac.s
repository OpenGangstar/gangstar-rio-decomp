/* _ZN15ShopItemManager12GetRentedAirEv
 * ShopItemManager::GetRentedAir()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10370
 * Address: 0x003e99ac  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10370
 * Status: analysis listing
 */

003e99ac <_ZN15ShopItemManager12GetRentedAirEv>:
  3e99ac:	e59f31f8 	ldr	r3, [pc, #504]	; 3e9bac <_ZN15ShopItemManager12GetRentedAirEv+0x200>
  3e99b0:	e59f21f8 	ldr	r2, [pc, #504]	; 3e9bb0 <_ZN15ShopItemManager12GetRentedAirEv+0x204>
  3e99b4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e99b8:	e1a08000 	mov	r8, r0
  3e99bc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3e99c0:	e59fa1ec 	ldr	sl, [pc, #492]	; 3e9bb4 <_ZN15ShopItemManager12GetRentedAirEv+0x208>
  3e99c4:	e58d2000 	str	r2, [sp]
  3e99c8:	e08fa00a 	add	sl, pc, sl
  3e99cc:	e590403c 	ldr	r4, [r0, #60]
  3e99d0:	e1a0900a 	mov	r9, sl
  3e99d4:	e58d3004 	str	r3, [sp, #4]
  3e99d8:	e5983040 	ldr	r3, [r8, #64]
  3e99dc:	e1530004 	cmp	r3, r4
  3e99e0:	0a000026 	beq	3e9a80 <_ZN15ShopItemManager12GetRentedAirEv+0xd4>
  3e99e4:	e5945038 	ldr	r5, [r4, #56]
  3e99e8:	e245700c 	sub	r7, r5, #12	; 0xc
  3e99ec:	e5973008 	ldr	r3, [r7, #8]
  3e99f0:	e3530000 	cmp	r3, #0	; 0x0
  3e99f4:	ba000024 	blt	3e9a8c <_ZN15ShopItemManager12GetRentedAirEv+0xe0>
  3e99f8:	e59d2000 	ldr	r2, [sp]
  3e99fc:	e7995002 	ldr	r5, [r9, r2]
  3e9a00:	e1570005 	cmp	r7, r5
  3e9a04:	1a000058 	bne	3e9b6c <_ZN15ShopItemManager12GetRentedAirEv+0x1c0>
  3e9a08:	e287a00c 	add	sl, r7, #12	; 0xc
  3e9a0c:	e5983048 	ldr	r3, [r8, #72]
  3e9a10:	e1a0000a 	mov	r0, sl
  3e9a14:	e51a700c 	ldr	r7, [sl, #-12]
  3e9a18:	e24aa00c 	sub	sl, sl, #12	; 0xc
  3e9a1c:	e1a01003 	mov	r1, r3
  3e9a20:	e513600c 	ldr	r6, [r3, #-12]
  3e9a24:	e1560007 	cmp	r6, r7
  3e9a28:	31a02006 	movcc	r2, r6
  3e9a2c:	21a02007 	movcs	r2, r7
  3e9a30:	ebfe1cb7 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e9a34:	e250b000 	subs	fp, r0, #0	; 0x0
  3e9a38:	0066b007 	rsbeq	fp, r6, r7
  3e9a3c:	e155000a 	cmp	r5, sl
  3e9a40:	1a00004d 	bne	3e9b7c <_ZN15ShopItemManager12GetRentedAirEv+0x1d0>
  3e9a44:	e35b0000 	cmp	fp, #0	; 0x0
  3e9a48:	1a000008 	bne	3e9a70 <_ZN15ShopItemManager12GetRentedAirEv+0xc4>
  3e9a4c:	e59d3004 	ldr	r3, [sp, #4]
  3e9a50:	e1a00004 	mov	r0, r4
  3e9a54:	e7992003 	ldr	r2, [r9, r3]
  3e9a58:	e5943000 	ldr	r3, [r4]
  3e9a5c:	e5921000 	ldr	r1, [r2]
  3e9a60:	e1a0e00f 	mov	lr, pc
  3e9a64:	e593f018 	ldr	pc, [r3, #24]
  3e9a68:	e3500000 	cmp	r0, #0	; 0x0
  3e9a6c:	1a000038 	bne	3e9b54 <_ZN15ShopItemManager12GetRentedAirEv+0x1a8>
  3e9a70:	e5983040 	ldr	r3, [r8, #64]
  3e9a74:	e284403c 	add	r4, r4, #60	; 0x3c
  3e9a78:	e1530004 	cmp	r3, r4
  3e9a7c:	1affffd8 	bne	3e99e4 <_ZN15ShopItemManager12GetRentedAirEv+0x38>
  3e9a80:	e3a00000 	mov	r0, #0	; 0x0
  3e9a84:	e28dd00c 	add	sp, sp, #12	; 0xc
  3e9a88:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e9a8c:	e515a00c 	ldr	sl, [r5, #-12]
  3e9a90:	e5973004 	ldr	r3, [r7, #4]
  3e9a94:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  3e9a98:	8a000040 	bhi	3e9ba0 <_ZN15ShopItemManager12GetRentedAirEv+0x1f4>
  3e9a9c:	e15a0003 	cmp	sl, r3
  3e9aa0:	9a000002 	bls	3e9ab0 <_ZN15ShopItemManager12GetRentedAirEv+0x104>
  3e9aa4:	e1a02083 	lsl	r2, r3, #1
  3e9aa8:	e15a0002 	cmp	sl, r2
  3e9aac:	31a0a002 	movcc	sl, r2
  3e9ab0:	e28a201d 	add	r2, sl, #29	; 0x1d
  3e9ab4:	e28a000d 	add	r0, sl, #13	; 0xd
  3e9ab8:	e3520a01 	cmp	r2, #4096	; 0x1000
  3e9abc:	93a01000 	movls	r1, #0	; 0x0
  3e9ac0:	83a01001 	movhi	r1, #1	; 0x1
  3e9ac4:	e153000a 	cmp	r3, sl
  3e9ac8:	23a01000 	movcs	r1, #0	; 0x0
  3e9acc:	e3510000 	cmp	r1, #0	; 0x0
  3e9ad0:	0a000007 	beq	3e9af4 <_ZN15ShopItemManager12GetRentedAirEv+0x148>
  3e9ad4:	e1a02a02 	lsl	r2, r2, #20
  3e9ad8:	e28aaa01 	add	sl, sl, #4096	; 0x1000
  3e9adc:	e1a02a22 	lsr	r2, r2, #20
  3e9ae0:	e062200a 	rsb	r2, r2, sl
  3e9ae4:	e3e0a10f 	mvn	sl, #-1073741821	; 0xc0000003
  3e9ae8:	e152000a 	cmp	r2, sl
  3e9aec:	31a0a002 	movcc	sl, r2
  3e9af0:	e28a000d 	add	r0, sl, #13	; 0xd
  3e9af4:	ebfe8a1b 	bl	38c368 <_Z11CustomAllocj>
  3e9af8:	e3a03000 	mov	r3, #0	; 0x0
  3e9afc:	e580a004 	str	sl, [r0, #4]
  3e9b00:	e1a06000 	mov	r6, r0
  3e9b04:	e5803008 	str	r3, [r0, #8]
  3e9b08:	e515200c 	ldr	r2, [r5, #-12]
  3e9b0c:	e1520003 	cmp	r2, r3
  3e9b10:	0280a00c 	addeq	sl, r0, #12	; 0xc
  3e9b14:	1a000006 	bne	3e9b34 <_ZN15ShopItemManager12GetRentedAirEv+0x188>
  3e9b18:	e59d2000 	ldr	r2, [sp]
  3e9b1c:	e5863000 	str	r3, [r6]
  3e9b20:	e7995002 	ldr	r5, [r9, r2]
  3e9b24:	e3a02000 	mov	r2, #0	; 0x0
  3e9b28:	e5862008 	str	r2, [r6, #8]
  3e9b2c:	e7ca2003 	strb	r2, [sl, r3]
  3e9b30:	eaffffb5 	b	3e9a0c <_ZN15ShopItemManager12GetRentedAirEv+0x60>
  3e9b34:	e3520001 	cmp	r2, #1	; 0x1
  3e9b38:	e280a00c 	add	sl, r0, #12	; 0xc
  3e9b3c:	e287100c 	add	r1, r7, #12	; 0xc
  3e9b40:	0a000005 	beq	3e9b5c <_ZN15ShopItemManager12GetRentedAirEv+0x1b0>
  3e9b44:	e1a0000a 	mov	r0, sl
  3e9b48:	ebfe1d19 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3e9b4c:	e515300c 	ldr	r3, [r5, #-12]
  3e9b50:	eafffff0 	b	3e9b18 <_ZN15ShopItemManager12GetRentedAirEv+0x16c>
  3e9b54:	e1a00004 	mov	r0, r4
  3e9b58:	eaffffc9 	b	3e9a84 <_ZN15ShopItemManager12GetRentedAirEv+0xd8>
  3e9b5c:	e5d7300c 	ldrb	r3, [r7, #12]
  3e9b60:	e5c0300c 	strb	r3, [r0, #12]
  3e9b64:	e515300c 	ldr	r3, [r5, #-12]
  3e9b68:	eaffffea 	b	3e9b18 <_ZN15ShopItemManager12GetRentedAirEv+0x16c>
  3e9b6c:	e2870008 	add	r0, r7, #8	; 0x8
  3e9b70:	e3a01001 	mov	r1, #1	; 0x1
  3e9b74:	eb226922 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3e9b78:	eaffffa2 	b	3e9a08 <_ZN15ShopItemManager12GetRentedAirEv+0x5c>
  3e9b7c:	e28a0008 	add	r0, sl, #8	; 0x8
  3e9b80:	e3e01000 	mvn	r1, #0	; 0x0
  3e9b84:	eb2268d5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e9b88:	e3500000 	cmp	r0, #0	; 0x0
  3e9b8c:	caffffac 	bgt	3e9a44 <_ZN15ShopItemManager12GetRentedAirEv+0x98>
  3e9b90:	e1a0000a 	mov	r0, sl
  3e9b94:	e3a01000 	mov	r1, #0	; 0x0
  3e9b98:	ebfe89f8 	bl	38c380 <_Z10CustomFreePvi>
  3e9b9c:	eaffffa8 	b	3e9a44 <_ZN15ShopItemManager12GetRentedAirEv+0x98>
  3e9ba0:	e59f0010 	ldr	r0, [pc, #16]	; 3e9bb8 <_ZN15ShopItemManager12GetRentedAirEv+0x20c>
  3e9ba4:	e08f0000 	add	r0, pc, r0
  3e9ba8:	eb213e60 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3e9bac:	00003748 	.word	0x00003748
  3e9bb0:	000041b8 	.word	0x000041b8
  3e9bb4:	00a9badc 	.word	0x00a9badc
  3e9bb8:	00944738 	.word	0x00944738
