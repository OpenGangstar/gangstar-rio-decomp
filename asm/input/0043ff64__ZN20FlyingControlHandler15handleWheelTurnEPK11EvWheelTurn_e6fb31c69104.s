/* _ZN20FlyingControlHandler15handleWheelTurnEPK11EvWheelTurn
 * FlyingControlHandler::handleWheelTurn(EvWheelTurn const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14556
 * Address: 0x0043ff64  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14556
 * Status: analysis listing
 */

0043ff64 <_ZN20FlyingControlHandler15handleWheelTurnEPK11EvWheelTurn>:
  43ff64:	e59f3024 	ldr	r3, [pc, #36]	; 43ff90 <_ZN20FlyingControlHandler15handleWheelTurnEPK11EvWheelTurn+0x2c>
  43ff68:	e92d4010 	push	{r4, lr}
  43ff6c:	e79f3003 	ldr	r3, [pc, r3]
  43ff70:	e591200c 	ldr	r2, [r1, #12]
  43ff74:	e5933000 	ldr	r3, [r3]
  43ff78:	e5d11008 	ldrb	r1, [r1, #8]
  43ff7c:	e1a00003 	mov	r0, r3
  43ff80:	e5933000 	ldr	r3, [r3]
  43ff84:	e1a0e00f 	mov	lr, pc
  43ff88:	e593f110 	ldr	pc, [r3, #272]
  43ff8c:	e8bd8010 	pop	{r4, pc}
  43ff90:	00a48c80 	.word	0x00a48c80
