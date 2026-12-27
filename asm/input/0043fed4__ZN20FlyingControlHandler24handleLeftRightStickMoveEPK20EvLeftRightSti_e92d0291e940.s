/* _ZN20FlyingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove
 * FlyingControlHandler::handleLeftRightStickMove(EvLeftRightStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23352
 * Address: 0x0043fed4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23352
 * Status: analysis listing
 */

0043fed4 <_ZN20FlyingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove>:
  43fed4:	e59f3024 	ldr	r3, [pc, #36]	; 43ff00 <_ZN20FlyingControlHandler24handleLeftRightStickMoveEPK20EvLeftRightStickMove+0x2c>
  43fed8:	e92d4010 	push	{r4, lr}
  43fedc:	e79f3003 	ldr	r3, [pc, r3]
  43fee0:	e591200c 	ldr	r2, [r1, #12]
  43fee4:	e5933000 	ldr	r3, [r3]
  43fee8:	e5d11008 	ldrb	r1, [r1, #8]
  43feec:	e1a00003 	mov	r0, r3
  43fef0:	e5933000 	ldr	r3, [r3]
  43fef4:	e1a0e00f 	mov	lr, pc
  43fef8:	e593f110 	ldr	pc, [r3, #272]
  43fefc:	e8bd8010 	pop	{r4, pc}
  43ff00:	00a48d10 	.word	0x00a48d10
