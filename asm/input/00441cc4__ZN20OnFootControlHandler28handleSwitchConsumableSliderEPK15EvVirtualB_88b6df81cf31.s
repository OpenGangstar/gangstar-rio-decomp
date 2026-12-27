/* _ZN20OnFootControlHandler28handleSwitchConsumableSliderEPK15EvVirtualButton
 * OnFootControlHandler::handleSwitchConsumableSlider(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20158
 * Address: 0x00441cc4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20158
 * Status: analysis listing
 */

00441cc4 <_ZN20OnFootControlHandler28handleSwitchConsumableSliderEPK15EvVirtualButton>:
  441cc4:	e5913008 	ldr	r3, [r1, #8]
  441cc8:	e3530002 	cmp	r3, #2	; 0x2
  441ccc:	112fff1e 	bxne	lr
  441cd0:	e59f300c 	ldr	r3, [pc, #12]	; 441ce4 <_ZN20OnFootControlHandler28handleSwitchConsumableSliderEPK15EvVirtualButton+0x20>
  441cd4:	e5911010 	ldr	r1, [r1, #16]
  441cd8:	e79f3003 	ldr	r3, [pc, r3]
  441cdc:	e5930000 	ldr	r0, [r3]
  441ce0:	ea01ddd4 	b	4b9438 <_ZN6Player13setConsumableEN14ConsumableType4EnumE>
  441ce4:	00a46f14 	.word	0x00a46f14
