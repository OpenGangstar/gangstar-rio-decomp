/* _ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleGrenadeButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9650
 * Address: 0x00441b98  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9650
 * Status: analysis listing
 */

00441b98 <_ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton>:
  441b98:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  441b9c:	e59f405c 	ldr	r4, [pc, #92]	; 441c00 <_ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x68>
  441ba0:	e59f505c 	ldr	r5, [pc, #92]	; 441c04 <_ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x6c>
  441ba4:	e1a07001 	mov	r7, r1
  441ba8:	e08f4004 	add	r4, pc, r4
  441bac:	e7946005 	ldr	r6, [r4, r5]
  441bb0:	e5960000 	ldr	r0, [r6]
  441bb4:	e5903670 	ldr	r3, [r0, #1648]
  441bb8:	e3130002 	tst	r3, #2	; 0x2
  441bbc:	1a00000c 	bne	441bf4 <_ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x5c>
  441bc0:	e5973008 	ldr	r3, [r7, #8]
  441bc4:	e3530001 	cmp	r3, #1	; 0x1
  441bc8:	0a000005 	beq	441be4 <_ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x4c>
  441bcc:	ba000001 	blt	441bd8 <_ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x40>
  441bd0:	e3530003 	cmp	r3, #3	; 0x3
  441bd4:	da000004 	ble	441bec <_ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x54>
  441bd8:	eb01dafc 	bl	4b87d0 <_ZN6Player14grenadePressedEv>
  441bdc:	e7943005 	ldr	r3, [r4, r5]
  441be0:	e5930000 	ldr	r0, [r3]
  441be4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  441be8:	ea01dc1d 	b	4b8c64 <_ZN6Player11grenadeHeldEv>
  441bec:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  441bf0:	ea01dc8c 	b	4b8e28 <_ZN6Player15grenadeReleasedEv>
  441bf4:	eb01d017 	bl	4b5c58 <_ZN6Player16clearGotoVehicleEv>
  441bf8:	e5960000 	ldr	r0, [r6]
  441bfc:	eaffffef 	b	441bc0 <_ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton+0x28>
  441c00:	00a438fc 	.word	0x00a438fc
  441c04:	00003748 	.word	0x00003748
