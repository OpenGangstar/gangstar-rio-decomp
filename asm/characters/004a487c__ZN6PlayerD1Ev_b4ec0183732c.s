/* _ZN6PlayerD1Ev
 * Player::~Player()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25804
 * Address: 0x004a487c  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 25804
 * Status: analysis listing
 */

004a487c <_ZN6PlayerD1Ev>:
  4a487c:	e59f20fc 	ldr	r2, [pc, #252]	; 4a4980 <_ZN6PlayerD1Ev+0x104>
  4a4880:	e59f30fc 	ldr	r3, [pc, #252]	; 4a4984 <_ZN6PlayerD1Ev+0x108>
  4a4884:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a4888:	e08f2002 	add	r2, pc, r2
  4a488c:	e1a04000 	mov	r4, r0
  4a4890:	e2805ecb 	add	r5, r0, #3248	; 0xcb0
  4a4894:	e5900cb0 	ldr	r0, [r0, #3248]
  4a4898:	e7923003 	ldr	r3, [r2, r3]
  4a489c:	e3500000 	cmp	r0, #0	; 0x0
  4a48a0:	e2832f89 	add	r2, r3, #548	; 0x224
  4a48a4:	e2833008 	add	r3, r3, #8	; 0x8
  4a48a8:	e5842004 	str	r2, [r4, #4]
  4a48ac:	e5843000 	str	r3, [r4]
  4a48b0:	0a000001 	beq	4a48bc <_ZN6PlayerD1Ev+0x40>
  4a48b4:	e3a01000 	mov	r1, #0	; 0x0
  4a48b8:	ebfb9eb0 	bl	38c380 <_Z10CustomFreePvi>
  4a48bc:	e515000c 	ldr	r0, [r5, #-12]
  4a48c0:	e245500c 	sub	r5, r5, #12	; 0xc
  4a48c4:	e3500000 	cmp	r0, #0	; 0x0
  4a48c8:	0a000001 	beq	4a48d4 <_ZN6PlayerD1Ev+0x58>
  4a48cc:	e3a01000 	mov	r1, #0	; 0x0
  4a48d0:	ebfb9eaa 	bl	38c380 <_Z10CustomFreePvi>
  4a48d4:	e515000c 	ldr	r0, [r5, #-12]
  4a48d8:	e3500000 	cmp	r0, #0	; 0x0
  4a48dc:	0a000001 	beq	4a48e8 <_ZN6PlayerD1Ev+0x6c>
  4a48e0:	e3a01000 	mov	r1, #0	; 0x0
  4a48e4:	ebfb9ea5 	bl	38c380 <_Z10CustomFreePvi>
  4a48e8:	e5940c8c 	ldr	r0, [r4, #3212]
  4a48ec:	e3500000 	cmp	r0, #0	; 0x0
  4a48f0:	0a000001 	beq	4a48fc <_ZN6PlayerD1Ev+0x80>
  4a48f4:	e3a01000 	mov	r1, #0	; 0x0
  4a48f8:	ebfb9ea0 	bl	38c380 <_Z10CustomFreePvi>
  4a48fc:	e2845ec2 	add	r5, r4, #3104	; 0xc20
  4a4900:	e5943c20 	ldr	r3, [r4, #3104]
  4a4904:	e1a00005 	mov	r0, r5
  4a4908:	e1a0e00f 	mov	lr, pc
  4a490c:	e593f000 	ldr	pc, [r3]
  4a4910:	e5155004 	ldr	r5, [r5, #-4]
  4a4914:	e3550000 	cmp	r5, #0	; 0x0
  4a4918:	0a00000f 	beq	4a495c <_ZN6PlayerD1Ev+0xe0>
  4a491c:	e5953000 	ldr	r3, [r5]
  4a4920:	e3a01001 	mov	r1, #1	; 0x1
  4a4924:	e513700c 	ldr	r7, [r3, #-12]
  4a4928:	e0856007 	add	r6, r5, r7
  4a492c:	e2860004 	add	r0, r6, #4	; 0x4
  4a4930:	ebfb88d0 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a4934:	e3500000 	cmp	r0, #0	; 0x0
  4a4938:	1a000007 	bne	4a495c <_ZN6PlayerD1Ev+0xe0>
  4a493c:	e1a00006 	mov	r0, r6
  4a4940:	e7953007 	ldr	r3, [r5, r7]
  4a4944:	e1a0e00f 	mov	lr, pc
  4a4948:	e593f008 	ldr	pc, [r3, #8]
  4a494c:	e7953007 	ldr	r3, [r5, r7]
  4a4950:	e1a00006 	mov	r0, r6
  4a4954:	e1a0e00f 	mov	lr, pc
  4a4958:	e593f004 	ldr	pc, [r3, #4]
  4a495c:	e2840ebb 	add	r0, r4, #2992	; 0xbb0
  4a4960:	e2800004 	add	r0, r0, #4	; 0x4
  4a4964:	ebff8dce 	bl	4880a4 <_ZN13PlayerCustomsD1Ev>
  4a4968:	e2840eb1 	add	r0, r4, #2832	; 0xb10
  4a496c:	eb00913c 	bl	4c8e64 <_ZN6SkillsD1Ev>
  4a4970:	e1a00004 	mov	r0, r4
  4a4974:	ebfffee8 	bl	4a451c <_ZN9CharacterD2Ev>
  4a4978:	e1a00004 	mov	r0, r4
  4a497c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4a4980:	009e0c1c 	.word	0x009e0c1c
  4a4984:	00002c24 	.word	0x00002c24
