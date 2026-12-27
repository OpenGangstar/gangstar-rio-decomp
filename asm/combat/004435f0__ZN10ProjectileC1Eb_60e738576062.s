/* _ZN10ProjectileC1Eb
 * Projectile::Projectile(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 84
 * Address: 0x004435f0  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 84
 * Status: analysis listing
 */

004435f0 <_ZN10ProjectileC1Eb>:
  4435f0:	e92d4070 	push	{r4, r5, r6, lr}
  4435f4:	e59f50a0 	ldr	r5, [pc, #160]	; 44369c <_ZN10ProjectileC1Eb+0xac>
  4435f8:	e1a04000 	mov	r4, r0
  4435fc:	ebfe1c7a 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  443600:	e59f2098 	ldr	r2, [pc, #152]	; 4436a0 <_ZN10ProjectileC1Eb+0xb0>
  443604:	e08f5005 	add	r5, pc, r5
  443608:	e59f3094 	ldr	r3, [pc, #148]	; 4436a4 <_ZN10ProjectileC1Eb+0xb4>
  44360c:	eddf7a21 	flds	s15, [pc, #132]
  443610:	e1a00004 	mov	r0, r4
  443614:	edc47a39 	fsts	s15, [r4, #228]
  443618:	e7952002 	ldr	r2, [r5, r2]
  44361c:	edc47a2a 	fsts	s15, [r4, #168]
  443620:	e7953003 	ldr	r3, [r5, r3]
  443624:	edc47a2b 	fsts	s15, [r4, #172]
  443628:	e2821f45 	add	r1, r2, #276	; 0x114
  44362c:	edc47a2c 	fsts	s15, [r4, #176]
  443630:	e283300c 	add	r3, r3, #12	; 0xc
  443634:	e2822008 	add	r2, r2, #8	; 0x8
  443638:	e584309c 	str	r3, [r4, #156]
  44363c:	edc47a2d 	fsts	s15, [r4, #180]
  443640:	e3a03000 	mov	r3, #0	; 0x0
  443644:	e5841004 	str	r1, [r4, #4]
  443648:	edc47a2e 	fsts	s15, [r4, #184]
  44364c:	edc47a2f 	fsts	s15, [r4, #188]
  443650:	edc47a30 	fsts	s15, [r4, #192]
  443654:	edc47a31 	fsts	s15, [r4, #196]
  443658:	edc47a32 	fsts	s15, [r4, #200]
  44365c:	edc47a33 	fsts	s15, [r4, #204]
  443660:	edc47a34 	fsts	s15, [r4, #208]
  443664:	edc47a35 	fsts	s15, [r4, #212]
  443668:	edc47a36 	fsts	s15, [r4, #216]
  44366c:	edc47a37 	fsts	s15, [r4, #220]
  443670:	edc47a38 	fsts	s15, [r4, #224]
  443674:	e58430e8 	str	r3, [r4, #232]
  443678:	e584306c 	str	r3, [r4, #108]
  44367c:	e5842000 	str	r2, [r4]
  443680:	e5843070 	str	r3, [r4, #112]
  443684:	e5843074 	str	r3, [r4, #116]
  443688:	e5843094 	str	r3, [r4, #148]
  44368c:	e5843098 	str	r3, [r4, #152]
  443690:	e5c430a0 	strb	r3, [r4, #160]
  443694:	e8bd8070 	pop	{r4, r5, r6, pc}
  443698:	00000000 	.word	0x00000000
  44369c:	00a41ea0 	.word	0x00a41ea0
  4436a0:	000034f8 	.word	0x000034f8
  4436a4:	000041b8 	.word	0x000041b8
