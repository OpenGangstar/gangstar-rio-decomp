/* _ZN7Vehicle11SetRotationERKN6glitch4core10quaternionE
 * Vehicle::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7305
 * Address: 0x006255fc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 7305
 * Status: analysis listing
 */

006255fc <_ZN7Vehicle11SetRotationERKN6glitch4core10quaternionE>:
  6255fc:	e92d4030 	push	{r4, r5, lr}
  625600:	e1a05001 	mov	r5, r1
  625604:	e24dd014 	sub	sp, sp, #20	; 0x14
  625608:	e1a04000 	mov	r4, r0
  62560c:	ebf6a054 	bl	3cd764 <_ZN11LevelObject11SetRotationERKN6glitch4core10quaternionE>
  625610:	e1a00005 	mov	r0, r5
  625614:	e28d1004 	add	r1, sp, #4	; 0x4
  625618:	eddf7a0b 	flds	s15, [pc, #44]
  62561c:	edcd7a03 	fsts	s15, [sp, #12]
  625620:	edcd7a01 	fsts	s15, [sp, #4]
  625624:	edcd7a02 	fsts	s15, [sp, #8]
  625628:	ebf9f7aa 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  62562c:	eddd7a01 	flds	s15, [sp, #4]
  625630:	edc47ab5 	fsts	s15, [r4, #724]
  625634:	eddd7a02 	flds	s15, [sp, #8]
  625638:	edc47ab6 	fsts	s15, [r4, #728]
  62563c:	eddd7a03 	flds	s15, [sp, #12]
  625640:	edc47ab4 	fsts	s15, [r4, #720]
  625644:	e28dd014 	add	sp, sp, #20	; 0x14
  625648:	e8bd8030 	pop	{r4, r5, pc}
  62564c:	00000000 	.word	0x00000000
