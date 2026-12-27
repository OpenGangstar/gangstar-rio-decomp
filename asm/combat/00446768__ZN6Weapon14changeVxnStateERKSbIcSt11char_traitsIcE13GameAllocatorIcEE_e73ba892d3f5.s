/* _ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * Weapon::changeVxnState(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20438
 * Address: 0x00446768  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20438
 * Status: analysis listing
 */

00446768 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  446768:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  44676c:	e5903148 	ldr	r3, [r0, #328]
  446770:	e5918000 	ldr	r8, [r1]
  446774:	e24dd00c 	sub	sp, sp, #12	; 0xc
  446778:	e1a05000 	mov	r5, r0
  44677c:	e1a06001 	mov	r6, r1
  446780:	e513a00c 	ldr	sl, [r3, #-12]
  446784:	e1a00003 	mov	r0, r3
  446788:	e518700c 	ldr	r7, [r8, #-12]
  44678c:	e1a01008 	mov	r1, r8
  446790:	e59f412c 	ldr	r4, [pc, #300]	; 4468c4 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x15c>
  446794:	e157000a 	cmp	r7, sl
  446798:	31a02007 	movcc	r2, r7
  44679c:	21a0200a 	movcs	r2, sl
  4467a0:	ebfca95b 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4467a4:	e08f4004 	add	r4, pc, r4
  4467a8:	e3500000 	cmp	r0, #0	; 0x0
  4467ac:	0a00001a 	beq	44681c <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb4>
  4467b0:	e59f3110 	ldr	r3, [pc, #272]	; 4468c8 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x160>
  4467b4:	e7947003 	ldr	r7, [r4, r3]
  4467b8:	e597a000 	ldr	sl, [r7]
  4467bc:	e35a0000 	cmp	sl, #0	; 0x0
  4467c0:	0a000019 	beq	44682c <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc4>
  4467c4:	e1a0000a 	mov	r0, sl
  4467c8:	e1a02008 	mov	r2, r8
  4467cc:	e2851e12 	add	r1, r5, #288	; 0x120
  4467d0:	eb03ed0a 	bl	541c00 <_ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc>
  4467d4:	e5966000 	ldr	r6, [r6]
  4467d8:	e5957148 	ldr	r7, [r5, #328]
  4467dc:	e1570006 	cmp	r7, r6
  4467e0:	0a00000f 	beq	446824 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xbc>
  4467e4:	e246600c 	sub	r6, r6, #12	; 0xc
  4467e8:	e5963008 	ldr	r3, [r6, #8]
  4467ec:	e3530000 	cmp	r3, #0	; 0x0
  4467f0:	ba00002a 	blt	4468a0 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x138>
  4467f4:	e59f30d0 	ldr	r3, [pc, #208]	; 4468cc <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x164>
  4467f8:	e7944003 	ldr	r4, [r4, r3]
  4467fc:	e1560004 	cmp	r6, r4
  446800:	1a000017 	bne	446864 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xfc>
  446804:	e286600c 	add	r6, r6, #12	; 0xc
  446808:	e247700c 	sub	r7, r7, #12	; 0xc
  44680c:	e1540007 	cmp	r4, r7
  446810:	1a000018 	bne	446878 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x110>
  446814:	e5856148 	str	r6, [r5, #328]
  446818:	ea000001 	b	446824 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xbc>
  44681c:	e15a0007 	cmp	sl, r7
  446820:	1affffe2 	bne	4467b0 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x48>
  446824:	e28dd00c 	add	sp, sp, #12	; 0xc
  446828:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  44682c:	eb1327a9 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  446830:	e59f1098 	ldr	r1, [pc, #152]	; 4468d0 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x168>
  446834:	e30021df 	movw	r2, #479	; 0x1df
  446838:	e3a03001 	mov	r3, #1	; 0x1
  44683c:	e08f1001 	add	r1, pc, r1
  446840:	e1a08000 	mov	r8, r0
  446844:	e3a00f56 	mov	r0, #344	; 0x158
  446848:	ebfd1697 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44684c:	e1a01008 	mov	r1, r8
  446850:	e1a0a000 	mov	sl, r0
  446854:	eb03e76d 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  446858:	e587a000 	str	sl, [r7]
  44685c:	e5968000 	ldr	r8, [r6]
  446860:	eaffffd7 	b	4467c4 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5c>
  446864:	e2860008 	add	r0, r6, #8	; 0x8
  446868:	e3a01001 	mov	r1, #1	; 0x1
  44686c:	eb20f5e4 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  446870:	e5957148 	ldr	r7, [r5, #328]
  446874:	eaffffe2 	b	446804 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x9c>
  446878:	e2870008 	add	r0, r7, #8	; 0x8
  44687c:	e3e01000 	mvn	r1, #0	; 0x0
  446880:	eb20f596 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  446884:	e3500000 	cmp	r0, #0	; 0x0
  446888:	caffffe1 	bgt	446814 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xac>
  44688c:	e1a00007 	mov	r0, r7
  446890:	e3a01000 	mov	r1, #0	; 0x0
  446894:	ebfd16b9 	bl	38c380 <_Z10CustomFreePvi>
  446898:	e5856148 	str	r6, [r5, #328]
  44689c:	eaffffe0 	b	446824 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xbc>
  4468a0:	e1a00006 	mov	r0, r6
  4468a4:	e28d1004 	add	r1, sp, #4	; 0x4
  4468a8:	e3a02000 	mov	r2, #0	; 0x0
  4468ac:	ebff0f43 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4468b0:	e59f3014 	ldr	r3, [pc, #20]	; 4468cc <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x164>
  4468b4:	e5957148 	ldr	r7, [r5, #328]
  4468b8:	e7944003 	ldr	r4, [r4, r3]
  4468bc:	e1a06000 	mov	r6, r0
  4468c0:	eaffffd0 	b	446808 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa0>
  4468c4:	00a3ed00 	.word	0x00a3ed00
  4468c8:	00001ad4 	.word	0x00001ad4
  4468cc:	000041b8 	.word	0x000041b8
  4468d0:	008e36fc 	.word	0x008e36fc
