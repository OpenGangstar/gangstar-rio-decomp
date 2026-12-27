/* _ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi
 * Weapon::AOEDamage(LevelObject*, glitch::core::vector3d<float>, glitch::core::vector3d<float>, float, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34676
 * Address: 0x00448fc8  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34676
 * Status: analysis listing
 */

00448fc8 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi>:
  448fc8:	e92d4070 	push	{r4, r5, r6, lr}
  448fcc:	ed2d8b02 	vstmdb	sp!, {d8}
  448fd0:	e24dd0b0 	sub	sp, sp, #176	; 0xb0
  448fd4:	ed927a02 	flds	s14, [r2, #8]
  448fd8:	ed926a00 	flds	s12, [r2]
  448fdc:	edd26a01 	flds	s13, [r2, #4]
  448fe0:	ed9d8a32 	flds	s16, [sp, #200]
  448fe4:	ee385a06 	fadds	s10, s16, s12
  448fe8:	eddf7a2b 	flds	s15, [pc, #172]
  448fec:	e1a04001 	mov	r4, r1
  448ff0:	e1a0000d 	mov	r0, sp
  448ff4:	e3a01002 	mov	r1, #2	; 0x2
  448ff8:	e1a05003 	mov	r5, r3
  448ffc:	e1a0600d 	mov	r6, sp
  449000:	ee785a26 	fadds	s11, s16, s13
  449004:	ee784a07 	fadds	s9, s16, s14
  449008:	ee366a48 	fsubs	s12, s12, s16
  44900c:	ee766ac8 	fsubs	s13, s13, s16
  449010:	ee377a48 	fsubs	s14, s14, s16
  449014:	ee844aa7 	fdivs	s8, s9, s15
  449018:	eec64a27 	fdivs	s9, s12, s15
  44901c:	ed8d4a2b 	fsts	s8, [sp, #172]
  449020:	ee866aa7 	fdivs	s12, s13, s15
  449024:	edcd4a26 	fsts	s9, [sp, #152]
  449028:	eec76a27 	fdivs	s13, s14, s15
  44902c:	ed8d6a27 	fsts	s12, [sp, #156]
  449030:	ee857a27 	fdivs	s14, s10, s15
  449034:	edcd6a2a 	fsts	s13, [sp, #168]
  449038:	eec57aa7 	fdivs	s15, s11, s15
  44903c:	ed8d7a28 	fsts	s14, [sp, #160]
  449040:	edcd7a29 	fsts	s15, [sp, #164]
  449044:	ebfe30e9 	bl	3d53f0 <_ZN17AABBQueryCallbackC1E14EAABBQueryType>
  449048:	e59d30d0 	ldr	r3, [sp, #208]
  44904c:	e1a0100d 	mov	r1, sp
  449050:	e28d2098 	add	r2, sp, #152	; 0x98
  449054:	e58d4008 	str	r4, [sp, #8]
  449058:	ed8d8a04 	fsts	s16, [sp, #16]
  44905c:	ed9d7a33 	flds	s14, [sp, #204]
  449060:	e58d3014 	str	r3, [sp, #20]
  449064:	edd57a02 	flds	s15, [r5, #8]
  449068:	e59f3030 	ldr	r3, [pc, #48]	; 4490a0 <_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xd8>
  44906c:	edd56a00 	flds	s13, [r5]
  449070:	ed8d7a08 	fsts	s14, [sp, #32]
  449074:	ed957a01 	flds	s14, [r5, #4]
  449078:	e79f3003 	ldr	r3, [pc, r3]
  44907c:	edcd6a09 	fsts	s13, [sp, #36]
  449080:	ed8d7a0a 	fsts	s14, [sp, #40]
  449084:	edcd7a0b 	fsts	s15, [sp, #44]
  449088:	e5930000 	ldr	r0, [r3]
  44908c:	eb148f83 	bl	96cea0 <_ZNK7b2World9QueryAABBEP15b2QueryCallbackRK6b2AABB>
  449090:	e28dd0b0 	add	sp, sp, #176	; 0xb0
  449094:	ecbd8b02 	vldmia	sp!, {d8}
  449098:	e8bd8070 	pop	{r4, r5, r6, pc}
  44909c:	42c80000 	.word	0x42c80000
  4490a0:	00a3dd58 	.word	0x00a3dd58
