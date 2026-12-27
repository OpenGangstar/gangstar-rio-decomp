/* _ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE
 * ShopItemManager::GetVehicleWithCategory(std::vector<CarRentalItem*, GameAllocator<CarRentalItem*> >&, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32862
 * Address: 0x003e9bbc  Size: 0x2c8
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32862
 * Status: analysis listing
 */

003e9bbc <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE>:
  3e9bbc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e9bc0:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3e9bc4:	e1a0a002 	mov	sl, r2
  3e9bc8:	e1a06000 	mov	r6, r0
  3e9bcc:	e58d1010 	str	r1, [sp, #16]
  3e9bd0:	ebfe9cc1 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3e9bd4:	e59f829c 	ldr	r8, [pc, #668]	; 3e9e78 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x2bc>
  3e9bd8:	e08f8008 	add	r8, pc, r8
  3e9bdc:	e5902010 	ldr	r2, [r0, #16]
  3e9be0:	e5903014 	ldr	r3, [r0, #20]
  3e9be4:	e0622003 	rsb	r2, r2, r3
  3e9be8:	e1b02122 	lsrs	r2, r2, #2
  3e9bec:	0a000013 	beq	3e9c40 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x84>
  3e9bf0:	e5134004 	ldr	r4, [r3, #-4]
  3e9bf4:	e3540000 	cmp	r4, #0	; 0x0
  3e9bf8:	0a000010 	beq	3e9c40 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x84>
  3e9bfc:	e5943000 	ldr	r3, [r4]
  3e9c00:	e1a00004 	mov	r0, r4
  3e9c04:	e1a0e00f 	mov	lr, pc
  3e9c08:	e593f008 	ldr	pc, [r3, #8]
  3e9c0c:	e3500000 	cmp	r0, #0	; 0x0
  3e9c10:	0a00000a 	beq	3e9c40 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x84>
  3e9c14:	e59f2260 	ldr	r2, [pc, #608]	; 3e9e7c <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x2c0>
  3e9c18:	e7983002 	ldr	r3, [r8, r2]
  3e9c1c:	e1500003 	cmp	r0, r3
  3e9c20:	1a000003 	bne	3e9c34 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x78>
  3e9c24:	ea000006 	b	3e9c44 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x88>
  3e9c28:	e7983002 	ldr	r3, [r8, r2]
  3e9c2c:	e1500003 	cmp	r0, r3
  3e9c30:	0a000003 	beq	3e9c44 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x88>
  3e9c34:	e5900004 	ldr	r0, [r0, #4]
  3e9c38:	e3500000 	cmp	r0, #0	; 0x0
  3e9c3c:	1afffff9 	bne	3e9c28 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x6c>
  3e9c40:	e3a04000 	mov	r4, #0	; 0x0
  3e9c44:	e5944004 	ldr	r4, [r4, #4]
  3e9c48:	e58d4004 	str	r4, [sp, #4]
  3e9c4c:	e59d2004 	ldr	r2, [sp, #4]
  3e9c50:	e594400c 	ldr	r4, [r4, #12]
  3e9c54:	e5923010 	ldr	r3, [r2, #16]
  3e9c58:	e1540003 	cmp	r4, r3
  3e9c5c:	0a000037 	beq	3e9d40 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x184>
  3e9c60:	e28d2020 	add	r2, sp, #32	; 0x20
  3e9c64:	e58d2014 	str	r2, [sp, #20]
  3e9c68:	e59f2210 	ldr	r2, [pc, #528]	; 3e9e80 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x2c4>
  3e9c6c:	e1540003 	cmp	r4, r3
  3e9c70:	e58d800c 	str	r8, [sp, #12]
  3e9c74:	e1a09004 	mov	r9, r4
  3e9c78:	e58d2008 	str	r2, [sp, #8]
  3e9c7c:	0a000020 	beq	3e9d04 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x148>
  3e9c80:	e4943004 	ldr	r3, [r4], #4
  3e9c84:	e5938038 	ldr	r8, [r3, #56]
  3e9c88:	e248800c 	sub	r8, r8, #12	; 0xc
  3e9c8c:	e5983008 	ldr	r3, [r8, #8]
  3e9c90:	e3530000 	cmp	r3, #0	; 0x0
  3e9c94:	ba000020 	blt	3e9d1c <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x160>
  3e9c98:	e59d300c 	ldr	r3, [sp, #12]
  3e9c9c:	e59d2008 	ldr	r2, [sp, #8]
  3e9ca0:	e7935002 	ldr	r5, [r3, r2]
  3e9ca4:	e1580005 	cmp	r8, r5
  3e9ca8:	1a000058 	bne	3e9e10 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x254>
  3e9cac:	e288800c 	add	r8, r8, #12	; 0xc
  3e9cb0:	e59a3000 	ldr	r3, [sl]
  3e9cb4:	e1a00008 	mov	r0, r8
  3e9cb8:	e518700c 	ldr	r7, [r8, #-12]
  3e9cbc:	e248800c 	sub	r8, r8, #12	; 0xc
  3e9cc0:	e1a01003 	mov	r1, r3
  3e9cc4:	e513600c 	ldr	r6, [r3, #-12]
  3e9cc8:	e1560007 	cmp	r6, r7
  3e9ccc:	31a02006 	movcc	r2, r6
  3e9cd0:	21a02007 	movcs	r2, r7
  3e9cd4:	ebfe1c0e 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e9cd8:	e250b000 	subs	fp, r0, #0	; 0x0
  3e9cdc:	0066b007 	rsbeq	fp, r6, r7
  3e9ce0:	e1580005 	cmp	r8, r5
  3e9ce4:	1a000051 	bne	3e9e30 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x274>
  3e9ce8:	e35b0000 	cmp	fp, #0	; 0x0
  3e9cec:	0a000006 	beq	3e9d0c <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x150>
  3e9cf0:	e59d2004 	ldr	r2, [sp, #4]
  3e9cf4:	e1a09004 	mov	r9, r4
  3e9cf8:	e5923010 	ldr	r3, [r2, #16]
  3e9cfc:	e1540003 	cmp	r4, r3
  3e9d00:	1affffde 	bne	3e9c80 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0xc4>
  3e9d04:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3e9d08:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e9d0c:	e1a01009 	mov	r1, r9
  3e9d10:	e59d0010 	ldr	r0, [sp, #16]
  3e9d14:	eb0038f2 	bl	3f80e4 <_ZNSt6vectorIP13CarRentalItem13GameAllocatorIS1_EE9push_backERKS1_>
  3e9d18:	eafffff4 	b	3e9cf0 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x134>
  3e9d1c:	e1a00008 	mov	r0, r8
  3e9d20:	e3a02000 	mov	r2, #0	; 0x0
  3e9d24:	e59d1014 	ldr	r1, [sp, #20]
  3e9d28:	eb008224 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3e9d2c:	e59d300c 	ldr	r3, [sp, #12]
  3e9d30:	e59d2008 	ldr	r2, [sp, #8]
  3e9d34:	e7935002 	ldr	r5, [r3, r2]
  3e9d38:	e1a08000 	mov	r8, r0
  3e9d3c:	eaffffdb 	b	3e9cb0 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0xf4>
  3e9d40:	e59f2138 	ldr	r2, [pc, #312]	; 3e9e80 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x2c4>
  3e9d44:	e28d3024 	add	r3, sp, #36	; 0x24
  3e9d48:	e596403c 	ldr	r4, [r6, #60]
  3e9d4c:	e58d3014 	str	r3, [sp, #20]
  3e9d50:	e28d301c 	add	r3, sp, #28	; 0x1c
  3e9d54:	e58d2004 	str	r2, [sp, #4]
  3e9d58:	e58d300c 	str	r3, [sp, #12]
  3e9d5c:	e58d8008 	str	r8, [sp, #8]
  3e9d60:	e5963040 	ldr	r3, [r6, #64]
  3e9d64:	e1530004 	cmp	r3, r4
  3e9d68:	0affffe5 	beq	3e9d04 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x148>
  3e9d6c:	e5949038 	ldr	r9, [r4, #56]
  3e9d70:	e249900c 	sub	r9, r9, #12	; 0xc
  3e9d74:	e5993008 	ldr	r3, [r9, #8]
  3e9d78:	e3530000 	cmp	r3, #0	; 0x0
  3e9d7c:	ba00001b 	blt	3e9df0 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x234>
  3e9d80:	e99d000c 	ldmib	sp, {r2, r3}
  3e9d84:	e7935002 	ldr	r5, [r3, r2]
  3e9d88:	e1590005 	cmp	r9, r5
  3e9d8c:	1a000023 	bne	3e9e20 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x264>
  3e9d90:	e289900c 	add	r9, r9, #12	; 0xc
  3e9d94:	e59a3000 	ldr	r3, [sl]
  3e9d98:	e1a00009 	mov	r0, r9
  3e9d9c:	e519800c 	ldr	r8, [r9, #-12]
  3e9da0:	e249900c 	sub	r9, r9, #12	; 0xc
  3e9da4:	e1a01003 	mov	r1, r3
  3e9da8:	e513700c 	ldr	r7, [r3, #-12]
  3e9dac:	e1570008 	cmp	r7, r8
  3e9db0:	31a02007 	movcc	r2, r7
  3e9db4:	21a02008 	movcs	r2, r8
  3e9db8:	ebfe1bd5 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e9dbc:	e250b000 	subs	fp, r0, #0	; 0x0
  3e9dc0:	0067b008 	rsbeq	fp, r7, r8
  3e9dc4:	e1590005 	cmp	r9, r5
  3e9dc8:	1a000021 	bne	3e9e54 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x298>
  3e9dcc:	e35b0000 	cmp	fp, #0	; 0x0
  3e9dd0:	1284403c 	addne	r4, r4, #60	; 0x3c
  3e9dd4:	1affffe1 	bne	3e9d60 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x1a4>
  3e9dd8:	e59d0010 	ldr	r0, [sp, #16]
  3e9ddc:	e59d100c 	ldr	r1, [sp, #12]
  3e9de0:	e58d401c 	str	r4, [sp, #28]
  3e9de4:	eb0038be 	bl	3f80e4 <_ZNSt6vectorIP13CarRentalItem13GameAllocatorIS1_EE9push_backERKS1_>
  3e9de8:	e284403c 	add	r4, r4, #60	; 0x3c
  3e9dec:	eaffffdb 	b	3e9d60 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x1a4>
  3e9df0:	e1a00009 	mov	r0, r9
  3e9df4:	e3a02000 	mov	r2, #0	; 0x0
  3e9df8:	e59d1014 	ldr	r1, [sp, #20]
  3e9dfc:	eb0081ef 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3e9e00:	e99d000c 	ldmib	sp, {r2, r3}
  3e9e04:	e7935002 	ldr	r5, [r3, r2]
  3e9e08:	e1a09000 	mov	r9, r0
  3e9e0c:	eaffffe0 	b	3e9d94 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x1d8>
  3e9e10:	e2880008 	add	r0, r8, #8	; 0x8
  3e9e14:	e3a01001 	mov	r1, #1	; 0x1
  3e9e18:	eb226879 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3e9e1c:	eaffffa2 	b	3e9cac <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0xf0>
  3e9e20:	e2890008 	add	r0, r9, #8	; 0x8
  3e9e24:	e3a01001 	mov	r1, #1	; 0x1
  3e9e28:	eb226875 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  3e9e2c:	eaffffd7 	b	3e9d90 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x1d4>
  3e9e30:	e2880008 	add	r0, r8, #8	; 0x8
  3e9e34:	e3e01000 	mvn	r1, #0	; 0x0
  3e9e38:	eb226828 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e9e3c:	e3500000 	cmp	r0, #0	; 0x0
  3e9e40:	caffffa8 	bgt	3e9ce8 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x12c>
  3e9e44:	e1a00008 	mov	r0, r8
  3e9e48:	e3a01000 	mov	r1, #0	; 0x0
  3e9e4c:	ebfe894b 	bl	38c380 <_Z10CustomFreePvi>
  3e9e50:	eaffffa4 	b	3e9ce8 <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x12c>
  3e9e54:	e2890008 	add	r0, r9, #8	; 0x8
  3e9e58:	e3e01000 	mvn	r1, #0	; 0x0
  3e9e5c:	eb22681f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e9e60:	e3500000 	cmp	r0, #0	; 0x0
  3e9e64:	caffffd8 	bgt	3e9dcc <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x210>
  3e9e68:	e1a00009 	mov	r0, r9
  3e9e6c:	e3a01000 	mov	r1, #0	; 0x0
  3e9e70:	ebfe8942 	bl	38c380 <_Z10CustomFreePvi>
  3e9e74:	eaffffd4 	b	3e9dcc <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE+0x210>
  3e9e78:	00a9b8cc 	.word	0x00a9b8cc
  3e9e7c:	000025bc 	.word	0x000025bc
  3e9e80:	000041b8 	.word	0x000041b8
