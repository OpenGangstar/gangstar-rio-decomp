/* _ZN21JetpackControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni
 * JetpackControlHandler::handleSwitchConsumableButton(EvVirtualButton const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29244
 * Address: 0x00441044  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29244
 * Status: analysis listing
 */

00441044 <_ZN21JetpackControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni>:
  441044:	e5913008 	ldr	r3, [r1, #8]
  441048:	e3530002 	cmp	r3, #2	; 0x2
  44104c:	112fff1e 	bxne	lr
  441050:	e59f3010 	ldr	r3, [pc, #16]	; 441068 <_ZN21JetpackControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni+0x24>
  441054:	e1a01002 	mov	r1, r2
  441058:	e3a02001 	mov	r2, #1	; 0x1
  44105c:	e79f3003 	ldr	r3, [pc, r3]
  441060:	e5930000 	ldr	r0, [r3]
  441064:	ea01e0e3 	b	4b93f8 <_ZN6Player16switchConsumableEib>
  441068:	00a47b90 	.word	0x00a47b90
