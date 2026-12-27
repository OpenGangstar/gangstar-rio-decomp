/* _ZN17GameObjectManager13LoadMetatypesEv
 * GameObjectManager::LoadMetatypes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4189
 * Address: 0x005db7a4  Size: 0x564
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 4189
 * Status: analysis listing
 */

005db7a4 <_ZN17GameObjectManager13LoadMetatypesEv>:
  5db7a4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5db7a8:	e59f2540 	ldr	r2, [pc, #1344]	; 5dbcf0 <_ZN17GameObjectManager13LoadMetatypesEv+0x54c>
  5db7ac:	e24dde93 	sub	sp, sp, #2352	; 0x930
  5db7b0:	e59f153c 	ldr	r1, [pc, #1340]	; 5dbcf4 <_ZN17GameObjectManager13LoadMetatypesEv+0x550>
  5db7b4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5db7b8:	e08f1001 	add	r1, pc, r1
  5db7bc:	e28d3e51 	add	r3, sp, #1296	; 0x510
  5db7c0:	e58d202c 	str	r2, [sp, #44]
  5db7c4:	e2833008 	add	r3, r3, #8	; 0x8
  5db7c8:	e59dc02c 	ldr	ip, [sp, #44]
  5db7cc:	e2433004 	sub	r3, r3, #4	; 0x4
  5db7d0:	e58d3028 	str	r3, [sp, #40]
  5db7d4:	e3a02001 	mov	r2, #1	; 0x1
  5db7d8:	e58d1014 	str	r1, [sp, #20]
  5db7dc:	e28d4098 	add	r4, sp, #152	; 0x98
  5db7e0:	e791300c 	ldr	r3, [r1, ip]
  5db7e4:	e59f150c 	ldr	r1, [pc, #1292]	; 5dbcf8 <_ZN17GameObjectManager13LoadMetatypesEv+0x554>
  5db7e8:	e58d000c 	str	r0, [sp, #12]
  5db7ec:	e5933000 	ldr	r3, [r3]
  5db7f0:	e08f1001 	add	r1, pc, r1
  5db7f4:	e59d0028 	ldr	r0, [sp, #40]
  5db7f8:	e58d3934 	str	r3, [sp, #2356]
  5db7fc:	ebfd6a8d 	bl	536238 <_ZN9ResStreamC1EPKci>
  5db800:	e28d30e8 	add	r3, sp, #232	; 0xe8
  5db804:	e59d1028 	ldr	r1, [sp, #40]
  5db808:	e2433004 	sub	r3, r3, #4	; 0x4
  5db80c:	e3a02000 	mov	r2, #0	; 0x0
  5db810:	e1a00003 	mov	r0, r3
  5db814:	e58d3010 	str	r3, [sp, #16]
  5db818:	ebfd6693 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5db81c:	e59d0010 	ldr	r0, [sp, #16]
  5db820:	ebfd66f0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5db824:	e1a06000 	mov	r6, r0
  5db828:	e1a00004 	mov	r0, r4
  5db82c:	ebfff6b8 	bl	5d9314 <_ZN12MetatypeInfoC1Ev>
  5db830:	e59d000c 	ldr	r0, [sp, #12]
  5db834:	e3063db7 	movw	r3, #28087	; 0x6db7
  5db838:	e34b36db 	movt	r3, #46811	; 0xb6db
  5db83c:	e5905014 	ldr	r5, [r0, #20]
  5db840:	e5902010 	ldr	r2, [r0, #16]
  5db844:	e0621005 	rsb	r1, r2, r5
  5db848:	e1a011c1 	asr	r1, r1, #3
  5db84c:	e0030193 	mul	r3, r3, r1
  5db850:	e1560003 	cmp	r6, r3
  5db854:	2a0000f6 	bcs	5dbc34 <_ZN17GameObjectManager13LoadMetatypesEv+0x490>
  5db858:	e1a03306 	lsl	r3, r6, #6
  5db85c:	e0436186 	sub	r6, r3, r6, lsl #3
  5db860:	e0827006 	add	r7, r2, r6
  5db864:	e1570005 	cmp	r7, r5
  5db868:	0a000005 	beq	5db884 <_ZN17GameObjectManager13LoadMetatypesEv+0xe0>
  5db86c:	e1a06007 	mov	r6, r7
  5db870:	e1a00006 	mov	r0, r6
  5db874:	e2866038 	add	r6, r6, #56	; 0x38
  5db878:	ebfff6c5 	bl	5d9394 <_ZN12MetatypeInfoD1Ev>
  5db87c:	e1560005 	cmp	r6, r5
  5db880:	1afffffa 	bne	5db870 <_ZN17GameObjectManager13LoadMetatypesEv+0xcc>
  5db884:	e59d100c 	ldr	r1, [sp, #12]
  5db888:	e5817014 	str	r7, [r1, #20]
  5db88c:	e1a00004 	mov	r0, r4
  5db890:	ebfff6bf 	bl	5d9394 <_ZN12MetatypeInfoD1Ev>
  5db894:	e59dc00c 	ldr	ip, [sp, #12]
  5db898:	e3061db7 	movw	r1, #28087	; 0x6db7
  5db89c:	e34b16db 	movt	r1, #46811	; 0xb6db
  5db8a0:	e59c2010 	ldr	r2, [ip, #16]
  5db8a4:	e59c3014 	ldr	r3, [ip, #20]
  5db8a8:	e0623003 	rsb	r3, r2, r3
  5db8ac:	e1a031c3 	asr	r3, r3, #3
  5db8b0:	e0030391 	mul	r3, r1, r3
  5db8b4:	e3530000 	cmp	r3, #0	; 0x0
  5db8b8:	0a0000e4 	beq	5dbc50 <_ZN17GameObjectManager13LoadMetatypesEv+0x4ac>
  5db8bc:	e59f0438 	ldr	r0, [pc, #1080]	; 5dbcfc <_ZN17GameObjectManager13LoadMetatypesEv+0x558>
  5db8c0:	e3a03000 	mov	r3, #0	; 0x0
  5db8c4:	e59dc014 	ldr	ip, [sp, #20]
  5db8c8:	e28d70f8 	add	r7, sp, #248	; 0xf8
  5db8cc:	e28d60d8 	add	r6, sp, #216	; 0xd8
  5db8d0:	e2477004 	sub	r7, r7, #4	; 0x4
  5db8d4:	e2466004 	sub	r6, r6, #4	; 0x4
  5db8d8:	e1a09003 	mov	r9, r3
  5db8dc:	e79ca000 	ldr	sl, [ip, r0]
  5db8e0:	e28d0038 	add	r0, sp, #56	; 0x38
  5db8e4:	e2400004 	sub	r0, r0, #4	; 0x4
  5db8e8:	e59fc410 	ldr	ip, [pc, #1040]	; 5dbd00 <_ZN17GameObjectManager13LoadMetatypesEv+0x55c>
  5db8ec:	e58d0018 	str	r0, [sp, #24]
  5db8f0:	e1a0800a 	mov	r8, sl
  5db8f4:	e59f0408 	ldr	r0, [pc, #1032]	; 5dbd04 <_ZN17GameObjectManager13LoadMetatypesEv+0x560>
  5db8f8:	e28aa00c 	add	sl, sl, #12	; 0xc
  5db8fc:	e1a05003 	mov	r5, r3
  5db900:	e58dc01c 	str	ip, [sp, #28]
  5db904:	e08f0000 	add	r0, pc, r0
  5db908:	e58d0020 	str	r0, [sp, #32]
  5db90c:	e28d0038 	add	r0, sp, #56	; 0x38
  5db910:	e2800008 	add	r0, r0, #8	; 0x8
  5db914:	e58d0024 	str	r0, [sp, #36]
  5db918:	e1a04303 	lsl	r4, r3, #6
  5db91c:	e59d0010 	ldr	r0, [sp, #16]
  5db920:	e0444183 	sub	r4, r4, r3, lsl #3
  5db924:	e0824004 	add	r4, r2, r4
  5db928:	ebfd66ae 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5db92c:	e3a03002 	mov	r3, #2	; 0x2
  5db930:	e59d1020 	ldr	r1, [sp, #32]
  5db934:	e3002261 	movw	r2, #609	; 0x261
  5db938:	e584000c 	str	r0, [r4, #12]
  5db93c:	ebf6c25a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5db940:	e594200c 	ldr	r2, [r4, #12]
  5db944:	e5840008 	str	r0, [r4, #8]
  5db948:	e1a01000 	mov	r1, r0
  5db94c:	e59d0010 	ldr	r0, [sp, #16]
  5db950:	ebfd665d 	bl	5352cc <_ZN10DataStream4ReadEPvi>
  5db954:	e5943008 	ldr	r3, [r4, #8]
  5db958:	e3a01001 	mov	r1, #1	; 0x1
  5db95c:	e594200c 	ldr	r2, [r4, #12]
  5db960:	e1a00007 	mov	r0, r7
  5db964:	ebfd5b12 	bl	5325b4 <_ZN12BufferStreamC1EiiPv>
  5db968:	e3a02000 	mov	r2, #0	; 0x0
  5db96c:	e1a01007 	mov	r1, r7
  5db970:	e1a00006 	mov	r0, r6
  5db974:	ebfd663c 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5db978:	e59d0018 	ldr	r0, [sp, #24]
  5db97c:	e1a01006 	mov	r1, r6
  5db980:	e58da038 	str	sl, [sp, #56]
  5db984:	e58d5040 	str	r5, [sp, #64]
  5db988:	e58d5044 	str	r5, [sp, #68]
  5db98c:	e58d5048 	str	r5, [sp, #72]
  5db990:	e58da05c 	str	sl, [sp, #92]
  5db994:	e58da064 	str	sl, [sp, #100]
  5db998:	e58da068 	str	sl, [sp, #104]
  5db99c:	ebf91066 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5db9a0:	e1a00006 	mov	r0, r6
  5db9a4:	e1a01005 	mov	r1, r5
  5db9a8:	e1a02005 	mov	r2, r5
  5db9ac:	ebfd6654 	bl	535304 <_ZN10DataStream4SeekEii>
  5db9b0:	e59d0024 	ldr	r0, [sp, #36]
  5db9b4:	e2843024 	add	r3, r4, #36	; 0x24
  5db9b8:	e1500003 	cmp	r0, r3
  5db9bc:	0a000025 	beq	5dba58 <_ZN17GameObjectManager13LoadMetatypesEv+0x2b4>
  5db9c0:	e59d1044 	ldr	r1, [sp, #68]
  5db9c4:	e59d3040 	ldr	r3, [sp, #64]
  5db9c8:	e5942024 	ldr	r2, [r4, #36]
  5db9cc:	e594002c 	ldr	r0, [r4, #44]
  5db9d0:	e063b001 	rsb	fp, r3, r1
  5db9d4:	e0620000 	rsb	r0, r2, r0
  5db9d8:	e1a0b14b 	asr	fp, fp, #2
  5db9dc:	e15b0140 	cmp	fp, r0, asr #2
  5db9e0:	9a000064 	bls	5dbb78 <_ZN17GameObjectManager13LoadMetatypesEv+0x3d4>
  5db9e4:	e35b0000 	cmp	fp, #0	; 0x0
  5db9e8:	01a0c005 	moveq	ip, r5
  5db9ec:	01a0b005 	moveq	fp, r5
  5db9f0:	1a00006a 	bne	5dbba0 <_ZN17GameObjectManager13LoadMetatypesEv+0x3fc>
  5db9f4:	e1510003 	cmp	r1, r3
  5db9f8:	0a00000b 	beq	5dba2c <_ZN17GameObjectManager13LoadMetatypesEv+0x288>
  5db9fc:	e2830004 	add	r0, r3, #4	; 0x4
  5dba00:	e3a02000 	mov	r2, #0	; 0x0
  5dba04:	e0600001 	rsb	r0, r0, r1
  5dba08:	e3c00003 	bic	r0, r0, #3	; 0x3
  5dba0c:	e2800004 	add	r0, r0, #4	; 0x4
  5dba10:	e08b1002 	add	r1, fp, r2
  5dba14:	e3510000 	cmp	r1, #0	; 0x0
  5dba18:	17931002 	ldrne	r1, [r3, r2]
  5dba1c:	178b1002 	strne	r1, [fp, r2]
  5dba20:	e2822004 	add	r2, r2, #4	; 0x4
  5dba24:	e1520000 	cmp	r2, r0
  5dba28:	1afffff8 	bne	5dba10 <_ZN17GameObjectManager13LoadMetatypesEv+0x26c>
  5dba2c:	e5940024 	ldr	r0, [r4, #36]
  5dba30:	e3500000 	cmp	r0, #0	; 0x0
  5dba34:	0a000003 	beq	5dba48 <_ZN17GameObjectManager13LoadMetatypesEv+0x2a4>
  5dba38:	e3a01000 	mov	r1, #0	; 0x0
  5dba3c:	e58dc000 	str	ip, [sp]
  5dba40:	ebf6c24e 	bl	38c380 <_Z10CustomFreePvi>
  5dba44:	e59dc000 	ldr	ip, [sp]
  5dba48:	e08bc00c 	add	ip, fp, ip
  5dba4c:	e584b024 	str	fp, [r4, #36]
  5dba50:	e584c02c 	str	ip, [r4, #44]
  5dba54:	e584c028 	str	ip, [r4, #40]
  5dba58:	e1a00006 	mov	r0, r6
  5dba5c:	ebfd6661 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dba60:	e5840010 	str	r0, [r4, #16]
  5dba64:	e1a00006 	mov	r0, r6
  5dba68:	e59d306c 	ldr	r3, [sp, #108]
  5dba6c:	e5c43031 	strb	r3, [r4, #49]
  5dba70:	e59d3070 	ldr	r3, [sp, #112]
  5dba74:	e5c43032 	strb	r3, [r4, #50]
  5dba78:	e5dd3058 	ldrb	r3, [sp, #88]
  5dba7c:	e5c43020 	strb	r3, [r4, #32]
  5dba80:	ebfd6658 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5dba84:	e5840004 	str	r0, [r4, #4]
  5dba88:	e1a00007 	mov	r0, r7
  5dba8c:	ebfd5bb4 	bl	532964 <_ZNK12BufferStream6GetPtrEv>
  5dba90:	e5840000 	str	r0, [r4]
  5dba94:	e59d4068 	ldr	r4, [sp, #104]
  5dba98:	e244400c 	sub	r4, r4, #12	; 0xc
  5dba9c:	e1540008 	cmp	r4, r8
  5dbaa0:	1a000076 	bne	5dbc80 <_ZN17GameObjectManager13LoadMetatypesEv+0x4dc>
  5dbaa4:	e59d4064 	ldr	r4, [sp, #100]
  5dbaa8:	e244400c 	sub	r4, r4, #12	; 0xc
  5dbaac:	e1540008 	cmp	r4, r8
  5dbab0:	1a000069 	bne	5dbc5c <_ZN17GameObjectManager13LoadMetatypesEv+0x4b8>
  5dbab4:	e59d405c 	ldr	r4, [sp, #92]
  5dbab8:	e244400c 	sub	r4, r4, #12	; 0xc
  5dbabc:	e1540008 	cmp	r4, r8
  5dbac0:	1a000081 	bne	5dbccc <_ZN17GameObjectManager13LoadMetatypesEv+0x528>
  5dbac4:	e59d0040 	ldr	r0, [sp, #64]
  5dbac8:	e3500000 	cmp	r0, #0	; 0x0
  5dbacc:	0a000001 	beq	5dbad8 <_ZN17GameObjectManager13LoadMetatypesEv+0x334>
  5dbad0:	e3a01000 	mov	r1, #0	; 0x0
  5dbad4:	ebf6c229 	bl	38c380 <_Z10CustomFreePvi>
  5dbad8:	e59d4038 	ldr	r4, [sp, #56]
  5dbadc:	e244400c 	sub	r4, r4, #12	; 0xc
  5dbae0:	e1540008 	cmp	r4, r8
  5dbae4:	1a00006f 	bne	5dbca8 <_ZN17GameObjectManager13LoadMetatypesEv+0x504>
  5dbae8:	e59d2014 	ldr	r2, [sp, #20]
  5dbaec:	e1a00007 	mov	r0, r7
  5dbaf0:	e59d101c 	ldr	r1, [sp, #28]
  5dbaf4:	e2899001 	add	r9, r9, #1	; 0x1
  5dbaf8:	e7923001 	ldr	r3, [r2, r1]
  5dbafc:	e2833008 	add	r3, r3, #8	; 0x8
  5dbb00:	e58d30d4 	str	r3, [sp, #212]
  5dbb04:	ebfd5ad2 	bl	532654 <_ZN12BufferStreamD1Ev>
  5dbb08:	e59d300c 	ldr	r3, [sp, #12]
  5dbb0c:	e306cdb7 	movw	ip, #28087	; 0x6db7
  5dbb10:	e34bc6db 	movt	ip, #46811	; 0xb6db
  5dbb14:	e5932010 	ldr	r2, [r3, #16]
  5dbb18:	e5931014 	ldr	r1, [r3, #20]
  5dbb1c:	e1a03009 	mov	r3, r9
  5dbb20:	e0621001 	rsb	r1, r2, r1
  5dbb24:	e1a011c1 	asr	r1, r1, #3
  5dbb28:	e001019c 	mul	r1, ip, r1
  5dbb2c:	e1510009 	cmp	r1, r9
  5dbb30:	8affff78 	bhi	5db918 <_ZN17GameObjectManager13LoadMetatypesEv+0x174>
  5dbb34:	e59d001c 	ldr	r0, [sp, #28]
  5dbb38:	e59d1014 	ldr	r1, [sp, #20]
  5dbb3c:	e7913000 	ldr	r3, [r1, r0]
  5dbb40:	e59d0028 	ldr	r0, [sp, #40]
  5dbb44:	e2833008 	add	r3, r3, #8	; 0x8
  5dbb48:	e58d30e4 	str	r3, [sp, #228]
  5dbb4c:	ebfd69ec 	bl	536304 <_ZN9ResStreamD1Ev>
  5dbb50:	e59d202c 	ldr	r2, [sp, #44]
  5dbb54:	e59dc014 	ldr	ip, [sp, #20]
  5dbb58:	e79c3002 	ldr	r3, [ip, r2]
  5dbb5c:	e59d2934 	ldr	r2, [sp, #2356]
  5dbb60:	e5933000 	ldr	r3, [r3]
  5dbb64:	e1520003 	cmp	r2, r3
  5dbb68:	1a00004d 	bne	5dbca4 <_ZN17GameObjectManager13LoadMetatypesEv+0x500>
  5dbb6c:	e28ddf4f 	add	sp, sp, #316	; 0x13c
  5dbb70:	e28ddb02 	add	sp, sp, #2048	; 0x800
  5dbb74:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5dbb78:	e594c028 	ldr	ip, [r4, #40]
  5dbb7c:	e062c00c 	rsb	ip, r2, ip
  5dbb80:	e1a0c14c 	asr	ip, ip, #2
  5dbb84:	e15b000c 	cmp	fp, ip
  5dbb88:	8a00000f 	bhi	5dbbcc <_ZN17GameObjectManager13LoadMetatypesEv+0x428>
  5dbb8c:	e1a00003 	mov	r0, r3
  5dbb90:	ebf8d802 	bl	411ba0 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIiEEPT_PKS3_S6_S4_>
  5dbb94:	e594c024 	ldr	ip, [r4, #36]
  5dbb98:	e08cc10b 	add	ip, ip, fp, lsl #2
  5dbb9c:	eaffffac 	b	5dba54 <_ZN17GameObjectManager13LoadMetatypesEv+0x2b0>
  5dbba0:	e1a0c10b 	lsl	ip, fp, #2
  5dbba4:	e58d1008 	str	r1, [sp, #8]
  5dbba8:	e1a0000c 	mov	r0, ip
  5dbbac:	e58d3004 	str	r3, [sp, #4]
  5dbbb0:	e58dc000 	str	ip, [sp]
  5dbbb4:	ebf6c1eb 	bl	38c368 <_Z11CustomAllocj>
  5dbbb8:	e59dc000 	ldr	ip, [sp]
  5dbbbc:	e59d3004 	ldr	r3, [sp, #4]
  5dbbc0:	e59d1008 	ldr	r1, [sp, #8]
  5dbbc4:	e1a0b000 	mov	fp, r0
  5dbbc8:	eaffff89 	b	5db9f4 <_ZN17GameObjectManager13LoadMetatypesEv+0x250>
  5dbbcc:	e083110c 	add	r1, r3, ip, lsl #2
  5dbbd0:	e1a00003 	mov	r0, r3
  5dbbd4:	ebf8d7f1 	bl	411ba0 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIiEEPT_PKS3_S6_S4_>
  5dbbd8:	e5943024 	ldr	r3, [r4, #36]
  5dbbdc:	e5942028 	ldr	r2, [r4, #40]
  5dbbe0:	e59d0040 	ldr	r0, [sp, #64]
  5dbbe4:	e0631002 	rsb	r1, r3, r2
  5dbbe8:	e59dc044 	ldr	ip, [sp, #68]
  5dbbec:	e3c11003 	bic	r1, r1, #3	; 0x3
  5dbbf0:	e0800001 	add	r0, r0, r1
  5dbbf4:	e150000c 	cmp	r0, ip
  5dbbf8:	0083c10b 	addeq	ip, r3, fp, lsl #2
  5dbbfc:	0affff94 	beq	5dba54 <_ZN17GameObjectManager13LoadMetatypesEv+0x2b0>
  5dbc00:	e2801004 	add	r1, r0, #4	; 0x4
  5dbc04:	e1a03005 	mov	r3, r5
  5dbc08:	e061c00c 	rsb	ip, r1, ip
  5dbc0c:	e3ccc003 	bic	ip, ip, #3	; 0x3
  5dbc10:	e28cc004 	add	ip, ip, #4	; 0x4
  5dbc14:	e0821003 	add	r1, r2, r3
  5dbc18:	e3510000 	cmp	r1, #0	; 0x0
  5dbc1c:	17901003 	ldrne	r1, [r0, r3]
  5dbc20:	17821003 	strne	r1, [r2, r3]
  5dbc24:	e2833004 	add	r3, r3, #4	; 0x4
  5dbc28:	e153000c 	cmp	r3, ip
  5dbc2c:	1afffff8 	bne	5dbc14 <_ZN17GameObjectManager13LoadMetatypesEv+0x470>
  5dbc30:	eaffffd7 	b	5dbb94 <_ZN17GameObjectManager13LoadMetatypesEv+0x3f0>
  5dbc34:	e0632006 	rsb	r2, r3, r6
  5dbc38:	e59d300c 	ldr	r3, [sp, #12]
  5dbc3c:	e1a01005 	mov	r1, r5
  5dbc40:	e2830010 	add	r0, r3, #16	; 0x10
  5dbc44:	e1a03004 	mov	r3, r4
  5dbc48:	eb00149a 	bl	5e0eb8 <_ZNSt6vectorI12MetatypeInfo13GameAllocatorIS0_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS0_S3_EEjRKS0_>
  5dbc4c:	eaffff0e 	b	5db88c <_ZN17GameObjectManager13LoadMetatypesEv+0xe8>
  5dbc50:	e59f00a8 	ldr	r0, [pc, #168]	; 5dbd00 <_ZN17GameObjectManager13LoadMetatypesEv+0x55c>
  5dbc54:	e58d001c 	str	r0, [sp, #28]
  5dbc58:	eaffffb5 	b	5dbb34 <_ZN17GameObjectManager13LoadMetatypesEv+0x390>
  5dbc5c:	e2840008 	add	r0, r4, #8	; 0x8
  5dbc60:	e3e01000 	mvn	r1, #0	; 0x0
  5dbc64:	eb1aa09d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5dbc68:	e3500000 	cmp	r0, #0	; 0x0
  5dbc6c:	caffff90 	bgt	5dbab4 <_ZN17GameObjectManager13LoadMetatypesEv+0x310>
  5dbc70:	e1a00004 	mov	r0, r4
  5dbc74:	e3a01000 	mov	r1, #0	; 0x0
  5dbc78:	ebf6c1c0 	bl	38c380 <_Z10CustomFreePvi>
  5dbc7c:	eaffff8c 	b	5dbab4 <_ZN17GameObjectManager13LoadMetatypesEv+0x310>
  5dbc80:	e2840008 	add	r0, r4, #8	; 0x8
  5dbc84:	e3e01000 	mvn	r1, #0	; 0x0
  5dbc88:	eb1aa094 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5dbc8c:	e3500000 	cmp	r0, #0	; 0x0
  5dbc90:	caffff83 	bgt	5dbaa4 <_ZN17GameObjectManager13LoadMetatypesEv+0x300>
  5dbc94:	e1a00004 	mov	r0, r4
  5dbc98:	e3a01000 	mov	r1, #0	; 0x0
  5dbc9c:	ebf6c1b7 	bl	38c380 <_Z10CustomFreePvi>
  5dbca0:	eaffff7f 	b	5dbaa4 <_ZN17GameObjectManager13LoadMetatypesEv+0x300>
  5dbca4:	ebf65360 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5dbca8:	e2840008 	add	r0, r4, #8	; 0x8
  5dbcac:	e3e01000 	mvn	r1, #0	; 0x0
  5dbcb0:	eb1aa08a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5dbcb4:	e3500000 	cmp	r0, #0	; 0x0
  5dbcb8:	caffff8a 	bgt	5dbae8 <_ZN17GameObjectManager13LoadMetatypesEv+0x344>
  5dbcbc:	e1a00004 	mov	r0, r4
  5dbcc0:	e3a01000 	mov	r1, #0	; 0x0
  5dbcc4:	ebf6c1ad 	bl	38c380 <_Z10CustomFreePvi>
  5dbcc8:	eaffff86 	b	5dbae8 <_ZN17GameObjectManager13LoadMetatypesEv+0x344>
  5dbccc:	e2840008 	add	r0, r4, #8	; 0x8
  5dbcd0:	e3e01000 	mvn	r1, #0	; 0x0
  5dbcd4:	eb1aa081 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5dbcd8:	e3500000 	cmp	r0, #0	; 0x0
  5dbcdc:	caffff78 	bgt	5dbac4 <_ZN17GameObjectManager13LoadMetatypesEv+0x320>
  5dbce0:	e1a00004 	mov	r0, r4
  5dbce4:	e3a01000 	mov	r1, #0	; 0x0
  5dbce8:	ebf6c1a4 	bl	38c380 <_Z10CustomFreePvi>
  5dbcec:	eaffff74 	b	5dbac4 <_ZN17GameObjectManager13LoadMetatypesEv+0x320>
  5dbcf0:	00004038 	.word	0x00004038
  5dbcf4:	008a9cec 	.word	0x008a9cec
  5dbcf8:	007773d0 	.word	0x007773d0
  5dbcfc:	000041b8 	.word	0x000041b8
  5dbd00:	00003058 	.word	0x00003058
  5dbd04:	007772d0 	.word	0x007772d0
