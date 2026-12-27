/* _ZN17RespectShopLayout25inAppShopDisplayedMessageEii
 * RespectShopLayout::inAppShopDisplayedMessage(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30662
 * Address: 0x005c4c10  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:RespectShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30662
 * Status: analysis listing
 */

005c4c10 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii>:
  5c4c10:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5c4c14:	e59f41e8 	ldr	r4, [pc, #488]	; 5c4e04 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x1f4>
  5c4c18:	e59f81e8 	ldr	r8, [pc, #488]	; 5c4e08 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x1f8>
  5c4c1c:	e1a07002 	mov	r7, r2
  5c4c20:	e08f4004 	add	r4, pc, r4
  5c4c24:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  5c4c28:	e3a03000 	mov	r3, #0	; 0x0
  5c4c2c:	e3710001 	cmn	r1, #1	; 0x1
  5c4c30:	e7942008 	ldr	r2, [r4, r8]
  5c4c34:	e1a0a000 	mov	sl, r0
  5c4c38:	e5cd300d 	strb	r3, [sp, #13]
  5c4c3c:	e5cd3000 	strb	r3, [sp]
  5c4c40:	e5cd3001 	strb	r3, [sp, #1]
  5c4c44:	e5922000 	ldr	r2, [r2]
  5c4c48:	e5cd300c 	strb	r3, [sp, #12]
  5c4c4c:	e58d2064 	str	r2, [sp, #100]
  5c4c50:	0a000052 	beq	5c4da0 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x190>
  5c4c54:	e59f21b0 	ldr	r2, [pc, #432]	; 5c4e0c <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x1fc>
  5c4c58:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5c4c5c:	e3403001 	movt	r3, #1	; 0x1
  5c4c60:	e7942002 	ldr	r2, [r4, r2]
  5c4c64:	e5922000 	ldr	r2, [r2]
  5c4c68:	e7920003 	ldr	r0, [r2, r3]
  5c4c6c:	ebfd7e35 	bl	524548 <_ZNK13StringManager9getStringEi>
  5c4c70:	e1a01000 	mov	r1, r0
  5c4c74:	e28d203c 	add	r2, sp, #60	; 0x3c
  5c4c78:	e28d6024 	add	r6, sp, #36	; 0x24
  5c4c7c:	e28d0034 	add	r0, sp, #52	; 0x34
  5c4c80:	e1a0500d 	mov	r5, sp
  5c4c84:	ebf8c0ef 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5c4c88:	e1a00006 	mov	r0, r6
  5c4c8c:	e59d1034 	ldr	r1, [sp, #52]
  5c4c90:	e3a03000 	mov	r3, #0	; 0x0
  5c4c94:	e5cd3025 	strb	r3, [sp, #37]
  5c4c98:	e5cd3024 	strb	r3, [sp, #36]
  5c4c9c:	eb115182 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5c4ca0:	e1a01006 	mov	r1, r6
  5c4ca4:	e1a0000d 	mov	r0, sp
  5c4ca8:	eb114e2b 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5c4cac:	e1a00006 	mov	r0, r6
  5c4cb0:	eb114f04 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c4cb4:	e3770001 	cmn	r7, #1	; 0x1
  5c4cb8:	0a00003b 	beq	5c4dac <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x19c>
  5c4cbc:	e59f2148 	ldr	r2, [pc, #328]	; 5c4e0c <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x1fc>
  5c4cc0:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5c4cc4:	e3403001 	movt	r3, #1	; 0x1
  5c4cc8:	e1a01007 	mov	r1, r7
  5c4ccc:	e7942002 	ldr	r2, [r4, r2]
  5c4cd0:	e5922000 	ldr	r2, [r2]
  5c4cd4:	e7920003 	ldr	r0, [r2, r3]
  5c4cd8:	ebfd7e1a 	bl	524548 <_ZNK13StringManager9getStringEi>
  5c4cdc:	e1a01000 	mov	r1, r0
  5c4ce0:	e28d2038 	add	r2, sp, #56	; 0x38
  5c4ce4:	e28d6018 	add	r6, sp, #24	; 0x18
  5c4ce8:	e28d0030 	add	r0, sp, #48	; 0x30
  5c4cec:	e3a07000 	mov	r7, #0	; 0x0
  5c4cf0:	ebf8c0d4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5c4cf4:	e1a00006 	mov	r0, r6
  5c4cf8:	e59d1030 	ldr	r1, [sp, #48]
  5c4cfc:	e5cd7018 	strb	r7, [sp, #24]
  5c4d00:	e5cd7019 	strb	r7, [sp, #25]
  5c4d04:	eb115168 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5c4d08:	e1a01006 	mov	r1, r6
  5c4d0c:	e285000c 	add	r0, r5, #12	; 0xc
  5c4d10:	eb114e11 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5c4d14:	e1a00006 	mov	r0, r6
  5c4d18:	e28d6040 	add	r6, sp, #64	; 0x40
  5c4d1c:	eb114ee9 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c4d20:	e59a1004 	ldr	r1, [sl, #4]
  5c4d24:	e1a00006 	mov	r0, r6
  5c4d28:	eb1165b6 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c4d2c:	e59f10dc 	ldr	r1, [pc, #220]	; 5c4e10 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x200>
  5c4d30:	e3a03002 	mov	r3, #2	; 0x2
  5c4d34:	e1a0200d 	mov	r2, sp
  5c4d38:	e08f1001 	add	r1, pc, r1
  5c4d3c:	e1a00006 	mov	r0, r6
  5c4d40:	eb0f5779 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c4d44:	e1a00006 	mov	r0, r6
  5c4d48:	eb0f5326 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c4d4c:	e59f30c0 	ldr	r3, [pc, #192]	; 5c4e14 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x204>
  5c4d50:	e59da030 	ldr	sl, [sp, #48]
  5c4d54:	e7946003 	ldr	r6, [r4, r3]
  5c4d58:	e24aa00c 	sub	sl, sl, #12	; 0xc
  5c4d5c:	e15a0006 	cmp	sl, r6
  5c4d60:	1a000014 	bne	5c4db8 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x1a8>
  5c4d64:	e59d7034 	ldr	r7, [sp, #52]
  5c4d68:	e247700c 	sub	r7, r7, #12	; 0xc
  5c4d6c:	e1570006 	cmp	r7, r6
  5c4d70:	1a00001a 	bne	5c4de0 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x1d0>
  5c4d74:	e285000c 	add	r0, r5, #12	; 0xc
  5c4d78:	eb114ed2 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c4d7c:	e1a0000d 	mov	r0, sp
  5c4d80:	eb114ed0 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c4d84:	e7943008 	ldr	r3, [r4, r8]
  5c4d88:	e59d2064 	ldr	r2, [sp, #100]
  5c4d8c:	e5933000 	ldr	r3, [r3]
  5c4d90:	e1520003 	cmp	r2, r3
  5c4d94:	1a000010 	bne	5c4ddc <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x1cc>
  5c4d98:	e28dd06c 	add	sp, sp, #108	; 0x6c
  5c4d9c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5c4da0:	e59f1070 	ldr	r1, [pc, #112]	; 5c4e18 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x208>
  5c4da4:	e08f1001 	add	r1, pc, r1
  5c4da8:	eaffffb1 	b	5c4c74 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x64>
  5c4dac:	e59f1068 	ldr	r1, [pc, #104]	; 5c4e1c <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x20c>
  5c4db0:	e08f1001 	add	r1, pc, r1
  5c4db4:	eaffffc9 	b	5c4ce0 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0xd0>
  5c4db8:	e28a0008 	add	r0, sl, #8	; 0x8
  5c4dbc:	e3e01000 	mvn	r1, #0	; 0x0
  5c4dc0:	eb1afc46 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c4dc4:	e1500007 	cmp	r0, r7
  5c4dc8:	caffffe5 	bgt	5c4d64 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x154>
  5c4dcc:	e1a0000a 	mov	r0, sl
  5c4dd0:	e1a01007 	mov	r1, r7
  5c4dd4:	ebf71d69 	bl	38c380 <_Z10CustomFreePvi>
  5c4dd8:	eaffffe1 	b	5c4d64 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x154>
  5c4ddc:	ebf6af12 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c4de0:	e2870008 	add	r0, r7, #8	; 0x8
  5c4de4:	e3e01000 	mvn	r1, #0	; 0x0
  5c4de8:	eb1afc3c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c4dec:	e3500000 	cmp	r0, #0	; 0x0
  5c4df0:	caffffdf 	bgt	5c4d74 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x164>
  5c4df4:	e1a00007 	mov	r0, r7
  5c4df8:	e3a01000 	mov	r1, #0	; 0x0
  5c4dfc:	ebf71d5f 	bl	38c380 <_Z10CustomFreePvi>
  5c4e00:	eaffffdb 	b	5c4d74 <_ZN17RespectShopLayout25inAppShopDisplayedMessageEii+0x164>
  5c4e04:	008c0884 	.word	0x008c0884
  5c4e08:	00004038 	.word	0x00004038
  5c4e0c:	000047e0 	.word	0x000047e0
  5c4e10:	0078cfe0 	.word	0x0078cfe0
  5c4e14:	000041b8 	.word	0x000041b8
  5c4e18:	007af740 	.word	0x007af740
  5c4e1c:	007af734 	.word	0x007af734
