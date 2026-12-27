/* _Z17onKeyDown_POWER_Ai
 * onKeyDown_POWER_A(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29204
 * Address: 0x0037357c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:onKeyDown_POWER_A
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29204
 * Status: analysis listing
 */

0037357c <_Z17onKeyDown_POWER_Ai>:
  37357c:	e92d4070 	push	{r4, r5, r6, lr}
  373580:	ebffffe0 	bl	373508 <_Z22transfer_POWER_A_toGLFi>
  373584:	e3700001 	cmn	r0, #1	; 0x1
  373588:	e1a05000 	mov	r5, r0
  37358c:	03a00000 	moveq	r0, #0	; 0x0
  373590:	08bd8070 	popeq	{r4, r5, r6, pc}
  373594:	e59f302c 	ldr	r3, [pc, #44]	; 3735c8 <_Z17onKeyDown_POWER_Ai+0x4c>
  373598:	e3a04001 	mov	r4, #1	; 0x1
  37359c:	e79f3003 	ldr	r3, [pc, r3]
  3735a0:	e5c34000 	strb	r4, [r3]
  3735a4:	eb000764 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3735a8:	eb00076a 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  3735ac:	e3a01000 	mov	r1, #0	; 0x0
  3735b0:	eb1651cd 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  3735b4:	e1a01005 	mov	r1, r5
  3735b8:	e1a02004 	mov	r2, r4
  3735bc:	eb164a6a 	bl	905f6c <_ZN3glf8Keyboard16RaiseButtonEventEib>
  3735c0:	e1a00004 	mov	r0, r4
  3735c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3735c8:	00b132b4 	.word	0x00b132b4
