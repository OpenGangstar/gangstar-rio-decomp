/* _ZN8SpawnMgrD2Ev
 * SpawnMgr::~SpawnMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26875
 * Address: 0x004bc698  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26875
 * Status: analysis listing
 */

004bc698 <_ZN8SpawnMgrD2Ev>:
  4bc698:	e30e30f4 	movw	r3, #57588	; 0xe0f4
  4bc69c:	e92d4070 	push	{r4, r5, r6, lr}
  4bc6a0:	e1a05000 	mov	r5, r0
  4bc6a4:	e7900003 	ldr	r0, [r0, r3]
  4bc6a8:	e3500000 	cmp	r0, #0	; 0x0
  4bc6ac:	0a000001 	beq	4bc6b8 <_ZN8SpawnMgrD2Ev+0x20>
  4bc6b0:	e3a01000 	mov	r1, #0	; 0x0
  4bc6b4:	ebfb3f31 	bl	38c380 <_Z10CustomFreePvi>
  4bc6b8:	e30e30e8 	movw	r3, #57576	; 0xe0e8
  4bc6bc:	e7950003 	ldr	r0, [r5, r3]
  4bc6c0:	e3500000 	cmp	r0, #0	; 0x0
  4bc6c4:	0a000001 	beq	4bc6d0 <_ZN8SpawnMgrD2Ev+0x38>
  4bc6c8:	e3a01000 	mov	r1, #0	; 0x0
  4bc6cc:	ebfb3f2b 	bl	38c380 <_Z10CustomFreePvi>
  4bc6d0:	e30e30dc 	movw	r3, #57564	; 0xe0dc
  4bc6d4:	e7950003 	ldr	r0, [r5, r3]
  4bc6d8:	e3500000 	cmp	r0, #0	; 0x0
  4bc6dc:	0a000001 	beq	4bc6e8 <_ZN8SpawnMgrD2Ev+0x50>
  4bc6e0:	e3a01000 	mov	r1, #0	; 0x0
  4bc6e4:	ebfb3f25 	bl	38c380 <_Z10CustomFreePvi>
  4bc6e8:	e30e30d0 	movw	r3, #57552	; 0xe0d0
  4bc6ec:	e7950003 	ldr	r0, [r5, r3]
  4bc6f0:	e3500000 	cmp	r0, #0	; 0x0
  4bc6f4:	0a000001 	beq	4bc700 <_ZN8SpawnMgrD2Ev+0x68>
  4bc6f8:	e3a01000 	mov	r1, #0	; 0x0
  4bc6fc:	ebfb3f1f 	bl	38c380 <_Z10CustomFreePvi>
  4bc700:	e30e30c4 	movw	r3, #57540	; 0xe0c4
  4bc704:	e7950003 	ldr	r0, [r5, r3]
  4bc708:	e3500000 	cmp	r0, #0	; 0x0
  4bc70c:	0a000001 	beq	4bc718 <_ZN8SpawnMgrD2Ev+0x80>
  4bc710:	e3a01000 	mov	r1, #0	; 0x0
  4bc714:	ebfb3f19 	bl	38c380 <_Z10CustomFreePvi>
  4bc718:	e30e30b8 	movw	r3, #57528	; 0xe0b8
  4bc71c:	e7950003 	ldr	r0, [r5, r3]
  4bc720:	e3500000 	cmp	r0, #0	; 0x0
  4bc724:	0a000001 	beq	4bc730 <_ZN8SpawnMgrD2Ev+0x98>
  4bc728:	e3a01000 	mov	r1, #0	; 0x0
  4bc72c:	ebfb3f13 	bl	38c380 <_Z10CustomFreePvi>
  4bc730:	e30e30ac 	movw	r3, #57516	; 0xe0ac
  4bc734:	e7950003 	ldr	r0, [r5, r3]
  4bc738:	e3500000 	cmp	r0, #0	; 0x0
  4bc73c:	0a000001 	beq	4bc748 <_ZN8SpawnMgrD2Ev+0xb0>
  4bc740:	e3a01000 	mov	r1, #0	; 0x0
  4bc744:	ebfb3f0d 	bl	38c380 <_Z10CustomFreePvi>
  4bc748:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bc74c:	e7950003 	ldr	r0, [r5, r3]
  4bc750:	e3500000 	cmp	r0, #0	; 0x0
  4bc754:	0a000001 	beq	4bc760 <_ZN8SpawnMgrD2Ev+0xc8>
  4bc758:	e3a01000 	mov	r1, #0	; 0x0
  4bc75c:	ebfb3f07 	bl	38c380 <_Z10CustomFreePvi>
  4bc760:	e28560a0 	add	r6, r5, #160	; 0xa0
  4bc764:	e2864a0e 	add	r4, r6, #57344	; 0xe000
  4bc768:	e2444038 	sub	r4, r4, #56	; 0x38
  4bc76c:	e3a01000 	mov	r1, #0	; 0x0
  4bc770:	e5943014 	ldr	r3, [r4, #20]
  4bc774:	e1530001 	cmp	r3, r1
  4bc778:	e1a00003 	mov	r0, r3
  4bc77c:	0a000000 	beq	4bc784 <_ZN8SpawnMgrD2Ev+0xec>
  4bc780:	ebfb3efe 	bl	38c380 <_Z10CustomFreePvi>
  4bc784:	e5943008 	ldr	r3, [r4, #8]
  4bc788:	e3a01000 	mov	r1, #0	; 0x0
  4bc78c:	e1530001 	cmp	r3, r1
  4bc790:	e1a00003 	mov	r0, r3
  4bc794:	0a000000 	beq	4bc79c <_ZN8SpawnMgrD2Ev+0x104>
  4bc798:	ebfb3ef8 	bl	38c380 <_Z10CustomFreePvi>
  4bc79c:	e1540006 	cmp	r4, r6
  4bc7a0:	1afffff0 	bne	4bc768 <_ZN8SpawnMgrD2Ev+0xd0>
  4bc7a4:	e5950084 	ldr	r0, [r5, #132]
  4bc7a8:	e2854084 	add	r4, r5, #132	; 0x84
  4bc7ac:	e3500000 	cmp	r0, #0	; 0x0
  4bc7b0:	0a000001 	beq	4bc7bc <_ZN8SpawnMgrD2Ev+0x124>
  4bc7b4:	e3a01000 	mov	r1, #0	; 0x0
  4bc7b8:	ebfb3ef0 	bl	38c380 <_Z10CustomFreePvi>
  4bc7bc:	e514000c 	ldr	r0, [r4, #-12]
  4bc7c0:	e244400c 	sub	r4, r4, #12	; 0xc
  4bc7c4:	e3500000 	cmp	r0, #0	; 0x0
  4bc7c8:	0a000001 	beq	4bc7d4 <_ZN8SpawnMgrD2Ev+0x13c>
  4bc7cc:	e3a01000 	mov	r1, #0	; 0x0
  4bc7d0:	ebfb3eea 	bl	38c380 <_Z10CustomFreePvi>
  4bc7d4:	e514000c 	ldr	r0, [r4, #-12]
  4bc7d8:	e244400c 	sub	r4, r4, #12	; 0xc
  4bc7dc:	e3500000 	cmp	r0, #0	; 0x0
  4bc7e0:	0a000001 	beq	4bc7ec <_ZN8SpawnMgrD2Ev+0x154>
  4bc7e4:	e3a01000 	mov	r1, #0	; 0x0
  4bc7e8:	ebfb3ee4 	bl	38c380 <_Z10CustomFreePvi>
  4bc7ec:	e514000c 	ldr	r0, [r4, #-12]
  4bc7f0:	e244400c 	sub	r4, r4, #12	; 0xc
  4bc7f4:	e3500000 	cmp	r0, #0	; 0x0
  4bc7f8:	0a000001 	beq	4bc804 <_ZN8SpawnMgrD2Ev+0x16c>
  4bc7fc:	e3a01000 	mov	r1, #0	; 0x0
  4bc800:	ebfb3ede 	bl	38c380 <_Z10CustomFreePvi>
  4bc804:	e514000c 	ldr	r0, [r4, #-12]
  4bc808:	e244400c 	sub	r4, r4, #12	; 0xc
  4bc80c:	e3500000 	cmp	r0, #0	; 0x0
  4bc810:	0a000001 	beq	4bc81c <_ZN8SpawnMgrD2Ev+0x184>
  4bc814:	e3a01000 	mov	r1, #0	; 0x0
  4bc818:	ebfb3ed8 	bl	38c380 <_Z10CustomFreePvi>
  4bc81c:	e514000c 	ldr	r0, [r4, #-12]
  4bc820:	e3500000 	cmp	r0, #0	; 0x0
  4bc824:	0a000001 	beq	4bc830 <_ZN8SpawnMgrD2Ev+0x198>
  4bc828:	e3a01000 	mov	r1, #0	; 0x0
  4bc82c:	ebfb3ed3 	bl	38c380 <_Z10CustomFreePvi>
  4bc830:	e595003c 	ldr	r0, [r5, #60]
  4bc834:	e285403c 	add	r4, r5, #60	; 0x3c
  4bc838:	e3500000 	cmp	r0, #0	; 0x0
  4bc83c:	0a000001 	beq	4bc848 <_ZN8SpawnMgrD2Ev+0x1b0>
  4bc840:	e3a01000 	mov	r1, #0	; 0x0
  4bc844:	ebfb3ecd 	bl	38c380 <_Z10CustomFreePvi>
  4bc848:	e514000c 	ldr	r0, [r4, #-12]
  4bc84c:	e244400c 	sub	r4, r4, #12	; 0xc
  4bc850:	e3500000 	cmp	r0, #0	; 0x0
  4bc854:	0a000001 	beq	4bc860 <_ZN8SpawnMgrD2Ev+0x1c8>
  4bc858:	e3a01000 	mov	r1, #0	; 0x0
  4bc85c:	ebfb3ec7 	bl	38c380 <_Z10CustomFreePvi>
  4bc860:	e514000c 	ldr	r0, [r4, #-12]
  4bc864:	e244400c 	sub	r4, r4, #12	; 0xc
  4bc868:	e3500000 	cmp	r0, #0	; 0x0
  4bc86c:	0a000001 	beq	4bc878 <_ZN8SpawnMgrD2Ev+0x1e0>
  4bc870:	e3a01000 	mov	r1, #0	; 0x0
  4bc874:	ebfb3ec1 	bl	38c380 <_Z10CustomFreePvi>
  4bc878:	e514000c 	ldr	r0, [r4, #-12]
  4bc87c:	e244400c 	sub	r4, r4, #12	; 0xc
  4bc880:	e3500000 	cmp	r0, #0	; 0x0
  4bc884:	0a000001 	beq	4bc890 <_ZN8SpawnMgrD2Ev+0x1f8>
  4bc888:	e3a01000 	mov	r1, #0	; 0x0
  4bc88c:	ebfb3ebb 	bl	38c380 <_Z10CustomFreePvi>
  4bc890:	e514000c 	ldr	r0, [r4, #-12]
  4bc894:	e244400c 	sub	r4, r4, #12	; 0xc
  4bc898:	e3500000 	cmp	r0, #0	; 0x0
  4bc89c:	0a000001 	beq	4bc8a8 <_ZN8SpawnMgrD2Ev+0x210>
  4bc8a0:	e3a01000 	mov	r1, #0	; 0x0
  4bc8a4:	ebfb3eb5 	bl	38c380 <_Z10CustomFreePvi>
  4bc8a8:	e514000c 	ldr	r0, [r4, #-12]
  4bc8ac:	e3500000 	cmp	r0, #0	; 0x0
  4bc8b0:	0a000001 	beq	4bc8bc <_ZN8SpawnMgrD2Ev+0x224>
  4bc8b4:	e3a01000 	mov	r1, #0	; 0x0
  4bc8b8:	ebfb3eb0 	bl	38c380 <_Z10CustomFreePvi>
  4bc8bc:	e1a00005 	mov	r0, r5
  4bc8c0:	e8bd8070 	pop	{r4, r5, r6, pc}
