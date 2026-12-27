/* _ZN11CHudManager8nearItemEv
 * CHudManager::nearItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10216
 * Address: 0x00422734  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 10216
 * Status: analysis listing
 */

00422734 <_ZN11CHudManager8nearItemEv>:
  422734:	e92d4010 	push	{r4, lr}
  422738:	e5903004 	ldr	r3, [r0, #4]
  42273c:	e1a04000 	mov	r4, r0
  422740:	e1a00003 	mov	r0, r3
  422744:	e5933000 	ldr	r3, [r3]
  422748:	e1a0e00f 	mov	lr, pc
  42274c:	e593f00c 	ldr	pc, [r3, #12]
  422750:	e3500000 	cmp	r0, #0	; 0x0
  422754:	08bd8010 	popeq	{r4, pc}
  422758:	e5940004 	ldr	r0, [r4, #4]
  42275c:	e8bd4010 	pop	{r4, lr}
  422760:	ea000feb 	b	426714 <_ZN11CWalkingHud8nearItemEv>
