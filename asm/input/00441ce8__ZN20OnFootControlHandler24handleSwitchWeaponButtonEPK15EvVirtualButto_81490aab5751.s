/* _ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni
 * OnFootControlHandler::handleSwitchWeaponButton(EvVirtualButton const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29729
 * Address: 0x00441ce8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29729
 * Status: analysis listing
 */

00441ce8 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>:
  441ce8:	e5913008 	ldr	r3, [r1, #8]
  441cec:	e3530002 	cmp	r3, #2	; 0x2
  441cf0:	112fff1e 	bxne	lr
  441cf4:	e59f3010 	ldr	r3, [pc, #16]	; 441d0c <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x24>
  441cf8:	e1a01002 	mov	r1, r2
  441cfc:	e3a02001 	mov	r2, #1	; 0x1
  441d00:	e79f3003 	ldr	r3, [pc, r3]
  441d04:	e5930000 	ldr	r0, [r3]
  441d08:	ea01c9ce 	b	4b4448 <_ZN6Player12switchWeaponEib>
  441d0c:	00a46eec 	.word	0x00a46eec
