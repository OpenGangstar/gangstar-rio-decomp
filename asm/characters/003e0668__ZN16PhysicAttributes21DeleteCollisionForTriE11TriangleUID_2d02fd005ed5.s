/* _ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID
 * PhysicAttributes::DeleteCollisionForTri(TriangleUID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15678
 * Address: 0x003e0668  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 15678
 * Status: analysis listing
 */

003e0668 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID>:
  3e0668:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3e066c:	e59f8100 	ldr	r8, [pc, #256]	; 3e0774 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0x10c>
  3e0670:	e59fa100 	ldr	sl, [pc, #256]	; 3e0778 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0x110>
  3e0674:	e08f8008 	add	r8, pc, r8
  3e0678:	e5901000 	ldr	r1, [r0]
  3e067c:	e798300a 	ldr	r3, [r8, sl]
  3e0680:	e2836004 	add	r6, r3, #4	; 0x4
  3e0684:	e5933008 	ldr	r3, [r3, #8]
  3e0688:	ea000004 	b	3e06a0 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0x38>
  3e068c:	e5932010 	ldr	r2, [r3, #16]
  3e0690:	e1510002 	cmp	r1, r2
  3e0694:	d1a06003 	movle	r6, r3
  3e0698:	c593300c 	ldrgt	r3, [r3, #12]
  3e069c:	d5933008 	ldrle	r3, [r3, #8]
  3e06a0:	e3530000 	cmp	r3, #0	; 0x0
  3e06a4:	1afffff8 	bne	3e068c <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0x24>
  3e06a8:	e798300a 	ldr	r3, [r8, sl]
  3e06ac:	e2833004 	add	r3, r3, #4	; 0x4
  3e06b0:	e1560003 	cmp	r6, r3
  3e06b4:	0a000002 	beq	3e06c4 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0x5c>
  3e06b8:	e5962010 	ldr	r2, [r6, #16]
  3e06bc:	e1510002 	cmp	r1, r2
  3e06c0:	b1a06003 	movlt	r6, r3
  3e06c4:	e798300a 	ldr	r3, [r8, sl]
  3e06c8:	e2833004 	add	r3, r3, #4	; 0x4
  3e06cc:	e1560003 	cmp	r6, r3
  3e06d0:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3e06d4:	e5961014 	ldr	r1, [r6, #20]
  3e06d8:	e2865014 	add	r5, r6, #20	; 0x14
  3e06dc:	e5963018 	ldr	r3, [r6, #24]
  3e06e0:	e0613003 	rsb	r3, r1, r3
  3e06e4:	e1b03123 	lsrs	r3, r3, #2
  3e06e8:	0a000010 	beq	3e0730 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0xc8>
  3e06ec:	e59f2088 	ldr	r2, [pc, #136]	; 3e077c <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0x114>
  3e06f0:	e3a03000 	mov	r3, #0	; 0x0
  3e06f4:	e1a04003 	mov	r4, r3
  3e06f8:	e7987002 	ldr	r7, [r8, r2]
  3e06fc:	ea000000 	b	3e0704 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0x9c>
  3e0700:	e5961014 	ldr	r1, [r6, #20]
  3e0704:	e0811103 	add	r1, r1, r3, lsl #2
  3e0708:	e3a02001 	mov	r2, #1	; 0x1
  3e070c:	e5970000 	ldr	r0, [r7]
  3e0710:	e0844002 	add	r4, r4, r2
  3e0714:	ebffbc39 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  3e0718:	e5951004 	ldr	r1, [r5, #4]
  3e071c:	e5952000 	ldr	r2, [r5]
  3e0720:	e1a03004 	mov	r3, r4
  3e0724:	e0622001 	rsb	r2, r2, r1
  3e0728:	e1540142 	cmp	r4, r2, asr #2
  3e072c:	3afffff3 	bcc	3e0700 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0x98>
  3e0730:	e798100a 	ldr	r1, [r8, sl]
  3e0734:	e1a00006 	mov	r0, r6
  3e0738:	e2811004 	add	r1, r1, #4	; 0x4
  3e073c:	eb217b86 	bl	c3f55c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7420>
  3e0740:	e1a04000 	mov	r4, r0
  3e0744:	e5900014 	ldr	r0, [r0, #20]
  3e0748:	e3500000 	cmp	r0, #0	; 0x0
  3e074c:	0a000001 	beq	3e0758 <_ZN16PhysicAttributes21DeleteCollisionForTriE11TriangleUID+0xf0>
  3e0750:	e3a01000 	mov	r1, #0	; 0x0
  3e0754:	ebfeaf09 	bl	38c380 <_Z10CustomFreePvi>
  3e0758:	e1a00004 	mov	r0, r4
  3e075c:	ebfeafc0 	bl	38c664 <_ZdlPv>
  3e0760:	e798300a 	ldr	r3, [r8, sl]
  3e0764:	e5932014 	ldr	r2, [r3, #20]
  3e0768:	e2422001 	sub	r2, r2, #1	; 0x1
  3e076c:	e5832014 	str	r2, [r3, #20]
  3e0770:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3e0774:	00aa4e30 	.word	0x00aa4e30
  3e0778:	00002440 	.word	0x00002440
  3e077c:	0000192c 	.word	0x0000192c
