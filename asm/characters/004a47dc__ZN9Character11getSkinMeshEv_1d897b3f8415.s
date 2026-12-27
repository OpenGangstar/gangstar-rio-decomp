/* _ZN9Character11getSkinMeshEv
 * Character::getSkinMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26418
 * Address: 0x004a47dc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 26418
 * Status: analysis listing
 */

004a47dc <_ZN9Character11getSkinMeshEv>:
  4a47dc:	e5d03054 	ldrb	r3, [r0, #84]
  4a47e0:	e590c434 	ldr	ip, [r0, #1076]
  4a47e4:	e3530006 	cmp	r3, #6	; 0x6
  4a47e8:	c3a03000 	movgt	r3, #0	; 0x0
  4a47ec:	e1a02183 	lsl	r2, r3, #3
  4a47f0:	e08c1002 	add	r1, ip, r2
  4a47f4:	e2433001 	sub	r3, r3, #1	; 0x1
  4a47f8:	e2422008 	sub	r2, r2, #8	; 0x8
  4a47fc:	e5910004 	ldr	r0, [r1, #4]
  4a4800:	e3500000 	cmp	r0, #0	; 0x0
  4a4804:	112fff1e 	bxne	lr
  4a4808:	e3730001 	cmn	r3, #1	; 0x1
  4a480c:	1afffff7 	bne	4a47f0 <_ZN9Character11getSkinMeshEv+0x14>
  4a4810:	e12fff1e 	bx	lr
