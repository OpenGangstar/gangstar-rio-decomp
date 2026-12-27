/* _ZNK9Character21hasReachedDestinationEv
 * Character::hasReachedDestination() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63
 * Address: 0x005935c8  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 63
 * Status: analysis listing
 */

005935c8 <_ZNK9Character21hasReachedDestinationEv>:
  5935c8:	e92d4010 	push	{r4, lr}
  5935cc:	e1a04000 	mov	r4, r0
  5935d0:	e24dd010 	sub	sp, sp, #16	; 0x10
  5935d4:	e1a01004 	mov	r1, r4
  5935d8:	e28d0004 	add	r0, sp, #4	; 0x4
  5935dc:	e5943000 	ldr	r3, [r4]
  5935e0:	e1a0e00f 	mov	lr, pc
  5935e4:	e593f06c 	ldr	pc, [r3, #108]
  5935e8:	e2843c0b 	add	r3, r4, #2816	; 0xb00
  5935ec:	eddd6a02 	flds	s13, [sp, #8]
  5935f0:	edd37a00 	flds	s15, [r3]
  5935f4:	ee767ae7 	fsubs	s15, s13, s15
  5935f8:	e2843eaf 	add	r3, r4, #2800	; 0xaf0
  5935fc:	e283300c 	add	r3, r3, #12	; 0xc
  593600:	ed9d6a01 	flds	s12, [sp, #4]
  593604:	ed937a00 	flds	s14, [r3]
  593608:	e5943868 	ldr	r3, [r4, #2152]
  59360c:	e0030393 	mul	r3, r3, r3
  593610:	ee063a90 	fmsr	s13, r3
  593614:	ee677aa7 	fmuls	s15, s15, s15
  593618:	ee367a47 	fsubs	s14, s12, s14
  59361c:	ee477a07 	fmacs	s15, s14, s14
  593620:	ed9f7a07 	flds	s14, [pc, #28]
  593624:	ee777a87 	fadds	s15, s15, s14
  593628:	eeb87ae6 	fsitos	s14, s13
  59362c:	eeb47ae7 	fcmpes	s14, s15
  593630:	eef1fa10 	fmstat
  593634:	b3a00000 	movlt	r0, #0	; 0x0
  593638:	a3a00001 	movge	r0, #1	; 0x1
  59363c:	e28dd010 	add	sp, sp, #16	; 0x10
  593640:	e8bd8010 	pop	{r4, pc}
  593644:	00000000 	.word	0x00000000
