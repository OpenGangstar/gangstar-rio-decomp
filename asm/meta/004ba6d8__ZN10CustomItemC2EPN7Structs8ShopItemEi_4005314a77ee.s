/* _ZN10CustomItemC2EPN7Structs8ShopItemEi
 * CustomItem::CustomItem(Structs::ShopItem*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32456
 * Address: 0x004ba6d8  Size: 0x314
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32456
 * Status: analysis listing
 */

004ba6d8 <_ZN10CustomItemC2EPN7Structs8ShopItemEi>:
  4ba6d8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ba6dc:	e59f52f8 	ldr	r5, [pc, #760]	; 4ba9dc <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x304>
  4ba6e0:	e24dd024 	sub	sp, sp, #36	; 0x24
  4ba6e4:	e1a04000 	mov	r4, r0
  4ba6e8:	e1a06001 	mov	r6, r1
  4ba6ec:	ebfffd69 	bl	4b9c98 <_ZN8ShopItemC2EPN7Structs8ShopItemEi>
  4ba6f0:	e59f32e8 	ldr	r3, [pc, #744]	; 4ba9e0 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x308>
  4ba6f4:	e08f5005 	add	r5, pc, r5
  4ba6f8:	e7953003 	ldr	r3, [r5, r3]
  4ba6fc:	e2833008 	add	r3, r3, #8	; 0x8
  4ba700:	e5843000 	str	r3, [r4]
  4ba704:	e596703c 	ldr	r7, [r6, #60]
  4ba708:	e247700c 	sub	r7, r7, #12	; 0xc
  4ba70c:	e5973008 	ldr	r3, [r7, #8]
  4ba710:	e3530000 	cmp	r3, #0	; 0x0
  4ba714:	ba00004f 	blt	4ba858 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x180>
  4ba718:	e59f32c4 	ldr	r3, [pc, #708]	; 4ba9e4 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x30c>
  4ba71c:	e7953003 	ldr	r3, [r5, r3]
  4ba720:	e1570003 	cmp	r7, r3
  4ba724:	1a0000a4 	bne	4ba9bc <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x2e4>
  4ba728:	e287000c 	add	r0, r7, #12	; 0xc
  4ba72c:	e5840038 	str	r0, [r4, #56]
  4ba730:	e5967010 	ldr	r7, [r6, #16]
  4ba734:	e247700c 	sub	r7, r7, #12	; 0xc
  4ba738:	e5973008 	ldr	r3, [r7, #8]
  4ba73c:	e3530000 	cmp	r3, #0	; 0x0
  4ba740:	ba00004e 	blt	4ba880 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x1a8>
  4ba744:	e59f3298 	ldr	r3, [pc, #664]	; 4ba9e4 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x30c>
  4ba748:	e7953003 	ldr	r3, [r5, r3]
  4ba74c:	e1570003 	cmp	r7, r3
  4ba750:	1a00009d 	bne	4ba9cc <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x2f4>
  4ba754:	e287000c 	add	r0, r7, #12	; 0xc
  4ba758:	e3a01000 	mov	r1, #0	; 0x0
  4ba75c:	e584003c 	str	r0, [r4, #60]
  4ba760:	e5841040 	str	r1, [r4, #64]
  4ba764:	e5841044 	str	r1, [r4, #68]
  4ba768:	e5841048 	str	r1, [r4, #72]
  4ba76c:	e996000c 	ldmib	r6, {r2, r3}
  4ba770:	e0623003 	rsb	r3, r2, r3
  4ba774:	e1b03123 	lsrs	r3, r3, #2
  4ba778:	0a000033 	beq	4ba84c <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x174>
  4ba77c:	e59f8264 	ldr	r8, [pc, #612]	; 4ba9e8 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x310>
  4ba780:	e28d0010 	add	r0, sp, #16	; 0x10
  4ba784:	e284a040 	add	sl, r4, #64	; 0x40
  4ba788:	e1a03001 	mov	r3, r1
  4ba78c:	e08f8008 	add	r8, pc, r8
  4ba790:	e1a07001 	mov	r7, r1
  4ba794:	e1a05001 	mov	r5, r1
  4ba798:	e28d9014 	add	r9, sp, #20	; 0x14
  4ba79c:	e58d0008 	str	r0, [sp, #8]
  4ba7a0:	ea00000e 	b	4ba7e0 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x108>
  4ba7a4:	e3530000 	cmp	r3, #0	; 0x0
  4ba7a8:	15972000 	ldrne	r2, [r7]
  4ba7ac:	15832000 	strne	r2, [r3]
  4ba7b0:	15943044 	ldrne	r3, [r4, #68]
  4ba7b4:	e2833004 	add	r3, r3, #4	; 0x4
  4ba7b8:	e5843044 	str	r3, [r4, #68]
  4ba7bc:	e5962004 	ldr	r2, [r6, #4]
  4ba7c0:	e2855001 	add	r5, r5, #1	; 0x1
  4ba7c4:	e5963008 	ldr	r3, [r6, #8]
  4ba7c8:	e1a07005 	mov	r7, r5
  4ba7cc:	e0623003 	rsb	r3, r2, r3
  4ba7d0:	e1550143 	cmp	r5, r3, asr #2
  4ba7d4:	2a00001c 	bcs	4ba84c <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x174>
  4ba7d8:	e5943044 	ldr	r3, [r4, #68]
  4ba7dc:	e5941048 	ldr	r1, [r4, #72]
  4ba7e0:	e1530001 	cmp	r3, r1
  4ba7e4:	e0827107 	add	r7, r2, r7, lsl #2
  4ba7e8:	1affffed 	bne	4ba7a4 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0xcc>
  4ba7ec:	e5941044 	ldr	r1, [r4, #68]
  4ba7f0:	e5942048 	ldr	r2, [r4, #72]
  4ba7f4:	e58d3014 	str	r3, [sp, #20]
  4ba7f8:	e1510002 	cmp	r1, r2
  4ba7fc:	0a000024 	beq	4ba894 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x1bc>
  4ba800:	e3510000 	cmp	r1, #0	; 0x0
  4ba804:	e2855001 	add	r5, r5, #1	; 0x1
  4ba808:	15113004 	ldrne	r3, [r1, #-4]
  4ba80c:	15813000 	strne	r3, [r1]
  4ba810:	15941044 	ldrne	r1, [r4, #68]
  4ba814:	e2813004 	add	r3, r1, #4	; 0x4
  4ba818:	e5843044 	str	r3, [r4, #68]
  4ba81c:	e1a02001 	mov	r2, r1
  4ba820:	e59d0014 	ldr	r0, [sp, #20]
  4ba824:	e2411004 	sub	r1, r1, #4	; 0x4
  4ba828:	e5977000 	ldr	r7, [r7]
  4ba82c:	ebfd3f8c 	bl	40a664 <_ZSt13copy_backwardIPiS0_ET0_T_S2_S1_>
  4ba830:	e59d3014 	ldr	r3, [sp, #20]
  4ba834:	e5837000 	str	r7, [r3]
  4ba838:	e1a07005 	mov	r7, r5
  4ba83c:	e996000c 	ldmib	r6, {r2, r3}
  4ba840:	e0623003 	rsb	r3, r2, r3
  4ba844:	e1550143 	cmp	r5, r3, asr #2
  4ba848:	3affffe2 	bcc	4ba7d8 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x100>
  4ba84c:	e1a00004 	mov	r0, r4
  4ba850:	e28dd024 	add	sp, sp, #36	; 0x24
  4ba854:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ba858:	e1a00007 	mov	r0, r7
  4ba85c:	e28d101c 	add	r1, sp, #28	; 0x1c
  4ba860:	e3a02000 	mov	r2, #0	; 0x0
  4ba864:	ebfd3f55 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4ba868:	e5840038 	str	r0, [r4, #56]
  4ba86c:	e5967010 	ldr	r7, [r6, #16]
  4ba870:	e247700c 	sub	r7, r7, #12	; 0xc
  4ba874:	e5973008 	ldr	r3, [r7, #8]
  4ba878:	e3530000 	cmp	r3, #0	; 0x0
  4ba87c:	aaffffb0 	bge	4ba744 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x6c>
  4ba880:	e1a00007 	mov	r0, r7
  4ba884:	e28d1018 	add	r1, sp, #24	; 0x18
  4ba888:	e3a02000 	mov	r2, #0	; 0x0
  4ba88c:	ebfd3f4b 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4ba890:	eaffffb0 	b	4ba758 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x80>
  4ba894:	e3a01001 	mov	r1, #1	; 0x1
  4ba898:	e1a02008 	mov	r2, r8
  4ba89c:	e1a0000a 	mov	r0, sl
  4ba8a0:	ebfd3f79 	bl	40a68c <_ZNKSt6vectorIi13GameAllocatorIiEE12_M_check_lenEjPKc>
  4ba8a4:	e5943040 	ldr	r3, [r4, #64]
  4ba8a8:	e59d1008 	ldr	r1, [sp, #8]
  4ba8ac:	e58d3010 	str	r3, [sp, #16]
  4ba8b0:	e1a0b000 	mov	fp, r0
  4ba8b4:	e1a00009 	mov	r0, r9
  4ba8b8:	ebfd2e06 	bl	4060d8 <_ZN9__gnu_cxxmiIPiSt6vectorIi13GameAllocatorIiEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>
  4ba8bc:	e35b0000 	cmp	fp, #0	; 0x0
  4ba8c0:	058db00c 	streq	fp, [sp, #12]
  4ba8c4:	e1a03000 	mov	r3, r0
  4ba8c8:	1a000033 	bne	4ba99c <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x2c4>
  4ba8cc:	e08b2103 	add	r2, fp, r3, lsl #2
  4ba8d0:	e3520000 	cmp	r2, #0	; 0x0
  4ba8d4:	15972000 	ldrne	r2, [r7]
  4ba8d8:	178b2103 	strne	r2, [fp, r3, lsl #2]
  4ba8dc:	e5941040 	ldr	r1, [r4, #64]
  4ba8e0:	e59dc014 	ldr	ip, [sp, #20]
  4ba8e4:	e151000c 	cmp	r1, ip
  4ba8e8:	01a0300b 	moveq	r3, fp
  4ba8ec:	0a00000d 	beq	4ba928 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x250>
  4ba8f0:	e2812004 	add	r2, r1, #4	; 0x4
  4ba8f4:	e3a03000 	mov	r3, #0	; 0x0
  4ba8f8:	e062200c 	rsb	r2, r2, ip
  4ba8fc:	e3c20003 	bic	r0, r2, #3	; 0x3
  4ba900:	e2800004 	add	r0, r0, #4	; 0x4
  4ba904:	e08b2003 	add	r2, fp, r3
  4ba908:	e3520000 	cmp	r2, #0	; 0x0
  4ba90c:	17912003 	ldrne	r2, [r1, r3]
  4ba910:	178b2003 	strne	r2, [fp, r3]
  4ba914:	e2833004 	add	r3, r3, #4	; 0x4
  4ba918:	e1530000 	cmp	r3, r0
  4ba91c:	1afffff8 	bne	4ba904 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x22c>
  4ba920:	e59dc014 	ldr	ip, [sp, #20]
  4ba924:	e08b3003 	add	r3, fp, r3
  4ba928:	e5940044 	ldr	r0, [r4, #68]
  4ba92c:	e2837004 	add	r7, r3, #4	; 0x4
  4ba930:	e15c0000 	cmp	ip, r0
  4ba934:	0a00000d 	beq	4ba970 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x298>
  4ba938:	e1a0200c 	mov	r2, ip
  4ba93c:	e1a03007 	mov	r3, r7
  4ba940:	e3530000 	cmp	r3, #0	; 0x0
  4ba944:	15921000 	ldrne	r1, [r2]
  4ba948:	e2822004 	add	r2, r2, #4	; 0x4
  4ba94c:	15831000 	strne	r1, [r3]
  4ba950:	e1500002 	cmp	r0, r2
  4ba954:	e2833004 	add	r3, r3, #4	; 0x4
  4ba958:	1afffff8 	bne	4ba940 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x268>
  4ba95c:	e28c3004 	add	r3, ip, #4	; 0x4
  4ba960:	e0633000 	rsb	r3, r3, r0
  4ba964:	e3c33003 	bic	r3, r3, #3	; 0x3
  4ba968:	e2833004 	add	r3, r3, #4	; 0x4
  4ba96c:	e0877003 	add	r7, r7, r3
  4ba970:	e5940040 	ldr	r0, [r4, #64]
  4ba974:	e3500000 	cmp	r0, #0	; 0x0
  4ba978:	0a000001 	beq	4ba984 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x2ac>
  4ba97c:	e3a01000 	mov	r1, #0	; 0x0
  4ba980:	ebfb467e 	bl	38c380 <_Z10CustomFreePvi>
  4ba984:	e59d200c 	ldr	r2, [sp, #12]
  4ba988:	e5847044 	str	r7, [r4, #68]
  4ba98c:	e08b3002 	add	r3, fp, r2
  4ba990:	e584b040 	str	fp, [r4, #64]
  4ba994:	e5843048 	str	r3, [r4, #72]
  4ba998:	eaffff87 	b	4ba7bc <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0xe4>
  4ba99c:	e1a0b10b 	lsl	fp, fp, #2
  4ba9a0:	e58d3004 	str	r3, [sp, #4]
  4ba9a4:	e1a0000b 	mov	r0, fp
  4ba9a8:	e58db00c 	str	fp, [sp, #12]
  4ba9ac:	ebfb466d 	bl	38c368 <_Z11CustomAllocj>
  4ba9b0:	e59d3004 	ldr	r3, [sp, #4]
  4ba9b4:	e1a0b000 	mov	fp, r0
  4ba9b8:	eaffffc3 	b	4ba8cc <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x1f4>
  4ba9bc:	e2870008 	add	r0, r7, #8	; 0x8
  4ba9c0:	e3a01001 	mov	r1, #1	; 0x1
  4ba9c4:	eb1f258e 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4ba9c8:	eaffff56 	b	4ba728 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x50>
  4ba9cc:	e2870008 	add	r0, r7, #8	; 0x8
  4ba9d0:	e3a01001 	mov	r1, #1	; 0x1
  4ba9d4:	eb1f258a 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4ba9d8:	eaffff5d 	b	4ba754 <_ZN10CustomItemC2EPN7Structs8ShopItemEi+0x7c>
  4ba9dc:	009cadb0 	.word	0x009cadb0
  4ba9e0:	00002184 	.word	0x00002184
  4ba9e4:	000041b8 	.word	0x000041b8
  4ba9e8:	0086f710 	.word	0x0086f710
