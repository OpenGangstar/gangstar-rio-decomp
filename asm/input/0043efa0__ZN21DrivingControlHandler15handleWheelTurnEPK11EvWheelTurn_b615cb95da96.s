/* _ZN21DrivingControlHandler15handleWheelTurnEPK11EvWheelTurn
 * DrivingControlHandler::handleWheelTurn(EvWheelTurn const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29426
 * Address: 0x0043efa0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29426
 * Status: analysis listing
 */

0043efa0 <_ZN21DrivingControlHandler15handleWheelTurnEPK11EvWheelTurn>:
  43efa0:	e59f3024 	ldr	r3, [pc, #36]	; 43efcc <_ZN21DrivingControlHandler15handleWheelTurnEPK11EvWheelTurn+0x2c>
  43efa4:	e92d4010 	push	{r4, lr}
  43efa8:	e79f3003 	ldr	r3, [pc, r3]
  43efac:	e591200c 	ldr	r2, [r1, #12]
  43efb0:	e5933000 	ldr	r3, [r3]
  43efb4:	e5d11008 	ldrb	r1, [r1, #8]
  43efb8:	e1a00003 	mov	r0, r3
  43efbc:	e5933000 	ldr	r3, [r3]
  43efc0:	e1a0e00f 	mov	lr, pc
  43efc4:	e593f110 	ldr	pc, [r3, #272]
  43efc8:	e8bd8010 	pop	{r4, pc}
  43efcc:	00a49c44 	.word	0x00a49c44
