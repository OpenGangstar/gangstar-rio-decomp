/* _ZN11CByteStream16WriteBlockEndIntEv
 * CByteStream::WriteBlockEndInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26708
 * Address: 0x005341a4  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26708
 * Status: analysis listing
 */

005341a4 <_ZN11CByteStream16WriteBlockEndIntEv>:
  5341a4:	e92d4070 	push	{r4, r5, r6, lr}
  5341a8:	e5903014 	ldr	r3, [r0, #20]
  5341ac:	e590500c 	ldr	r5, [r0, #12]
  5341b0:	e1a04000 	mov	r4, r0
  5341b4:	e2432004 	sub	r2, r3, #4	; 0x4
  5341b8:	e5133004 	ldr	r3, [r3, #-4]
  5341bc:	e2451002 	sub	r1, r5, #2	; 0x2
  5341c0:	e5802014 	str	r2, [r0, #20]
  5341c4:	e0631001 	rsb	r1, r3, r1
  5341c8:	e580300c 	str	r3, [r0, #12]
  5341cc:	ebfffc54 	bl	533324 <_ZN11CByteStream5WriteEi>
  5341d0:	e584500c 	str	r5, [r4, #12]
  5341d4:	e1a00004 	mov	r0, r4
  5341d8:	e3a01055 	mov	r1, #85	; 0x55
  5341dc:	e8bd4070 	pop	{r4, r5, r6, lr}
  5341e0:	eafffb70 	b	532fa8 <_ZN11CByteStream5WriteEc>
