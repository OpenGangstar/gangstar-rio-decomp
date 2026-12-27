/* _ZN20OnFootControlHandler25handleScriptedInteractionEPK15EvVirtualButton
 * OnFootControlHandler::handleScriptedInteraction(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26080
 * Address: 0x00442158  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26080
 * Status: analysis listing
 */

00442158 <_ZN20OnFootControlHandler25handleScriptedInteractionEPK15EvVirtualButton>:
  442158:	e5913008 	ldr	r3, [r1, #8]
  44215c:	e3530002 	cmp	r3, #2	; 0x2
  442160:	112fff1e 	bxne	lr
  442164:	e59f3008 	ldr	r3, [pc, #8]	; 442174 <_ZN20OnFootControlHandler25handleScriptedInteractionEPK15EvVirtualButton+0x1c>
  442168:	e79f3003 	ldr	r3, [pc, r3]
  44216c:	e5930000 	ldr	r0, [r3]
  442170:	ea01d3e1 	b	4b70fc <_ZN6Player18triggerInteractionEv>
  442174:	00a46a84 	.word	0x00a46a84
