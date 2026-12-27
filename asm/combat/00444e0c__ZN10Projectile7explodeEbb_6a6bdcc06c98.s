/* _ZN10Projectile7explodeEbb
 * Projectile::explode(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21825
 * Address: 0x00444e0c  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 21825
 * Status: analysis listing
 */

00444e0c <_ZN10Projectile7explodeEbb>:
  444e0c:	e92d4070 	push	{r4, r5, r6, lr}
  444e10:	e5d030a0 	ldrb	r3, [r0, #160]
  444e14:	e24dd038 	sub	sp, sp, #56	; 0x38
  444e18:	e1a04000 	mov	r4, r0
  444e1c:	e3530000 	cmp	r3, #0	; 0x0
  444e20:	1a000016 	bne	444e80 <_ZN10Projectile7explodeEbb+0x74>
  444e24:	e3520000 	cmp	r2, #0	; 0x0
  444e28:	1a00003f 	bne	444f2c <_ZN10Projectile7explodeEbb+0x120>
  444e2c:	e3510000 	cmp	r1, #0	; 0x0
  444e30:	1a000014 	bne	444e88 <_ZN10Projectile7explodeEbb+0x7c>
  444e34:	e5943070 	ldr	r3, [r4, #112]
  444e38:	e3530000 	cmp	r3, #0	; 0x0
  444e3c:	0a00000a 	beq	444e6c <_ZN10Projectile7explodeEbb+0x60>
  444e40:	e1d320b4 	ldrh	r2, [r3, #4]
  444e44:	eddf7a3e 	flds	s15, [pc, #248]
  444e48:	edc37a1a 	fsts	s15, [r3, #104]
  444e4c:	edc37a28 	fsts	s15, [r3, #160]
  444e50:	e3c22b01 	bic	r2, r2, #1024	; 0x400
  444e54:	edc37a15 	fsts	s15, [r3, #84]
  444e58:	e1c320b4 	strh	r2, [r3, #4]
  444e5c:	edc37a16 	fsts	s15, [r3, #88]
  444e60:	edc37a17 	fsts	s15, [r3, #92]
  444e64:	edc37a18 	fsts	s15, [r3, #96]
  444e68:	edc37a19 	fsts	s15, [r3, #100]
  444e6c:	e5943008 	ldr	r3, [r4, #8]
  444e70:	e3a02001 	mov	r2, #1	; 0x1
  444e74:	e5c420a0 	strb	r2, [r4, #160]
  444e78:	e3833010 	orr	r3, r3, #16	; 0x10
  444e7c:	e5843008 	str	r3, [r4, #8]
  444e80:	e28dd038 	add	sp, sp, #56	; 0x38
  444e84:	e8bd8070 	pop	{r4, r5, r6, pc}
  444e88:	e1a00004 	mov	r0, r4
  444e8c:	eb000089 	bl	4450b8 <_ZNK10Projectile11isExplosiveEv>
  444e90:	e3500000 	cmp	r0, #0	; 0x0
  444e94:	0affffe6 	beq	444e34 <_ZN10Projectile7explodeEbb+0x28>
  444e98:	e28d502c 	add	r5, sp, #44	; 0x2c
  444e9c:	e1a01004 	mov	r1, r4
  444ea0:	e1a00005 	mov	r0, r5
  444ea4:	e5943000 	ldr	r3, [r4]
  444ea8:	e5946090 	ldr	r6, [r4, #144]
  444eac:	e1a0e00f 	mov	lr, pc
  444eb0:	e593f06c 	ldr	pc, [r3, #108]
  444eb4:	edd47a23 	flds	s15, [r4, #140]
  444eb8:	eef87ae7 	fsitos	s15, s15
  444ebc:	e5943078 	ldr	r3, [r4, #120]
  444ec0:	e28d2020 	add	r2, sp, #32	; 0x20
  444ec4:	e1a01005 	mov	r1, r5
  444ec8:	e1a00006 	mov	r0, r6
  444ecc:	e28d5014 	add	r5, sp, #20	; 0x14
  444ed0:	e7e030d3 	ubfx	r3, r3, #1, #1
  444ed4:	edcd7a0a 	fsts	s15, [sp, #40]
  444ed8:	edcd7a08 	fsts	s15, [sp, #32]
  444edc:	edcd7a09 	fsts	s15, [sp, #36]
  444ee0:	ebfff7db 	bl	442e54 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_b>
  444ee4:	e1a00005 	mov	r0, r5
  444ee8:	e1a01004 	mov	r1, r4
  444eec:	e5943000 	ldr	r3, [r4]
  444ef0:	e5946074 	ldr	r6, [r4, #116]
  444ef4:	e1a0e00f 	mov	lr, pc
  444ef8:	e593f06c 	ldr	pc, [r3, #108]
  444efc:	edd47a20 	flds	s15, [r4, #128]
  444f00:	eef87ae7 	fsitos	s15, s15
  444f04:	e594e07c 	ldr	lr, [r4, #124]
  444f08:	e1a02005 	mov	r2, r5
  444f0c:	e594c050 	ldr	ip, [r4, #80]
  444f10:	e1a01006 	mov	r1, r6
  444f14:	e1a00004 	mov	r0, r4
  444f18:	e58de000 	str	lr, [sp]
  444f1c:	e58dc004 	str	ip, [sp, #4]
  444f20:	ee173a90 	fmrs	r3, s15
  444f24:	ebfff798 	bl	442d8c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfii>
  444f28:	eaffffc1 	b	444e34 <_ZN10Projectile7explodeEbb+0x28>
  444f2c:	e58d100c 	str	r1, [sp, #12]
  444f30:	eb000004 	bl	444f48 <_ZNK10Projectile18playExplosionSoundEv>
  444f34:	e59d100c 	ldr	r1, [sp, #12]
  444f38:	e3510000 	cmp	r1, #0	; 0x0
  444f3c:	0affffbc 	beq	444e34 <_ZN10Projectile7explodeEbb+0x28>
  444f40:	eaffffd0 	b	444e88 <_ZN10Projectile7explodeEbb+0x7c>
  444f44:	00000000 	.word	0x00000000
