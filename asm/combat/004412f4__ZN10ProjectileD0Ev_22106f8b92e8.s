/* _ZN10ProjectileD0Ev
 * Projectile::~Projectile()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26706
 * Address: 0x004412f4  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 26706
 * Status: analysis listing
 */

004412f4 <_ZN10ProjectileD0Ev>:
  4412f4:	e59f3070 	ldr	r3, [pc, #112]	; 44136c <_ZN10ProjectileD0Ev+0x78>
  4412f8:	e59f1070 	ldr	r1, [pc, #112]	; 441370 <_ZN10ProjectileD0Ev+0x7c>
  4412fc:	e08f3003 	add	r3, pc, r3
  441300:	e59f206c 	ldr	r2, [pc, #108]	; 441374 <_ZN10ProjectileD0Ev+0x80>
  441304:	e92d4070 	push	{r4, r5, r6, lr}
  441308:	e590509c 	ldr	r5, [r0, #156]
  44130c:	e7931001 	ldr	r1, [r3, r1]
  441310:	e1a04000 	mov	r4, r0
  441314:	e245500c 	sub	r5, r5, #12	; 0xc
  441318:	e7932002 	ldr	r2, [r3, r2]
  44131c:	e1550001 	cmp	r5, r1
  441320:	e2823f45 	add	r3, r2, #276	; 0x114
  441324:	e2822008 	add	r2, r2, #8	; 0x8
  441328:	e880000c 	stm	r0, {r2, r3}
  44132c:	1a000005 	bne	441348 <_ZN10ProjectileD0Ev+0x54>
  441330:	e1a00004 	mov	r0, r4
  441334:	ebfe258a 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  441338:	e1a00004 	mov	r0, r4
  44133c:	ebfd2cc8 	bl	38c664 <_ZdlPv>
  441340:	e1a00004 	mov	r0, r4
  441344:	e8bd8070 	pop	{r4, r5, r6, pc}
  441348:	e2850008 	add	r0, r5, #8	; 0x8
  44134c:	e3e01000 	mvn	r1, #0	; 0x0
  441350:	eb210ae2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  441354:	e3500000 	cmp	r0, #0	; 0x0
  441358:	cafffff4 	bgt	441330 <_ZN10ProjectileD0Ev+0x3c>
  44135c:	e1a00005 	mov	r0, r5
  441360:	e3a01000 	mov	r1, #0	; 0x0
  441364:	ebfd2c05 	bl	38c380 <_Z10CustomFreePvi>
  441368:	eafffff0 	b	441330 <_ZN10ProjectileD0Ev+0x3c>
  44136c:	00a441a8 	.word	0x00a441a8
  441370:	000041b8 	.word	0x000041b8
  441374:	000034f8 	.word	0x000034f8
