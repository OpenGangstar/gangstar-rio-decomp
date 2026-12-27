/* _ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE
 * SideMission::getCheckpoints(int, std::vector<Checkpoint*, GameAllocator<Checkpoint*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27934
 * Address: 0x0047b7e4  Size: 0x1ec
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27934
 * Status: analysis listing
 */

0047b7e4 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>:
  47b7e4:	e59f31dc 	ldr	r3, [pc, #476]	; 47b9c8 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x1e4>
  47b7e8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47b7ec:	e1a06000 	mov	r6, r0
  47b7f0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47b7f4:	e1a05001 	mov	r5, r1
  47b7f8:	e79f0003 	ldr	r0, [pc, r3]
  47b7fc:	e3a01002 	mov	r1, #2	; 0x2
  47b800:	eb058936 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  47b804:	e2504000 	subs	r4, r0, #0	; 0x0
  47b808:	0a000017 	beq	47b86c <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x88>
  47b80c:	e3e08103 	mvn	r8, #-1073741824	; 0xc0000000
  47b810:	ea000002 	b	47b820 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x3c>
  47b814:	e5944014 	ldr	r4, [r4, #20]
  47b818:	e3540000 	cmp	r4, #0	; 0x0
  47b81c:	0a000012 	beq	47b86c <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x88>
  47b820:	e594304c 	ldr	r3, [r4, #76]
  47b824:	e5933010 	ldr	r3, [r3, #16]
  47b828:	e353000b 	cmp	r3, #11	; 0xb
  47b82c:	1afffff8 	bne	47b814 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x30>
  47b830:	e5943050 	ldr	r3, [r4, #80]
  47b834:	e1530006 	cmp	r3, r6
  47b838:	1afffff5 	bne	47b814 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x30>
  47b83c:	e595b004 	ldr	fp, [r5, #4]
  47b840:	e595a008 	ldr	sl, [r5, #8]
  47b844:	e15b000a 	cmp	fp, sl
  47b848:	0a000009 	beq	47b874 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x90>
  47b84c:	e35b0000 	cmp	fp, #0	; 0x0
  47b850:	158b4000 	strne	r4, [fp]
  47b854:	1595b004 	ldrne	fp, [r5, #4]
  47b858:	e28bb004 	add	fp, fp, #4	; 0x4
  47b85c:	e585b004 	str	fp, [r5, #4]
  47b860:	e5944014 	ldr	r4, [r4, #20]
  47b864:	e3540000 	cmp	r4, #0	; 0x0
  47b868:	1affffec 	bne	47b820 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x3c>
  47b86c:	e28dd00c 	add	sp, sp, #12	; 0xc
  47b870:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47b874:	e1a00005 	mov	r0, r5
  47b878:	eb0055bc 	bl	490f70 <_ZNKSt6vectorIP10Checkpoint13GameAllocatorIS1_EE4sizeEv>
  47b87c:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  47b880:	0a00004d 	beq	47b9bc <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x1d8>
  47b884:	e1a00005 	mov	r0, r5
  47b888:	eb0055b8 	bl	490f70 <_ZNKSt6vectorIP10Checkpoint13GameAllocatorIS1_EE4sizeEv>
  47b88c:	e1a07000 	mov	r7, r0
  47b890:	e1a00005 	mov	r0, r5
  47b894:	eb0055b5 	bl	490f70 <_ZNKSt6vectorIP10Checkpoint13GameAllocatorIS1_EE4sizeEv>
  47b898:	e3500001 	cmp	r0, #1	; 0x1
  47b89c:	20877000 	addcs	r7, r7, r0
  47b8a0:	32877001 	addcc	r7, r7, #1	; 0x1
  47b8a4:	e1a00005 	mov	r0, r5
  47b8a8:	eb0055b0 	bl	490f70 <_ZNKSt6vectorIP10Checkpoint13GameAllocatorIS1_EE4sizeEv>
  47b8ac:	e1570000 	cmp	r7, r0
  47b8b0:	33e09003 	mvncc	r9, #3	; 0x3
  47b8b4:	33e07103 	mvncc	r7, #-1073741824	; 0xc0000000
  47b8b8:	2a000035 	bcs	47b994 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x1b0>
  47b8bc:	e5953000 	ldr	r3, [r5]
  47b8c0:	e3570000 	cmp	r7, #0	; 0x0
  47b8c4:	e063300b 	rsb	r3, r3, fp
  47b8c8:	e1a03143 	asr	r3, r3, #2
  47b8cc:	1a000034 	bne	47b9a4 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x1c0>
  47b8d0:	e0872103 	add	r2, r7, r3, lsl #2
  47b8d4:	e3520000 	cmp	r2, #0	; 0x0
  47b8d8:	17874103 	strne	r4, [r7, r3, lsl #2]
  47b8dc:	e5951000 	ldr	r1, [r5]
  47b8e0:	e15b0001 	cmp	fp, r1
  47b8e4:	01a03007 	moveq	r3, r7
  47b8e8:	0a00000d 	beq	47b924 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x140>
  47b8ec:	e2810004 	add	r0, r1, #4	; 0x4
  47b8f0:	e3a03000 	mov	r3, #0	; 0x0
  47b8f4:	e060000a 	rsb	r0, r0, sl
  47b8f8:	e3c00003 	bic	r0, r0, #3	; 0x3
  47b8fc:	e2800004 	add	r0, r0, #4	; 0x4
  47b900:	e0872003 	add	r2, r7, r3
  47b904:	e3520000 	cmp	r2, #0	; 0x0
  47b908:	17912003 	ldrne	r2, [r1, r3]
  47b90c:	17872003 	strne	r2, [r7, r3]
  47b910:	e2833004 	add	r3, r3, #4	; 0x4
  47b914:	e1530000 	cmp	r3, r0
  47b918:	1afffff8 	bne	47b900 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x11c>
  47b91c:	e081b003 	add	fp, r1, r3
  47b920:	e0873003 	add	r3, r7, r3
  47b924:	e5950004 	ldr	r0, [r5, #4]
  47b928:	e283a004 	add	sl, r3, #4	; 0x4
  47b92c:	e15b0000 	cmp	fp, r0
  47b930:	0a00000d 	beq	47b96c <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x188>
  47b934:	e1a0200b 	mov	r2, fp
  47b938:	e1a0300a 	mov	r3, sl
  47b93c:	e3530000 	cmp	r3, #0	; 0x0
  47b940:	15921000 	ldrne	r1, [r2]
  47b944:	e2822004 	add	r2, r2, #4	; 0x4
  47b948:	15831000 	strne	r1, [r3]
  47b94c:	e1500002 	cmp	r0, r2
  47b950:	e2833004 	add	r3, r3, #4	; 0x4
  47b954:	1afffff8 	bne	47b93c <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x158>
  47b958:	e28b3004 	add	r3, fp, #4	; 0x4
  47b95c:	e0633000 	rsb	r3, r3, r0
  47b960:	e3c33003 	bic	r3, r3, #3	; 0x3
  47b964:	e2833004 	add	r3, r3, #4	; 0x4
  47b968:	e08aa003 	add	sl, sl, r3
  47b96c:	e5950000 	ldr	r0, [r5]
  47b970:	e3500000 	cmp	r0, #0	; 0x0
  47b974:	0a000001 	beq	47b980 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x19c>
  47b978:	e3a01000 	mov	r1, #0	; 0x0
  47b97c:	ebfc427f 	bl	38c380 <_Z10CustomFreePvi>
  47b980:	e0879009 	add	r9, r7, r9
  47b984:	e585a004 	str	sl, [r5, #4]
  47b988:	e5859008 	str	r9, [r5, #8]
  47b98c:	e5857000 	str	r7, [r5]
  47b990:	eaffff9f 	b	47b814 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x30>
  47b994:	e1570008 	cmp	r7, r8
  47b998:	21a07008 	movcs	r7, r8
  47b99c:	e1a09107 	lsl	r9, r7, #2
  47b9a0:	eaffffc5 	b	47b8bc <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0xd8>
  47b9a4:	e1a00009 	mov	r0, r9
  47b9a8:	e58d3004 	str	r3, [sp, #4]
  47b9ac:	ebfc426d 	bl	38c368 <_Z11CustomAllocj>
  47b9b0:	e59d3004 	ldr	r3, [sp, #4]
  47b9b4:	e1a07000 	mov	r7, r0
  47b9b8:	eaffffc4 	b	47b8d0 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0xec>
  47b9bc:	e59f0008 	ldr	r0, [pc, #8]	; 47b9cc <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x1e8>
  47b9c0:	e08f0000 	add	r0, pc, r0
  47b9c4:	eb1ef6d9 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  47b9c8:	00a0d2ac 	.word	0x00a0d2ac
  47b9cc:	008ae4dc 	.word	0x008ae4dc
