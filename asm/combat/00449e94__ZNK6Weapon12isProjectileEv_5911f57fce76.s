/* _ZNK6Weapon12isProjectileEv
 * Weapon::isProjectile() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15067
 * Address: 0x00449e94  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15067
 * Status: analysis listing
 */

00449e94 <_ZNK6Weapon12isProjectileEv>:
  449e94:	e5900080 	ldr	r0, [r0, #128]
  449e98:	e2403021 	sub	r3, r0, #33	; 0x21
  449e9c:	e350001c 	cmp	r0, #28	; 0x1c
  449ea0:	13530001 	cmpne	r3, #1	; 0x1
  449ea4:	9a00000b 	bls	449ed8 <_ZNK6Weapon12isProjectileEv+0x44>
  449ea8:	e350001d 	cmp	r0, #29	; 0x1d
  449eac:	0a000009 	beq	449ed8 <_ZNK6Weapon12isProjectileEv+0x44>
  449eb0:	e350001e 	cmp	r0, #30	; 0x1e
  449eb4:	0a000007 	beq	449ed8 <_ZNK6Weapon12isProjectileEv+0x44>
  449eb8:	e3500028 	cmp	r0, #40	; 0x28
  449ebc:	0a000005 	beq	449ed8 <_ZNK6Weapon12isProjectileEv+0x44>
  449ec0:	e3500029 	cmp	r0, #41	; 0x29
  449ec4:	0a000003 	beq	449ed8 <_ZNK6Weapon12isProjectileEv+0x44>
  449ec8:	e350002a 	cmp	r0, #42	; 0x2a
  449ecc:	13a00000 	movne	r0, #0	; 0x0
  449ed0:	03a00001 	moveq	r0, #1	; 0x1
  449ed4:	e12fff1e 	bx	lr
  449ed8:	e3a00001 	mov	r0, #1	; 0x1
  449edc:	e12fff1e 	bx	lr
