/* _ZN20OnFootControlHandler25handleUseConsumableButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleUseConsumableButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5511
 * Address: 0x00441d38  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5511
 * Status: analysis listing
 */

00441d38 <_ZN20OnFootControlHandler25handleUseConsumableButtonEPK15EvVirtualButton>:
  441d38:	e5913008 	ldr	r3, [r1, #8]
  441d3c:	e3530002 	cmp	r3, #2	; 0x2
  441d40:	112fff1e 	bxne	lr
  441d44:	e59f3008 	ldr	r3, [pc, #8]	; 441d54 <_ZN20OnFootControlHandler25handleUseConsumableButtonEPK15EvVirtualButton+0x1c>
  441d48:	e79f3003 	ldr	r3, [pc, r3]
  441d4c:	e5930000 	ldr	r0, [r3]
  441d50:	ea01dd8c 	b	4b9388 <_ZN6Player20useCurrentConsumableEv>
  441d54:	00a46ea4 	.word	0x00a46ea4
