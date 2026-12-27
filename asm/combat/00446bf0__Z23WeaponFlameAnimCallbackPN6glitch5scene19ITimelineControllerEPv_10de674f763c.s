/* _Z23WeaponFlameAnimCallbackPN6glitch5scene19ITimelineControllerEPv
 * WeaponFlameAnimCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30672
 * Address: 0x00446bf0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponFlameAnimCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30672
 * Status: analysis listing
 */

00446bf0 <_Z23WeaponFlameAnimCallbackPN6glitch5scene19ITimelineControllerEPv>:
  446bf0:	e591309c 	ldr	r3, [r1, #156]
  446bf4:	e3530001 	cmp	r3, #1	; 0x1
  446bf8:	03a03000 	moveq	r3, #0	; 0x0
  446bfc:	0581309c 	streq	r3, [r1, #156]
  446c00:	e12fff1e 	bx	lr
