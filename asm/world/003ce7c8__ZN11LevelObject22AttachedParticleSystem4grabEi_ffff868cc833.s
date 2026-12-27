/* _ZN11LevelObject22AttachedParticleSystem4grabEi
 * LevelObject::AttachedParticleSystem::grab(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4846
 * Address: 0x003ce7c8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 4846
 * Status: analysis listing
 */

003ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>:
  3ce7c8:	e92d4010 	push	{r4, lr}
  3ce7cc:	e1a04000 	mov	r4, r0
  3ce7d0:	e24dd008 	sub	sp, sp, #8	; 0x8
  3ce7d4:	e5801008 	str	r1, [r0, #8]
  3ce7d8:	eb005c02 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3ce7dc:	e3a02000 	mov	r2, #0	; 0x0
  3ce7e0:	e5941008 	ldr	r1, [r4, #8]
  3ce7e4:	e1a03002 	mov	r3, r2
  3ce7e8:	e3a0c001 	mov	ip, #1	; 0x1
  3ce7ec:	e88d1004 	stm	sp, {r2, ip}
  3ce7f0:	eb005f05 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  3ce7f4:	e5840000 	str	r0, [r4]
  3ce7f8:	e28dd008 	add	sp, sp, #8	; 0x8
  3ce7fc:	e8bd8010 	pop	{r4, pc}
