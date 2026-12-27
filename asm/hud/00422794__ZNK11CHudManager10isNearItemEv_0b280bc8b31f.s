/* _ZNK11CHudManager10isNearItemEv
 * CHudManager::isNearItem() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31472
 * Address: 0x00422794  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 31472
 * Status: analysis listing
 */

00422794 <_ZNK11CHudManager10isNearItemEv>:
  422794:	e92d4010 	push	{r4, lr}
  422798:	e5903004 	ldr	r3, [r0, #4]
  42279c:	e1a04000 	mov	r4, r0
  4227a0:	e1a00003 	mov	r0, r3
  4227a4:	e5933000 	ldr	r3, [r3]
  4227a8:	e1a0e00f 	mov	lr, pc
  4227ac:	e593f00c 	ldr	pc, [r3, #12]
  4227b0:	e3500000 	cmp	r0, #0	; 0x0
  4227b4:	08bd8010 	popeq	{r4, pc}
  4227b8:	e5940004 	ldr	r0, [r4, #4]
  4227bc:	e8bd4010 	pop	{r4, lr}
  4227c0:	ea000fe7 	b	426764 <_ZNK11CWalkingHud10isNearItemEv>
