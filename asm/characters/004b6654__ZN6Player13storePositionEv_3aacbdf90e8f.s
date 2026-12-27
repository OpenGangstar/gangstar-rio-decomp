/* _ZN6Player13storePositionEv
 * Player::storePosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25842
 * Address: 0x004b6654  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 25842
 * Status: analysis listing
 */

004b6654 <_ZN6Player13storePositionEv>:
  4b6654:	e92d4010 	push	{r4, lr}
  4b6658:	e1a04000 	mov	r4, r0
  4b665c:	e24dd020 	sub	sp, sp, #32	; 0x20
  4b6660:	e1a01004 	mov	r1, r4
  4b6664:	e28d0014 	add	r0, sp, #20	; 0x14
  4b6668:	e5943000 	ldr	r3, [r4]
  4b666c:	e1a0e00f 	mov	lr, pc
  4b6670:	e593f06c 	ldr	pc, [r3, #108]
  4b6674:	ed9d7a06 	flds	s14, [sp, #24]
  4b6678:	eddd7a07 	flds	s15, [sp, #28]
  4b667c:	eddd6a05 	flds	s13, [sp, #20]
  4b6680:	e1a00004 	mov	r0, r4
  4b6684:	ee163a90 	fmrs	r3, s13
  4b6688:	e5843c7c 	str	r3, [r4, #3196]
  4b668c:	ee173a10 	fmrs	r3, s14
  4b6690:	e5843c80 	str	r3, [r4, #3200]
  4b6694:	ee173a90 	fmrs	r3, s15
  4b6698:	e5843c84 	str	r3, [r4, #3204]
  4b669c:	e5943000 	ldr	r3, [r4]
  4b66a0:	e1a0e00f 	mov	lr, pc
  4b66a4:	e593f064 	ldr	pc, [r3, #100]
  4b66a8:	e2843d32 	add	r3, r4, #3200	; 0xc80
  4b66ac:	ed936a00 	flds	s12, [r3]
  4b66b0:	e2843d32 	add	r3, r4, #3200	; 0xc80
  4b66b4:	e2833004 	add	r3, r3, #4	; 0x4
  4b66b8:	ed937a00 	flds	s14, [r3]
  4b66bc:	e2843ec7 	add	r3, r4, #3184	; 0xc70
  4b66c0:	eeb76ac6 	fcvtds	d6, s12
  4b66c4:	e283300c 	add	r3, r3, #12	; 0xc
  4b66c8:	edd35a00 	flds	s11, [r3]
  4b66cc:	eeb77ac7 	fcvtds	d7, s14
  4b66d0:	eeb74ae5 	fcvtds	d4, s11
  4b66d4:	ec532b14 	vmov	r2, r3, d4
  4b66d8:	e5901000 	ldr	r1, [r0]
  4b66dc:	e59f0020 	ldr	r0, [pc, #32]	; 4b6704 <_ZN6Player13storePositionEv+0xb0>
  4b66e0:	ed8d6b00 	vstr	d6, [sp]
  4b66e4:	ed8d7b02 	vstr	d7, [sp, #8]
  4b66e8:	e08f0000 	add	r0, pc, r0
  4b66ec:	e5841c88 	str	r1, [r4, #3208]
  4b66f0:	eb113a04 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b66f4:	e3a03001 	mov	r3, #1	; 0x1
  4b66f8:	e5c43c78 	strb	r3, [r4, #3192]
  4b66fc:	e28dd020 	add	sp, sp, #32	; 0x20
  4b6700:	e8bd8010 	pop	{r4, pc}
  4b6704:	00884834 	.word	0x00884834
