/* _ZN7JetpackD1Ev
 * Jetpack::~Jetpack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1272
 * Address: 0x004eb6b8  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 1272
 * Status: analysis listing
 */

004eb6b8 <_ZN7JetpackD1Ev>:
  4eb6b8:	e92d4070 	push	{r4, r5, r6, lr}
  4eb6bc:	e59f5118 	ldr	r5, [pc, #280]	; 4eb7dc <_ZN7JetpackD1Ev+0x124>
  4eb6c0:	e59f3118 	ldr	r3, [pc, #280]	; 4eb7e0 <_ZN7JetpackD1Ev+0x128>
  4eb6c4:	e1a04000 	mov	r4, r0
  4eb6c8:	e08f5005 	add	r5, pc, r5
  4eb6cc:	e59008d8 	ldr	r0, [r0, #2264]
  4eb6d0:	e7953003 	ldr	r3, [r5, r3]
  4eb6d4:	e3500000 	cmp	r0, #0	; 0x0
  4eb6d8:	e2832f7b 	add	r2, r3, #492	; 0x1ec
  4eb6dc:	e2833008 	add	r3, r3, #8	; 0x8
  4eb6e0:	e5842004 	str	r2, [r4, #4]
  4eb6e4:	e5843000 	str	r3, [r4]
  4eb6e8:	0a000001 	beq	4eb6f4 <_ZN7JetpackD1Ev+0x3c>
  4eb6ec:	e3a01000 	mov	r1, #0	; 0x0
  4eb6f0:	ebfa8322 	bl	38c380 <_Z10CustomFreePvi>
  4eb6f4:	e59408cc 	ldr	r0, [r4, #2252]
  4eb6f8:	e3500000 	cmp	r0, #0	; 0x0
  4eb6fc:	0a000001 	beq	4eb708 <_ZN7JetpackD1Ev+0x50>
  4eb700:	e3a01000 	mov	r1, #0	; 0x0
  4eb704:	ebfa831d 	bl	38c380 <_Z10CustomFreePvi>
  4eb708:	e59408c0 	ldr	r0, [r4, #2240]
  4eb70c:	e3500000 	cmp	r0, #0	; 0x0
  4eb710:	0a000001 	beq	4eb71c <_ZN7JetpackD1Ev+0x64>
  4eb714:	e3a01000 	mov	r1, #0	; 0x0
  4eb718:	ebfa8318 	bl	38c380 <_Z10CustomFreePvi>
  4eb71c:	e59408b4 	ldr	r0, [r4, #2228]
  4eb720:	e3500000 	cmp	r0, #0	; 0x0
  4eb724:	0a000001 	beq	4eb730 <_ZN7JetpackD1Ev+0x78>
  4eb728:	e3a01000 	mov	r1, #0	; 0x0
  4eb72c:	ebfa8313 	bl	38c380 <_Z10CustomFreePvi>
  4eb730:	e2840d21 	add	r0, r4, #2112	; 0x840
  4eb734:	e2800008 	add	r0, r0, #8	; 0x8
  4eb738:	eb10b42e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4eb73c:	e59f30a0 	ldr	r3, [pc, #160]	; 4eb7e4 <_ZN7JetpackD1Ev+0x12c>
  4eb740:	e5942844 	ldr	r2, [r4, #2116]
  4eb744:	e7953003 	ldr	r3, [r5, r3]
  4eb748:	e242500c 	sub	r5, r2, #12	; 0xc
  4eb74c:	e1550003 	cmp	r5, r3
  4eb750:	1a000018 	bne	4eb7b8 <_ZN7JetpackD1Ev+0x100>
  4eb754:	e5940830 	ldr	r0, [r4, #2096]
  4eb758:	e3500000 	cmp	r0, #0	; 0x0
  4eb75c:	0a000001 	beq	4eb768 <_ZN7JetpackD1Ev+0xb0>
  4eb760:	e3a01000 	mov	r1, #0	; 0x0
  4eb764:	ebfa8305 	bl	38c380 <_Z10CustomFreePvi>
  4eb768:	e5945824 	ldr	r5, [r4, #2084]
  4eb76c:	e5946828 	ldr	r6, [r4, #2088]
  4eb770:	e1550006 	cmp	r5, r6
  4eb774:	0a000006 	beq	4eb794 <_ZN7JetpackD1Ev+0xdc>
  4eb778:	e5953000 	ldr	r3, [r5]
  4eb77c:	e1a00005 	mov	r0, r5
  4eb780:	e2855028 	add	r5, r5, #40	; 0x28
  4eb784:	e1a0e00f 	mov	lr, pc
  4eb788:	e593f000 	ldr	pc, [r3]
  4eb78c:	e1560005 	cmp	r6, r5
  4eb790:	1afffff8 	bne	4eb778 <_ZN7JetpackD1Ev+0xc0>
  4eb794:	e5940824 	ldr	r0, [r4, #2084]
  4eb798:	e3500000 	cmp	r0, #0	; 0x0
  4eb79c:	0a000001 	beq	4eb7a8 <_ZN7JetpackD1Ev+0xf0>
  4eb7a0:	e3a01000 	mov	r1, #0	; 0x0
  4eb7a4:	ebfa82f5 	bl	38c380 <_Z10CustomFreePvi>
  4eb7a8:	e1a00004 	mov	r0, r4
  4eb7ac:	ebfee491 	bl	4a49f8 <_ZN7VehicleD2Ev>
  4eb7b0:	e1a00004 	mov	r0, r4
  4eb7b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4eb7b8:	e2850008 	add	r0, r5, #8	; 0x8
  4eb7bc:	e3e01000 	mvn	r1, #0	; 0x0
  4eb7c0:	eb1e61c6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4eb7c4:	e3500000 	cmp	r0, #0	; 0x0
  4eb7c8:	caffffe1 	bgt	4eb754 <_ZN7JetpackD1Ev+0x9c>
  4eb7cc:	e1a00005 	mov	r0, r5
  4eb7d0:	e3a01000 	mov	r1, #0	; 0x0
  4eb7d4:	ebfa82e9 	bl	38c380 <_Z10CustomFreePvi>
  4eb7d8:	eaffffdd 	b	4eb754 <_ZN7JetpackD1Ev+0x9c>
  4eb7dc:	00999ddc 	.word	0x00999ddc
  4eb7e0:	00004518 	.word	0x00004518
  4eb7e4:	000041b8 	.word	0x000041b8
