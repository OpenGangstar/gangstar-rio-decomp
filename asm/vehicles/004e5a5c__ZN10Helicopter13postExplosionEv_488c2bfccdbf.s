/* _ZN10Helicopter13postExplosionEv
 * Helicopter::postExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21749
 * Address: 0x004e5a5c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 21749
 * Status: analysis listing
 */

004e5a5c <_ZN10Helicopter13postExplosionEv>:
  4e5a5c:	e92d4010 	push	{r4, lr}
  4e5a60:	e1a04000 	mov	r4, r0
  4e5a64:	eb050a57 	bl	6283c8 <_ZN7Vehicle13postExplosionEv>
  4e5a68:	eef77a00 	fconsts	s15, #112
  4e5a6c:	e5943184 	ldr	r3, [r4, #388]
  4e5a70:	e1a00003 	mov	r0, r3
  4e5a74:	e283100c 	add	r1, r3, #12	; 0xc
  4e5a78:	ee172a90 	fmrs	r2, s15
  4e5a7c:	eddf7a05 	flds	s15, [pc, #20]
  4e5a80:	e58428cc 	str	r2, [r4, #2252]
  4e5a84:	ed937a14 	flds	s14, [r3, #80]
  4e5a88:	ee777a67 	fsubs	s15, s14, s15
  4e5a8c:	ee172a90 	fmrs	r2, s15
  4e5a90:	e8bd4010 	pop	{r4, lr}
  4e5a94:	ea121171 	b	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4e5a98:	3f060a92 	.word	0x3f060a92
