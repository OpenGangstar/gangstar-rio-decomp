/* _ZN11LevelObject22AttachedParticleSystem4dropEv
 * LevelObject::AttachedParticleSystem::drop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10131
 * Address: 0x003ce800  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 10131
 * Status: analysis listing
 */

003ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>:
  3ce800:	e92d4010 	push	{r4, lr}
  3ce804:	e5903000 	ldr	r3, [r0]
  3ce808:	e1a04000 	mov	r4, r0
  3ce80c:	e3530000 	cmp	r3, #0	; 0x0
  3ce810:	0a000005 	beq	3ce82c <_ZN11LevelObject22AttachedParticleSystem4dropEv+0x2c>
  3ce814:	e1a00003 	mov	r0, r3
  3ce818:	e3a01000 	mov	r1, #0	; 0x0
  3ce81c:	e5933000 	ldr	r3, [r3]
  3ce820:	e1a0e00f 	mov	lr, pc
  3ce824:	e593f054 	ldr	pc, [r3, #84]
  3ce828:	e5943000 	ldr	r3, [r4]
  3ce82c:	e5843004 	str	r3, [r4, #4]
  3ce830:	e3a03000 	mov	r3, #0	; 0x0
  3ce834:	e5843000 	str	r3, [r4]
  3ce838:	e8bd8010 	pop	{r4, pc}
