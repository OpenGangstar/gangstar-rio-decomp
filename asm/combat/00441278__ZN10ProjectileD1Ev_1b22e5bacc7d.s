/* _ZN10ProjectileD1Ev
 * Projectile::~Projectile()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3379
 * Address: 0x00441278  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 3379
 * Status: analysis listing
 */

00441278 <_ZN10ProjectileD1Ev>:
  441278:	e59f3068 	ldr	r3, [pc, #104]	; 4412e8 <_ZN10ProjectileD1Ev+0x70>
  44127c:	e59f1068 	ldr	r1, [pc, #104]	; 4412ec <_ZN10ProjectileD1Ev+0x74>
  441280:	e08f3003 	add	r3, pc, r3
  441284:	e59f2064 	ldr	r2, [pc, #100]	; 4412f0 <_ZN10ProjectileD1Ev+0x78>
  441288:	e92d4070 	push	{r4, r5, r6, lr}
  44128c:	e590509c 	ldr	r5, [r0, #156]
  441290:	e7931001 	ldr	r1, [r3, r1]
  441294:	e1a04000 	mov	r4, r0
  441298:	e245500c 	sub	r5, r5, #12	; 0xc
  44129c:	e7932002 	ldr	r2, [r3, r2]
  4412a0:	e1550001 	cmp	r5, r1
  4412a4:	e2823f45 	add	r3, r2, #276	; 0x114
  4412a8:	e2822008 	add	r2, r2, #8	; 0x8
  4412ac:	e880000c 	stm	r0, {r2, r3}
  4412b0:	1a000003 	bne	4412c4 <_ZN10ProjectileD1Ev+0x4c>
  4412b4:	e1a00004 	mov	r0, r4
  4412b8:	ebfe25a9 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4412bc:	e1a00004 	mov	r0, r4
  4412c0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4412c4:	e2850008 	add	r0, r5, #8	; 0x8
  4412c8:	e3e01000 	mvn	r1, #0	; 0x0
  4412cc:	eb210b03 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4412d0:	e3500000 	cmp	r0, #0	; 0x0
  4412d4:	cafffff6 	bgt	4412b4 <_ZN10ProjectileD1Ev+0x3c>
  4412d8:	e1a00005 	mov	r0, r5
  4412dc:	e3a01000 	mov	r1, #0	; 0x0
  4412e0:	ebfd2c26 	bl	38c380 <_Z10CustomFreePvi>
  4412e4:	eafffff2 	b	4412b4 <_ZN10ProjectileD1Ev+0x3c>
  4412e8:	00a44224 	.word	0x00a44224
  4412ec:	000041b8 	.word	0x000041b8
  4412f0:	000034f8 	.word	0x000034f8
