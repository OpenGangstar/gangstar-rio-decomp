/* _ZN21DrivingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove
 * DrivingControlHandler::handleLeftRightStickMove(EvLeftRightStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17829
 * Address: 0x0043ef10  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17829
 * Status: analysis listing
 */

0043ef10 <_ZN21DrivingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove>:
  43ef10:	e59f3024 	ldr	r3, [pc, #36]	; 43ef3c <_ZN21DrivingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove+0x2c>
  43ef14:	e92d4010 	push	{r4, lr}
  43ef18:	e79f3003 	ldr	r3, [pc, r3]
  43ef1c:	e591200c 	ldr	r2, [r1, #12]
  43ef20:	e5933000 	ldr	r3, [r3]
  43ef24:	e5d11008 	ldrb	r1, [r1, #8]
  43ef28:	e1a00003 	mov	r0, r3
  43ef2c:	e5933000 	ldr	r3, [r3]
  43ef30:	e1a0e00f 	mov	lr, pc
  43ef34:	e593f110 	ldr	pc, [r3, #272]
  43ef38:	e8bd8010 	pop	{r4, pc}
  43ef3c:	00a49cd4 	.word	0x00a49cd4
