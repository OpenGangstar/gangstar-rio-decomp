/* _ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleAttackButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31600
 * Address: 0x00441b28  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31600
 * Status: analysis listing
 */

00441b28 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton>:
  441b28:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  441b2c:	e59f405c 	ldr	r4, [pc, #92]	; 441b90 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x68>
  441b30:	e59f505c 	ldr	r5, [pc, #92]	; 441b94 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x6c>
  441b34:	e1a07001 	mov	r7, r1
  441b38:	e08f4004 	add	r4, pc, r4
  441b3c:	e7946005 	ldr	r6, [r4, r5]
  441b40:	e5960000 	ldr	r0, [r6]
  441b44:	e5903670 	ldr	r3, [r0, #1648]
  441b48:	e3130002 	tst	r3, #2	; 0x2
  441b4c:	1a00000c 	bne	441b84 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x5c>
  441b50:	e5973008 	ldr	r3, [r7, #8]
  441b54:	e3530001 	cmp	r3, #1	; 0x1
  441b58:	0a000005 	beq	441b74 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x4c>
  441b5c:	ba000001 	blt	441b68 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x40>
  441b60:	e3530003 	cmp	r3, #3	; 0x3
  441b64:	da000004 	ble	441b7c <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x54>
  441b68:	eb01da70 	bl	4b8530 <_ZN6Player13attackPressedEv>
  441b6c:	e7943005 	ldr	r3, [r4, r5]
  441b70:	e5930000 	ldr	r0, [r3]
  441b74:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  441b78:	ea01dae1 	b	4b8704 <_ZN6Player10attackHeldEv>
  441b7c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  441b80:	ea01db03 	b	4b8794 <_ZN6Player14attackReleasedEv>
  441b84:	eb01d033 	bl	4b5c58 <_ZN6Player16clearGotoVehicleEv>
  441b88:	e5960000 	ldr	r0, [r6]
  441b8c:	eaffffef 	b	441b50 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton+0x28>
  441b90:	00a4396c 	.word	0x00a4396c
  441b94:	00003748 	.word	0x00003748
