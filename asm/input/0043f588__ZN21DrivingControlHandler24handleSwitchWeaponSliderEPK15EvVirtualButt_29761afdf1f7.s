/* _ZN21DrivingControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton
 * DrivingControlHandler::handleSwitchWeaponSlider(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34346
 * Address: 0x0043f588  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34346
 * Status: analysis listing
 */

0043f588 <_ZN21DrivingControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton>:
  43f588:	e92d4010 	push	{r4, lr}
  43f58c:	e5913008 	ldr	r3, [r1, #8]
  43f590:	e3530002 	cmp	r3, #2	; 0x2
  43f594:	18bd8010 	popne	{r4, pc}
  43f598:	e59f301c 	ldr	r3, [pc, #28]	; 43f5bc <_ZN21DrivingControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton+0x34>
  43f59c:	e5911010 	ldr	r1, [r1, #16]
  43f5a0:	e79f3003 	ldr	r3, [pc, r3]
  43f5a4:	e5933000 	ldr	r3, [r3]
  43f5a8:	e1a00003 	mov	r0, r3
  43f5ac:	e5933000 	ldr	r3, [r3]
  43f5b0:	e1a0e00f 	mov	lr, pc
  43f5b4:	e593f120 	ldr	pc, [r3, #288]
  43f5b8:	e8bd8010 	pop	{r4, pc}
  43f5bc:	00a4964c 	.word	0x00a4964c
