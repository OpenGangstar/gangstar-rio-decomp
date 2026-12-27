/* _ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleEnterCarButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10235
 * Address: 0x0043f5e8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10235
 * Status: analysis listing
 */

0043f5e8 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton>:
  43f5e8:	e92d4010 	push	{r4, lr}
  43f5ec:	e5913008 	ldr	r3, [r1, #8]
  43f5f0:	e3530002 	cmp	r3, #2	; 0x2
  43f5f4:	18bd8010 	popne	{r4, pc}
  43f5f8:	e59f3020 	ldr	r3, [pc, #32]	; 43f620 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x38>
  43f5fc:	e3a01001 	mov	r1, #1	; 0x1
  43f600:	e3a02000 	mov	r2, #0	; 0x0
  43f604:	e79f3003 	ldr	r3, [pc, r3]
  43f608:	e5933000 	ldr	r3, [r3]
  43f60c:	e1a00003 	mov	r0, r3
  43f610:	e5933000 	ldr	r3, [r3]
  43f614:	e1a0e00f 	mov	lr, pc
  43f618:	e593f1e8 	ldr	pc, [r3, #488]
  43f61c:	e8bd8010 	pop	{r4, pc}
  43f620:	00a495e8 	.word	0x00a495e8
