/* _ZN6Player14isFacingTargetEv
 * Player::isFacingTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15492
 * Address: 0x004b2684  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 15492
 * Status: analysis listing
 */

004b2684 <_ZN6Player14isFacingTargetEv>:
  4b2684:	e92d4010 	push	{r4, lr}
  4b2688:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4b268c:	e1a04000 	mov	r4, r0
  4b2690:	ed9f9a5f 	flds	s18, [pc, #380]
  4b2694:	e24dd028 	sub	sp, sp, #40	; 0x28
  4b2698:	e5943960 	ldr	r3, [r4, #2400]
  4b269c:	e28d001c 	add	r0, sp, #28	; 0x1c
  4b26a0:	e1a01003 	mov	r1, r3
  4b26a4:	e5933000 	ldr	r3, [r3]
  4b26a8:	e1a0e00f 	mov	lr, pc
  4b26ac:	e593f06c 	ldr	pc, [r3, #108]
  4b26b0:	e5943000 	ldr	r3, [r4]
  4b26b4:	e28d0010 	add	r0, sp, #16	; 0x10
  4b26b8:	e1a01004 	mov	r1, r4
  4b26bc:	e1a0e00f 	mov	lr, pc
  4b26c0:	e593f06c 	ldr	pc, [r3, #108]
  4b26c4:	eddd7a05 	flds	s15, [sp, #20]
  4b26c8:	ed9d8a08 	flds	s16, [sp, #32]
  4b26cc:	ee388a67 	fsubs	s16, s16, s15
  4b26d0:	ed9d7a04 	flds	s14, [sp, #16]
  4b26d4:	eddd8a07 	flds	s17, [sp, #28]
  4b26d8:	ee687a08 	fmuls	s15, s16, s16
  4b26dc:	ee788ac7 	fsubs	s17, s17, s14
  4b26e0:	ee487aa8 	fmacs	s15, s17, s17
  4b26e4:	ee777a89 	fadds	s15, s15, s18
  4b26e8:	eef47a49 	fcmps	s15, s18
  4b26ec:	eef1fa10 	fmstat
  4b26f0:	1a00001b 	bne	4b2764 <_ZN6Player14isFacingTargetEv+0xe0>
  4b26f4:	e1a01004 	mov	r1, r4
  4b26f8:	e5943000 	ldr	r3, [r4]
  4b26fc:	e28d0004 	add	r0, sp, #4	; 0x4
  4b2700:	e1a0e00f 	mov	lr, pc
  4b2704:	e593f078 	ldr	pc, [r3, #120]
  4b2708:	eddd7a02 	flds	s15, [sp, #8]
  4b270c:	ee676aa7 	fmuls	s13, s15, s15
  4b2710:	ed9d7a01 	flds	s14, [sp, #4]
  4b2714:	ed9f6a3e 	flds	s12, [pc, #248]
  4b2718:	ed8d6a03 	fsts	s12, [sp, #12]
  4b271c:	ee476a07 	fmacs	s13, s14, s14
  4b2720:	ee766a86 	fadds	s13, s13, s12
  4b2724:	eef46a46 	fcmps	s13, s12
  4b2728:	eef05a47 	fcpys	s11, s14
  4b272c:	eef1fa10 	fmstat
  4b2730:	eeb05a67 	fcpys	s10, s15
  4b2734:	1a000015 	bne	4b2790 <_ZN6Player14isFacingTargetEv+0x10c>
  4b2738:	ee657a08 	fmuls	s15, s10, s16
  4b273c:	ed9f7a35 	flds	s14, [pc, #212]
  4b2740:	ee457aa8 	fmacs	s15, s11, s17
  4b2744:	ee467a09 	fmacs	s15, s12, s18
  4b2748:	eef47ac7 	fcmpes	s15, s14
  4b274c:	eef1fa10 	fmstat
  4b2750:	d3a00000 	movle	r0, #0	; 0x0
  4b2754:	c3a00001 	movgt	r0, #1	; 0x1
  4b2758:	e28dd028 	add	sp, sp, #40	; 0x28
  4b275c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4b2760:	e8bd8010 	pop	{r4, pc}
  4b2764:	eeb17ae7 	fsqrts	s14, s15
  4b2768:	eeb47a47 	fcmps	s14, s14
  4b276c:	eef1fa10 	fmstat
  4b2770:	1a00001d 	bne	4b27ec <_ZN6Player14isFacingTargetEv+0x168>
  4b2774:	eef77a00 	fconsts	s15, #112
  4b2778:	eec77a87 	fdivs	s15, s15, s14
  4b277c:	ed9f7a24 	flds	s14, [pc, #144]
  4b2780:	ee688aa7 	fmuls	s17, s17, s15
  4b2784:	ee279a87 	fmuls	s18, s15, s14
  4b2788:	ee288a27 	fmuls	s16, s16, s15
  4b278c:	eaffffd8 	b	4b26f4 <_ZN6Player14isFacingTargetEv+0x70>
  4b2790:	eeb16ae6 	fsqrts	s12, s13
  4b2794:	eeb46a46 	fcmps	s12, s12
  4b2798:	eef1fa10 	fmstat
  4b279c:	1a000006 	bne	4b27bc <_ZN6Player14isFacingTargetEv+0x138>
  4b27a0:	eef76a00 	fconsts	s13, #112
  4b27a4:	eec66a86 	fdivs	s13, s13, s12
  4b27a8:	ed9d6a03 	flds	s12, [sp, #12]
  4b27ac:	ee665a87 	fmuls	s11, s13, s14
  4b27b0:	ee266a86 	fmuls	s12, s13, s12
  4b27b4:	ee265aa7 	fmuls	s10, s13, s15
  4b27b8:	eaffffde 	b	4b2738 <_ZN6Player14isFacingTargetEv+0xb4>
  4b27bc:	ee160a90 	fmrs	r0, s13
  4b27c0:	ebfaf818 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4b27c4:	eef76a00 	fconsts	s13, #112
  4b27c8:	ed9d7a01 	flds	s14, [sp, #4]
  4b27cc:	eddd7a02 	flds	s15, [sp, #8]
  4b27d0:	ee060a10 	fmsr	s12, r0
  4b27d4:	eec66a86 	fdivs	s13, s13, s12
  4b27d8:	ed9d6a03 	flds	s12, [sp, #12]
  4b27dc:	ee665a87 	fmuls	s11, s13, s14
  4b27e0:	ee266a86 	fmuls	s12, s13, s12
  4b27e4:	ee265aa7 	fmuls	s10, s13, s15
  4b27e8:	eaffffd2 	b	4b2738 <_ZN6Player14isFacingTargetEv+0xb4>
  4b27ec:	ee170a90 	fmrs	r0, s15
  4b27f0:	ebfaf80c 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4b27f4:	eef77a00 	fconsts	s15, #112
  4b27f8:	ee070a10 	fmsr	s14, r0
  4b27fc:	eec77a87 	fdivs	s15, s15, s14
  4b2800:	ed9f7a03 	flds	s14, [pc, #12]
  4b2804:	ee688aa7 	fmuls	s17, s17, s15
  4b2808:	ee279a87 	fmuls	s18, s15, s14
  4b280c:	ee288a27 	fmuls	s16, s16, s15
  4b2810:	eaffffb7 	b	4b26f4 <_ZN6Player14isFacingTargetEv+0x70>
  4b2814:	00000000 	.word	0x00000000
  4b2818:	3f666666 	.word	0x3f666666
