/* _ZN12ToggleButton19processTouchReleaseEv
 * ToggleButton::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4194
 * Address: 0x0043c064  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4194
 * Status: analysis listing
 */

0043c064 <_ZN12ToggleButton19processTouchReleaseEv>:
  43c064:	e92d4010 	push	{r4, lr}
  43c068:	e1a04000 	mov	r4, r0
  43c06c:	eb0000c0 	bl	43c374 <_ZN13VirtualButton19processTouchReleaseEv>
  43c070:	e3a03000 	mov	r3, #0	; 0x0
  43c074:	e5c43081 	strb	r3, [r4, #129]
  43c078:	e8bd8010 	pop	{r4, pc}
