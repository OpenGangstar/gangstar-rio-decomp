/* _Z21ExplosionAnimCallbackPN6glitch5scene19ITimelineControllerEPv
 * ExplosionAnimCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24742
 * Address: 0x00442a94  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosionAnimCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24742
 * Status: analysis listing
 */

00442a94 <_Z21ExplosionAnimCallbackPN6glitch5scene19ITimelineControllerEPv>:
  442a94:	e1a03001 	mov	r3, r1
  442a98:	e3a01000 	mov	r1, #0	; 0x0
  442a9c:	e92d4010 	push	{r4, lr}
  442aa0:	e1a00003 	mov	r0, r3
  442aa4:	e5933000 	ldr	r3, [r3]
  442aa8:	e1a0e00f 	mov	lr, pc
  442aac:	e593f054 	ldr	pc, [r3, #84]
  442ab0:	e8bd8010 	pop	{r4, pc}
