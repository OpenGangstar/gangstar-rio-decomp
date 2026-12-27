/* _ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE
 * ShopItemManager::GetAllVehicles(std::vector<CarRentalItem*, GameAllocator<CarRentalItem*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26740
 * Address: 0x003e9e84  Size: 0x1bc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26740
 * Status: analysis listing
 */

003e9e84 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE>:
  3e9e84:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e9e88:	e1a06000 	mov	r6, r0
  3e9e8c:	e590403c 	ldr	r4, [r0, #60]
  3e9e90:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3e9e94:	e5963040 	ldr	r3, [r6, #64]
  3e9e98:	e1a05001 	mov	r5, r1
  3e9e9c:	e3e08103 	mvn	r8, #-1073741824	; 0xc0000000
  3e9ea0:	e1530004 	cmp	r3, r4
  3e9ea4:	0a00000c 	beq	3e9edc <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x58>
  3e9ea8:	e595b004 	ldr	fp, [r5, #4]
  3e9eac:	e595a008 	ldr	sl, [r5, #8]
  3e9eb0:	e15b000a 	cmp	fp, sl
  3e9eb4:	0a00000a 	beq	3e9ee4 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x60>
  3e9eb8:	e35b0000 	cmp	fp, #0	; 0x0
  3e9ebc:	158b4000 	strne	r4, [fp]
  3e9ec0:	e284403c 	add	r4, r4, #60	; 0x3c
  3e9ec4:	1595b004 	ldrne	fp, [r5, #4]
  3e9ec8:	e28bb004 	add	fp, fp, #4	; 0x4
  3e9ecc:	e585b004 	str	fp, [r5, #4]
  3e9ed0:	e5963040 	ldr	r3, [r6, #64]
  3e9ed4:	e1530004 	cmp	r3, r4
  3e9ed8:	1afffff2 	bne	3e9ea8 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x24>
  3e9edc:	e28dd00c 	add	sp, sp, #12	; 0xc
  3e9ee0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e9ee4:	e1a00005 	mov	r0, r5
  3e9ee8:	eb00990a 	bl	410318 <_ZNKSt6vectorIP13CarRentalItem13GameAllocatorIS1_EE4sizeEv>
  3e9eec:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  3e9ef0:	0a00004e 	beq	3ea030 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x1ac>
  3e9ef4:	e1a00005 	mov	r0, r5
  3e9ef8:	eb009906 	bl	410318 <_ZNKSt6vectorIP13CarRentalItem13GameAllocatorIS1_EE4sizeEv>
  3e9efc:	e1a07000 	mov	r7, r0
  3e9f00:	e1a00005 	mov	r0, r5
  3e9f04:	eb009903 	bl	410318 <_ZNKSt6vectorIP13CarRentalItem13GameAllocatorIS1_EE4sizeEv>
  3e9f08:	e3500001 	cmp	r0, #1	; 0x1
  3e9f0c:	20877000 	addcs	r7, r7, r0
  3e9f10:	32877001 	addcc	r7, r7, #1	; 0x1
  3e9f14:	e1a00005 	mov	r0, r5
  3e9f18:	eb0098fe 	bl	410318 <_ZNKSt6vectorIP13CarRentalItem13GameAllocatorIS1_EE4sizeEv>
  3e9f1c:	e1570000 	cmp	r7, r0
  3e9f20:	33e09003 	mvncc	r9, #3	; 0x3
  3e9f24:	33e07103 	mvncc	r7, #-1073741824	; 0xc0000000
  3e9f28:	2a000036 	bcs	3ea008 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x184>
  3e9f2c:	e5953000 	ldr	r3, [r5]
  3e9f30:	e3570000 	cmp	r7, #0	; 0x0
  3e9f34:	e063300b 	rsb	r3, r3, fp
  3e9f38:	e1a03143 	asr	r3, r3, #2
  3e9f3c:	1a000035 	bne	3ea018 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x194>
  3e9f40:	e0872103 	add	r2, r7, r3, lsl #2
  3e9f44:	e3520000 	cmp	r2, #0	; 0x0
  3e9f48:	17874103 	strne	r4, [r7, r3, lsl #2]
  3e9f4c:	e5951000 	ldr	r1, [r5]
  3e9f50:	e15b0001 	cmp	fp, r1
  3e9f54:	01a03007 	moveq	r3, r7
  3e9f58:	0a00000d 	beq	3e9f94 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x110>
  3e9f5c:	e2810004 	add	r0, r1, #4	; 0x4
  3e9f60:	e3a03000 	mov	r3, #0	; 0x0
  3e9f64:	e060000a 	rsb	r0, r0, sl
  3e9f68:	e3c00003 	bic	r0, r0, #3	; 0x3
  3e9f6c:	e2800004 	add	r0, r0, #4	; 0x4
  3e9f70:	e0872003 	add	r2, r7, r3
  3e9f74:	e3520000 	cmp	r2, #0	; 0x0
  3e9f78:	17912003 	ldrne	r2, [r1, r3]
  3e9f7c:	17872003 	strne	r2, [r7, r3]
  3e9f80:	e2833004 	add	r3, r3, #4	; 0x4
  3e9f84:	e1530000 	cmp	r3, r0
  3e9f88:	1afffff8 	bne	3e9f70 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0xec>
  3e9f8c:	e081b003 	add	fp, r1, r3
  3e9f90:	e0873003 	add	r3, r7, r3
  3e9f94:	e5950004 	ldr	r0, [r5, #4]
  3e9f98:	e283a004 	add	sl, r3, #4	; 0x4
  3e9f9c:	e15b0000 	cmp	fp, r0
  3e9fa0:	0a00000d 	beq	3e9fdc <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x158>
  3e9fa4:	e1a0200b 	mov	r2, fp
  3e9fa8:	e1a0300a 	mov	r3, sl
  3e9fac:	e3530000 	cmp	r3, #0	; 0x0
  3e9fb0:	15921000 	ldrne	r1, [r2]
  3e9fb4:	e2822004 	add	r2, r2, #4	; 0x4
  3e9fb8:	15831000 	strne	r1, [r3]
  3e9fbc:	e1500002 	cmp	r0, r2
  3e9fc0:	e2833004 	add	r3, r3, #4	; 0x4
  3e9fc4:	1afffff8 	bne	3e9fac <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x128>
  3e9fc8:	e28b3004 	add	r3, fp, #4	; 0x4
  3e9fcc:	e0633000 	rsb	r3, r3, r0
  3e9fd0:	e3c33003 	bic	r3, r3, #3	; 0x3
  3e9fd4:	e2833004 	add	r3, r3, #4	; 0x4
  3e9fd8:	e08aa003 	add	sl, sl, r3
  3e9fdc:	e5950000 	ldr	r0, [r5]
  3e9fe0:	e3500000 	cmp	r0, #0	; 0x0
  3e9fe4:	0a000001 	beq	3e9ff0 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x16c>
  3e9fe8:	e3a01000 	mov	r1, #0	; 0x0
  3e9fec:	ebfe88e3 	bl	38c380 <_Z10CustomFreePvi>
  3e9ff0:	e0879009 	add	r9, r7, r9
  3e9ff4:	e585a004 	str	sl, [r5, #4]
  3e9ff8:	e5859008 	str	r9, [r5, #8]
  3e9ffc:	e284403c 	add	r4, r4, #60	; 0x3c
  3ea000:	e5857000 	str	r7, [r5]
  3ea004:	eaffffb1 	b	3e9ed0 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x4c>
  3ea008:	e1570008 	cmp	r7, r8
  3ea00c:	21a07008 	movcs	r7, r8
  3ea010:	e1a09107 	lsl	r9, r7, #2
  3ea014:	eaffffc4 	b	3e9f2c <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0xa8>
  3ea018:	e1a00009 	mov	r0, r9
  3ea01c:	e58d3004 	str	r3, [sp, #4]
  3ea020:	ebfe88d0 	bl	38c368 <_Z11CustomAllocj>
  3ea024:	e59d3004 	ldr	r3, [sp, #4]
  3ea028:	e1a07000 	mov	r7, r0
  3ea02c:	eaffffc3 	b	3e9f40 <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0xbc>
  3ea030:	e59f0004 	ldr	r0, [pc, #4]	; 3ea03c <_ZN15ShopItemManager14GetAllVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x1b8>
  3ea034:	e08f0000 	add	r0, pc, r0
  3ea038:	eb213d3c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3ea03c:	0093fe68 	.word	0x0093fe68
