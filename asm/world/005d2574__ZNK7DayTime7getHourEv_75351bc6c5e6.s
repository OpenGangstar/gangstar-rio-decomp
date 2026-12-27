/* _ZNK7DayTime7getHourEv
 * DayTime::getHour() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23508
 * Address: 0x005d2574  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 23508
 * Status: analysis listing
 */

005d2574 <_ZNK7DayTime7getHourEv>:
  5d2574:	e3052c00 	movw	r2, #23552	; 0x5c00
  5d2578:	e3a03000 	mov	r3, #0	; 0x0
  5d257c:	e92d4010 	push	{r4, lr}
  5d2580:	e3402526 	movt	r2, #1318	; 0x526
  5d2584:	e1c001d0 	ldrd	r0, [r0, #16]
  5d2588:	ebf6c228 	bl	382e30 <__aeabi_ldivmod>
  5d258c:	e1a00002 	mov	r0, r2
  5d2590:	e30e2e80 	movw	r2, #61056	; 0xee80
  5d2594:	e1a01003 	mov	r1, r3
  5d2598:	e3402036 	movt	r2, #54	; 0x36
  5d259c:	e3a03000 	mov	r3, #0	; 0x0
  5d25a0:	ebf6c222 	bl	382e30 <__aeabi_ldivmod>
  5d25a4:	e8bd8010 	pop	{r4, pc}
