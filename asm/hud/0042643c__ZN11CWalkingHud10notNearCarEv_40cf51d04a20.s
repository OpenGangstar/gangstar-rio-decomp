/* _ZN11CWalkingHud10notNearCarEv
 * CWalkingHud::notNearCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20831
 * Address: 0x0042643c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20831
 * Status: analysis listing
 */

0042643c <_ZN11CWalkingHud10notNearCarEv>:
  42643c:	e92d40d0 	push	{r4, r6, r7, lr}
  426440:	e5903010 	ldr	r3, [r0, #16]
  426444:	e1a04000 	mov	r4, r0
  426448:	e5933058 	ldr	r3, [r3, #88]
  42644c:	e1a00003 	mov	r0, r3
  426450:	e5933000 	ldr	r3, [r3]
  426454:	e1a0e00f 	mov	lr, pc
  426458:	e593f010 	ldr	pc, [r3, #16]
  42645c:	e1c460d8 	ldrd	r6, [r4, #8]
  426460:	e3e00020 	mvn	r0, #32	; 0x20
  426464:	e3e01000 	mvn	r1, #0	; 0x0
  426468:	e0062000 	and	r2, r6, r0
  42646c:	e0073001 	and	r3, r7, r1
  426470:	e1c420f8 	strd	r2, [r4, #8]
  426474:	e8bd80d0 	pop	{r4, r6, r7, pc}
