/* _ZN15CControlManager4exitEv
 * CControlManager::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20787
 * Address: 0x0043e480  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 20787
 * Status: analysis listing
 */

0043e480 <_ZN15CControlManager4exitEv>:
  43e480:	e92d4010 	push	{r4, lr}
  43e484:	e5903000 	ldr	r3, [r0]
  43e488:	e1a04000 	mov	r4, r0
  43e48c:	e3530000 	cmp	r3, #0	; 0x0
  43e490:	0a000008 	beq	43e4b8 <_ZN15CControlManager4exitEv+0x38>
  43e494:	e1a00003 	mov	r0, r3
  43e498:	e5933000 	ldr	r3, [r3]
  43e49c:	e1a0e00f 	mov	lr, pc
  43e4a0:	e593f020 	ldr	pc, [r3, #32]
  43e4a4:	e5943000 	ldr	r3, [r4]
  43e4a8:	e1a00003 	mov	r0, r3
  43e4ac:	e5933000 	ldr	r3, [r3]
  43e4b0:	e1a0e00f 	mov	lr, pc
  43e4b4:	e593f010 	ldr	pc, [r3, #16]
  43e4b8:	e3a03000 	mov	r3, #0	; 0x0
  43e4bc:	e3a02001 	mov	r2, #1	; 0x1
  43e4c0:	e5c43023 	strb	r3, [r4, #35]
  43e4c4:	e5843024 	str	r3, [r4, #36]
  43e4c8:	e5c42022 	strb	r2, [r4, #34]
  43e4cc:	e5843028 	str	r3, [r4, #40]
  43e4d0:	e8bd8010 	pop	{r4, pc}
