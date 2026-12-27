/* _ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleVirtualButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34154
 * Address: 0x0043f334  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34154
 * Status: analysis listing
 */

0043f334 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton>:
  43f334:	e92d4010 	push	{r4, lr}
  43f338:	e591300c 	ldr	r3, [r1, #12]
  43f33c:	e353001d 	cmp	r3, #29	; 0x1d
  43f340:	908ff103 	addls	pc, pc, r3, lsl #2
  43f344:	ea00001d 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f348:	ea000020 	b	43f3d0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x9c>
  43f34c:	ea00001b 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f350:	ea000020 	b	43f3d8 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xa4>
  43f354:	ea000019 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f358:	ea000018 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f35c:	ea00001f 	b	43f3e0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xac>
  43f360:	ea000027 	b	43f404 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xd0>
  43f364:	ea00002f 	b	43f428 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xf4>
  43f368:	ea000014 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f36c:	ea000013 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f370:	ea000012 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f374:	ea00002d 	b	43f430 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0xfc>
  43f378:	ea000010 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f37c:	ea00002e 	b	43f43c <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x108>
  43f380:	ea00000e 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f384:	ea00002f 	b	43f448 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x114>
  43f388:	ea000030 	b	43f450 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x11c>
  43f38c:	ea000031 	b	43f458 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x124>
  43f390:	ea00000a 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f394:	ea000031 	b	43f460 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x12c>
  43f398:	ea000008 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f39c:	ea000007 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f3a0:	ea000033 	b	43f474 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x140>
  43f3a4:	ea000034 	b	43f47c <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  43f3a8:	ea000033 	b	43f47c <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x148>
  43f3ac:	ea000003 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f3b0:	ea000002 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f3b4:	ea000032 	b	43f484 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x150>
  43f3b8:	ea000000 	b	43f3c0 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>
  43f3bc:	ea000000 	b	43f3c4 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x90>
  43f3c0:	e8bd8010 	pop	{r4, pc}
  43f3c4:	ebfd2dcb 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43f3c8:	e8bd4010 	pop	{r4, lr}
  43f3cc:	eaff9555 	b	424928 <_ZN11CHudManager8pokeCashEv>
  43f3d0:	e8bd4010 	pop	{r4, lr}
  43f3d4:	ea00002e 	b	43f494 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton>
  43f3d8:	e8bd4010 	pop	{r4, lr}
  43f3dc:	ea000081 	b	43f5e8 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton>
  43f3e0:	e59f30a4 	ldr	r3, [pc, #164]	; 43f48c <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x158>
  43f3e4:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  43f3e8:	e79f3003 	ldr	r3, [pc, r3]
  43f3ec:	e5933000 	ldr	r3, [r3]
  43f3f0:	e1a00003 	mov	r0, r3
  43f3f4:	e5933000 	ldr	r3, [r3]
  43f3f8:	e1a0e00f 	mov	lr, pc
  43f3fc:	e593f108 	ldr	pc, [r3, #264]
  43f400:	e8bd8010 	pop	{r4, pc}
  43f404:	e59f3084 	ldr	r3, [pc, #132]	; 43f490 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x15c>
  43f408:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  43f40c:	e79f3003 	ldr	r3, [pc, r3]
  43f410:	e5933000 	ldr	r3, [r3]
  43f414:	e1a00003 	mov	r0, r3
  43f418:	e5933000 	ldr	r3, [r3]
  43f41c:	e1a0e00f 	mov	lr, pc
  43f420:	e593f10c 	ldr	pc, [r3, #268]
  43f424:	e8bd8010 	pop	{r4, pc}
  43f428:	e8bd4010 	pop	{r4, lr}
  43f42c:	ea000055 	b	43f588 <_ZN21DrivingControlHandler24handleSwitchWeaponSliderEPK15EvVirtualButton>
  43f430:	e3a02001 	mov	r2, #1	; 0x1
  43f434:	e8bd4010 	pop	{r4, lr}
  43f438:	ea000060 	b	43f5c0 <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  43f43c:	e3e02000 	mvn	r2, #0	; 0x0
  43f440:	e8bd4010 	pop	{r4, lr}
  43f444:	ea00005d 	b	43f5c0 <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  43f448:	e8bd4010 	pop	{r4, lr}
  43f44c:	ea000074 	b	43f624 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton>
  43f450:	e8bd4010 	pop	{r4, lr}
  43f454:	ea0000ad 	b	43f710 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>
  43f458:	e8bd4010 	pop	{r4, lr}
  43f45c:	ea0000d6 	b	43f7bc <_ZN21DrivingControlHandler17handleRadioButtonEPK15EvVirtualButton>
  43f460:	e5913008 	ldr	r3, [r1, #8]
  43f464:	e3530002 	cmp	r3, #2	; 0x2
  43f468:	18bd8010 	popne	{r4, pc}
  43f46c:	e8bd4010 	pop	{r4, lr}
  43f470:	ea00f5df 	b	47cbf4 <_ZN18SideMissionManager5startEv>
  43f474:	e8bd4010 	pop	{r4, lr}
  43f478:	ea000028 	b	43f520 <_ZN21DrivingControlHandler19handleGrenadeButtonEPK15EvVirtualButton>
  43f47c:	e8bd4010 	pop	{r4, lr}
  43f480:	ea00001d 	b	43f4fc <_ZN21DrivingControlHandler17handleNitroButtonEPK15EvVirtualButton>
  43f484:	e8bd4010 	pop	{r4, lr}
  43f488:	ea0000cc 	b	43f7c0 <_ZN21DrivingControlHandler20handleMiniSaveButtonEPK15EvVirtualButton>
  43f48c:	00a49804 	.word	0x00a49804
  43f490:	00a497e0 	.word	0x00a497e0
