/* _ZN9Character19stopShieldParticlesEv
 * Character::stopShieldParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33245
 * Address: 0x00575548  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33245
 * Status: analysis listing
 */

00575548 <_ZN9Character19stopShieldParticlesEv>:
  575548:	e92d4010 	push	{r4, lr}
  57554c:	e1a04000 	mov	r4, r0
  575550:	e2800e81 	add	r0, r0, #2064	; 0x810
  575554:	e2800004 	add	r0, r0, #4	; 0x4
  575558:	ebf964a8 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  57555c:	e2840e82 	add	r0, r4, #2080	; 0x820
  575560:	e2800004 	add	r0, r0, #4	; 0x4
  575564:	e8bd4010 	pop	{r4, lr}
  575568:	eaf964a4 	b	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
