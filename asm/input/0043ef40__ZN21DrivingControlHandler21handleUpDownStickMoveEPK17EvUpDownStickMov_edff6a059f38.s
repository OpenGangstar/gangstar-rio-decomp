/* _ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove
 * DrivingControlHandler::handleUpDownStickMove(EvUpDownStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31281
 * Address: 0x0043ef40  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31281
 * Status: analysis listing
 */

0043ef40 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove>:
  43ef40:	e92d4010 	push	{r4, lr}
  43ef44:	e5d13008 	ldrb	r3, [r1, #8]
  43ef48:	e3530000 	cmp	r3, #0	; 0x0
  43ef4c:	1a000008 	bne	43ef74 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x34>
  43ef50:	e59f3040 	ldr	r3, [pc, #64]	; 43ef98 <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x58>
  43ef54:	e591100c 	ldr	r1, [r1, #12]
  43ef58:	e79f3003 	ldr	r3, [pc, r3]
  43ef5c:	e5933000 	ldr	r3, [r3]
  43ef60:	e1a00003 	mov	r0, r3
  43ef64:	e5933000 	ldr	r3, [r3]
  43ef68:	e1a0e00f 	mov	lr, pc
  43ef6c:	e593f10c 	ldr	pc, [r3, #268]
  43ef70:	e8bd8010 	pop	{r4, pc}
  43ef74:	e59f3020 	ldr	r3, [pc, #32]	; 43ef9c <_ZN21DrivingControlHandler21handleUpDownStickMoveEPK17EvUpDownStickMove+0x5c>
  43ef78:	e591100c 	ldr	r1, [r1, #12]
  43ef7c:	e79f3003 	ldr	r3, [pc, r3]
  43ef80:	e5933000 	ldr	r3, [r3]
  43ef84:	e1a00003 	mov	r0, r3
  43ef88:	e5933000 	ldr	r3, [r3]
  43ef8c:	e1a0e00f 	mov	lr, pc
  43ef90:	e593f108 	ldr	pc, [r3, #264]
  43ef94:	e8bd8010 	pop	{r4, pc}
  43ef98:	00a49c94 	.word	0x00a49c94
  43ef9c:	00a49c70 	.word	0x00a49c70
