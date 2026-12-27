/* _ZNK7DayTime7getTimeERN3glf8CalendarE
 * DayTime::getTime(glf::Calendar&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15160
 * Address: 0x005d24e0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 15160
 * Status: analysis listing
 */

005d24e0 <_ZNK7DayTime7getTimeERN3glf8CalendarE>:
  5d24e0:	e92d4070 	push	{r4, r5, r6, lr}
  5d24e4:	e3a03000 	mov	r3, #0	; 0x0
  5d24e8:	e5813020 	str	r3, [r1, #32]
  5d24ec:	e1a04001 	mov	r4, r1
  5d24f0:	e5813000 	str	r3, [r1]
  5d24f4:	e1a05000 	mov	r5, r0
  5d24f8:	e5813018 	str	r3, [r1, #24]
  5d24fc:	e581301c 	str	r3, [r1, #28]
  5d2500:	eb00001b 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  5d2504:	e30e2e80 	movw	r2, #61056	; 0xee80
  5d2508:	e3402036 	movt	r2, #54	; 0x36
  5d250c:	e3a03000 	mov	r3, #0	; 0x0
  5d2510:	e5840008 	str	r0, [r4, #8]
  5d2514:	e1c501d0 	ldrd	r0, [r5, #16]
  5d2518:	ebf6c244 	bl	382e30 <__aeabi_ldivmod>
  5d251c:	e1a00002 	mov	r0, r2
  5d2520:	e1a01003 	mov	r1, r3
  5d2524:	e30e2a60 	movw	r2, #60000	; 0xea60
  5d2528:	e3a03000 	mov	r3, #0	; 0x0
  5d252c:	ebf6c23f 	bl	382e30 <__aeabi_ldivmod>
  5d2530:	e30e2a60 	movw	r2, #60000	; 0xea60
  5d2534:	e3a03000 	mov	r3, #0	; 0x0
  5d2538:	e584000c 	str	r0, [r4, #12]
  5d253c:	e1c501d0 	ldrd	r0, [r5, #16]
  5d2540:	ebf6c23a 	bl	382e30 <__aeabi_ldivmod>
  5d2544:	e1a00002 	mov	r0, r2
  5d2548:	e1a01003 	mov	r1, r3
  5d254c:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  5d2550:	e3a03000 	mov	r3, #0	; 0x0
  5d2554:	ebf6c235 	bl	382e30 <__aeabi_ldivmod>
  5d2558:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  5d255c:	e3a03000 	mov	r3, #0	; 0x0
  5d2560:	e5840010 	str	r0, [r4, #16]
  5d2564:	e1c501d0 	ldrd	r0, [r5, #16]
  5d2568:	ebf6c230 	bl	382e30 <__aeabi_ldivmod>
  5d256c:	e5842014 	str	r2, [r4, #20]
  5d2570:	e8bd8070 	pop	{r4, r5, r6, pc}
