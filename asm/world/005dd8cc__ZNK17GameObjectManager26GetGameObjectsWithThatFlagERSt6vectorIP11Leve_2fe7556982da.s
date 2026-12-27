/* _ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi
 * GameObjectManager::GetGameObjectsWithThatFlag(std::vector<LevelObject*, GameAllocator<LevelObject*> >&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10129
 * Address: 0x005dd8cc  Size: 0x380
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 10129
 * Status: analysis listing
 */

005dd8cc <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi>:
  5dd8cc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5dd8d0:	e59f336c 	ldr	r3, [pc, #876]	; 5ddc44 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x378>
  5dd8d4:	e24dd034 	sub	sp, sp, #52	; 0x34
  5dd8d8:	e1a0b000 	mov	fp, r0
  5dd8dc:	e08f3003 	add	r3, pc, r3
  5dd8e0:	e1a08002 	mov	r8, r2
  5dd8e4:	e58d3010 	str	r3, [sp, #16]
  5dd8e8:	e1a09000 	mov	r9, r0
  5dd8ec:	e59f3354 	ldr	r3, [pc, #852]	; 5ddc48 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x37c>
  5dd8f0:	e3a0a000 	mov	sl, #0	; 0x0
  5dd8f4:	e1a06001 	mov	r6, r1
  5dd8f8:	e28d1028 	add	r1, sp, #40	; 0x28
  5dd8fc:	e08f3003 	add	r3, pc, r3
  5dd900:	e98d000a 	stmib	sp, {r1, r3}
  5dd904:	e28d1024 	add	r1, sp, #36	; 0x24
  5dd908:	e28d302c 	add	r3, sp, #44	; 0x2c
  5dd90c:	e58d100c 	str	r1, [sp, #12]
  5dd910:	e58d3014 	str	r3, [sp, #20]
  5dd914:	e5994054 	ldr	r4, [r9, #84]
  5dd918:	e3540000 	cmp	r4, #0	; 0x0
  5dd91c:	0a00000b 	beq	5dd950 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x84>
  5dd920:	e5943008 	ldr	r3, [r4, #8]
  5dd924:	e1180003 	tst	r8, r3
  5dd928:	0a000008 	beq	5dd950 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x84>
  5dd92c:	e5963004 	ldr	r3, [r6, #4]
  5dd930:	e5962008 	ldr	r2, [r6, #8]
  5dd934:	e1530002 	cmp	r3, r2
  5dd938:	0a00006f 	beq	5ddafc <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x230>
  5dd93c:	e3530000 	cmp	r3, #0	; 0x0
  5dd940:	15834000 	strne	r4, [r3]
  5dd944:	15963004 	ldrne	r3, [r6, #4]
  5dd948:	e2833004 	add	r3, r3, #4	; 0x4
  5dd94c:	e5863004 	str	r3, [r6, #4]
  5dd950:	e08b720a 	add	r7, fp, sl, lsl #4
  5dd954:	e3a05001 	mov	r5, #1	; 0x1
  5dd958:	e287704c 	add	r7, r7, #76	; 0x4c
  5dd95c:	e1a00007 	mov	r0, r7
  5dd960:	ebf7b193 	bl	3c9fb4 <_ZNK14GameObjectList4SizeEv>
  5dd964:	e1550000 	cmp	r5, r0
  5dd968:	aa000013 	bge	5dd9bc <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0xf0>
  5dd96c:	e5944014 	ldr	r4, [r4, #20]
  5dd970:	e3540000 	cmp	r4, #0	; 0x0
  5dd974:	0a00000b 	beq	5dd9a8 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0xdc>
  5dd978:	e5943008 	ldr	r3, [r4, #8]
  5dd97c:	e1180003 	tst	r8, r3
  5dd980:	0a000008 	beq	5dd9a8 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0xdc>
  5dd984:	e5963004 	ldr	r3, [r6, #4]
  5dd988:	e5962008 	ldr	r2, [r6, #8]
  5dd98c:	e1530002 	cmp	r3, r2
  5dd990:	0a00000f 	beq	5dd9d4 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x108>
  5dd994:	e3530000 	cmp	r3, #0	; 0x0
  5dd998:	15834000 	strne	r4, [r3]
  5dd99c:	15963004 	ldrne	r3, [r6, #4]
  5dd9a0:	e2833004 	add	r3, r3, #4	; 0x4
  5dd9a4:	e5863004 	str	r3, [r6, #4]
  5dd9a8:	e2855001 	add	r5, r5, #1	; 0x1
  5dd9ac:	e1a00007 	mov	r0, r7
  5dd9b0:	ebf7b17f 	bl	3c9fb4 <_ZNK14GameObjectList4SizeEv>
  5dd9b4:	e1550000 	cmp	r5, r0
  5dd9b8:	baffffeb 	blt	5dd96c <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0xa0>
  5dd9bc:	e28aa001 	add	sl, sl, #1	; 0x1
  5dd9c0:	e2899010 	add	r9, r9, #16	; 0x10
  5dd9c4:	e35a0005 	cmp	sl, #5	; 0x5
  5dd9c8:	1affffd1 	bne	5dd914 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x48>
  5dd9cc:	e28dd034 	add	sp, sp, #52	; 0x34
  5dd9d0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5dd9d4:	e3a01001 	mov	r1, #1	; 0x1
  5dd9d8:	e59d2008 	ldr	r2, [sp, #8]
  5dd9dc:	e1a00006 	mov	r0, r6
  5dd9e0:	e58d3028 	str	r3, [sp, #40]
  5dd9e4:	eb000e5c 	bl	5e135c <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  5dd9e8:	e5962000 	ldr	r2, [r6]
  5dd9ec:	e59d100c 	ldr	r1, [sp, #12]
  5dd9f0:	e58d2024 	str	r2, [sp, #36]
  5dd9f4:	e1a03000 	mov	r3, r0
  5dd9f8:	e59d0004 	ldr	r0, [sp, #4]
  5dd9fc:	e58d3000 	str	r3, [sp]
  5dda00:	eb000e6a 	bl	5e13b0 <_ZN9__gnu_cxxmiIPP11LevelObjectSt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  5dda04:	e59d3000 	ldr	r3, [sp]
  5dda08:	e3530000 	cmp	r3, #0	; 0x0
  5dda0c:	058d301c 	streq	r3, [sp, #28]
  5dda10:	e1a02000 	mov	r2, r0
  5dda14:	1a000082 	bne	5ddc24 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x358>
  5dda18:	e0831102 	add	r1, r3, r2, lsl #2
  5dda1c:	e3510000 	cmp	r1, #0	; 0x0
  5dda20:	17834102 	strne	r4, [r3, r2, lsl #2]
  5dda24:	e5960000 	ldr	r0, [r6]
  5dda28:	e59de028 	ldr	lr, [sp, #40]
  5dda2c:	e150000e 	cmp	r0, lr
  5dda30:	01a02003 	moveq	r2, r3
  5dda34:	0a00000d 	beq	5dda70 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x1a4>
  5dda38:	e2801004 	add	r1, r0, #4	; 0x4
  5dda3c:	e3a02000 	mov	r2, #0	; 0x0
  5dda40:	e061100e 	rsb	r1, r1, lr
  5dda44:	e3c1c003 	bic	ip, r1, #3	; 0x3
  5dda48:	e28cc004 	add	ip, ip, #4	; 0x4
  5dda4c:	e0831002 	add	r1, r3, r2
  5dda50:	e3510000 	cmp	r1, #0	; 0x0
  5dda54:	17901002 	ldrne	r1, [r0, r2]
  5dda58:	17831002 	strne	r1, [r3, r2]
  5dda5c:	e2822004 	add	r2, r2, #4	; 0x4
  5dda60:	e152000c 	cmp	r2, ip
  5dda64:	1afffff8 	bne	5dda4c <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x180>
  5dda68:	e59de028 	ldr	lr, [sp, #40]
  5dda6c:	e0832002 	add	r2, r3, r2
  5dda70:	e596c004 	ldr	ip, [r6, #4]
  5dda74:	e2822004 	add	r2, r2, #4	; 0x4
  5dda78:	e58d2018 	str	r2, [sp, #24]
  5dda7c:	e15e000c 	cmp	lr, ip
  5dda80:	0a00000e 	beq	5ddac0 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x1f4>
  5dda84:	e1a0100e 	mov	r1, lr
  5dda88:	e3520000 	cmp	r2, #0	; 0x0
  5dda8c:	15910000 	ldrne	r0, [r1]
  5dda90:	e2811004 	add	r1, r1, #4	; 0x4
  5dda94:	15820000 	strne	r0, [r2]
  5dda98:	e15c0001 	cmp	ip, r1
  5dda9c:	e2822004 	add	r2, r2, #4	; 0x4
  5ddaa0:	1afffff8 	bne	5dda88 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x1bc>
  5ddaa4:	e28ee004 	add	lr, lr, #4	; 0x4
  5ddaa8:	e59d1018 	ldr	r1, [sp, #24]
  5ddaac:	e06e200c 	rsb	r2, lr, ip
  5ddab0:	e3c22003 	bic	r2, r2, #3	; 0x3
  5ddab4:	e2822004 	add	r2, r2, #4	; 0x4
  5ddab8:	e0811002 	add	r1, r1, r2
  5ddabc:	e58d1018 	str	r1, [sp, #24]
  5ddac0:	e5960000 	ldr	r0, [r6]
  5ddac4:	e3500000 	cmp	r0, #0	; 0x0
  5ddac8:	0a000003 	beq	5ddadc <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x210>
  5ddacc:	e3a01000 	mov	r1, #0	; 0x0
  5ddad0:	e58d3000 	str	r3, [sp]
  5ddad4:	ebf6ba29 	bl	38c380 <_Z10CustomFreePvi>
  5ddad8:	e59d3000 	ldr	r3, [sp]
  5ddadc:	e59d101c 	ldr	r1, [sp, #28]
  5ddae0:	e2855001 	add	r5, r5, #1	; 0x1
  5ddae4:	e0832001 	add	r2, r3, r1
  5ddae8:	e59d1018 	ldr	r1, [sp, #24]
  5ddaec:	e5862008 	str	r2, [r6, #8]
  5ddaf0:	e5863000 	str	r3, [r6]
  5ddaf4:	e5861004 	str	r1, [r6, #4]
  5ddaf8:	eaffffab 	b	5dd9ac <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0xe0>
  5ddafc:	e3a01001 	mov	r1, #1	; 0x1
  5ddb00:	e59d2010 	ldr	r2, [sp, #16]
  5ddb04:	e1a00006 	mov	r0, r6
  5ddb08:	e58d3028 	str	r3, [sp, #40]
  5ddb0c:	eb000e12 	bl	5e135c <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  5ddb10:	e5963000 	ldr	r3, [r6]
  5ddb14:	e59d1014 	ldr	r1, [sp, #20]
  5ddb18:	e58d302c 	str	r3, [sp, #44]
  5ddb1c:	e1a05000 	mov	r5, r0
  5ddb20:	e59d0004 	ldr	r0, [sp, #4]
  5ddb24:	eb000e21 	bl	5e13b0 <_ZN9__gnu_cxxmiIPP11LevelObjectSt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  5ddb28:	e3550000 	cmp	r5, #0	; 0x0
  5ddb2c:	01a03005 	moveq	r3, r5
  5ddb30:	e1a07000 	mov	r7, r0
  5ddb34:	1a000033 	bne	5ddc08 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x33c>
  5ddb38:	e0852107 	add	r2, r5, r7, lsl #2
  5ddb3c:	e3520000 	cmp	r2, #0	; 0x0
  5ddb40:	17854107 	strne	r4, [r5, r7, lsl #2]
  5ddb44:	e5961000 	ldr	r1, [r6]
  5ddb48:	e59d0028 	ldr	r0, [sp, #40]
  5ddb4c:	e1510000 	cmp	r1, r0
  5ddb50:	01a02005 	moveq	r2, r5
  5ddb54:	0a00000d 	beq	5ddb90 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x2c4>
  5ddb58:	e281c004 	add	ip, r1, #4	; 0x4
  5ddb5c:	e3a02000 	mov	r2, #0	; 0x0
  5ddb60:	e06cc000 	rsb	ip, ip, r0
  5ddb64:	e3ccc003 	bic	ip, ip, #3	; 0x3
  5ddb68:	e28cc004 	add	ip, ip, #4	; 0x4
  5ddb6c:	e0850002 	add	r0, r5, r2
  5ddb70:	e3500000 	cmp	r0, #0	; 0x0
  5ddb74:	17910002 	ldrne	r0, [r1, r2]
  5ddb78:	17850002 	strne	r0, [r5, r2]
  5ddb7c:	e2822004 	add	r2, r2, #4	; 0x4
  5ddb80:	e152000c 	cmp	r2, ip
  5ddb84:	1afffff8 	bne	5ddb6c <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x2a0>
  5ddb88:	e59d0028 	ldr	r0, [sp, #40]
  5ddb8c:	e0852002 	add	r2, r5, r2
  5ddb90:	e596c004 	ldr	ip, [r6, #4]
  5ddb94:	e2827004 	add	r7, r2, #4	; 0x4
  5ddb98:	e150000c 	cmp	r0, ip
  5ddb9c:	0a00000d 	beq	5ddbd8 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x30c>
  5ddba0:	e1a01000 	mov	r1, r0
  5ddba4:	e1a02007 	mov	r2, r7
  5ddba8:	e3520000 	cmp	r2, #0	; 0x0
  5ddbac:	1591e000 	ldrne	lr, [r1]
  5ddbb0:	e2811004 	add	r1, r1, #4	; 0x4
  5ddbb4:	1582e000 	strne	lr, [r2]
  5ddbb8:	e15c0001 	cmp	ip, r1
  5ddbbc:	e2822004 	add	r2, r2, #4	; 0x4
  5ddbc0:	1afffff8 	bne	5ddba8 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x2dc>
  5ddbc4:	e2800004 	add	r0, r0, #4	; 0x4
  5ddbc8:	e060200c 	rsb	r2, r0, ip
  5ddbcc:	e3c22003 	bic	r2, r2, #3	; 0x3
  5ddbd0:	e2822004 	add	r2, r2, #4	; 0x4
  5ddbd4:	e0877002 	add	r7, r7, r2
  5ddbd8:	e5960000 	ldr	r0, [r6]
  5ddbdc:	e3500000 	cmp	r0, #0	; 0x0
  5ddbe0:	0a000003 	beq	5ddbf4 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x328>
  5ddbe4:	e3a01000 	mov	r1, #0	; 0x0
  5ddbe8:	e58d3000 	str	r3, [sp]
  5ddbec:	ebf6b9e3 	bl	38c380 <_Z10CustomFreePvi>
  5ddbf0:	e59d3000 	ldr	r3, [sp]
  5ddbf4:	e0853003 	add	r3, r5, r3
  5ddbf8:	e5867004 	str	r7, [r6, #4]
  5ddbfc:	e5863008 	str	r3, [r6, #8]
  5ddc00:	e5865000 	str	r5, [r6]
  5ddc04:	eaffff51 	b	5dd950 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x84>
  5ddc08:	e1a03105 	lsl	r3, r5, #2
  5ddc0c:	e58d3000 	str	r3, [sp]
  5ddc10:	e1a00003 	mov	r0, r3
  5ddc14:	ebf6b9d3 	bl	38c368 <_Z11CustomAllocj>
  5ddc18:	e59d3000 	ldr	r3, [sp]
  5ddc1c:	e1a05000 	mov	r5, r0
  5ddc20:	eaffffc4 	b	5ddb38 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x26c>
  5ddc24:	e1a03103 	lsl	r3, r3, #2
  5ddc28:	e58d2000 	str	r2, [sp]
  5ddc2c:	e1a00003 	mov	r0, r3
  5ddc30:	e58d301c 	str	r3, [sp, #28]
  5ddc34:	ebf6b9cb 	bl	38c368 <_Z11CustomAllocj>
  5ddc38:	e59d2000 	ldr	r2, [sp]
  5ddc3c:	e1a03000 	mov	r3, r0
  5ddc40:	eaffff74 	b	5dda18 <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi+0x14c>
  5ddc44:	0074c5c0 	.word	0x0074c5c0
  5ddc48:	0074c5a0 	.word	0x0074c5a0
