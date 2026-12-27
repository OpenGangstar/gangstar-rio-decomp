/* _ZN11CHudManager6enableEv
 * CHudManager::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18684
 * Address: 0x00424724  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 18684
 * Status: analysis listing
 */

00424724 <_ZN11CHudManager6enableEv>:
  424724:	e92d4010 	push	{r4, lr}
  424728:	e1a04000 	mov	r4, r0
  42472c:	ebfff9d3 	bl	422e80 <_ZN11CHudManager21regDrawableComponentsEv>
  424730:	e1a00004 	mov	r0, r4
  424734:	ebfffa5d 	bl	4230b0 <_ZN11CHudManager22regUpdatableComponentsEv>
  424738:	e59400c8 	ldr	r0, [r4, #200]
  42473c:	e3500000 	cmp	r0, #0	; 0x0
  424740:	08bd8010 	popeq	{r4, pc}
  424744:	e8bd4010 	pop	{r4, lr}
  424748:	ea0041a7 	b	434dec <_ZN7MiniMap22cleanCarForMapTrackingEv>
