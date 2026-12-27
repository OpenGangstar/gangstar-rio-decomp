/* _ZN21JetpackControlHandler25handleUseConsumableButtonEPK15EvVirtualButton
 * JetpackControlHandler::handleUseConsumableButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35152
 * Address: 0x0044106c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35152
 * Status: analysis listing
 */

0044106c <_ZN21JetpackControlHandler25handleUseConsumableButtonEPK15EvVirtualButton>:
  44106c:	e5913008 	ldr	r3, [r1, #8]
  441070:	e3530002 	cmp	r3, #2	; 0x2
  441074:	112fff1e 	bxne	lr
  441078:	e59f3008 	ldr	r3, [pc, #8]	; 441088 <_ZN21JetpackControlHandler25handleUseConsumableButtonEPK15EvVirtualButton+0x1c>
  44107c:	e79f3003 	ldr	r3, [pc, r3]
  441080:	e5930000 	ldr	r0, [r3]
  441084:	ea01e0bf 	b	4b9388 <_ZN6Player20useCurrentConsumableEv>
  441088:	00a47b70 	.word	0x00a47b70
