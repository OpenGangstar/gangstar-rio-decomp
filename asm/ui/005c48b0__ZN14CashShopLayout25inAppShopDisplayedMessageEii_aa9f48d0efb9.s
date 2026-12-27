/* _ZN14CashShopLayout25inAppShopDisplayedMessageEii
 * CashShopLayout::inAppShopDisplayedMessage(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30891
 * Address: 0x005c48b0  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CashShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30891
 * Status: analysis listing
 */

005c48b0 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii>:
  5c48b0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5c48b4:	e59f41e8 	ldr	r4, [pc, #488]	; 5c4aa4 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x1f4>
  5c48b8:	e59f81e8 	ldr	r8, [pc, #488]	; 5c4aa8 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x1f8>
  5c48bc:	e1a07002 	mov	r7, r2
  5c48c0:	e08f4004 	add	r4, pc, r4
  5c48c4:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  5c48c8:	e3a03000 	mov	r3, #0	; 0x0
  5c48cc:	e3710001 	cmn	r1, #1	; 0x1
  5c48d0:	e7942008 	ldr	r2, [r4, r8]
  5c48d4:	e1a0a000 	mov	sl, r0
  5c48d8:	e5cd300d 	strb	r3, [sp, #13]
  5c48dc:	e5cd3000 	strb	r3, [sp]
  5c48e0:	e5cd3001 	strb	r3, [sp, #1]
  5c48e4:	e5922000 	ldr	r2, [r2]
  5c48e8:	e5cd300c 	strb	r3, [sp, #12]
  5c48ec:	e58d2064 	str	r2, [sp, #100]
  5c48f0:	0a000052 	beq	5c4a40 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x190>
  5c48f4:	e59f21b0 	ldr	r2, [pc, #432]	; 5c4aac <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x1fc>
  5c48f8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5c48fc:	e3403001 	movt	r3, #1	; 0x1
  5c4900:	e7942002 	ldr	r2, [r4, r2]
  5c4904:	e5922000 	ldr	r2, [r2]
  5c4908:	e7920003 	ldr	r0, [r2, r3]
  5c490c:	ebfd7f0d 	bl	524548 <_ZNK13StringManager9getStringEi>
  5c4910:	e1a01000 	mov	r1, r0
  5c4914:	e28d203c 	add	r2, sp, #60	; 0x3c
  5c4918:	e28d6024 	add	r6, sp, #36	; 0x24
  5c491c:	e28d0034 	add	r0, sp, #52	; 0x34
  5c4920:	e1a0500d 	mov	r5, sp
  5c4924:	ebf8c1c7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5c4928:	e1a00006 	mov	r0, r6
  5c492c:	e59d1034 	ldr	r1, [sp, #52]
  5c4930:	e3a03000 	mov	r3, #0	; 0x0
  5c4934:	e5cd3025 	strb	r3, [sp, #37]
  5c4938:	e5cd3024 	strb	r3, [sp, #36]
  5c493c:	eb11525a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5c4940:	e1a01006 	mov	r1, r6
  5c4944:	e1a0000d 	mov	r0, sp
  5c4948:	eb114f03 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5c494c:	e1a00006 	mov	r0, r6
  5c4950:	eb114fdc 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c4954:	e3770001 	cmn	r7, #1	; 0x1
  5c4958:	0a00003b 	beq	5c4a4c <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x19c>
  5c495c:	e59f2148 	ldr	r2, [pc, #328]	; 5c4aac <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x1fc>
  5c4960:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5c4964:	e3403001 	movt	r3, #1	; 0x1
  5c4968:	e1a01007 	mov	r1, r7
  5c496c:	e7942002 	ldr	r2, [r4, r2]
  5c4970:	e5922000 	ldr	r2, [r2]
  5c4974:	e7920003 	ldr	r0, [r2, r3]
  5c4978:	ebfd7ef2 	bl	524548 <_ZNK13StringManager9getStringEi>
  5c497c:	e1a01000 	mov	r1, r0
  5c4980:	e28d2038 	add	r2, sp, #56	; 0x38
  5c4984:	e28d6018 	add	r6, sp, #24	; 0x18
  5c4988:	e28d0030 	add	r0, sp, #48	; 0x30
  5c498c:	e3a07000 	mov	r7, #0	; 0x0
  5c4990:	ebf8c1ac 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5c4994:	e1a00006 	mov	r0, r6
  5c4998:	e59d1030 	ldr	r1, [sp, #48]
  5c499c:	e5cd7018 	strb	r7, [sp, #24]
  5c49a0:	e5cd7019 	strb	r7, [sp, #25]
  5c49a4:	eb115240 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5c49a8:	e1a01006 	mov	r1, r6
  5c49ac:	e285000c 	add	r0, r5, #12	; 0xc
  5c49b0:	eb114ee9 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5c49b4:	e1a00006 	mov	r0, r6
  5c49b8:	e28d6040 	add	r6, sp, #64	; 0x40
  5c49bc:	eb114fc1 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c49c0:	e59a1004 	ldr	r1, [sl, #4]
  5c49c4:	e1a00006 	mov	r0, r6
  5c49c8:	eb11668e 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c49cc:	e59f10dc 	ldr	r1, [pc, #220]	; 5c4ab0 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x200>
  5c49d0:	e3a03002 	mov	r3, #2	; 0x2
  5c49d4:	e1a0200d 	mov	r2, sp
  5c49d8:	e08f1001 	add	r1, pc, r1
  5c49dc:	e1a00006 	mov	r0, r6
  5c49e0:	eb0f5851 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c49e4:	e1a00006 	mov	r0, r6
  5c49e8:	eb0f53fe 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c49ec:	e59f30c0 	ldr	r3, [pc, #192]	; 5c4ab4 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x204>
  5c49f0:	e59da030 	ldr	sl, [sp, #48]
  5c49f4:	e7946003 	ldr	r6, [r4, r3]
  5c49f8:	e24aa00c 	sub	sl, sl, #12	; 0xc
  5c49fc:	e15a0006 	cmp	sl, r6
  5c4a00:	1a000014 	bne	5c4a58 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x1a8>
  5c4a04:	e59d7034 	ldr	r7, [sp, #52]
  5c4a08:	e247700c 	sub	r7, r7, #12	; 0xc
  5c4a0c:	e1570006 	cmp	r7, r6
  5c4a10:	1a00001a 	bne	5c4a80 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x1d0>
  5c4a14:	e285000c 	add	r0, r5, #12	; 0xc
  5c4a18:	eb114faa 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c4a1c:	e1a0000d 	mov	r0, sp
  5c4a20:	eb114fa8 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c4a24:	e7943008 	ldr	r3, [r4, r8]
  5c4a28:	e59d2064 	ldr	r2, [sp, #100]
  5c4a2c:	e5933000 	ldr	r3, [r3]
  5c4a30:	e1520003 	cmp	r2, r3
  5c4a34:	1a000010 	bne	5c4a7c <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x1cc>
  5c4a38:	e28dd06c 	add	sp, sp, #108	; 0x6c
  5c4a3c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5c4a40:	e59f1070 	ldr	r1, [pc, #112]	; 5c4ab8 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x208>
  5c4a44:	e08f1001 	add	r1, pc, r1
  5c4a48:	eaffffb1 	b	5c4914 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x64>
  5c4a4c:	e59f1068 	ldr	r1, [pc, #104]	; 5c4abc <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x20c>
  5c4a50:	e08f1001 	add	r1, pc, r1
  5c4a54:	eaffffc9 	b	5c4980 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0xd0>
  5c4a58:	e28a0008 	add	r0, sl, #8	; 0x8
  5c4a5c:	e3e01000 	mvn	r1, #0	; 0x0
  5c4a60:	eb1afd1e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c4a64:	e1500007 	cmp	r0, r7
  5c4a68:	caffffe5 	bgt	5c4a04 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x154>
  5c4a6c:	e1a0000a 	mov	r0, sl
  5c4a70:	e1a01007 	mov	r1, r7
  5c4a74:	ebf71e41 	bl	38c380 <_Z10CustomFreePvi>
  5c4a78:	eaffffe1 	b	5c4a04 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x154>
  5c4a7c:	ebf6afea 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c4a80:	e2870008 	add	r0, r7, #8	; 0x8
  5c4a84:	e3e01000 	mvn	r1, #0	; 0x0
  5c4a88:	eb1afd14 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c4a8c:	e3500000 	cmp	r0, #0	; 0x0
  5c4a90:	caffffdf 	bgt	5c4a14 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x164>
  5c4a94:	e1a00007 	mov	r0, r7
  5c4a98:	e3a01000 	mov	r1, #0	; 0x0
  5c4a9c:	ebf71e37 	bl	38c380 <_Z10CustomFreePvi>
  5c4aa0:	eaffffdb 	b	5c4a14 <_ZN14CashShopLayout25inAppShopDisplayedMessageEii+0x164>
  5c4aa4:	008c0be4 	.word	0x008c0be4
  5c4aa8:	00004038 	.word	0x00004038
  5c4aac:	000047e0 	.word	0x000047e0
  5c4ab0:	0078d340 	.word	0x0078d340
  5c4ab4:	000041b8 	.word	0x000041b8
  5c4ab8:	007afaa0 	.word	0x007afaa0
  5c4abc:	007afa94 	.word	0x007afa94
