/* _ZN3GPSC2Ev
 * GPS::GPS()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19753
 * Address: 0x0042a86c  Size: 0x7a4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 19753
 * Status: analysis listing
 */

0042a86c <_ZN3GPSC2Ev>:
  42a86c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  42a870:	eddf7aed 	flds	s15, [pc, #948]
  42a874:	edc07a0d 	fsts	s15, [r0, #52]
  42a878:	edc07a02 	fsts	s15, [r0, #8]
  42a87c:	edc07a03 	fsts	s15, [r0, #12]
  42a880:	edc07a04 	fsts	s15, [r0, #16]
  42a884:	edc07a05 	fsts	s15, [r0, #20]
  42a888:	edc07a06 	fsts	s15, [r0, #24]
  42a88c:	edc07a07 	fsts	s15, [r0, #28]
  42a890:	edc07a08 	fsts	s15, [r0, #32]
  42a894:	edc07a09 	fsts	s15, [r0, #36]
  42a898:	edc07a0a 	fsts	s15, [r0, #40]
  42a89c:	edc07a0b 	fsts	s15, [r0, #44]
  42a8a0:	edc07a0c 	fsts	s15, [r0, #48]
  42a8a4:	eef77a08 	fconsts	s15, #120
  42a8a8:	e3a05000 	mov	r5, #0	; 0x0
  42a8ac:	e1a03005 	mov	r3, r5
  42a8b0:	e3a07001 	mov	r7, #1	; 0x1
  42a8b4:	e7c73015 	bfi	r3, r5, #0, #8
  42a8b8:	e5805000 	str	r5, [r0]
  42a8bc:	e7cf3415 	bfi	r3, r5, #8, #8
  42a8c0:	e5c05038 	strb	r5, [r0, #56]
  42a8c4:	e38338ff 	orr	r3, r3, #16711680	; 0xff0000
  42a8c8:	e5c05039 	strb	r5, [r0, #57]
  42a8cc:	e5805040 	str	r5, [r0, #64]
  42a8d0:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  42a8d4:	e5c0703a 	strb	r7, [r0, #58]
  42a8d8:	e3072abc 	movw	r2, #31420	; 0x7abc
  42a8dc:	e5c0703b 	strb	r7, [r0, #59]
  42a8e0:	e3402001 	movt	r2, #1	; 0x1
  42a8e4:	e5805044 	str	r5, [r0, #68]
  42a8e8:	e24dd044 	sub	sp, sp, #68	; 0x44
  42a8ec:	e580504c 	str	r5, [r0, #76]
  42a8f0:	e1a04000 	mov	r4, r0
  42a8f4:	e5805050 	str	r5, [r0, #80]
  42a8f8:	e5805054 	str	r5, [r0, #84]
  42a8fc:	e5805058 	str	r5, [r0, #88]
  42a900:	e580505c 	str	r5, [r0, #92]
  42a904:	e5805060 	str	r5, [r0, #96]
  42a908:	e5805064 	str	r5, [r0, #100]
  42a90c:	e5805068 	str	r5, [r0, #104]
  42a910:	e580506c 	str	r5, [r0, #108]
  42a914:	e5805070 	str	r5, [r0, #112]
  42a918:	e5805074 	str	r5, [r0, #116]
  42a91c:	e5805078 	str	r5, [r0, #120]
  42a920:	e580507c 	str	r5, [r0, #124]
  42a924:	e5805080 	str	r5, [r0, #128]
  42a928:	edc07a0f 	fsts	s15, [r0, #60]
  42a92c:	e5803048 	str	r3, [r0, #72]
  42a930:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  42a934:	e58030d0 	str	r3, [r0, #208]
  42a938:	eddf7abc 	flds	s15, [pc, #752]
  42a93c:	e59f32f8 	ldr	r3, [pc, #760]	; 42ac3c <_ZN3GPSC2Ev+0x3d0>
  42a940:	edc07a32 	fsts	s15, [r0, #200]
  42a944:	e5805084 	str	r5, [r0, #132]
  42a948:	eddf7ab9 	flds	s15, [pc, #740]
  42a94c:	e79f3003 	ldr	r3, [pc, r3]
  42a950:	edc07a33 	fsts	s15, [r0, #204]
  42a954:	e5805088 	str	r5, [r0, #136]
  42a958:	eddf7ab6 	flds	s15, [pc, #728]
  42a95c:	e580508c 	str	r5, [r0, #140]
  42a960:	edc07a37 	fsts	s15, [r0, #220]
  42a964:	e5805090 	str	r5, [r0, #144]
  42a968:	e5805094 	str	r5, [r0, #148]
  42a96c:	e5805098 	str	r5, [r0, #152]
  42a970:	e580509c 	str	r5, [r0, #156]
  42a974:	e58050a0 	str	r5, [r0, #160]
  42a978:	e58050a4 	str	r5, [r0, #164]
  42a97c:	e58050a8 	str	r5, [r0, #168]
  42a980:	e58050ac 	str	r5, [r0, #172]
  42a984:	e58050b0 	str	r5, [r0, #176]
  42a988:	e58050b4 	str	r5, [r0, #180]
  42a98c:	e58050b8 	str	r5, [r0, #184]
  42a990:	e58050bc 	str	r5, [r0, #188]
  42a994:	e58050c0 	str	r5, [r0, #192]
  42a998:	e58050c4 	str	r5, [r0, #196]
  42a99c:	e58050d8 	str	r5, [r0, #216]
  42a9a0:	e5933000 	ldr	r3, [r3]
  42a9a4:	e7933002 	ldr	r3, [r3, r2]
  42a9a8:	e593301c 	ldr	r3, [r3, #28]
  42a9ac:	e1a00003 	mov	r0, r3
  42a9b0:	e5933000 	ldr	r3, [r3]
  42a9b4:	e1a0e00f 	mov	lr, pc
  42a9b8:	e593f010 	ldr	pc, [r3, #16]
  42a9bc:	e58400d4 	str	r0, [r4, #212]
  42a9c0:	ebfd9b00 	bl	3915c8 <_Z14GetVideoDriverv>
  42a9c4:	e1a02005 	mov	r2, r5
  42a9c8:	e3a03004 	mov	r3, #4	; 0x4
  42a9cc:	e1a06000 	mov	r6, r0
  42a9d0:	e28d003c 	add	r0, sp, #60	; 0x3c
  42a9d4:	e1a01006 	mov	r1, r6
  42a9d8:	e596c000 	ldr	ip, [r6]
  42a9dc:	e58d5000 	str	r5, [sp]
  42a9e0:	e98d00a0 	stmib	sp, {r5, r7}
  42a9e4:	e1a0e00f 	mov	lr, pc
  42a9e8:	e59cf058 	ldr	pc, [ip, #88]
  42a9ec:	e59d803c 	ldr	r8, [sp, #60]
  42a9f0:	e1580005 	cmp	r8, r5
  42a9f4:	0a000002 	beq	42aa04 <_ZN3GPSC2Ev+0x198>
  42a9f8:	e1a01007 	mov	r1, r7
  42a9fc:	e2880004 	add	r0, r8, #4	; 0x4
  42aa00:	ebfd708e 	bl	386c40 <__aeabi_uwrite8+0x610>
  42aa04:	e59450b8 	ldr	r5, [r4, #184]
  42aa08:	e58480b8 	str	r8, [r4, #184]
  42aa0c:	e3550000 	cmp	r5, #0	; 0x0
  42aa10:	0a000004 	beq	42aa28 <_ZN3GPSC2Ev+0x1bc>
  42aa14:	e2850004 	add	r0, r5, #4	; 0x4
  42aa18:	e3a01001 	mov	r1, #1	; 0x1
  42aa1c:	ebfd7095 	bl	386c78 <__aeabi_uwrite8+0x648>
  42aa20:	e3500000 	cmp	r0, #0	; 0x0
  42aa24:	0a00012e 	beq	42aee4 <_ZN3GPSC2Ev+0x678>
  42aa28:	e59d503c 	ldr	r5, [sp, #60]
  42aa2c:	e3550000 	cmp	r5, #0	; 0x0
  42aa30:	0a000004 	beq	42aa48 <_ZN3GPSC2Ev+0x1dc>
  42aa34:	e2850004 	add	r0, r5, #4	; 0x4
  42aa38:	e3a01001 	mov	r1, #1	; 0x1
  42aa3c:	ebfd708d 	bl	386c78 <__aeabi_uwrite8+0x648>
  42aa40:	e3500000 	cmp	r0, #0	; 0x0
  42aa44:	0a00015f 	beq	42afc8 <_ZN3GPSC2Ev+0x75c>
  42aa48:	e3a03000 	mov	r3, #0	; 0x0
  42aa4c:	e596c000 	ldr	ip, [r6]
  42aa50:	e1a02003 	mov	r2, r3
  42aa54:	e58d3000 	str	r3, [sp]
  42aa58:	e58d3004 	str	r3, [sp, #4]
  42aa5c:	e3a05001 	mov	r5, #1	; 0x1
  42aa60:	e28d0038 	add	r0, sp, #56	; 0x38
  42aa64:	e58d5008 	str	r5, [sp, #8]
  42aa68:	e1a01006 	mov	r1, r6
  42aa6c:	e3a03004 	mov	r3, #4	; 0x4
  42aa70:	e1a0e00f 	mov	lr, pc
  42aa74:	e59cf058 	ldr	pc, [ip, #88]
  42aa78:	e59d7038 	ldr	r7, [sp, #56]
  42aa7c:	e3570000 	cmp	r7, #0	; 0x0
  42aa80:	0a000002 	beq	42aa90 <_ZN3GPSC2Ev+0x224>
  42aa84:	e1a01005 	mov	r1, r5
  42aa88:	e2870004 	add	r0, r7, #4	; 0x4
  42aa8c:	ebfd706b 	bl	386c40 <__aeabi_uwrite8+0x610>
  42aa90:	e59450bc 	ldr	r5, [r4, #188]
  42aa94:	e58470bc 	str	r7, [r4, #188]
  42aa98:	e3550000 	cmp	r5, #0	; 0x0
  42aa9c:	0a000004 	beq	42aab4 <_ZN3GPSC2Ev+0x248>
  42aaa0:	e2850004 	add	r0, r5, #4	; 0x4
  42aaa4:	e3a01001 	mov	r1, #1	; 0x1
  42aaa8:	ebfd7072 	bl	386c78 <__aeabi_uwrite8+0x648>
  42aaac:	e3500000 	cmp	r0, #0	; 0x0
  42aab0:	0a000102 	beq	42aec0 <_ZN3GPSC2Ev+0x654>
  42aab4:	e59d5038 	ldr	r5, [sp, #56]
  42aab8:	e3550000 	cmp	r5, #0	; 0x0
  42aabc:	0a000004 	beq	42aad4 <_ZN3GPSC2Ev+0x268>
  42aac0:	e2850004 	add	r0, r5, #4	; 0x4
  42aac4:	e3a01001 	mov	r1, #1	; 0x1
  42aac8:	ebfd706a 	bl	386c78 <__aeabi_uwrite8+0x648>
  42aacc:	e3500000 	cmp	r0, #0	; 0x0
  42aad0:	0a000133 	beq	42afa4 <_ZN3GPSC2Ev+0x738>
  42aad4:	e3a05001 	mov	r5, #1	; 0x1
  42aad8:	e596c000 	ldr	ip, [r6]
  42aadc:	e3a03000 	mov	r3, #0	; 0x0
  42aae0:	e98d0028 	stmib	sp, {r3, r5}
  42aae4:	e28d0034 	add	r0, sp, #52	; 0x34
  42aae8:	e58d3000 	str	r3, [sp]
  42aaec:	e1a01006 	mov	r1, r6
  42aaf0:	e1a02005 	mov	r2, r5
  42aaf4:	e3a03004 	mov	r3, #4	; 0x4
  42aaf8:	e1a0e00f 	mov	lr, pc
  42aafc:	e59cf058 	ldr	pc, [ip, #88]
  42ab00:	e59d7034 	ldr	r7, [sp, #52]
  42ab04:	e3570000 	cmp	r7, #0	; 0x0
  42ab08:	0a000002 	beq	42ab18 <_ZN3GPSC2Ev+0x2ac>
  42ab0c:	e1a01005 	mov	r1, r5
  42ab10:	e2870004 	add	r0, r7, #4	; 0x4
  42ab14:	ebfd7049 	bl	386c40 <__aeabi_uwrite8+0x610>
  42ab18:	e59450c0 	ldr	r5, [r4, #192]
  42ab1c:	e58470c0 	str	r7, [r4, #192]
  42ab20:	e3550000 	cmp	r5, #0	; 0x0
  42ab24:	0a000004 	beq	42ab3c <_ZN3GPSC2Ev+0x2d0>
  42ab28:	e2850004 	add	r0, r5, #4	; 0x4
  42ab2c:	e3a01001 	mov	r1, #1	; 0x1
  42ab30:	ebfd7050 	bl	386c78 <__aeabi_uwrite8+0x648>
  42ab34:	e3500000 	cmp	r0, #0	; 0x0
  42ab38:	0a0000d7 	beq	42ae9c <_ZN3GPSC2Ev+0x630>
  42ab3c:	e59d5034 	ldr	r5, [sp, #52]
  42ab40:	e3550000 	cmp	r5, #0	; 0x0
  42ab44:	0a000004 	beq	42ab5c <_ZN3GPSC2Ev+0x2f0>
  42ab48:	e2850004 	add	r0, r5, #4	; 0x4
  42ab4c:	e3a01001 	mov	r1, #1	; 0x1
  42ab50:	ebfd7048 	bl	386c78 <__aeabi_uwrite8+0x648>
  42ab54:	e3500000 	cmp	r0, #0	; 0x0
  42ab58:	0a000123 	beq	42afec <_ZN3GPSC2Ev+0x780>
  42ab5c:	e28d0030 	add	r0, sp, #48	; 0x30
  42ab60:	e3a01000 	mov	r1, #0	; 0x0
  42ab64:	e3a02701 	mov	r2, #262144	; 0x40000
  42ab68:	eb0c5179 	bl	73f154 <_ZN6glitch5video14CVertexStreams8allocateEhj>
  42ab6c:	e59d5030 	ldr	r5, [sp, #48]
  42ab70:	e3550000 	cmp	r5, #0	; 0x0
  42ab74:	0a000002 	beq	42ab84 <_ZN3GPSC2Ev+0x318>
  42ab78:	e1a00005 	mov	r0, r5
  42ab7c:	e3a01001 	mov	r1, #1	; 0x1
  42ab80:	ebfd702e 	bl	386c40 <__aeabi_uwrite8+0x610>
  42ab84:	e59470c4 	ldr	r7, [r4, #196]
  42ab88:	e58450c4 	str	r5, [r4, #196]
  42ab8c:	e3570000 	cmp	r7, #0	; 0x0
  42ab90:	0a000004 	beq	42aba8 <_ZN3GPSC2Ev+0x33c>
  42ab94:	e1a00007 	mov	r0, r7
  42ab98:	e3a01001 	mov	r1, #1	; 0x1
  42ab9c:	ebfd7035 	bl	386c78 <__aeabi_uwrite8+0x648>
  42aba0:	e3500000 	cmp	r0, #0	; 0x0
  42aba4:	0a0000b7 	beq	42ae88 <_ZN3GPSC2Ev+0x61c>
  42aba8:	e59d5030 	ldr	r5, [sp, #48]
  42abac:	e3550000 	cmp	r5, #0	; 0x0
  42abb0:	0a000004 	beq	42abc8 <_ZN3GPSC2Ev+0x35c>
  42abb4:	e1a00005 	mov	r0, r5
  42abb8:	e3a01001 	mov	r1, #1	; 0x1
  42abbc:	ebfd702d 	bl	386c78 <__aeabi_uwrite8+0x648>
  42abc0:	e3500000 	cmp	r0, #0	; 0x0
  42abc4:	0a00009e 	beq	42ae44 <_ZN3GPSC2Ev+0x5d8>
  42abc8:	e594a0c4 	ldr	sl, [r4, #196]
  42abcc:	e35a0000 	cmp	sl, #0	; 0x0
  42abd0:	0a0000a2 	beq	42ae60 <_ZN3GPSC2Ev+0x5f4>
  42abd4:	e59470b8 	ldr	r7, [r4, #184]
  42abd8:	e3570000 	cmp	r7, #0	; 0x0
  42abdc:	028a5014 	addeq	r5, sl, #20	; 0x14
  42abe0:	0a000007 	beq	42ac04 <_ZN3GPSC2Ev+0x398>
  42abe4:	e2878004 	add	r8, r7, #4	; 0x4
  42abe8:	e3a01001 	mov	r1, #1	; 0x1
  42abec:	e1a00008 	mov	r0, r8
  42abf0:	e28a5014 	add	r5, sl, #20	; 0x14
  42abf4:	ebfd7011 	bl	386c40 <__aeabi_uwrite8+0x610>
  42abf8:	e1a00008 	mov	r0, r8
  42abfc:	e3a01001 	mov	r1, #1	; 0x1
  42ac00:	ebfd700e 	bl	386c40 <__aeabi_uwrite8+0x610>
  42ac04:	e5958000 	ldr	r8, [r5]
  42ac08:	e5857000 	str	r7, [r5]
  42ac0c:	e3580000 	cmp	r8, #0	; 0x0
  42ac10:	0a000012 	beq	42ac60 <_ZN3GPSC2Ev+0x3f4>
  42ac14:	e2880004 	add	r0, r8, #4	; 0x4
  42ac18:	e3a01001 	mov	r1, #1	; 0x1
  42ac1c:	ebfd7015 	bl	386c78 <__aeabi_uwrite8+0x648>
  42ac20:	e3500000 	cmp	r0, #0	; 0x0
  42ac24:	0a00007d 	beq	42ae20 <_ZN3GPSC2Ev+0x5b4>
  42ac28:	ea00000c 	b	42ac60 <_ZN3GPSC2Ev+0x3f4>
  42ac2c:	00000000 	.word	0x00000000
  42ac30:	48afc800 	.word	0x48afc800
  42ac34:	4b3aeb90 	.word	0x4b3aeb90
  42ac38:	4b095440 	.word	0x4b095440
  42ac3c:	00a5f338 	.word	0x00a5f338
  42ac40:	00901c7c 	.word	0x00901c7c
  42ac44:	0090b868 	.word	0x0090b868
  42ac48:	008fef24 	.word	0x008fef24
  42ac4c:	0090c3e0 	.word	0x0090c3e0
  42ac50:	008fef58 	.word	0x008fef58
  42ac54:	008fee08 	.word	0x008fee08
  42ac58:	0090c2c4 	.word	0x0090c2c4
  42ac5c:	008fee3c 	.word	0x008fee3c
  42ac60:	e3a01000 	mov	r1, #0	; 0x0
  42ac64:	e3a0300c 	mov	r3, #12	; 0xc
  42ac68:	e5851004 	str	r1, [r5, #4]
  42ac6c:	e1a0000a 	mov	r0, sl
  42ac70:	e1c530be 	strh	r3, [r5, #14]
  42ac74:	e3a03006 	mov	r3, #6	; 0x6
  42ac78:	e1c530ba 	strh	r3, [r5, #10]
  42ac7c:	e3a03003 	mov	r3, #3	; 0x3
  42ac80:	e1c530bc 	strh	r3, [r5, #12]
  42ac84:	eb0c540e 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  42ac88:	e3570000 	cmp	r7, #0	; 0x0
  42ac8c:	0a000004 	beq	42aca4 <_ZN3GPSC2Ev+0x438>
  42ac90:	e2870004 	add	r0, r7, #4	; 0x4
  42ac94:	e3a01001 	mov	r1, #1	; 0x1
  42ac98:	ebfd6ff6 	bl	386c78 <__aeabi_uwrite8+0x648>
  42ac9c:	e3500000 	cmp	r0, #0	; 0x0
  42aca0:	0a0000aa 	beq	42af50 <_ZN3GPSC2Ev+0x6e4>
  42aca4:	e594a0c4 	ldr	sl, [r4, #196]
  42aca8:	e35a0000 	cmp	sl, #0	; 0x0
  42acac:	0a0000b2 	beq	42af7c <_ZN3GPSC2Ev+0x710>
  42acb0:	e59470bc 	ldr	r7, [r4, #188]
  42acb4:	e3570000 	cmp	r7, #0	; 0x0
  42acb8:	028a5024 	addeq	r5, sl, #36	; 0x24
  42acbc:	0a000007 	beq	42ace0 <_ZN3GPSC2Ev+0x474>
  42acc0:	e2878004 	add	r8, r7, #4	; 0x4
  42acc4:	e3a01001 	mov	r1, #1	; 0x1
  42acc8:	e1a00008 	mov	r0, r8
  42accc:	e28a5024 	add	r5, sl, #36	; 0x24
  42acd0:	ebfd6fda 	bl	386c40 <__aeabi_uwrite8+0x610>
  42acd4:	e1a00008 	mov	r0, r8
  42acd8:	e3a01001 	mov	r1, #1	; 0x1
  42acdc:	ebfd6fd7 	bl	386c40 <__aeabi_uwrite8+0x610>
  42ace0:	e5958000 	ldr	r8, [r5]
  42ace4:	e5857000 	str	r7, [r5]
  42ace8:	e3580000 	cmp	r8, #0	; 0x0
  42acec:	0a000004 	beq	42ad04 <_ZN3GPSC2Ev+0x498>
  42acf0:	e2880004 	add	r0, r8, #4	; 0x4
  42acf4:	e3a01001 	mov	r1, #1	; 0x1
  42acf8:	ebfd6fde 	bl	386c78 <__aeabi_uwrite8+0x648>
  42acfc:	e3500000 	cmp	r0, #0	; 0x0
  42ad00:	0a00003d 	beq	42adfc <_ZN3GPSC2Ev+0x590>
  42ad04:	e3a01000 	mov	r1, #0	; 0x0
  42ad08:	e3a03004 	mov	r3, #4	; 0x4
  42ad0c:	e5851004 	str	r1, [r5, #4]
  42ad10:	e1a0000a 	mov	r0, sl
  42ad14:	e1c530be 	strh	r3, [r5, #14]
  42ad18:	e3a03001 	mov	r3, #1	; 0x1
  42ad1c:	e1c530ba 	strh	r3, [r5, #10]
  42ad20:	e3a03004 	mov	r3, #4	; 0x4
  42ad24:	e1c530bc 	strh	r3, [r5, #12]
  42ad28:	eb0c53e5 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  42ad2c:	e3570000 	cmp	r7, #0	; 0x0
  42ad30:	0a000004 	beq	42ad48 <_ZN3GPSC2Ev+0x4dc>
  42ad34:	e2870004 	add	r0, r7, #4	; 0x4
  42ad38:	e3a01001 	mov	r1, #1	; 0x1
  42ad3c:	ebfd6fcd 	bl	386c78 <__aeabi_uwrite8+0x648>
  42ad40:	e3500000 	cmp	r0, #0	; 0x0
  42ad44:	0a000078 	beq	42af2c <_ZN3GPSC2Ev+0x6c0>
  42ad48:	e51f1110 	ldr	r1, [pc, #-272]	; 42ac40 <_ZN3GPSC2Ev+0x3d4>
  42ad4c:	e28d5014 	add	r5, sp, #20	; 0x14
  42ad50:	e3a02000 	mov	r2, #0	; 0x0
  42ad54:	e1a00005 	mov	r0, r5
  42ad58:	e08f1001 	add	r1, pc, r1
  42ad5c:	eb0e18b8 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  42ad60:	e51f3124 	ldr	r3, [pc, #-292]	; 42ac44 <_ZN3GPSC2Ev+0x3d8>
  42ad64:	e1a02006 	mov	r2, r6
  42ad68:	e28d0028 	add	r0, sp, #40	; 0x28
  42ad6c:	e08f3003 	add	r3, pc, r3
  42ad70:	e1a01005 	mov	r1, r5
  42ad74:	e3a0c000 	mov	ip, #0	; 0x0
  42ad78:	e58dc02c 	str	ip, [sp, #44]
  42ad7c:	e28dc02c 	add	ip, sp, #44	; 0x2c
  42ad80:	e58dc000 	str	ip, [sp]
  42ad84:	eb0e2195 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  42ad88:	e59d602c 	ldr	r6, [sp, #44]
  42ad8c:	e3560000 	cmp	r6, #0	; 0x0
  42ad90:	0a000007 	beq	42adb4 <_ZN3GPSC2Ev+0x548>
  42ad94:	e5963000 	ldr	r3, [r6]
  42ad98:	e3a01001 	mov	r1, #1	; 0x1
  42ad9c:	e513800c 	ldr	r8, [r3, #-12]
  42ada0:	e0867008 	add	r7, r6, r8
  42ada4:	e2870004 	add	r0, r7, #4	; 0x4
  42ada8:	ebfd6fb2 	bl	386c78 <__aeabi_uwrite8+0x648>
  42adac:	e3500000 	cmp	r0, #0	; 0x0
  42adb0:	0a000054 	beq	42af08 <_ZN3GPSC2Ev+0x69c>
  42adb4:	e59d6028 	ldr	r6, [sp, #40]
  42adb8:	e3560000 	cmp	r6, #0	; 0x0
  42adbc:	0a000004 	beq	42add4 <_ZN3GPSC2Ev+0x568>
  42adc0:	e1a00006 	mov	r0, r6
  42adc4:	e3a01001 	mov	r1, #1	; 0x1
  42adc8:	ebfd6faa 	bl	386c78 <__aeabi_uwrite8+0x648>
  42adcc:	e3500000 	cmp	r0, #0	; 0x0
  42add0:	0a000004 	beq	42ade8 <_ZN3GPSC2Ev+0x57c>
  42add4:	e1a00005 	mov	r0, r5
  42add8:	eb0e19df 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  42addc:	e1a00004 	mov	r0, r4
  42ade0:	e28dd044 	add	sp, sp, #68	; 0x44
  42ade4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  42ade8:	e1a00006 	mov	r0, r6
  42adec:	eb0c8bcd 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  42adf0:	e1a00006 	mov	r0, r6
  42adf4:	ebfd861a 	bl	38c664 <_ZdlPv>
  42adf8:	eafffff5 	b	42add4 <_ZN3GPSC2Ev+0x568>
  42adfc:	e1a00008 	mov	r0, r8
  42ae00:	e5983000 	ldr	r3, [r8]
  42ae04:	e1a0e00f 	mov	lr, pc
  42ae08:	e593f008 	ldr	pc, [r3, #8]
  42ae0c:	e1a00008 	mov	r0, r8
  42ae10:	e5983000 	ldr	r3, [r8]
  42ae14:	e1a0e00f 	mov	lr, pc
  42ae18:	e593f004 	ldr	pc, [r3, #4]
  42ae1c:	eaffffb8 	b	42ad04 <_ZN3GPSC2Ev+0x498>
  42ae20:	e1a00008 	mov	r0, r8
  42ae24:	e5983000 	ldr	r3, [r8]
  42ae28:	e1a0e00f 	mov	lr, pc
  42ae2c:	e593f008 	ldr	pc, [r3, #8]
  42ae30:	e1a00008 	mov	r0, r8
  42ae34:	e5983000 	ldr	r3, [r8]
  42ae38:	e1a0e00f 	mov	lr, pc
  42ae3c:	e593f004 	ldr	pc, [r3, #4]
  42ae40:	eaffff86 	b	42ac60 <_ZN3GPSC2Ev+0x3f4>
  42ae44:	e1a00005 	mov	r0, r5
  42ae48:	eb0c5072 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  42ae4c:	e1a00005 	mov	r0, r5
  42ae50:	ebfd8603 	bl	38c664 <_ZdlPv>
  42ae54:	e594a0c4 	ldr	sl, [r4, #196]
  42ae58:	e35a0000 	cmp	sl, #0	; 0x0
  42ae5c:	1affff5c 	bne	42abd4 <_ZN3GPSC2Ev+0x368>
  42ae60:	e51f0220 	ldr	r0, [pc, #-544]	; 42ac48 <_ZN3GPSC2Ev+0x3dc>
  42ae64:	e3a010a6 	mov	r1, #166	; 0xa6
  42ae68:	e51f2224 	ldr	r2, [pc, #-548]	; 42ac4c <_ZN3GPSC2Ev+0x3e0>
  42ae6c:	e51f3224 	ldr	r3, [pc, #-548]	; 42ac50 <_ZN3GPSC2Ev+0x3e4>
  42ae70:	e08f0000 	add	r0, pc, r0
  42ae74:	e08f2002 	add	r2, pc, r2
  42ae78:	e08f3003 	add	r3, pc, r3
  42ae7c:	ebfd193f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  42ae80:	e594a0c4 	ldr	sl, [r4, #196]
  42ae84:	eaffff52 	b	42abd4 <_ZN3GPSC2Ev+0x368>
  42ae88:	e1a00007 	mov	r0, r7
  42ae8c:	eb0c5061 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  42ae90:	e1a00007 	mov	r0, r7
  42ae94:	ebfd85f2 	bl	38c664 <_ZdlPv>
  42ae98:	eaffff42 	b	42aba8 <_ZN3GPSC2Ev+0x33c>
  42ae9c:	e1a00005 	mov	r0, r5
  42aea0:	e5953000 	ldr	r3, [r5]
  42aea4:	e1a0e00f 	mov	lr, pc
  42aea8:	e593f008 	ldr	pc, [r3, #8]
  42aeac:	e1a00005 	mov	r0, r5
  42aeb0:	e5953000 	ldr	r3, [r5]
  42aeb4:	e1a0e00f 	mov	lr, pc
  42aeb8:	e593f004 	ldr	pc, [r3, #4]
  42aebc:	eaffff1e 	b	42ab3c <_ZN3GPSC2Ev+0x2d0>
  42aec0:	e1a00005 	mov	r0, r5
  42aec4:	e5953000 	ldr	r3, [r5]
  42aec8:	e1a0e00f 	mov	lr, pc
  42aecc:	e593f008 	ldr	pc, [r3, #8]
  42aed0:	e1a00005 	mov	r0, r5
  42aed4:	e5953000 	ldr	r3, [r5]
  42aed8:	e1a0e00f 	mov	lr, pc
  42aedc:	e593f004 	ldr	pc, [r3, #4]
  42aee0:	eafffef3 	b	42aab4 <_ZN3GPSC2Ev+0x248>
  42aee4:	e1a00005 	mov	r0, r5
  42aee8:	e5953000 	ldr	r3, [r5]
  42aeec:	e1a0e00f 	mov	lr, pc
  42aef0:	e593f008 	ldr	pc, [r3, #8]
  42aef4:	e1a00005 	mov	r0, r5
  42aef8:	e5953000 	ldr	r3, [r5]
  42aefc:	e1a0e00f 	mov	lr, pc
  42af00:	e593f004 	ldr	pc, [r3, #4]
  42af04:	eafffec7 	b	42aa28 <_ZN3GPSC2Ev+0x1bc>
  42af08:	e1a00007 	mov	r0, r7
  42af0c:	e7963008 	ldr	r3, [r6, r8]
  42af10:	e1a0e00f 	mov	lr, pc
  42af14:	e593f008 	ldr	pc, [r3, #8]
  42af18:	e7963008 	ldr	r3, [r6, r8]
  42af1c:	e1a00007 	mov	r0, r7
  42af20:	e1a0e00f 	mov	lr, pc
  42af24:	e593f004 	ldr	pc, [r3, #4]
  42af28:	eaffffa1 	b	42adb4 <_ZN3GPSC2Ev+0x548>
  42af2c:	e1a00007 	mov	r0, r7
  42af30:	e5973000 	ldr	r3, [r7]
  42af34:	e1a0e00f 	mov	lr, pc
  42af38:	e593f008 	ldr	pc, [r3, #8]
  42af3c:	e1a00007 	mov	r0, r7
  42af40:	e5973000 	ldr	r3, [r7]
  42af44:	e1a0e00f 	mov	lr, pc
  42af48:	e593f004 	ldr	pc, [r3, #4]
  42af4c:	eaffff7d 	b	42ad48 <_ZN3GPSC2Ev+0x4dc>
  42af50:	e1a00007 	mov	r0, r7
  42af54:	e5973000 	ldr	r3, [r7]
  42af58:	e1a0e00f 	mov	lr, pc
  42af5c:	e593f008 	ldr	pc, [r3, #8]
  42af60:	e1a00007 	mov	r0, r7
  42af64:	e5973000 	ldr	r3, [r7]
  42af68:	e1a0e00f 	mov	lr, pc
  42af6c:	e593f004 	ldr	pc, [r3, #4]
  42af70:	e594a0c4 	ldr	sl, [r4, #196]
  42af74:	e35a0000 	cmp	sl, #0	; 0x0
  42af78:	1affff4c 	bne	42acb0 <_ZN3GPSC2Ev+0x444>
  42af7c:	e51f0330 	ldr	r0, [pc, #-816]	; 42ac54 <_ZN3GPSC2Ev+0x3e8>
  42af80:	e3a010a6 	mov	r1, #166	; 0xa6
  42af84:	e51f2334 	ldr	r2, [pc, #-820]	; 42ac58 <_ZN3GPSC2Ev+0x3ec>
  42af88:	e51f3334 	ldr	r3, [pc, #-820]	; 42ac5c <_ZN3GPSC2Ev+0x3f0>
  42af8c:	e08f0000 	add	r0, pc, r0
  42af90:	e08f2002 	add	r2, pc, r2
  42af94:	e08f3003 	add	r3, pc, r3
  42af98:	ebfd18f8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  42af9c:	e594a0c4 	ldr	sl, [r4, #196]
  42afa0:	eaffff42 	b	42acb0 <_ZN3GPSC2Ev+0x444>
  42afa4:	e1a00005 	mov	r0, r5
  42afa8:	e5953000 	ldr	r3, [r5]
  42afac:	e1a0e00f 	mov	lr, pc
  42afb0:	e593f008 	ldr	pc, [r3, #8]
  42afb4:	e1a00005 	mov	r0, r5
  42afb8:	e5953000 	ldr	r3, [r5]
  42afbc:	e1a0e00f 	mov	lr, pc
  42afc0:	e593f004 	ldr	pc, [r3, #4]
  42afc4:	eafffec2 	b	42aad4 <_ZN3GPSC2Ev+0x268>
  42afc8:	e1a00005 	mov	r0, r5
  42afcc:	e5953000 	ldr	r3, [r5]
  42afd0:	e1a0e00f 	mov	lr, pc
  42afd4:	e593f008 	ldr	pc, [r3, #8]
  42afd8:	e1a00005 	mov	r0, r5
  42afdc:	e5953000 	ldr	r3, [r5]
  42afe0:	e1a0e00f 	mov	lr, pc
  42afe4:	e593f004 	ldr	pc, [r3, #4]
  42afe8:	eafffe96 	b	42aa48 <_ZN3GPSC2Ev+0x1dc>
  42afec:	e1a00005 	mov	r0, r5
  42aff0:	e5953000 	ldr	r3, [r5]
  42aff4:	e1a0e00f 	mov	lr, pc
  42aff8:	e593f008 	ldr	pc, [r3, #8]
  42affc:	e1a00005 	mov	r0, r5
  42b000:	e5953000 	ldr	r3, [r5]
  42b004:	e1a0e00f 	mov	lr, pc
  42b008:	e593f004 	ldr	pc, [r3, #4]
  42b00c:	eafffed2 	b	42ab5c <_ZN3GPSC2Ev+0x2f0>
