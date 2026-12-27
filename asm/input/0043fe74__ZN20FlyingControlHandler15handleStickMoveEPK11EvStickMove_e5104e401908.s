/* _ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove
 * FlyingControlHandler::handleStickMove(EvStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36082
 * Address: 0x0043fe74  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36082
 * Status: analysis listing
 */

0043fe74 <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove>:
  43fe74:	e59f3054 	ldr	r3, [pc, #84]	; 43fed0 <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove+0x5c>
  43fe78:	e92d4010 	push	{r4, lr}
  43fe7c:	e79f3003 	ldr	r3, [pc, r3]
  43fe80:	e1a04001 	mov	r4, r1
  43fe84:	e5933000 	ldr	r3, [r3]
  43fe88:	e1a00003 	mov	r0, r3
  43fe8c:	e5933000 	ldr	r3, [r3]
  43fe90:	e1a0e00f 	mov	lr, pc
  43fe94:	e593f140 	ldr	pc, [r3, #320]
  43fe98:	e590304c 	ldr	r3, [r0, #76]
  43fe9c:	e5933010 	ldr	r3, [r3, #16]
  43fea0:	e3530007 	cmp	r3, #7	; 0x7
  43fea4:	0a000005 	beq	43fec0 <_ZN20FlyingControlHandler15handleStickMoveEPK11EvStickMove+0x4c>
  43fea8:	e3530008 	cmp	r3, #8	; 0x8
  43feac:	18bd8010 	popne	{r4, pc}
  43feb0:	e594200c 	ldr	r2, [r4, #12]
  43feb4:	e5941008 	ldr	r1, [r4, #8]
  43feb8:	e8bd4010 	pop	{r4, lr}
  43febc:	ea024426 	b	4d0f5c <_ZN8Airplane4tiltEff>
  43fec0:	e594200c 	ldr	r2, [r4, #12]
  43fec4:	e5941008 	ldr	r1, [r4, #8]
  43fec8:	e8bd4010 	pop	{r4, lr}
  43fecc:	ea02a126 	b	4e836c <_ZN10Helicopter14tipRotorBladesEff>
  43fed0:	00a48d70 	.word	0x00a48d70
