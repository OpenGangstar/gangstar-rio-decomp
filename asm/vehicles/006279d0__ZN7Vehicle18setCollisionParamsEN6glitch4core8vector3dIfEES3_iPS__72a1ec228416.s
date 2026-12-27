/* _ZN7Vehicle18setCollisionParamsEN6glitch4core8vector3dIfEES3_iPS_
 * Vehicle::setCollisionParams(glitch::core::vector3d<float>, glitch::core::vector3d<float>, int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12516
 * Address: 0x006279d0  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 12516
 * Status: analysis listing
 */

006279d0 <_ZN7Vehicle18setCollisionParamsEN6glitch4core8vector3dIfEES3_iPS_>:
  6279d0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6279d4:	edd17a00 	flds	s15, [r1]
  6279d8:	e5d04368 	ldrb	r4, [r0, #872]
  6279dc:	edc07adf 	fsts	s15, [r0, #892]
  6279e0:	e59dc004 	ldr	ip, [sp, #4]
  6279e4:	edd17a01 	flds	s15, [r1, #4]
  6279e8:	e3540000 	cmp	r4, #0	; 0x0
  6279ec:	edc07ae0 	fsts	s15, [r0, #896]
  6279f0:	edd17a02 	flds	s15, [r1, #8]
  6279f4:	edc07ae1 	fsts	s15, [r0, #900]
  6279f8:	edd27a00 	flds	s15, [r2]
  6279fc:	edc07ae2 	fsts	s15, [r0, #904]
  627a00:	edd27a01 	flds	s15, [r2, #4]
  627a04:	edc07ae3 	fsts	s15, [r0, #908]
  627a08:	edd27a02 	flds	s15, [r2, #8]
  627a0c:	e5803398 	str	r3, [r0, #920]
  627a10:	edc07ae4 	fsts	s15, [r0, #912]
  627a14:	e580c39c 	str	ip, [r0, #924]
  627a18:	1a000004 	bne	627a30 <_ZN7Vehicle18setCollisionParamsEN6glitch4core8vector3dIfEES3_iPS_+0x60>
  627a1c:	e59033a0 	ldr	r3, [r0, #928]
  627a20:	e2833001 	add	r3, r3, #1	; 0x1
  627a24:	e58033a0 	str	r3, [r0, #928]
  627a28:	e8bd0010 	pop	{r4}
  627a2c:	e12fff1e 	bx	lr
  627a30:	e35c0000 	cmp	ip, #0	; 0x0
  627a34:	0afffff8 	beq	627a1c <_ZN7Vehicle18setCollisionParamsEN6glitch4core8vector3dIfEES3_iPS_+0x4c>
  627a38:	e5dc3369 	ldrb	r3, [ip, #873]
  627a3c:	e3530000 	cmp	r3, #0	; 0x0
  627a40:	1afffff8 	bne	627a28 <_ZN7Vehicle18setCollisionParamsEN6glitch4core8vector3dIfEES3_iPS_+0x58>
  627a44:	eafffff4 	b	627a1c <_ZN7Vehicle18setCollisionParamsEN6glitch4core8vector3dIfEES3_iPS_+0x4c>
