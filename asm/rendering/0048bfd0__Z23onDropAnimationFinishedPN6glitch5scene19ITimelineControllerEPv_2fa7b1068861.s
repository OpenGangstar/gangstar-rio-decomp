/* _Z23onDropAnimationFinishedPN6glitch5scene19ITimelineControllerEPv
 * onDropAnimationFinished(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28132
 * Address: 0x0048bfd0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:onDropAnimationFinished
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28132
 * Status: analysis listing
 */

0048bfd0 <_Z23onDropAnimationFinishedPN6glitch5scene19ITimelineControllerEPv>:
  48bfd0:	e92d4030 	push	{r4, r5, lr}
  48bfd4:	e24dd014 	sub	sp, sp, #20	; 0x14
  48bfd8:	e1a04001 	mov	r4, r1
  48bfdc:	e28d5004 	add	r5, sp, #4	; 0x4
  48bfe0:	e1a00005 	mov	r0, r5
  48bfe4:	e5913000 	ldr	r3, [r1]
  48bfe8:	e1a0e00f 	mov	lr, pc
  48bfec:	e593f06c 	ldr	pc, [r3, #108]
  48bff0:	e1a01005 	mov	r1, r5
  48bff4:	e1d429f8 	ldrsh	r2, [r4, #152]
  48bff8:	e3a03000 	mov	r3, #0	; 0x0
  48bffc:	e3a0004f 	mov	r0, #79	; 0x4f
  48c000:	ebfff9dc 	bl	48a778 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  48c004:	e1a00004 	mov	r0, r4
  48c008:	ebfffdcd 	bl	48b744 <_ZN4Item4lockEv>
  48c00c:	e28dd014 	add	sp, sp, #20	; 0x14
  48c010:	e8bd8030 	pop	{r4, r5, pc}
