/* _ZN9Character11damageArmorEi
 * Character::damageArmor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7724
 * Address: 0x0057c3a0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7724
 * Status: analysis listing
 */

0057c3a0 <_ZN9Character11damageArmorEi>:
  57c3a0:	e590360c 	ldr	r3, [r0, #1548]
  57c3a4:	ee071a90 	fmsr	s15, r1
  57c3a8:	eef86ae7 	fsitos	s13, s15
  57c3ac:	eddf7a14 	flds	s15, [pc, #80]
  57c3b0:	e59028a0 	ldr	r2, [r0, #2208]
  57c3b4:	ee072a10 	fmsr	s14, r2
  57c3b8:	e0030193 	mul	r3, r3, r1
  57c3bc:	ee063a10 	fmsr	s12, r3
  57c3c0:	eeb86ac6 	fsitos	s12, s12
  57c3c4:	ee667a27 	fmuls	s15, s12, s15
  57c3c8:	eeb87ac7 	fsitos	s14, s14
  57c3cc:	eeb47ae7 	fcmpes	s14, s15
  57c3d0:	ee766ae7 	fsubs	s13, s13, s15
  57c3d4:	eef1fa10 	fmstat
  57c3d8:	43a03000 	movmi	r3, #0	; 0x0
  57c3dc:	458038a0 	strmi	r3, [r0, #2208]
  57c3e0:	4e777ac7 	fsubsmi	s15, s15, s14
  57c3e4:	5e777a67 	fsubspl	s15, s14, s15
  57c3e8:	4e766aa7 	faddsmi	s13, s13, s15
  57c3ec:	5efd7ae7 	ftosizspl	s15, s15
  57c3f0:	eefd6ae6 	ftosizs	s13, s13
  57c3f4:	5e173a90 	fmrspl	r3, s15
  57c3f8:	558038a0 	strpl	r3, [r0, #2208]
  57c3fc:	ee160a90 	fmrs	r0, s13
  57c400:	e12fff1e 	bx	lr
  57c404:	3c23d70a 	.word	0x3c23d70a
