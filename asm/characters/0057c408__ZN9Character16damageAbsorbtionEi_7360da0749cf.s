/* _ZN9Character16damageAbsorbtionEi
 * Character::damageAbsorbtion(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6397
 * Address: 0x0057c408  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6397
 * Status: analysis listing
 */

0057c408 <_ZN9Character16damageAbsorbtionEi>:
  57c408:	e92d4010 	push	{r4, lr}
  57c40c:	e59028a8 	ldr	r2, [r0, #2216]
  57c410:	e3520000 	cmp	r2, #0	; 0x0
  57c414:	da000004 	ble	57c42c <_ZN9Character16damageAbsorbtionEi+0x24>
  57c418:	e1520001 	cmp	r2, r1
  57c41c:	ba000004 	blt	57c434 <_ZN9Character16damageAbsorbtionEi+0x2c>
  57c420:	e0612002 	rsb	r2, r1, r2
  57c424:	e3a01000 	mov	r1, #0	; 0x0
  57c428:	e58028a8 	str	r2, [r0, #2216]
  57c42c:	e1a00001 	mov	r0, r1
  57c430:	e8bd8010 	pop	{r4, pc}
  57c434:	e0624001 	rsb	r4, r2, r1
  57c438:	e3a02000 	mov	r2, #0	; 0x0
  57c43c:	e58028a8 	str	r2, [r0, #2216]
  57c440:	ebffe440 	bl	575548 <_ZN9Character19stopShieldParticlesEv>
  57c444:	e1a01004 	mov	r1, r4
  57c448:	e1a00001 	mov	r0, r1
  57c44c:	e8bd8010 	pop	{r4, pc}
