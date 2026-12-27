/* _ZN21JetpackControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton
 * JetpackControlHandler::handleSwitchWeaponSlider(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29061
 * Address: 0x00440fc0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29061
 * Status: analysis listing
 */

00440fc0 <_ZN21JetpackControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton>:
  440fc0:	e92d4010 	push	{r4, lr}
  440fc4:	e5913008 	ldr	r3, [r1, #8]
  440fc8:	e3530002 	cmp	r3, #2	; 0x2
  440fcc:	18bd8010 	popne	{r4, pc}
  440fd0:	e59f301c 	ldr	r3, [pc, #28]	; 440ff4 <_ZN21JetpackControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton+0x34>
  440fd4:	e5911010 	ldr	r1, [r1, #16]
  440fd8:	e79f3003 	ldr	r3, [pc, r3]
  440fdc:	e5933000 	ldr	r3, [r3]
  440fe0:	e1a00003 	mov	r0, r3
  440fe4:	e5933000 	ldr	r3, [r3]
  440fe8:	e1a0e00f 	mov	lr, pc
  440fec:	e593f120 	ldr	pc, [r3, #288]
  440ff0:	e8bd8010 	pop	{r4, pc}
  440ff4:	00a47c14 	.word	0x00a47c14
