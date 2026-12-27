/* _ZN21JetpackControlHandler18handleSprintButtonEPK15EvVirtualButton
 * JetpackControlHandler::handleSprintButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11669
 * Address: 0x00441210  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11669
 * Status: analysis listing
 */

00441210 <_ZN21JetpackControlHandler18handleSprintButtonEPK15EvVirtualButton>:
  441210:	e59f304c 	ldr	r3, [pc, #76]	; 441264 <_ZN21JetpackControlHandler18handleSprintButtonEPK15EvVirtualButton+0x54>
  441214:	e92d4010 	push	{r4, lr}
  441218:	e79f3003 	ldr	r3, [pc, r3]
  44121c:	e1a04001 	mov	r4, r1
  441220:	e5933000 	ldr	r3, [r3]
  441224:	e1a00003 	mov	r0, r3
  441228:	e5933000 	ldr	r3, [r3]
  44122c:	e1a0e00f 	mov	lr, pc
  441230:	e593f140 	ldr	pc, [r3, #320]
  441234:	e5942008 	ldr	r2, [r4, #8]
  441238:	e3520001 	cmp	r2, #1	; 0x1
  44123c:	18bd8010 	popne	{r4, pc}
  441240:	e3500000 	cmp	r0, #0	; 0x0
  441244:	08bd8010 	popeq	{r4, pc}
  441248:	e590304c 	ldr	r3, [r0, #76]
  44124c:	e5933010 	ldr	r3, [r3, #16]
  441250:	e3530029 	cmp	r3, #41	; 0x29
  441254:	18bd8010 	popne	{r4, pc}
  441258:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  44125c:	e8bd4010 	pop	{r4, lr}
  441260:	ea02afe5 	b	4ed1fc <_ZN7Jetpack5boostEf>
  441264:	00a479d4 	.word	0x00a479d4
