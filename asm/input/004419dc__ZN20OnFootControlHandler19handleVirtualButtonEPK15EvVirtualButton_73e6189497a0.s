/* _ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleVirtualButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25418
 * Address: 0x004419dc  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25418
 * Status: analysis listing
 */

004419dc <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton>:
  4419dc:	e591300c 	ldr	r3, [r1, #12]
  4419e0:	e92d4010 	push	{r4, lr}
  4419e4:	e353001d 	cmp	r3, #29	; 0x1d
  4419e8:	908ff103 	addls	pc, pc, r3, lsl #2
  4419ec:	ea00004c 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  4419f0:	ea000049 	b	441b1c <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x140>
  4419f4:	ea00004a 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  4419f8:	ea000045 	b	441b14 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x138>
  4419fc:	ea000042 	b	441b0c <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x130>
  441a00:	ea00003f 	b	441b04 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x128>
  441a04:	ea000046 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  441a08:	ea000045 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  441a0c:	ea00003a 	b	441afc <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x120>
  441a10:	ea000037 	b	441af4 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x118>
  441a14:	ea000034 	b	441aec <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  441a18:	ea000031 	b	441ae4 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x108>
  441a1c:	ea00002d 	b	441ad8 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xfc>
  441a20:	ea000029 	b	441acc <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xf0>
  441a24:	ea000025 	b	441ac0 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xe4>
  441a28:	ea000021 	b	441ab4 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xd8>
  441a2c:	ea00001e 	b	441aac <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xd0>
  441a30:	ea00003b 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  441a34:	ea00003a 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  441a38:	ea000039 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  441a3c:	ea000038 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  441a40:	ea000017 	b	441aa4 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xc8>
  441a44:	ea000014 	b	441a9c <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xc0>
  441a48:	ea000011 	b	441a94 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xb8>
  441a4c:	ea000034 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  441a50:	ea000033 	b	441b24 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  441a54:	ea00000c 	b	441a8c <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xb0>
  441a58:	ea000009 	b	441a84 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xa8>
  441a5c:	ea000006 	b	441a7c <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xa0>
  441a60:	ea000003 	b	441a74 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x98>
  441a64:	eaffffff 	b	441a68 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  441a68:	ebfd2422 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  441a6c:	e8bd4010 	pop	{r4, lr}
  441a70:	eaff8bac 	b	424928 <_ZN11CHudManager8pokeCashEv>
  441a74:	e8bd4010 	pop	{r4, lr}
  441a78:	ea0001b6 	b	442158 <_ZN20OnFootControlHandler25handleScriptedInteractionEPK15EvVirtualButton>
  441a7c:	e8bd4010 	pop	{r4, lr}
  441a80:	ea00017a 	b	442070 <_ZN20OnFootControlHandler20handleMiniSaveButtonEPK15EvVirtualButton>
  441a84:	e8bd4010 	pop	{r4, lr}
  441a88:	ea00011e 	b	441f08 <_ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton>
  441a8c:	e8bd4010 	pop	{r4, lr}
  441a90:	ea000189 	b	4420bc <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButton>
  441a94:	e8bd4010 	pop	{r4, lr}
  441a98:	ea00003e 	b	441b98 <_ZN20OnFootControlHandler19handleGrenadeButtonEPK15EvVirtualButton>
  441a9c:	e8bd4010 	pop	{r4, lr}
  441aa0:	ea00010d 	b	441edc <_ZN20OnFootControlHandler17handleGetupButtonEPK15EvVirtualButton>
  441aa4:	e8bd4010 	pop	{r4, lr}
  441aa8:	ea000101 	b	441eb4 <_ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton>
  441aac:	e8bd4010 	pop	{r4, lr}
  441ab0:	ea0000a8 	b	441d58 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton>
  441ab4:	e3e02000 	mvn	r2, #0	; 0x0
  441ab8:	e8bd4010 	pop	{r4, lr}
  441abc:	ea000093 	b	441d10 <_ZN20OnFootControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni>
  441ac0:	e3e02000 	mvn	r2, #0	; 0x0
  441ac4:	e8bd4010 	pop	{r4, lr}
  441ac8:	ea000086 	b	441ce8 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  441acc:	e3a02001 	mov	r2, #1	; 0x1
  441ad0:	e8bd4010 	pop	{r4, lr}
  441ad4:	ea00008d 	b	441d10 <_ZN20OnFootControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni>
  441ad8:	e3a02001 	mov	r2, #1	; 0x1
  441adc:	e8bd4010 	pop	{r4, lr}
  441ae0:	ea000080 	b	441ce8 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  441ae4:	e8bd4010 	pop	{r4, lr}
  441ae8:	ea000092 	b	441d38 <_ZN20OnFootControlHandler25handleUseConsumableButtonEPK15EvVirtualButton>
  441aec:	e8bd4010 	pop	{r4, lr}
  441af0:	ea000044 	b	441c08 <_ZN20OnFootControlHandler18handleReloadWeaponEPK15EvVirtualButton>
  441af4:	e8bd4010 	pop	{r4, lr}
  441af8:	ea000071 	b	441cc4 <_ZN20OnFootControlHandler28handleSwitchConsumableSliderEPK15EvVirtualButton>
  441afc:	e8bd4010 	pop	{r4, lr}
  441b00:	ea000061 	b	441c8c <_ZN20OnFootControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton>
  441b04:	e8bd4010 	pop	{r4, lr}
  441b08:	ea000108 	b	441f30 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton>
  441b0c:	e8bd4010 	pop	{r4, lr}
  441b10:	ea00013b 	b	442004 <_ZN20OnFootControlHandler19handleUseItemButtonEPK15EvVirtualButton>
  441b14:	e8bd4010 	pop	{r4, lr}
  441b18:	ea0000d7 	b	441e7c <_ZN20OnFootControlHandler20handleEnterCarButtonEPK15EvVirtualButton>
  441b1c:	e8bd4010 	pop	{r4, lr}
  441b20:	ea000000 	b	441b28 <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton>
  441b24:	e8bd8010 	pop	{r4, pc}
