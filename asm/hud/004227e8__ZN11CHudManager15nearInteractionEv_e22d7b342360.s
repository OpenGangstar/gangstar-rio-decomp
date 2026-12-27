/* _ZN11CHudManager15nearInteractionEv
 * CHudManager::nearInteraction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15407
 * Address: 0x004227e8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 15407
 * Status: analysis listing
 */

004227e8 <_ZN11CHudManager15nearInteractionEv>:
  4227e8:	e92d4010 	push	{r4, lr}
  4227ec:	e5903004 	ldr	r3, [r0, #4]
  4227f0:	e1a04000 	mov	r4, r0
  4227f4:	e1a00003 	mov	r0, r3
  4227f8:	e5933000 	ldr	r3, [r3]
  4227fc:	e1a0e00f 	mov	lr, pc
  422800:	e593f00c 	ldr	pc, [r3, #12]
  422804:	e3500000 	cmp	r0, #0	; 0x0
  422808:	08bd8010 	popeq	{r4, pc}
  42280c:	e5940004 	ldr	r0, [r4, #4]
  422810:	e8bd4010 	pop	{r4, lr}
  422814:	ea000fe9 	b	4267c0 <_ZN11CWalkingHud15nearInteractionEv>
