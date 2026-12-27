/* _ZN11CHudManager15toggleHealthBarEb
 * CHudManager::toggleHealthBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29547
 * Address: 0x004252ec  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 29547
 * Status: analysis listing
 */

004252ec <_ZN11CHudManager15toggleHealthBarEb>:
  4252ec:	e3510000 	cmp	r1, #0	; 0x0
  4252f0:	e92d4010 	push	{r4, lr}
  4252f4:	1a000005 	bne	425310 <_ZN11CHudManager15toggleHealthBarEb+0x24>
  4252f8:	e59030cc 	ldr	r3, [r0, #204]
  4252fc:	e1a00003 	mov	r0, r3
  425300:	e5933000 	ldr	r3, [r3]
  425304:	e1a0e00f 	mov	lr, pc
  425308:	e593f010 	ldr	pc, [r3, #16]
  42530c:	e8bd8010 	pop	{r4, pc}
  425310:	e59030cc 	ldr	r3, [r0, #204]
  425314:	e1a00003 	mov	r0, r3
  425318:	e5933000 	ldr	r3, [r3]
  42531c:	e1a0e00f 	mov	lr, pc
  425320:	e593f014 	ldr	pc, [r3, #20]
  425324:	e8bd8010 	pop	{r4, pc}
