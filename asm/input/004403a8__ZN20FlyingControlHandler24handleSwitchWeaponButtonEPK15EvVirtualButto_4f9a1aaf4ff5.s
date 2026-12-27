/* _ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni
 * FlyingControlHandler::handleSwitchWeaponButton(EvVirtualButton const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24837
 * Address: 0x004403a8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24837
 * Status: analysis listing
 */

004403a8 <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>:
  4403a8:	e5913008 	ldr	r3, [r1, #8]
  4403ac:	e3530002 	cmp	r3, #2	; 0x2
  4403b0:	112fff1e 	bxne	lr
  4403b4:	e59f3010 	ldr	r3, [pc, #16]	; 4403cc <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x24>
  4403b8:	e1a01002 	mov	r1, r2
  4403bc:	e3a02001 	mov	r2, #1	; 0x1
  4403c0:	e79f3003 	ldr	r3, [pc, r3]
  4403c4:	e5930000 	ldr	r0, [r3]
  4403c8:	ea01d01e 	b	4b4448 <_ZN6Player12switchWeaponEib>
  4403cc:	00a4882c 	.word	0x00a4882c
