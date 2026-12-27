/* _ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton
 * JetpackControlHandler::handleVirtualButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31279
 * Address: 0x00440e44  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31279
 * Status: analysis listing
 */

00440e44 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton>:
  440e44:	e591300c 	ldr	r3, [r1, #12]
  440e48:	e92d4010 	push	{r4, lr}
  440e4c:	e353001d 	cmp	r3, #29	; 0x1d
  440e50:	908ff103 	addls	pc, pc, r3, lsl #2
  440e54:	ea00003e 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440e58:	ea00001f 	b	440edc <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x98>
  440e5c:	ea00003c 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440e60:	ea00001f 	b	440ee4 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xa0>
  440e64:	ea00003a 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440e68:	ea000039 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440e6c:	ea000038 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440e70:	ea000037 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440e74:	ea00001c 	b	440eec <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xa8>
  440e78:	ea00001d 	b	440ef4 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xb0>
  440e7c:	ea000034 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440e80:	ea00001d 	b	440efc <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xb8>
  440e84:	ea00001e 	b	440f04 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xc0>
  440e88:	ea000020 	b	440f10 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xcc>
  440e8c:	ea000022 	b	440f1c <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xd8>
  440e90:	ea000024 	b	440f28 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xe4>
  440e94:	ea000026 	b	440f34 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xf0>
  440e98:	ea000027 	b	440f3c <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xf8>
  440e9c:	ea000028 	b	440f44 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x100>
  440ea0:	ea00002b 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440ea4:	ea00002a 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440ea8:	ea000029 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440eac:	ea000028 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440eb0:	ea000027 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440eb4:	ea000026 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440eb8:	ea000025 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440ebc:	ea000024 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440ec0:	ea000021 	b	440f4c <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x108>
  440ec4:	ea000022 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440ec8:	ea000021 	b	440f54 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x110>
  440ecc:	eaffffff 	b	440ed0 <_ZN21JetpackControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440ed0:	ebfd2708 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  440ed4:	e8bd4010 	pop	{r4, lr}
  440ed8:	eaff8e92 	b	424928 <_ZN11CHudManager8pokeCashEv>
  440edc:	e8bd4010 	pop	{r4, lr}
  440ee0:	ea00001c 	b	440f58 <_ZN21JetpackControlHandler18handleAttackButtonEPK15EvVirtualButton>
  440ee4:	e8bd4010 	pop	{r4, lr}
  440ee8:	ea00008d 	b	441124 <_ZN21JetpackControlHandler20handleEnterCarButtonEPK15EvVirtualButton>
  440eec:	e8bd4010 	pop	{r4, lr}
  440ef0:	ea000032 	b	440fc0 <_ZN21JetpackControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton>
  440ef4:	e8bd4010 	pop	{r4, lr}
  440ef8:	ea00003e 	b	440ff8 <_ZN21JetpackControlHandler28handleSwitchConsumableSliderEPK15EvVirtualButton>
  440efc:	e8bd4010 	pop	{r4, lr}
  440f00:	ea000059 	b	44106c <_ZN21JetpackControlHandler25handleUseConsumableButtonEPK15EvVirtualButton>
  440f04:	e3a02001 	mov	r2, #1	; 0x1
  440f08:	e8bd4010 	pop	{r4, lr}
  440f0c:	ea000042 	b	44101c <_ZN21JetpackControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  440f10:	e3a02001 	mov	r2, #1	; 0x1
  440f14:	e8bd4010 	pop	{r4, lr}
  440f18:	ea000049 	b	441044 <_ZN21JetpackControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni>
  440f1c:	e3e02000 	mvn	r2, #0	; 0x0
  440f20:	e8bd4010 	pop	{r4, lr}
  440f24:	ea00003c 	b	44101c <_ZN21JetpackControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  440f28:	e3e02000 	mvn	r2, #0	; 0x0
  440f2c:	e8bd4010 	pop	{r4, lr}
  440f30:	ea000043 	b	441044 <_ZN21JetpackControlHandler28handleSwitchConsumableButtonEPK15EvVirtualButtoni>
  440f34:	e8bd4010 	pop	{r4, lr}
  440f38:	ea000053 	b	44108c <_ZN21JetpackControlHandler19handleMiniMapButtonEPK15EvVirtualButton>
  440f3c:	e8bd4010 	pop	{r4, lr}
  440f40:	ea000086 	b	441160 <_ZN21JetpackControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>
  440f44:	e8bd4010 	pop	{r4, lr}
  440f48:	ea0000af 	b	44120c <_ZN21JetpackControlHandler17handleRadioButtonEPK15EvVirtualButton>
  440f4c:	e8bd4010 	pop	{r4, lr}
  440f50:	ea0000ae 	b	441210 <_ZN21JetpackControlHandler18handleSprintButtonEPK15EvVirtualButton>
  440f54:	e8bd8010 	pop	{r4, pc}
