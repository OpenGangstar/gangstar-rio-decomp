/* _ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfii
 * Explosion::applyExplosionDamage(LevelObject*, LevelObject*, glitch::core::vector3d<float>, float, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22864
 * Address: 0x00442d8c  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Explosion
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22864
 * Status: analysis listing
 */

00442d8c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfii>:
  442d8c:	e92d4070 	push	{r4, r5, r6, lr}
  442d90:	ed2d8b02 	vstmdb	sp!, {d8}
  442d94:	ee083a10 	fmsr	s16, r3
  442d98:	ed927a02 	flds	s14, [r2, #8]
  442d9c:	ed926a00 	flds	s12, [r2]
  442da0:	edd26a01 	flds	s13, [r2, #4]
  442da4:	ee784a07 	fadds	s9, s16, s14
  442da8:	eddf7a27 	flds	s15, [pc, #156]
  442dac:	e24dd0b0 	sub	sp, sp, #176	; 0xb0
  442db0:	e1a05000 	mov	r5, r0
  442db4:	e1a04001 	mov	r4, r1
  442db8:	e1a0000d 	mov	r0, sp
  442dbc:	e3a01000 	mov	r1, #0	; 0x0
  442dc0:	e1a0600d 	mov	r6, sp
  442dc4:	ee385a06 	fadds	s10, s16, s12
  442dc8:	ee785a26 	fadds	s11, s16, s13
  442dcc:	ee366a48 	fsubs	s12, s12, s16
  442dd0:	ee766ac8 	fsubs	s13, s13, s16
  442dd4:	ee377a48 	fsubs	s14, s14, s16
  442dd8:	ee844aa7 	fdivs	s8, s9, s15
  442ddc:	eec64a27 	fdivs	s9, s12, s15
  442de0:	ed8d4a2b 	fsts	s8, [sp, #172]
  442de4:	ee866aa7 	fdivs	s12, s13, s15
  442de8:	edcd4a26 	fsts	s9, [sp, #152]
  442dec:	eec76a27 	fdivs	s13, s14, s15
  442df0:	ed8d6a27 	fsts	s12, [sp, #156]
  442df4:	ee857a27 	fdivs	s14, s10, s15
  442df8:	edcd6a2a 	fsts	s13, [sp, #168]
  442dfc:	eec57aa7 	fdivs	s15, s11, s15
  442e00:	ed8d7a28 	fsts	s14, [sp, #160]
  442e04:	edcd7a29 	fsts	s15, [sp, #164]
  442e08:	ebfe4978 	bl	3d53f0 <_ZN17AABBQueryCallbackC1E14EAABBQueryType>
  442e0c:	e59f303c 	ldr	r3, [pc, #60]	; 442e50 <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfii+0xc4>
  442e10:	e1a0100d 	mov	r1, sp
  442e14:	e28d2098 	add	r2, sp, #152	; 0x98
  442e18:	e58d5008 	str	r5, [sp, #8]
  442e1c:	e79f3003 	ldr	r3, [pc, r3]
  442e20:	e58d400c 	str	r4, [sp, #12]
  442e24:	ed8d8a04 	fsts	s16, [sp, #16]
  442e28:	e5930000 	ldr	r0, [r3]
  442e2c:	e59d30c8 	ldr	r3, [sp, #200]
  442e30:	e58d3014 	str	r3, [sp, #20]
  442e34:	e59d30cc 	ldr	r3, [sp, #204]
  442e38:	e58d301c 	str	r3, [sp, #28]
  442e3c:	eb14a817 	bl	96cea0 <_ZNK7b2World9QueryAABBEP15b2QueryCallbackRK6b2AABB>
  442e40:	e28dd0b0 	add	sp, sp, #176	; 0xb0
  442e44:	ecbd8b02 	vldmia	sp!, {d8}
  442e48:	e8bd8070 	pop	{r4, r5, r6, pc}
  442e4c:	42c80000 	.word	0x42c80000
  442e50:	00a43fb4 	.word	0x00a43fb4
