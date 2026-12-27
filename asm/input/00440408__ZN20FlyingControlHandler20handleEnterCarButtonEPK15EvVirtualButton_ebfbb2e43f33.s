/* _ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleEnterCarButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34806
 * Address: 0x00440408  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34806
 * Status: analysis listing
 */

00440408 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton>:
  440408:	e92d4010 	push	{r4, lr}
  44040c:	e5913008 	ldr	r3, [r1, #8]
  440410:	e3530002 	cmp	r3, #2	; 0x2
  440414:	18bd8010 	popne	{r4, pc}
  440418:	e59f3020 	ldr	r3, [pc, #32]	; 440440 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x38>
  44041c:	e3a01001 	mov	r1, #1	; 0x1
  440420:	e3a02000 	mov	r2, #0	; 0x0
  440424:	e79f3003 	ldr	r3, [pc, r3]
  440428:	e5933000 	ldr	r3, [r3]
  44042c:	e1a00003 	mov	r0, r3
  440430:	e5933000 	ldr	r3, [r3]
  440434:	e1a0e00f 	mov	lr, pc
  440438:	e593f1e8 	ldr	pc, [r3, #488]
  44043c:	e8bd8010 	pop	{r4, pc}
  440440:	00a487c8 	.word	0x00a487c8
