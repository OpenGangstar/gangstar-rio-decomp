/* _ZN21JetpackControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni
 * JetpackControlHandler::handleSwitchWeaponButton(EvVirtualButton const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31094
 * Address: 0x0044101c  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31094
 * Status: analysis listing
 */

0044101c <_ZN21JetpackControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>:
  44101c:	e5913008 	ldr	r3, [r1, #8]
  441020:	e3530002 	cmp	r3, #2	; 0x2
  441024:	112fff1e 	bxne	lr
  441028:	e59f3010 	ldr	r3, [pc, #16]	; 441040 <_ZN21JetpackControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x24>
  44102c:	e1a01002 	mov	r1, r2
  441030:	e3a02001 	mov	r2, #1	; 0x1
  441034:	e79f3003 	ldr	r3, [pc, r3]
  441038:	e5930000 	ldr	r0, [r3]
  44103c:	ea01cd01 	b	4b4448 <_ZN6Player12switchWeaponEib>
  441040:	00a47bb8 	.word	0x00a47bb8
