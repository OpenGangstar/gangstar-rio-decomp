/* _ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi
 * PhysicAttributes::GetHeightFrom(int, float, glitch::core::vector3d<float> const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19534
 * Address: 0x003d7418  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 19534
 * Status: analysis listing
 */

003d7418 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi>:
  3d7418:	e3a0cf9a 	mov	ip, #616	; 0x268
  3d741c:	e92d00f0 	push	{r4, r5, r6, r7}
  3d7420:	e5904094 	ldr	r4, [r0, #148]
  3d7424:	e005019c 	mul	r5, ip, r1
  3d7428:	e1a01003 	mov	r1, r3
  3d742c:	e59d3010 	ldr	r3, [sp, #16]
  3d7430:	e0846005 	add	r6, r4, r5
  3d7434:	e7947005 	ldr	r7, [r4, r5]
  3d7438:	e30f5fff 	movw	r5, #65535	; 0xffff
  3d743c:	e1570005 	cmp	r7, r5
  3d7440:	0a00001e 	beq	3d74c0 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi+0xa8>
  3d7444:	e00c039c 	mul	ip, ip, r3
  3d7448:	e084500c 	add	r5, r4, ip
  3d744c:	e784700c 	str	r7, [r4, ip]
  3d7450:	edd67a01 	flds	s15, [r6, #4]
  3d7454:	edc57a01 	fsts	s15, [r5, #4]
  3d7458:	edd67a02 	flds	s15, [r6, #8]
  3d745c:	edc57a02 	fsts	s15, [r5, #8]
  3d7460:	edd67a03 	flds	s15, [r6, #12]
  3d7464:	edc57a03 	fsts	s15, [r5, #12]
  3d7468:	edd67a04 	flds	s15, [r6, #16]
  3d746c:	edc57a04 	fsts	s15, [r5, #16]
  3d7470:	edd67a05 	flds	s15, [r6, #20]
  3d7474:	edc57a05 	fsts	s15, [r5, #20]
  3d7478:	edd67a06 	flds	s15, [r6, #24]
  3d747c:	edc57a06 	fsts	s15, [r5, #24]
  3d7480:	edd67a07 	flds	s15, [r6, #28]
  3d7484:	edc57a07 	fsts	s15, [r5, #28]
  3d7488:	edd67a08 	flds	s15, [r6, #32]
  3d748c:	edc57a08 	fsts	s15, [r5, #32]
  3d7490:	edd67a09 	flds	s15, [r6, #36]
  3d7494:	edc57a09 	fsts	s15, [r5, #36]
  3d7498:	e1d6c5b0 	ldrh	ip, [r6, #80]
  3d749c:	e1c5c5b0 	strh	ip, [r5, #80]
  3d74a0:	e596c054 	ldr	ip, [r6, #84]
  3d74a4:	e585c054 	str	ip, [r5, #84]
  3d74a8:	edd67a0e 	flds	s15, [r6, #56]
  3d74ac:	edc57a0e 	fsts	s15, [r5, #56]
  3d74b0:	edd67a0f 	flds	s15, [r6, #60]
  3d74b4:	edc57a0f 	fsts	s15, [r5, #60]
  3d74b8:	edd67a10 	flds	s15, [r6, #64]
  3d74bc:	edc57a10 	fsts	s15, [r5, #64]
  3d74c0:	eddf7a02 	flds	s15, [pc, #8]
  3d74c4:	edcd7a04 	fsts	s15, [sp, #16]
  3d74c8:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3d74cc:	eafffed3 	b	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  3d74d0:	00000000 	.word	0x00000000
