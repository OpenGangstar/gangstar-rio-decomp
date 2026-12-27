/* _Z18WeaponAnimCallbackPN6glitch5scene19ITimelineControllerEPv
 * WeaponAnimCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14278
 * Address: 0x00446bd0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponAnimCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14278
 * Status: analysis listing
 */

00446bd0 <_Z18WeaponAnimCallbackPN6glitch5scene19ITimelineControllerEPv>:
  446bd0:	e59f1014 	ldr	r1, [pc, #20]	; 446bec <_Z18WeaponAnimCallbackPN6glitch5scene19ITimelineControllerEPv+0x1c>
  446bd4:	e92d4010 	push	{r4, lr}
  446bd8:	e08f1001 	add	r1, pc, r1
  446bdc:	e5903000 	ldr	r3, [r0]
  446be0:	e1a0e00f 	mov	lr, pc
  446be4:	e593f018 	ldr	pc, [r3, #24]
  446be8:	e8bd8010 	pop	{r4, pc}
  446bec:	008fbd44 	.word	0x008fbd44
