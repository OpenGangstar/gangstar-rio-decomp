/* _ZN20FlyingControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton
 * FlyingControlHandler::handleSwitchWeaponSlider(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7314
 * Address: 0x004403d0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7314
 * Status: analysis listing
 */

004403d0 <_ZN20FlyingControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton>:
  4403d0:	e92d4010 	push	{r4, lr}
  4403d4:	e5913008 	ldr	r3, [r1, #8]
  4403d8:	e3530002 	cmp	r3, #2	; 0x2
  4403dc:	18bd8010 	popne	{r4, pc}
  4403e0:	e59f301c 	ldr	r3, [pc, #28]	; 440404 <_ZN20FlyingControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton+0x34>
  4403e4:	e5911010 	ldr	r1, [r1, #16]
  4403e8:	e79f3003 	ldr	r3, [pc, r3]
  4403ec:	e5933000 	ldr	r3, [r3]
  4403f0:	e1a00003 	mov	r0, r3
  4403f4:	e5933000 	ldr	r3, [r3]
  4403f8:	e1a0e00f 	mov	lr, pc
  4403fc:	e593f120 	ldr	pc, [r3, #288]
  440400:	e8bd8010 	pop	{r4, pc}
  440404:	00a48804 	.word	0x00a48804
