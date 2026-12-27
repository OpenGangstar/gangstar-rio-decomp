/* _ZN20OnFootControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni
 * OnFootControlHandler::handleSwitchConsumableButton(EvVirtualButton const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2166
 * Address: 0x00441d10  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2166
 * Status: analysis listing
 */

00441d10 <_ZN20OnFootControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni>:
  441d10:	e5913008 	ldr	r3, [r1, #8]
  441d14:	e3530002 	cmp	r3, #2	; 0x2
  441d18:	112fff1e 	bxne	lr
  441d1c:	e59f3010 	ldr	r3, [pc, #16]	; 441d34 <_ZN20OnFootControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni+0x24>
  441d20:	e1a01002 	mov	r1, r2
  441d24:	e3a02001 	mov	r2, #1	; 0x1
  441d28:	e79f3003 	ldr	r3, [pc, r3]
  441d2c:	e5930000 	ldr	r0, [r3]
  441d30:	ea01ddb0 	b	4b93f8 <_ZN6Player16switchConsumableEib>
  441d34:	00a46ec4 	.word	0x00a46ec4
