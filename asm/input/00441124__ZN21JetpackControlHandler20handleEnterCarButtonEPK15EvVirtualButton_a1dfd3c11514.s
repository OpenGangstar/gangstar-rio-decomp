/* _ZN21JetpackControlHandler20handleEnterCarButtonEPK15EvVirtualButton
 * JetpackControlHandler::handleEnterCarButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33418
 * Address: 0x00441124  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33418
 * Status: analysis listing
 */

00441124 <_ZN21JetpackControlHandler20handleEnterCarButtonEPK15EvVirtualButton>:
  441124:	e92d4010 	push	{r4, lr}
  441128:	e5913008 	ldr	r3, [r1, #8]
  44112c:	e3530002 	cmp	r3, #2	; 0x2
  441130:	18bd8010 	popne	{r4, pc}
  441134:	e59f3020 	ldr	r3, [pc, #32]	; 44115c <_ZN21JetpackControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x38>
  441138:	e3a01001 	mov	r1, #1	; 0x1
  44113c:	e3a02000 	mov	r2, #0	; 0x0
  441140:	e79f3003 	ldr	r3, [pc, r3]
  441144:	e5933000 	ldr	r3, [r3]
  441148:	e1a00003 	mov	r0, r3
  44114c:	e5933000 	ldr	r3, [r3]
  441150:	e1a0e00f 	mov	lr, pc
  441154:	e593f1e8 	ldr	pc, [r3, #488]
  441158:	e8bd8010 	pop	{r4, pc}
  44115c:	00a47aac 	.word	0x00a47aac
