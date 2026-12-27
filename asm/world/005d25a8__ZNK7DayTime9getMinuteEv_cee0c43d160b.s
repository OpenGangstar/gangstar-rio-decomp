/* _ZNK7DayTime9getMinuteEv
 * DayTime::getMinute() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8171
 * Address: 0x005d25a8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 8171
 * Status: analysis listing
 */

005d25a8 <_ZNK7DayTime9getMinuteEv>:
  5d25a8:	e30e2e80 	movw	r2, #61056	; 0xee80
  5d25ac:	e3a03000 	mov	r3, #0	; 0x0
  5d25b0:	e92d4010 	push	{r4, lr}
  5d25b4:	e3402036 	movt	r2, #54	; 0x36
  5d25b8:	e1c001d0 	ldrd	r0, [r0, #16]
  5d25bc:	ebf6c21b 	bl	382e30 <__aeabi_ldivmod>
  5d25c0:	e1a00002 	mov	r0, r2
  5d25c4:	e1a01003 	mov	r1, r3
  5d25c8:	e30e2a60 	movw	r2, #60000	; 0xea60
  5d25cc:	e3a03000 	mov	r3, #0	; 0x0
  5d25d0:	ebf6c216 	bl	382e30 <__aeabi_ldivmod>
  5d25d4:	e8bd8010 	pop	{r4, pc}
