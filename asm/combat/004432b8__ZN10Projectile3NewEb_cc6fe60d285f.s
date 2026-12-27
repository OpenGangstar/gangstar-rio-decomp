/* _ZN10Projectile3NewEb
 * Projectile::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31768
 * Address: 0x004432b8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 31768
 * Status: analysis listing
 */

004432b8 <_ZN10Projectile3NewEb>:
  4432b8:	e59f102c 	ldr	r1, [pc, #44]	; 4432ec <_ZN10Projectile3NewEb+0x34>
  4432bc:	e3a020e3 	mov	r2, #227	; 0xe3
  4432c0:	e92d4070 	push	{r4, r5, r6, lr}
  4432c4:	e3a03001 	mov	r3, #1	; 0x1
  4432c8:	e1a04000 	mov	r4, r0
  4432cc:	e08f1001 	add	r1, pc, r1
  4432d0:	e3a000ec 	mov	r0, #236	; 0xec
  4432d4:	ebfd23f4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4432d8:	e1a01004 	mov	r1, r4
  4432dc:	e1a05000 	mov	r5, r0
  4432e0:	eb0000c2 	bl	4435f0 <_ZN10ProjectileC1Eb>
  4432e4:	e1a00005 	mov	r0, r5
  4432e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4432ec:	008ea5e0 	.word	0x008ea5e0
