/* _ZN20OnFootControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton
 * OnFootControlHandler::handleSwitchWeaponSlider(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31183
 * Address: 0x00441c8c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31183
 * Status: analysis listing
 */

00441c8c <_ZN20OnFootControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton>:
  441c8c:	e92d4010 	push	{r4, lr}
  441c90:	e5913008 	ldr	r3, [r1, #8]
  441c94:	e3530002 	cmp	r3, #2	; 0x2
  441c98:	18bd8010 	popne	{r4, pc}
  441c9c:	e59f301c 	ldr	r3, [pc, #28]	; 441cc0 <_ZN20OnFootControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton+0x34>
  441ca0:	e5911010 	ldr	r1, [r1, #16]
  441ca4:	e79f3003 	ldr	r3, [pc, r3]
  441ca8:	e5933000 	ldr	r3, [r3]
  441cac:	e1a00003 	mov	r0, r3
  441cb0:	e5933000 	ldr	r3, [r3]
  441cb4:	e1a0e00f 	mov	lr, pc
  441cb8:	e593f120 	ldr	pc, [r3, #288]
  441cbc:	e8bd8010 	pop	{r4, pc}
  441cc0:	00a46f48 	.word	0x00a46f48
