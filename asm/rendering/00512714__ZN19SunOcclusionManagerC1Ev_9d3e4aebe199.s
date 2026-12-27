/* _ZN19SunOcclusionManagerC1Ev
 * SunOcclusionManager::SunOcclusionManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25024
 * Address: 0x00512714  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 25024
 * Status: analysis listing
 */

00512714 <_ZN19SunOcclusionManagerC1Ev>:
  512714:	eddf7a0b 	flds	s15, [pc, #44]
  512718:	edc07a01 	fsts	s15, [r0, #4]
  51271c:	eef77a00 	fconsts	s15, #112
  512720:	e3a02000 	mov	r2, #0	; 0x0
  512724:	e580202c 	str	r2, [r0, #44]
  512728:	e580200c 	str	r2, [r0, #12]
  51272c:	e5802010 	str	r2, [r0, #16]
  512730:	e5802014 	str	r2, [r0, #20]
  512734:	e580201c 	str	r2, [r0, #28]
  512738:	e5802020 	str	r2, [r0, #32]
  51273c:	e5802024 	str	r2, [r0, #36]
  512740:	edc07a00 	fsts	s15, [r0]
  512744:	e12fff1e 	bx	lr
  512748:	43fa0000 	.word	0x43fa0000
