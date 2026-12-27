/* _ZN10CustomItemC1EPN7Structs8ShopItemEi
 * CustomItem::CustomItem(Structs::ShopItem*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5758
 * Address: 0x004ba9ec  Size: 0x31c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5758
 * Status: analysis listing
 */

004ba9ec <_ZN10CustomItemC1EPN7Structs8ShopItemEi>:
  4ba9ec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ba9f0:	e59f5300 	ldr	r5, [pc, #768]	; 4bacf8 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x30c>
  4ba9f4:	e24dd024 	sub	sp, sp, #36	; 0x24
  4ba9f8:	e1a04000 	mov	r4, r0
  4ba9fc:	e1a06001 	mov	r6, r1
  4baa00:	ebfffca4 	bl	4b9c98 <_ZN8ShopItemC2EPN7Structs8ShopItemEi>
  4baa04:	e59f32f0 	ldr	r3, [pc, #752]	; 4bacfc <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x310>
  4baa08:	e08f5005 	add	r5, pc, r5
  4baa0c:	e7953003 	ldr	r3, [r5, r3]
  4baa10:	e2833008 	add	r3, r3, #8	; 0x8
  4baa14:	e5843000 	str	r3, [r4]
  4baa18:	e596703c 	ldr	r7, [r6, #60]
  4baa1c:	e247700c 	sub	r7, r7, #12	; 0xc
  4baa20:	e5973008 	ldr	r3, [r7, #8]
  4baa24:	e3530000 	cmp	r3, #0	; 0x0
  4baa28:	ba000051 	blt	4bab74 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x188>
  4baa2c:	e59f32cc 	ldr	r3, [pc, #716]	; 4bad00 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x314>
  4baa30:	e7953003 	ldr	r3, [r5, r3]
  4baa34:	e1570003 	cmp	r7, r3
  4baa38:	1a0000a6 	bne	4bacd8 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x2ec>
  4baa3c:	e287000c 	add	r0, r7, #12	; 0xc
  4baa40:	e5840038 	str	r0, [r4, #56]
  4baa44:	e5967010 	ldr	r7, [r6, #16]
  4baa48:	e247700c 	sub	r7, r7, #12	; 0xc
  4baa4c:	e5973008 	ldr	r3, [r7, #8]
  4baa50:	e3530000 	cmp	r3, #0	; 0x0
  4baa54:	ba000050 	blt	4bab9c <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x1b0>
  4baa58:	e59f32a0 	ldr	r3, [pc, #672]	; 4bad00 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x314>
  4baa5c:	e7953003 	ldr	r3, [r5, r3]
  4baa60:	e1570003 	cmp	r7, r3
  4baa64:	1a00009f 	bne	4bace8 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x2fc>
  4baa68:	e287000c 	add	r0, r7, #12	; 0xc
  4baa6c:	e3a01000 	mov	r1, #0	; 0x0
  4baa70:	e584003c 	str	r0, [r4, #60]
  4baa74:	e5841040 	str	r1, [r4, #64]
  4baa78:	e5841044 	str	r1, [r4, #68]
  4baa7c:	e5841048 	str	r1, [r4, #72]
  4baa80:	e996000c 	ldmib	r6, {r2, r3}
  4baa84:	e0623003 	rsb	r3, r2, r3
  4baa88:	e1b03123 	lsrs	r3, r3, #2
  4baa8c:	0a000035 	beq	4bab68 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x17c>
  4baa90:	e59f826c 	ldr	r8, [pc, #620]	; 4bad04 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x318>
  4baa94:	e28d0010 	add	r0, sp, #16	; 0x10
  4baa98:	e284a040 	add	sl, r4, #64	; 0x40
  4baa9c:	e1a03001 	mov	r3, r1
  4baaa0:	e08f8008 	add	r8, pc, r8
  4baaa4:	e1a07001 	mov	r7, r1
  4baaa8:	e1a05001 	mov	r5, r1
  4baaac:	e28d9014 	add	r9, sp, #20	; 0x14
  4baab0:	e58d0008 	str	r0, [sp, #8]
  4baab4:	ea00000e 	b	4baaf4 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x108>
  4baab8:	e3530000 	cmp	r3, #0	; 0x0
  4baabc:	15972000 	ldrne	r2, [r7]
  4baac0:	15832000 	strne	r2, [r3]
  4baac4:	15943044 	ldrne	r3, [r4, #68]
  4baac8:	e2833004 	add	r3, r3, #4	; 0x4
  4baacc:	e5843044 	str	r3, [r4, #68]
  4baad0:	e5962004 	ldr	r2, [r6, #4]
  4baad4:	e2855001 	add	r5, r5, #1	; 0x1
  4baad8:	e5963008 	ldr	r3, [r6, #8]
  4baadc:	e1a07005 	mov	r7, r5
  4baae0:	e0623003 	rsb	r3, r2, r3
  4baae4:	e1550143 	cmp	r5, r3, asr #2
  4baae8:	2a00001e 	bcs	4bab68 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x17c>
  4baaec:	e5943044 	ldr	r3, [r4, #68]
  4baaf0:	e5941048 	ldr	r1, [r4, #72]
  4baaf4:	e1510003 	cmp	r1, r3
  4baaf8:	e0827107 	add	r7, r2, r7, lsl #2
  4baafc:	1affffed 	bne	4baab8 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0xcc>
  4bab00:	e5940044 	ldr	r0, [r4, #68]
  4bab04:	e5943048 	ldr	r3, [r4, #72]
  4bab08:	e58d1014 	str	r1, [sp, #20]
  4bab0c:	e1500003 	cmp	r0, r3
  4bab10:	0a000026 	beq	4babb0 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x1c4>
  4bab14:	e3500000 	cmp	r0, #0	; 0x0
  4bab18:	e2855001 	add	r5, r5, #1	; 0x1
  4bab1c:	15103004 	ldrne	r3, [r0, #-4]
  4bab20:	15803000 	strne	r3, [r0]
  4bab24:	15940044 	ldrne	r0, [r4, #68]
  4bab28:	e59d1014 	ldr	r1, [sp, #20]
  4bab2c:	e2402004 	sub	r2, r0, #4	; 0x4
  4bab30:	e2803004 	add	r3, r0, #4	; 0x4
  4bab34:	e0612002 	rsb	r2, r1, r2
  4bab38:	e5843044 	str	r3, [r4, #68]
  4bab3c:	e3c22003 	bic	r2, r2, #3	; 0x3
  4bab40:	e5977000 	ldr	r7, [r7]
  4bab44:	e0620000 	rsb	r0, r2, r0
  4bab48:	ebfad6b8 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  4bab4c:	e59d3014 	ldr	r3, [sp, #20]
  4bab50:	e5837000 	str	r7, [r3]
  4bab54:	e1a07005 	mov	r7, r5
  4bab58:	e996000c 	ldmib	r6, {r2, r3}
  4bab5c:	e0623003 	rsb	r3, r2, r3
  4bab60:	e1550143 	cmp	r5, r3, asr #2
  4bab64:	3affffe0 	bcc	4baaec <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x100>
  4bab68:	e1a00004 	mov	r0, r4
  4bab6c:	e28dd024 	add	sp, sp, #36	; 0x24
  4bab70:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4bab74:	e1a00007 	mov	r0, r7
  4bab78:	e28d101c 	add	r1, sp, #28	; 0x1c
  4bab7c:	e3a02000 	mov	r2, #0	; 0x0
  4bab80:	ebfd3e8e 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4bab84:	e5840038 	str	r0, [r4, #56]
  4bab88:	e5967010 	ldr	r7, [r6, #16]
  4bab8c:	e247700c 	sub	r7, r7, #12	; 0xc
  4bab90:	e5973008 	ldr	r3, [r7, #8]
  4bab94:	e3530000 	cmp	r3, #0	; 0x0
  4bab98:	aaffffae 	bge	4baa58 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x6c>
  4bab9c:	e1a00007 	mov	r0, r7
  4baba0:	e28d1018 	add	r1, sp, #24	; 0x18
  4baba4:	e3a02000 	mov	r2, #0	; 0x0
  4baba8:	ebfd3e84 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4babac:	eaffffae 	b	4baa6c <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x80>
  4babb0:	e3a01001 	mov	r1, #1	; 0x1
  4babb4:	e1a02008 	mov	r2, r8
  4babb8:	e1a0000a 	mov	r0, sl
  4babbc:	ebfd3eb2 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  4babc0:	e5943040 	ldr	r3, [r4, #64]
  4babc4:	e59d1008 	ldr	r1, [sp, #8]
  4babc8:	e58d3010 	str	r3, [sp, #16]
  4babcc:	e1a0b000 	mov	fp, r0
  4babd0:	e1a00009 	mov	r0, r9
  4babd4:	ebfd2d3f 	bl	4060d8 <_ZN9__gnu_cxxmiIPiSt6vectorIi13GameAllocatorIiEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>
  4babd8:	e35b0000 	cmp	fp, #0	; 0x0
  4babdc:	058db00c 	streq	fp, [sp, #12]
  4babe0:	e1a03000 	mov	r3, r0
  4babe4:	1a000033 	bne	4bacb8 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x2cc>
  4babe8:	e08b2103 	add	r2, fp, r3, lsl #2
  4babec:	e3520000 	cmp	r2, #0	; 0x0
  4babf0:	15972000 	ldrne	r2, [r7]
  4babf4:	178b2103 	strne	r2, [fp, r3, lsl #2]
  4babf8:	e5941040 	ldr	r1, [r4, #64]
  4babfc:	e59dc014 	ldr	ip, [sp, #20]
  4bac00:	e151000c 	cmp	r1, ip
  4bac04:	01a0300b 	moveq	r3, fp
  4bac08:	0a00000d 	beq	4bac44 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x258>
  4bac0c:	e2812004 	add	r2, r1, #4	; 0x4
  4bac10:	e3a03000 	mov	r3, #0	; 0x0
  4bac14:	e062200c 	rsb	r2, r2, ip
  4bac18:	e3c20003 	bic	r0, r2, #3	; 0x3
  4bac1c:	e2800004 	add	r0, r0, #4	; 0x4
  4bac20:	e08b2003 	add	r2, fp, r3
  4bac24:	e3520000 	cmp	r2, #0	; 0x0
  4bac28:	17912003 	ldrne	r2, [r1, r3]
  4bac2c:	178b2003 	strne	r2, [fp, r3]
  4bac30:	e2833004 	add	r3, r3, #4	; 0x4
  4bac34:	e1530000 	cmp	r3, r0
  4bac38:	1afffff8 	bne	4bac20 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x234>
  4bac3c:	e59dc014 	ldr	ip, [sp, #20]
  4bac40:	e08b3003 	add	r3, fp, r3
  4bac44:	e5940044 	ldr	r0, [r4, #68]
  4bac48:	e2837004 	add	r7, r3, #4	; 0x4
  4bac4c:	e15c0000 	cmp	ip, r0
  4bac50:	0a00000d 	beq	4bac8c <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x2a0>
  4bac54:	e1a0200c 	mov	r2, ip
  4bac58:	e1a03007 	mov	r3, r7
  4bac5c:	e3530000 	cmp	r3, #0	; 0x0
  4bac60:	15921000 	ldrne	r1, [r2]
  4bac64:	e2822004 	add	r2, r2, #4	; 0x4
  4bac68:	15831000 	strne	r1, [r3]
  4bac6c:	e1500002 	cmp	r0, r2
  4bac70:	e2833004 	add	r3, r3, #4	; 0x4
  4bac74:	1afffff8 	bne	4bac5c <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x270>
  4bac78:	e28c3004 	add	r3, ip, #4	; 0x4
  4bac7c:	e0633000 	rsb	r3, r3, r0
  4bac80:	e3c33003 	bic	r3, r3, #3	; 0x3
  4bac84:	e2833004 	add	r3, r3, #4	; 0x4
  4bac88:	e0877003 	add	r7, r7, r3
  4bac8c:	e5940040 	ldr	r0, [r4, #64]
  4bac90:	e3500000 	cmp	r0, #0	; 0x0
  4bac94:	0a000001 	beq	4baca0 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x2b4>
  4bac98:	e3a01000 	mov	r1, #0	; 0x0
  4bac9c:	ebfb45b7 	bl	38c380 <_Z10CustomFreePvi>
  4baca0:	e59d200c 	ldr	r2, [sp, #12]
  4baca4:	e5847044 	str	r7, [r4, #68]
  4baca8:	e08b3002 	add	r3, fp, r2
  4bacac:	e584b040 	str	fp, [r4, #64]
  4bacb0:	e5843048 	str	r3, [r4, #72]
  4bacb4:	eaffff85 	b	4baad0 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0xe4>
  4bacb8:	e1a0b10b 	lsl	fp, fp, #2
  4bacbc:	e58d3004 	str	r3, [sp, #4]
  4bacc0:	e1a0000b 	mov	r0, fp
  4bacc4:	e58db00c 	str	fp, [sp, #12]
  4bacc8:	ebfb45a6 	bl	38c368 <_Z11CustomAllocj>
  4baccc:	e59d3004 	ldr	r3, [sp, #4]
  4bacd0:	e1a0b000 	mov	fp, r0
  4bacd4:	eaffffc3 	b	4babe8 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x1fc>
  4bacd8:	e2870008 	add	r0, r7, #8	; 0x8
  4bacdc:	e3a01001 	mov	r1, #1	; 0x1
  4bace0:	eb1f24c7 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4bace4:	eaffff54 	b	4baa3c <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x50>
  4bace8:	e2870008 	add	r0, r7, #8	; 0x8
  4bacec:	e3a01001 	mov	r1, #1	; 0x1
  4bacf0:	eb1f24c3 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4bacf4:	eaffff5b 	b	4baa68 <_ZN10CustomItemC1EPN7Structs8ShopItemEi+0x7c>
  4bacf8:	009caa9c 	.word	0x009caa9c
  4bacfc:	00002184 	.word	0x00002184
  4bad00:	000041b8 	.word	0x000041b8
  4bad04:	0086f3fc 	.word	0x0086f3fc
