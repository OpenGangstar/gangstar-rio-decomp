/* _ZN4Boat4initEv
 * Boat::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28372
 * Address: 0x004d95fc  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 28372
 * Status: analysis listing
 */

004d95fc <_ZN4Boat4initEv>:
  4d95fc:	e92d4010 	push	{r4, lr}
  4d9600:	e1a04000 	mov	r4, r0
  4d9604:	eb054247 	bl	629f28 <_ZN7Vehicle4initEv>
  4d9608:	e3a03001 	mov	r3, #1	; 0x1
  4d960c:	e5c43795 	strb	r3, [r4, #1941]
  4d9610:	e8bd8010 	pop	{r4, pc}
