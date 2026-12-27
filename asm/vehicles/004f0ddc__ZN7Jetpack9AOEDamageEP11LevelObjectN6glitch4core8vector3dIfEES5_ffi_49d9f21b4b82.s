/* _ZN7Jetpack9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi
 * Jetpack::AOEDamage(LevelObject*, glitch::core::vector3d<float>, glitch::core::vector3d<float>, float, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21668
 * Address: 0x004f0ddc  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 21668
 * Status: analysis listing
 */

004f0ddc <_ZN7Jetpack9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi>:
  4f0ddc:	e92d4070 	push	{r4, r5, r6, lr}
  4f0de0:	ed2d8b02 	vstmdb	sp!, {d8}
  4f0de4:	e24dd0b0 	sub	sp, sp, #176	; 0xb0
  4f0de8:	ed927a02 	flds	s14, [r2, #8]
  4f0dec:	ed926a00 	flds	s12, [r2]
  4f0df0:	edd26a01 	flds	s13, [r2, #4]
  4f0df4:	ed9d8a32 	flds	s16, [sp, #200]
  4f0df8:	ee385a06 	fadds	s10, s16, s12
  4f0dfc:	eddf7a2b 	flds	s15, [pc, #172]
  4f0e00:	e1a04001 	mov	r4, r1
  4f0e04:	e1a0000d 	mov	r0, sp
  4f0e08:	e3a01002 	mov	r1, #2	; 0x2
  4f0e0c:	e1a05003 	mov	r5, r3
  4f0e10:	e1a0600d 	mov	r6, sp
  4f0e14:	ee785a26 	fadds	s11, s16, s13
  4f0e18:	ee784a07 	fadds	s9, s16, s14
  4f0e1c:	ee366a48 	fsubs	s12, s12, s16
  4f0e20:	ee766ac8 	fsubs	s13, s13, s16
  4f0e24:	ee377a48 	fsubs	s14, s14, s16
  4f0e28:	ee844aa7 	fdivs	s8, s9, s15
  4f0e2c:	eec64a27 	fdivs	s9, s12, s15
  4f0e30:	ed8d4a2b 	fsts	s8, [sp, #172]
  4f0e34:	ee866aa7 	fdivs	s12, s13, s15
  4f0e38:	edcd4a26 	fsts	s9, [sp, #152]
  4f0e3c:	eec76a27 	fdivs	s13, s14, s15
  4f0e40:	ed8d6a27 	fsts	s12, [sp, #156]
  4f0e44:	ee857a27 	fdivs	s14, s10, s15
  4f0e48:	edcd6a2a 	fsts	s13, [sp, #168]
  4f0e4c:	eec57aa7 	fdivs	s15, s11, s15
  4f0e50:	ed8d7a28 	fsts	s14, [sp, #160]
  4f0e54:	edcd7a29 	fsts	s15, [sp, #164]
  4f0e58:	ebfb9164 	bl	3d53f0 <_ZN17AABBQueryCallbackC1E14EAABBQueryType>
  4f0e5c:	e59d30d0 	ldr	r3, [sp, #208]
  4f0e60:	e1a0100d 	mov	r1, sp
  4f0e64:	e28d2098 	add	r2, sp, #152	; 0x98
  4f0e68:	e58d4008 	str	r4, [sp, #8]
  4f0e6c:	ed8d8a04 	fsts	s16, [sp, #16]
  4f0e70:	ed9d7a33 	flds	s14, [sp, #204]
  4f0e74:	e58d3014 	str	r3, [sp, #20]
  4f0e78:	edd57a02 	flds	s15, [r5, #8]
  4f0e7c:	e59f3030 	ldr	r3, [pc, #48]	; 4f0eb4 <_ZN7Jetpack9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xd8>
  4f0e80:	edd56a00 	flds	s13, [r5]
  4f0e84:	ed8d7a08 	fsts	s14, [sp, #32]
  4f0e88:	ed957a01 	flds	s14, [r5, #4]
  4f0e8c:	e79f3003 	ldr	r3, [pc, r3]
  4f0e90:	edcd6a09 	fsts	s13, [sp, #36]
  4f0e94:	ed8d7a0a 	fsts	s14, [sp, #40]
  4f0e98:	edcd7a0b 	fsts	s15, [sp, #44]
  4f0e9c:	e5930000 	ldr	r0, [r3]
  4f0ea0:	eb11effe 	bl	96cea0 <_ZNK7b2World9QueryAABBEP15b2QueryCallbackRK6b2AABB>
  4f0ea4:	e28dd0b0 	add	sp, sp, #176	; 0xb0
  4f0ea8:	ecbd8b02 	vldmia	sp!, {d8}
  4f0eac:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f0eb0:	42c80000 	.word	0x42c80000
  4f0eb4:	00995f44 	.word	0x00995f44
