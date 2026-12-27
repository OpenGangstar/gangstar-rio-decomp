/* _ZN3GPS5cleanEv
 * GPS::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30468
 * Address: 0x00430548  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 30468
 * Status: analysis listing
 */

00430548 <_ZN3GPS5cleanEv>:
  430548:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43054c:	eddf7a33 	flds	s15, [pc, #204]
  430550:	e59f40cc 	ldr	r4, [pc, #204]	; 430624 <_ZN3GPS5cleanEv+0xdc>
  430554:	edc07a04 	fsts	s15, [r0, #16]
  430558:	e59f20c8 	ldr	r2, [pc, #200]	; 430628 <_ZN3GPS5cleanEv+0xe0>
  43055c:	e3a03000 	mov	r3, #0	; 0x0
  430560:	e08f4004 	add	r4, pc, r4
  430564:	e590504c 	ldr	r5, [r0, #76]
  430568:	e5901058 	ldr	r1, [r0, #88]
  43056c:	edc07a02 	fsts	s15, [r0, #8]
  430570:	e7946002 	ldr	r6, [r4, r2]
  430574:	edc07a03 	fsts	s15, [r0, #12]
  430578:	e5902064 	ldr	r2, [r0, #100]
  43057c:	e590c070 	ldr	ip, [r0, #112]
  430580:	e5803044 	str	r3, [r0, #68]
  430584:	e5805050 	str	r5, [r0, #80]
  430588:	e580c074 	str	ip, [r0, #116]
  43058c:	e580105c 	str	r1, [r0, #92]
  430590:	e5802068 	str	r2, [r0, #104]
  430594:	e5c03038 	strb	r3, [r0, #56]
  430598:	e5c03039 	strb	r3, [r0, #57]
  43059c:	e5803040 	str	r3, [r0, #64]
  4305a0:	e5963000 	ldr	r3, [r6]
  4305a4:	e3130001 	tst	r3, #1	; 0x1
  4305a8:	0a000007 	beq	4305cc <_ZN3GPS5cleanEv+0x84>
  4305ac:	e59f5078 	ldr	r5, [pc, #120]	; 43062c <_ZN3GPS5cleanEv+0xe4>
  4305b0:	e7943005 	ldr	r3, [r4, r5]
  4305b4:	e59300c8 	ldr	r0, [r3, #200]
  4305b8:	e3500000 	cmp	r0, #0	; 0x0
  4305bc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4305c0:	e3a0102a 	mov	r1, #42	; 0x2a
  4305c4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4305c8:	ea0011f0 	b	434d90 <_ZN7MiniMap24deregisterForMapTrackingEi>
  4305cc:	e1a00006 	mov	r0, r6
  4305d0:	ebfd0238 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4305d4:	e3500000 	cmp	r0, #0	; 0x0
  4305d8:	0afffff3 	beq	4305ac <_ZN3GPS5cleanEv+0x64>
  4305dc:	e59f5048 	ldr	r5, [pc, #72]	; 43062c <_ZN3GPS5cleanEv+0xe4>
  4305e0:	e7947005 	ldr	r7, [r4, r5]
  4305e4:	e1a00007 	mov	r0, r7
  4305e8:	ebffbf42 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  4305ec:	e1a00006 	mov	r0, r6
  4305f0:	ebfd02de 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4305f4:	e59f3034 	ldr	r3, [pc, #52]	; 430630 <_ZN3GPS5cleanEv+0xe8>
  4305f8:	e1a00007 	mov	r0, r7
  4305fc:	e7941003 	ldr	r1, [r4, r3]
  430600:	e59f302c 	ldr	r3, [pc, #44]	; 430634 <_ZN3GPS5cleanEv+0xec>
  430604:	e7942003 	ldr	r2, [r4, r3]
  430608:	ebfd0104 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43060c:	e7943005 	ldr	r3, [r4, r5]
  430610:	e59300c8 	ldr	r0, [r3, #200]
  430614:	e3500000 	cmp	r0, #0	; 0x0
  430618:	1affffe8 	bne	4305c0 <_ZN3GPS5cleanEv+0x78>
  43061c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  430620:	00000000 	.word	0x00000000
  430624:	00a54f44 	.word	0x00a54f44
  430628:	00002200 	.word	0x00002200
  43062c:	00002558 	.word	0x00002558
  430630:	00002714 	.word	0x00002714
  430634:	00001838 	.word	0x00001838
