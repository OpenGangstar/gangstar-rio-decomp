/* _ZN10ProjectileC2Eb
 * Projectile::Projectile(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15179
 * Address: 0x00443538  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 15179
 * Status: analysis listing
 */

00443538 <_ZN10ProjectileC2Eb>:
  443538:	e92d4070 	push	{r4, r5, r6, lr}
  44353c:	e59f50a0 	ldr	r5, [pc, #160]	; 4435e4 <_ZN10ProjectileC2Eb+0xac>
  443540:	e1a04000 	mov	r4, r0
  443544:	ebfe1ca8 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  443548:	e59f2098 	ldr	r2, [pc, #152]	; 4435e8 <_ZN10ProjectileC2Eb+0xb0>
  44354c:	e08f5005 	add	r5, pc, r5
  443550:	e59f3094 	ldr	r3, [pc, #148]	; 4435ec <_ZN10ProjectileC2Eb+0xb4>
  443554:	eddf7a21 	flds	s15, [pc, #132]
  443558:	e1a00004 	mov	r0, r4
  44355c:	edc47a39 	fsts	s15, [r4, #228]
  443560:	e7952002 	ldr	r2, [r5, r2]
  443564:	edc47a2a 	fsts	s15, [r4, #168]
  443568:	e7953003 	ldr	r3, [r5, r3]
  44356c:	edc47a2b 	fsts	s15, [r4, #172]
  443570:	e2821f45 	add	r1, r2, #276	; 0x114
  443574:	edc47a2c 	fsts	s15, [r4, #176]
  443578:	e283300c 	add	r3, r3, #12	; 0xc
  44357c:	e2822008 	add	r2, r2, #8	; 0x8
  443580:	e584309c 	str	r3, [r4, #156]
  443584:	edc47a2d 	fsts	s15, [r4, #180]
  443588:	e3a03000 	mov	r3, #0	; 0x0
  44358c:	e5841004 	str	r1, [r4, #4]
  443590:	edc47a2e 	fsts	s15, [r4, #184]
  443594:	edc47a2f 	fsts	s15, [r4, #188]
  443598:	edc47a30 	fsts	s15, [r4, #192]
  44359c:	edc47a31 	fsts	s15, [r4, #196]
  4435a0:	edc47a32 	fsts	s15, [r4, #200]
  4435a4:	edc47a33 	fsts	s15, [r4, #204]
  4435a8:	edc47a34 	fsts	s15, [r4, #208]
  4435ac:	edc47a35 	fsts	s15, [r4, #212]
  4435b0:	edc47a36 	fsts	s15, [r4, #216]
  4435b4:	edc47a37 	fsts	s15, [r4, #220]
  4435b8:	edc47a38 	fsts	s15, [r4, #224]
  4435bc:	e58430e8 	str	r3, [r4, #232]
  4435c0:	e584306c 	str	r3, [r4, #108]
  4435c4:	e5842000 	str	r2, [r4]
  4435c8:	e5843070 	str	r3, [r4, #112]
  4435cc:	e5843074 	str	r3, [r4, #116]
  4435d0:	e5843094 	str	r3, [r4, #148]
  4435d4:	e5843098 	str	r3, [r4, #152]
  4435d8:	e5c430a0 	strb	r3, [r4, #160]
  4435dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4435e0:	00000000 	.word	0x00000000
  4435e4:	00a41f58 	.word	0x00a41f58
  4435e8:	000034f8 	.word	0x000034f8
  4435ec:	000041b8 	.word	0x000041b8
