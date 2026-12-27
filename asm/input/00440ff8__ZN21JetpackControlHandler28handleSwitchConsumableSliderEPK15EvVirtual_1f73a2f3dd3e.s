/* _ZN21JetpackControlHandler28handleSwitchConsumableSliderEPK15EvVirtualButton
 * JetpackControlHandler::handleSwitchConsumableSlider(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9291
 * Address: 0x00440ff8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9291
 * Status: analysis listing
 */

00440ff8 <_ZN21JetpackControlHandler28handleSwitchConsumableSliderEPK15EvVirtualButton>:
  440ff8:	e5913008 	ldr	r3, [r1, #8]
  440ffc:	e3530002 	cmp	r3, #2	; 0x2
  441000:	112fff1e 	bxne	lr
  441004:	e59f300c 	ldr	r3, [pc, #12]	; 441018 <_ZN21JetpackControlHandler28handleSwitchConsumableSliderEPK15EvVirtualButton+0x20>
  441008:	e5911010 	ldr	r1, [r1, #16]
  44100c:	e79f3003 	ldr	r3, [pc, r3]
  441010:	e5930000 	ldr	r0, [r3]
  441014:	ea01e107 	b	4b9438 <_ZN6Player13setConsumableEN14ConsumableType4EnumE>
  441018:	00a47be0 	.word	0x00a47be0
