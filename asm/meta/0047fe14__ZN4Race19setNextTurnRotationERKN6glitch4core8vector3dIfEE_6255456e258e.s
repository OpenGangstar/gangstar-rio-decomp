/* _ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE
 * Race::setNextTurnRotation(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26187
 * Address: 0x0047fe14  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26187
 * Status: analysis listing
 */

0047fe14 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE>:
  47fe14:	e59f30bc 	ldr	r3, [pc, #188]	; 47fed8 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0xc4>
  47fe18:	e92d4070 	push	{r4, r5, r6, lr}
  47fe1c:	ed2d8b02 	vstmdb	sp!, {d8}
  47fe20:	e79f3003 	ldr	r3, [pc, r3]
  47fe24:	ed9f8a2a 	flds	s16, [pc, #168]
  47fe28:	e24dd028 	sub	sp, sp, #40	; 0x28
  47fe2c:	e1a05000 	mov	r5, r0
  47fe30:	e28d601c 	add	r6, sp, #28	; 0x1c
  47fe34:	e1a04001 	mov	r4, r1
  47fe38:	e5930000 	ldr	r0, [r3]
  47fe3c:	e1a01006 	mov	r1, r6
  47fe40:	ed8d8a07 	fsts	s16, [sp, #28]
  47fe44:	ed8d8a08 	fsts	s16, [sp, #32]
  47fe48:	ed8d8a09 	fsts	s16, [sp, #36]
  47fe4c:	eb03a7f4 	bl	569e24 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE>
  47fe50:	e3500000 	cmp	r0, #0	; 0x0
  47fe54:	0a00001b 	beq	47fec8 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0xb4>
  47fe58:	eef77a00 	fconsts	s15, #112
  47fe5c:	edd46a01 	flds	s13, [r4, #4]
  47fe60:	ed947a00 	flds	s14, [r4]
  47fe64:	ed9d6a07 	flds	s12, [sp, #28]
  47fe68:	e28d1010 	add	r1, sp, #16	; 0x10
  47fe6c:	e1a02006 	mov	r2, r6
  47fe70:	e1a0000d 	mov	r0, sp
  47fe74:	ed8d8a06 	fsts	s16, [sp, #24]
  47fe78:	ed8d8a09 	fsts	s16, [sp, #36]
  47fe7c:	ed8d8a00 	fsts	s16, [sp]
  47fe80:	ed8d8a01 	fsts	s16, [sp, #4]
  47fe84:	ed8d8a02 	fsts	s16, [sp, #8]
  47fe88:	ed8d8a04 	fsts	s16, [sp, #16]
  47fe8c:	e1a0400d 	mov	r4, sp
  47fe90:	ee367a47 	fsubs	s14, s12, s14
  47fe94:	edcd7a05 	fsts	s15, [sp, #20]
  47fe98:	edcd7a03 	fsts	s15, [sp, #12]
  47fe9c:	eddd7a08 	flds	s15, [sp, #32]
  47fea0:	ee777ae6 	fsubs	s15, s15, s13
  47fea4:	ed8d7a07 	fsts	s14, [sp, #28]
  47fea8:	edcd7a08 	fsts	s15, [sp, #32]
  47feac:	ebfc2526 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  47feb0:	e5953004 	ldr	r3, [r5, #4]
  47feb4:	e1a0100d 	mov	r1, sp
  47feb8:	e1a00003 	mov	r0, r3
  47febc:	e5933000 	ldr	r3, [r3]
  47fec0:	e1a0e00f 	mov	lr, pc
  47fec4:	e593f084 	ldr	pc, [r3, #132]
  47fec8:	e28dd028 	add	sp, sp, #40	; 0x28
  47fecc:	ecbd8b02 	vldmia	sp!, {d8}
  47fed0:	e8bd8070 	pop	{r4, r5, r6, pc}
  47fed4:	00000000 	.word	0x00000000
  47fed8:	00a08dcc 	.word	0x00a08dcc
