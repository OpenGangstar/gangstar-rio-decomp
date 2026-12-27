/* _ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni
 * DrivingControlHandler::handleSwitchWeaponButton(EvVirtualButton const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13846
 * Address: 0x0043f5c0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13846
 * Status: analysis listing
 */

0043f5c0 <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>:
  43f5c0:	e5913008 	ldr	r3, [r1, #8]
  43f5c4:	e3530002 	cmp	r3, #2	; 0x2
  43f5c8:	112fff1e 	bxne	lr
  43f5cc:	e59f3010 	ldr	r3, [pc, #16]	; 43f5e4 <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x24>
  43f5d0:	e1a01002 	mov	r1, r2
  43f5d4:	e3a02001 	mov	r2, #1	; 0x1
  43f5d8:	e79f3003 	ldr	r3, [pc, r3]
  43f5dc:	e5930000 	ldr	r0, [r3]
  43f5e0:	ea01d398 	b	4b4448 <_ZN6Player12switchWeaponEib>
  43f5e4:	00a49614 	.word	0x00a49614
