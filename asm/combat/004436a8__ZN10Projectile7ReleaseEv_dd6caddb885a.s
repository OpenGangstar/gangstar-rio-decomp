/* _ZN10Projectile7ReleaseEv
 * Projectile::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29090
 * Address: 0x004436a8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 29090
 * Status: analysis listing
 */

004436a8 <_ZN10Projectile7ReleaseEv>:
  4436a8:	e59f3048 	ldr	r3, [pc, #72]	; 4436f8 <_ZN10Projectile7ReleaseEv+0x50>
  4436ac:	e2801070 	add	r1, r0, #112	; 0x70
  4436b0:	e92d4070 	push	{r4, r5, r6, lr}
  4436b4:	e79f3003 	ldr	r3, [pc, r3]
  4436b8:	e1a04000 	mov	r4, r0
  4436bc:	e3a02001 	mov	r2, #1	; 0x1
  4436c0:	e5930000 	ldr	r0, [r3]
  4436c4:	ebfe304d 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  4436c8:	e594502c 	ldr	r5, [r4, #44]
  4436cc:	e3550000 	cmp	r5, #0	; 0x0
  4436d0:	0a000005 	beq	4436ec <_ZN10Projectile7ReleaseEv+0x44>
  4436d4:	e1a00005 	mov	r0, r5
  4436d8:	ebfe4ddf 	bl	3d6e5c <_ZN16PhysicAttributesD1Ev>
  4436dc:	e1a00005 	mov	r0, r5
  4436e0:	ebfd23df 	bl	38c664 <_ZdlPv>
  4436e4:	e3a03000 	mov	r3, #0	; 0x0
  4436e8:	e584302c 	str	r3, [r4, #44]
  4436ec:	e1a00004 	mov	r0, r4
  4436f0:	e8bd4070 	pop	{r4, r5, r6, lr}
  4436f4:	eafe1d03 	b	3cab08 <_ZN11LevelObject7ReleaseEv>
  4436f8:	00a4371c 	.word	0x00a4371c
