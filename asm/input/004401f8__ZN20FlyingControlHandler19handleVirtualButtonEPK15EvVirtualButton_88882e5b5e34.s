/* _ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleVirtualButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29595
 * Address: 0x004401f8  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29595
 * Status: analysis listing
 */

004401f8 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton>:
  4401f8:	e92d4010 	push	{r4, lr}
  4401fc:	e591300c 	ldr	r3, [r1, #12]
  440200:	e353001d 	cmp	r3, #29	; 0x1d
  440204:	908ff103 	addls	pc, pc, r3, lsl #2
  440208:	ea00001d 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  44020c:	ea000020 	b	440294 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x9c>
  440210:	ea00001b 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440214:	ea000020 	b	44029c <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xa4>
  440218:	ea000019 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  44021c:	ea000018 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440220:	ea00001f 	b	4402a4 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xac>
  440224:	ea000027 	b	4402c8 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xd0>
  440228:	ea00002f 	b	4402ec <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xf4>
  44022c:	ea000014 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440230:	ea000013 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440234:	ea000012 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440238:	ea00002d 	b	4402f4 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xfc>
  44023c:	ea000010 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440240:	ea00002e 	b	440300 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x108>
  440244:	ea00000e 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440248:	ea00002f 	b	44030c <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x114>
  44024c:	ea000030 	b	440314 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x11c>
  440250:	ea000031 	b	44031c <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x124>
  440254:	ea00000a 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440258:	ea000009 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  44025c:	ea000008 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440260:	ea000007 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440264:	ea000006 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440268:	ea000005 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  44026c:	ea000004 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440270:	ea000003 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440274:	ea000002 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440278:	ea000001 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  44027c:	ea000000 	b	440284 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  440280:	ea000000 	b	440288 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x90>
  440284:	e8bd8010 	pop	{r4, pc}
  440288:	ebfd2a1a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  44028c:	e8bd4010 	pop	{r4, lr}
  440290:	eaff91a4 	b	424928 <_ZN11CHudManager8pokeCashEv>
  440294:	e8bd4010 	pop	{r4, lr}
  440298:	ea000023 	b	44032c <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton>
  44029c:	e8bd4010 	pop	{r4, lr}
  4402a0:	ea000058 	b	440408 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton>
  4402a4:	e59f3078 	ldr	r3, [pc, #120]	; 440324 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x12c>
  4402a8:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4402ac:	e79f3003 	ldr	r3, [pc, r3]
  4402b0:	e5933000 	ldr	r3, [r3]
  4402b4:	e1a00003 	mov	r0, r3
  4402b8:	e5933000 	ldr	r3, [r3]
  4402bc:	e1a0e00f 	mov	lr, pc
  4402c0:	e593f108 	ldr	pc, [r3, #264]
  4402c4:	e8bd8010 	pop	{r4, pc}
  4402c8:	e59f3058 	ldr	r3, [pc, #88]	; 440328 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x130>
  4402cc:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4402d0:	e79f3003 	ldr	r3, [pc, r3]
  4402d4:	e5933000 	ldr	r3, [r3]
  4402d8:	e1a00003 	mov	r0, r3
  4402dc:	e5933000 	ldr	r3, [r3]
  4402e0:	e1a0e00f 	mov	lr, pc
  4402e4:	e593f10c 	ldr	pc, [r3, #268]
  4402e8:	e8bd8010 	pop	{r4, pc}
  4402ec:	e8bd4010 	pop	{r4, lr}
  4402f0:	ea000036 	b	4403d0 <_ZN20FlyingControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton>
  4402f4:	e3a02001 	mov	r2, #1	; 0x1
  4402f8:	e8bd4010 	pop	{r4, lr}
  4402fc:	ea000029 	b	4403a8 <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  440300:	e3e02000 	mvn	r2, #0	; 0x0
  440304:	e8bd4010 	pop	{r4, lr}
  440308:	ea000026 	b	4403a8 <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  44030c:	e8bd4010 	pop	{r4, lr}
  440310:	ea00004b 	b	440444 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton>
  440314:	e8bd4010 	pop	{r4, lr}
  440318:	ea000086 	b	440538 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>
  44031c:	e8bd4010 	pop	{r4, lr}
  440320:	ea0000af 	b	4405e4 <_ZN20FlyingControlHandler17handleRadioButtonEPK15EvVirtualButton>
  440324:	00a48940 	.word	0x00a48940
  440328:	00a4891c 	.word	0x00a4891c
