/* _ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove
 * FlyingControlHandler::handleUpDownStickMove(EvUpDownStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6506
 * Address: 0x0043ff04  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6506
 * Status: analysis listing
 */

0043ff04 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove>:
  43ff04:	e92d4010 	push	{r4, lr}
  43ff08:	e5d13008 	ldrb	r3, [r1, #8]
  43ff0c:	e3530000 	cmp	r3, #0	; 0x0
  43ff10:	1a000008 	bne	43ff38 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x34>
  43ff14:	e59f3040 	ldr	r3, [pc, #64]	; 43ff5c <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x58>
  43ff18:	e591100c 	ldr	r1, [r1, #12]
  43ff1c:	e79f3003 	ldr	r3, [pc, r3]
  43ff20:	e5933000 	ldr	r3, [r3]
  43ff24:	e1a00003 	mov	r0, r3
  43ff28:	e5933000 	ldr	r3, [r3]
  43ff2c:	e1a0e00f 	mov	lr, pc
  43ff30:	e593f10c 	ldr	pc, [r3, #268]
  43ff34:	e8bd8010 	pop	{r4, pc}
  43ff38:	e59f3020 	ldr	r3, [pc, #32]	; 43ff60 <_ZN20FlyingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x5c>
  43ff3c:	e591100c 	ldr	r1, [r1, #12]
  43ff40:	e79f3003 	ldr	r3, [pc, r3]
  43ff44:	e5933000 	ldr	r3, [r3]
  43ff48:	e1a00003 	mov	r0, r3
  43ff4c:	e5933000 	ldr	r3, [r3]
  43ff50:	e1a0e00f 	mov	lr, pc
  43ff54:	e593f108 	ldr	pc, [r3, #264]
  43ff58:	e8bd8010 	pop	{r4, pc}
  43ff5c:	00a48cd0 	.word	0x00a48cd0
  43ff60:	00a48cac 	.word	0x00a48cac
