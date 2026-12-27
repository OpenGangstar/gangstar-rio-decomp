/* _Z15onKeyUp_POWER_Ai
 * onKeyUp_POWER_A(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4575
 * Address: 0x0037352c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:onKeyUp_POWER_A
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4575
 * Status: analysis listing
 */

0037352c <_Z15onKeyUp_POWER_Ai>:
  37352c:	e92d4070 	push	{r4, r5, r6, lr}
  373530:	ebfffff4 	bl	373508 <_Z22transfer_POWER_A_toGLFi>
  373534:	e3700001 	cmn	r0, #1	; 0x1
  373538:	e1a05000 	mov	r5, r0
  37353c:	03a00000 	moveq	r0, #0	; 0x0
  373540:	08bd8070 	popeq	{r4, r5, r6, pc}
  373544:	e59f302c 	ldr	r3, [pc, #44]	; 373578 <_Z15onKeyUp_POWER_Ai+0x4c>
  373548:	e3a04001 	mov	r4, #1	; 0x1
  37354c:	e79f3003 	ldr	r3, [pc, r3]
  373550:	e5c34000 	strb	r4, [r3]
  373554:	eb000778 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  373558:	eb00077e 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  37355c:	e3a01000 	mov	r1, #0	; 0x0
  373560:	eb1651e1 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  373564:	e1a01005 	mov	r1, r5
  373568:	e3a02000 	mov	r2, #0	; 0x0
  37356c:	eb164a7e 	bl	905f6c <_ZN3glf8Keyboard16RaiseButtonEventEib>
  373570:	e1a00004 	mov	r0, r4
  373574:	e8bd8070 	pop	{r4, r5, r6, pc}
  373578:	00b12d68 	.word	0x00b12d68
