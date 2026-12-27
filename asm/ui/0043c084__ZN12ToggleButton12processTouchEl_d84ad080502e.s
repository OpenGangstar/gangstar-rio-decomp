/* _ZN12ToggleButton12processTouchEl
 * ToggleButton::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12019
 * Address: 0x0043c084  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12019
 * Status: analysis listing
 */

0043c084 <_ZN12ToggleButton12processTouchEl>:
  43c084:	e5903024 	ldr	r3, [r0, #36]
  43c088:	e92d4010 	push	{r4, lr}
  43c08c:	e3130001 	tst	r3, #1	; 0x1
  43c090:	e1a04000 	mov	r4, r0
  43c094:	08bd8010 	popeq	{r4, pc}
  43c098:	eb000054 	bl	43c1f0 <_ZN13VirtualButton12processTouchEl>
  43c09c:	e5d43081 	ldrb	r3, [r4, #129]
  43c0a0:	e3530000 	cmp	r3, #0	; 0x0
  43c0a4:	05d43080 	ldrbeq	r3, [r4, #128]
  43c0a8:	02233001 	eoreq	r3, r3, #1	; 0x1
  43c0ac:	05c43080 	strbeq	r3, [r4, #128]
  43c0b0:	e3a03001 	mov	r3, #1	; 0x1
  43c0b4:	e5c43081 	strb	r3, [r4, #129]
  43c0b8:	e8bd8010 	pop	{r4, pc}
