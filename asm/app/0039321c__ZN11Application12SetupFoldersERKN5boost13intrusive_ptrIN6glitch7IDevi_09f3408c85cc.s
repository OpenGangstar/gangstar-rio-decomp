/* _ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE
 * Application::SetupFolders(boost::intrusive_ptr<glitch::IDevice> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15573
 * Address: 0x0039321c  Size: 0xb60
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 15573
 * Status: analysis listing
 */

0039321c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE>:
  39321c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  393220:	ed2d8b02 	vstmdb	sp!, {d8}
  393224:	e59f44fc 	ldr	r4, [pc, #1276]	; 393728 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x50c>
  393228:	e59f84fc 	ldr	r8, [pc, #1276]	; 39372c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x510>
  39322c:	e24dde41 	sub	sp, sp, #1040	; 0x410
  393230:	e08f4004 	add	r4, pc, r4
  393234:	e24dd00c 	sub	sp, sp, #12	; 0xc
  393238:	e59f04f0 	ldr	r0, [pc, #1264]	; 393730 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x514>
  39323c:	e28d9f85 	add	r9, sp, #532	; 0x214
  393240:	e794c008 	ldr	ip, [r4, r8]
  393244:	e1a02009 	mov	r2, r9
  393248:	e3a03c02 	mov	r3, #512	; 0x200
  39324c:	e1a06001 	mov	r6, r1
  393250:	e08f0000 	add	r0, pc, r0
  393254:	e3a01b02 	mov	r1, #2048	; 0x800
  393258:	e59cc000 	ldr	ip, [ip]
  39325c:	e58dc414 	str	ip, [sp, #1044]
  393260:	eb15e549 	bl	90c78c <_ZN3glf2fs11ResolvePathEPKcNS_3ios8openflagEPcj>
  393264:	e1a00009 	mov	r0, r9
  393268:	ebff788c 	bl	3714a0 <_ZN3glf11GlobalsBaseD1Ev-0xa8>
  39326c:	e59f34c0 	ldr	r3, [pc, #1216]	; 393734 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x518>
  393270:	e7943003 	ldr	r3, [r4, r3]
  393274:	e5933000 	ldr	r3, [r3]
  393278:	e1a00003 	mov	r0, r3
  39327c:	e5933000 	ldr	r3, [r3]
  393280:	e1a0e00f 	mov	lr, pc
  393284:	e593f00c 	ldr	pc, [r3, #12]
  393288:	e5963000 	ldr	r3, [r6]
  39328c:	e3530000 	cmp	r3, #0	; 0x0
  393290:	e1a05000 	mov	r5, r0
  393294:	0a000210 	beq	393adc <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x8c0>
  393298:	e593302c 	ldr	r3, [r3, #44]
  39329c:	e1a01005 	mov	r1, r5
  3932a0:	e1a00003 	mov	r0, r3
  3932a4:	e5933000 	ldr	r3, [r3]
  3932a8:	e1a0e00f 	mov	lr, pc
  3932ac:	e593f034 	ldr	pc, [r3, #52]
  3932b0:	e5963000 	ldr	r3, [r6]
  3932b4:	e3530000 	cmp	r3, #0	; 0x0
  3932b8:	0a0001d2 	beq	393a08 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x7ec>
  3932bc:	e5932008 	ldr	r2, [r3, #8]
  3932c0:	e59250b4 	ldr	r5, [r2, #180]
  3932c4:	e5152004 	ldr	r2, [r5, #-4]
  3932c8:	e3520000 	cmp	r2, #0	; 0x0
  3932cc:	0a0001db 	beq	393a40 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x824>
  3932d0:	e5921014 	ldr	r1, [r2, #20]
  3932d4:	e3530000 	cmp	r3, #0	; 0x0
  3932d8:	e592501c 	ldr	r5, [r2, #28]
  3932dc:	e0615005 	rsb	r5, r1, r5
  3932e0:	0a0001e5 	beq	393a7c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x860>
  3932e4:	e5933008 	ldr	r3, [r3, #8]
  3932e8:	e59370b4 	ldr	r7, [r3, #180]
  3932ec:	e5173004 	ldr	r3, [r7, #-4]
  3932f0:	e3530000 	cmp	r3, #0	; 0x0
  3932f4:	0a0001ee 	beq	393ab4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x898>
  3932f8:	e5932018 	ldr	r2, [r3, #24]
  3932fc:	e593a020 	ldr	sl, [r3, #32]
  393300:	e59f3430 	ldr	r3, [pc, #1072]	; 393738 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x51c>
  393304:	e062a00a 	rsb	sl, r2, sl
  393308:	e155000a 	cmp	r5, sl
  39330c:	e7943003 	ldr	r3, [r4, r3]
  393310:	e583a000 	str	sl, [r3]
  393314:	b1a03005 	movlt	r3, r5
  393318:	b1a0500a 	movlt	r5, sl
  39331c:	b1a0a003 	movlt	sl, r3
  393320:	e1a00005 	mov	r0, r5
  393324:	e1a0100a 	mov	r1, sl
  393328:	ebffb880 	bl	381530 <__aeabi_idiv>
  39332c:	e30035a3 	movw	r3, #1443	; 0x5a3
  393330:	e1550003 	cmp	r5, r3
  393334:	ee070a90 	fmsr	s15, r0
  393338:	eeb88ae7 	fsitos	s16, s15
  39333c:	0a000057 	beq	3934a0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x284>
  393340:	da00002c 	ble	3933f8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1dc>
  393344:	e30038c6 	movw	r3, #2246	; 0x8c6
  393348:	e1550003 	cmp	r5, r3
  39334c:	0a000008 	beq	393374 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x158>
  393350:	da00003f 	ble	393454 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x238>
  393354:	e3550ea7 	cmp	r5, #2672	; 0xa70
  393358:	0a000005 	beq	393374 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x158>
  39335c:	da000212 	ble	393bac <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x990>
  393360:	e3003a76 	movw	r3, #2678	; 0xa76
  393364:	e1550003 	cmp	r5, r3
  393368:	0a000001 	beq	393374 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x158>
  39336c:	e3550d2d 	cmp	r5, #2880	; 0xb40
  393370:	1a00002b 	bne	393424 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x208>
  393374:	eb06cf00 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  393378:	e59f13bc 	ldr	r1, [pc, #956]	; 39373c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x520>
  39337c:	e08f1001 	add	r1, pc, r1
  393380:	ebff77dd 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  393384:	e3500000 	cmp	r0, #0	; 0x0
  393388:	0a00024e 	beq	393cc8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xaac>
  39338c:	e59f73ac 	ldr	r7, [pc, #940]	; 393740 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x524>
  393390:	e08f7007 	add	r7, pc, r7
  393394:	e3550d1e 	cmp	r5, #1920	; 0x780
  393398:	0a000005 	beq	3933b4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x198>
  39339c:	eb06cef6 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3933a0:	e59f139c 	ldr	r1, [pc, #924]	; 393744 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x528>
  3933a4:	e08f1001 	add	r1, pc, r1
  3933a8:	ebff77d3 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3933ac:	e3500000 	cmp	r0, #0	; 0x0
  3933b0:	0a00025d 	beq	393d2c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb10>
  3933b4:	e59f738c 	ldr	r7, [pc, #908]	; 393748 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x52c>
  3933b8:	e08f7007 	add	r7, pc, r7
  3933bc:	eb06ceee 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3933c0:	e59f1384 	ldr	r1, [pc, #900]	; 39374c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x530>
  3933c4:	e08f1001 	add	r1, pc, r1
  3933c8:	ebff77cb 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3933cc:	e3500000 	cmp	r0, #0	; 0x0
  3933d0:	0a00023f 	beq	393cd4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xab8>
  3933d4:	eddf7ad1 	flds	s15, [pc, #836]
  3933d8:	eeb48ae7 	fcmpes	s16, s15
  3933dc:	e59f736c 	ldr	r7, [pc, #876]	; 393750 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x534>
  3933e0:	e08f7007 	add	r7, pc, r7
  3933e4:	eef1fa10 	fmstat
  3933e8:	b3a03000 	movlt	r3, #0	; 0x0
  3933ec:	a3a03001 	movge	r3, #1	; 0x1
  3933f0:	e58d300c 	str	r3, [sp, #12]
  3933f4:	ea00003b 	b	3934e8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2cc>
  3933f8:	e3550e32 	cmp	r5, #800	; 0x320
  3933fc:	0a0001c0 	beq	393b04 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x8e8>
  393400:	da00001c 	ble	393478 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x25c>
  393404:	e3550b01 	cmp	r5, #1024	; 0x400
  393408:	0a00002c 	beq	3934c0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2a4>
  39340c:	ca0001d4 	bgt	393b64 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x948>
  393410:	e3003356 	movw	r3, #854	; 0x356
  393414:	e1550003 	cmp	r5, r3
  393418:	0a000209 	beq	393c44 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa28>
  39341c:	e3550d0f 	cmp	r5, #960	; 0x3c0
  393420:	0a0001fb 	beq	393c14 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x9f8>
  393424:	e3003701 	movw	r3, #1793	; 0x701
  393428:	e1550003 	cmp	r5, r3
  39342c:	da000210 	ble	393c74 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa58>
  393430:	eddf7aba 	flds	s15, [pc, #744]
  393434:	eeb48ae7 	fcmpes	s16, s15
  393438:	eef1fa10 	fmstat
  39343c:	ba00020c 	blt	393c74 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa58>
  393440:	e59f730c 	ldr	r7, [pc, #780]	; 393754 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x538>
  393444:	e3a03001 	mov	r3, #1	; 0x1
  393448:	e58d300c 	str	r3, [sp, #12]
  39344c:	e08f7007 	add	r7, pc, r7
  393450:	ea000024 	b	3934e8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2cc>
  393454:	e3550d1e 	cmp	r5, #1920	; 0x780
  393458:	0affffc5 	beq	393374 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x158>
  39345c:	da0001d7 	ble	393bc0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x9a4>
  393460:	e3550b02 	cmp	r5, #2048	; 0x800
  393464:	0a0001d9 	beq	393bd0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x9b4>
  393468:	e30038ac 	movw	r3, #2220	; 0x8ac
  39346c:	e1550003 	cmp	r5, r3
  393470:	1affffeb 	bne	393424 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x208>
  393474:	eaffffbe 	b	393374 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x158>
  393478:	e3550e19 	cmp	r5, #400	; 0x190
  39347c:	0a0001af 	beq	393b40 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x924>
  393480:	da0001c4 	ble	393b98 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x97c>
  393484:	e3550e1b 	cmp	r5, #432	; 0x1b0
  393488:	0a0001f6 	beq	393c68 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa4c>
  39348c:	e3550e1e 	cmp	r5, #480	; 0x1e0
  393490:	1affffe3 	bne	393424 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x208>
  393494:	e59f72bc 	ldr	r7, [pc, #700]	; 393758 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x53c>
  393498:	e08f7007 	add	r7, pc, r7
  39349c:	ea0001a9 	b	393b48 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x92c>
  3934a0:	e59f3374 	ldr	r3, [pc, #884]	; 39381c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x600>
  3934a4:	eddf7a9e 	flds	s15, [pc, #632]
  3934a8:	e59f2374 	ldr	r2, [pc, #884]	; 393824 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x608>
  3934ac:	e7943003 	ldr	r3, [r4, r3]
  3934b0:	e7942002 	ldr	r2, [r4, r2]
  3934b4:	edc27a00 	fsts	s15, [r2]
  3934b8:	e3a02001 	mov	r2, #1	; 0x1
  3934bc:	e5c32000 	strb	r2, [r3]
  3934c0:	e35a0f8a 	cmp	sl, #552	; 0x228
  3934c4:	0a0001f3 	beq	393c98 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa7c>
  3934c8:	eddf7a94 	flds	s15, [pc, #592]
  3934cc:	e59f7288 	ldr	r7, [pc, #648]	; 39375c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x540>
  3934d0:	eeb48ae7 	fcmpes	s16, s15
  3934d4:	e08f7007 	add	r7, pc, r7
  3934d8:	eef1fa10 	fmstat
  3934dc:	b3a03000 	movlt	r3, #0	; 0x0
  3934e0:	a3a03001 	movge	r3, #1	; 0x1
  3934e4:	e58d300c 	str	r3, [sp, #12]
  3934e8:	e3002356 	movw	r2, #854	; 0x356
  3934ec:	e1550002 	cmp	r5, r2
  3934f0:	d3a03000 	movle	r3, #0	; 0x0
  3934f4:	c3a03001 	movgt	r3, #1	; 0x1
  3934f8:	e35a0f87 	cmp	sl, #540	; 0x21c
  3934fc:	13a03000 	movne	r3, #0	; 0x0
  393500:	e3530000 	cmp	r3, #0	; 0x0
  393504:	0a000002 	beq	393514 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2f8>
  393508:	e3550d0f 	cmp	r5, #960	; 0x3c0
  39350c:	b59f724c 	ldrlt	r7, [pc, #588]	; 393760 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x544>
  393510:	b08f7007 	addlt	r7, pc, r7
  393514:	e59f0248 	ldr	r0, [pc, #584]	; 393764 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x548>
  393518:	e1a01005 	mov	r1, r5
  39351c:	e1a0200a 	mov	r2, sl
  393520:	e08f0000 	add	r0, pc, r0
  393524:	eb15c677 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  393528:	e59f0238 	ldr	r0, [pc, #568]	; 393768 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x54c>
  39352c:	e1a01007 	mov	r1, r7
  393530:	e08f0000 	add	r0, pc, r0
  393534:	eb15c673 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  393538:	e5963000 	ldr	r3, [r6]
  39353c:	e3530000 	cmp	r3, #0	; 0x0
  393540:	0a000126 	beq	3939e0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x7c4>
  393544:	e593a02c 	ldr	sl, [r3, #44]
  393548:	eb0394f9 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  39354c:	e59f3218 	ldr	r3, [pc, #536]	; 39376c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x550>
  393550:	e7943003 	ldr	r3, [r4, r3]
  393554:	e59020d0 	ldr	r2, [r0, #208]
  393558:	e5832000 	str	r2, [r3]
  39355c:	eb0394f4 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  393560:	e59030d0 	ldr	r3, [r0, #208]
  393564:	e3530003 	cmp	r3, #3	; 0x3
  393568:	908ff103 	addls	pc, pc, r3, lsl #2
  39356c:	ea0000f5 	b	393948 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x72c>
  393570:	ea0000cd 	b	3938ac <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x690>
  393574:	ea0000ac 	b	39382c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x610>
  393578:	ea000055 	b	3936d4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x4b8>
  39357c:	eaffffff 	b	393580 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x364>
  393580:	e59f01e8 	ldr	r0, [pc, #488]	; 393770 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x554>
  393584:	e3075acc 	movw	r5, #31436	; 0x7acc
  393588:	e3405001 	movt	r5, #1	; 0x1
  39358c:	e08f0000 	add	r0, pc, r0
  393590:	eb06d13d 	bl	547a8c <_Z26getAndroidObbPatchFileNamePKc>
  393594:	e1a06000 	mov	r6, r0
  393598:	e59f01d4 	ldr	r0, [pc, #468]	; 393774 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x558>
  39359c:	e08f0000 	add	r0, pc, r0
  3935a0:	eb06d0ff 	bl	5479a4 <_Z21getAndroidObbFileNamePKc>
  3935a4:	e1a01006 	mov	r1, r6
  3935a8:	e3a02001 	mov	r2, #1	; 0x1
  3935ac:	e3a03000 	mov	r3, #0	; 0x0
  3935b0:	e1a0b000 	mov	fp, r0
  3935b4:	e59f01ec 	ldr	r0, [pc, #492]	; 3937a8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x58c>
  3935b8:	e7946000 	ldr	r6, [r4, r0]
  3935bc:	e5960000 	ldr	r0, [r6]
  3935c0:	e790c005 	ldr	ip, [r0, r5]
  3935c4:	e1a0000c 	mov	r0, ip
  3935c8:	e59cc000 	ldr	ip, [ip]
  3935cc:	e1a0e00f 	mov	lr, pc
  3935d0:	e59cf07c 	ldr	pc, [ip, #124]
  3935d4:	e5960000 	ldr	r0, [r6]
  3935d8:	e1a0100b 	mov	r1, fp
  3935dc:	e3a02001 	mov	r2, #1	; 0x1
  3935e0:	e3a03000 	mov	r3, #0	; 0x0
  3935e4:	e59f618c 	ldr	r6, [pc, #396]	; 393778 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x55c>
  3935e8:	e790c005 	ldr	ip, [r0, r5]
  3935ec:	e08f6006 	add	r6, pc, r6
  3935f0:	e1a0000c 	mov	r0, ip
  3935f4:	e59cc000 	ldr	ip, [ip]
  3935f8:	e1a0e00f 	mov	lr, pc
  3935fc:	e59cf07c 	ldr	pc, [ip, #124]
  393600:	e59f5174 	ldr	r5, [pc, #372]	; 39377c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x560>
  393604:	e08f5005 	add	r5, pc, r5
  393608:	e1a00005 	mov	r0, r5
  39360c:	eb008ebc 	bl	3b7104 <_Z16LoadPerfProfilesPKc>
  393610:	e3500000 	cmp	r0, #0	; 0x0
  393614:	0a0000cd 	beq	393950 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x734>
  393618:	e3e00000 	mvn	r0, #0	; 0x0
  39361c:	eb008a6b 	bl	3b5fd0 <_Z17ChoosePerfProfilei>
  393620:	e59fc158 	ldr	ip, [pc, #344]	; 393780 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x564>
  393624:	e1a02006 	mov	r2, r6
  393628:	e3a01000 	mov	r1, #0	; 0x0
  39362c:	e1a03007 	mov	r3, r7
  393630:	e1a0000a 	mov	r0, sl
  393634:	e794500c 	ldr	r5, [r4, ip]
  393638:	e595c000 	ldr	ip, [r5]
  39363c:	e5dcc10b 	ldrb	ip, [ip, #267]
  393640:	e58dc000 	str	ip, [sp]
  393644:	ebfff683 	bl	391058 <_ZN20CCustomLowResFactory20getIndexBufferConfigERKN6glitch7collada16CColladaDatabaseEPNS1_9SGeometryE+0x18>
  393648:	e5952000 	ldr	r2, [r5]
  39364c:	e1a03007 	mov	r3, r7
  393650:	e5d2c10b 	ldrb	ip, [r2, #267]
  393654:	e59f2128 	ldr	r2, [pc, #296]	; 393784 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x568>
  393658:	e08f2002 	add	r2, pc, r2
  39365c:	e58dc000 	str	ip, [sp]
  393660:	e1a01000 	mov	r1, r0
  393664:	e1a0000a 	mov	r0, sl
  393668:	ebfff67a 	bl	391058 <_ZN20CCustomLowResFactory20getIndexBufferConfigERKN6glitch7collada16CColladaDatabaseEPNS1_9SGeometryE+0x18>
  39366c:	e5953000 	ldr	r3, [r5]
  393670:	e5d33110 	ldrb	r3, [r3, #272]
  393674:	e3530000 	cmp	r3, #0	; 0x0
  393678:	0a000004 	beq	393690 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x474>
  39367c:	e59f3104 	ldr	r3, [pc, #260]	; 393788 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x56c>
  393680:	e7943003 	ldr	r3, [r4, r3]
  393684:	e5d33000 	ldrb	r3, [r3]
  393688:	e3530000 	cmp	r3, #0	; 0x0
  39368c:	1a0000d0 	bne	3939d4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x7b8>
  393690:	e59d300c 	ldr	r3, [sp, #12]
  393694:	e3530000 	cmp	r3, #0	; 0x0
  393698:	0a000004 	beq	3936b0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x494>
  39369c:	e59f30e8 	ldr	r3, [pc, #232]	; 39378c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x570>
  3936a0:	e3a02001 	mov	r2, #1	; 0x1
  3936a4:	e7943003 	ldr	r3, [r4, r3]
  3936a8:	e5c32000 	strb	r2, [r3]
  3936ac:	eb08923f 	bl	5b7fb0 <_Z25LoadRescaleForIPhone5Datav>
  3936b0:	e7943008 	ldr	r3, [r4, r8]
  3936b4:	e59d2414 	ldr	r2, [sp, #1044]
  3936b8:	e5933000 	ldr	r3, [r3]
  3936bc:	e1520003 	cmp	r2, r3
  3936c0:	1a0001a0 	bne	393d48 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb2c>
  3936c4:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3936c8:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3936cc:	ecbd8b02 	vldmia	sp!, {d8}
  3936d0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3936d4:	e59f00b4 	ldr	r0, [pc, #180]	; 393790 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x574>
  3936d8:	e59f60b4 	ldr	r6, [pc, #180]	; 393794 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x578>
  3936dc:	e08f0000 	add	r0, pc, r0
  3936e0:	eb06d0af 	bl	5479a4 <_Z21getAndroidObbFileNamePKc>
  3936e4:	e307cacc 	movw	ip, #31436	; 0x7acc
  3936e8:	e340c001 	movt	ip, #1	; 0x1
  3936ec:	e3a02001 	mov	r2, #1	; 0x1
  3936f0:	e3a03000 	mov	r3, #0	; 0x0
  3936f4:	e08f6006 	add	r6, pc, r6
  3936f8:	e1a01000 	mov	r1, r0
  3936fc:	e59f00a4 	ldr	r0, [pc, #164]	; 3937a8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x58c>
  393700:	e7940000 	ldr	r0, [r4, r0]
  393704:	e5900000 	ldr	r0, [r0]
  393708:	e790c00c 	ldr	ip, [r0, ip]
  39370c:	e1a0000c 	mov	r0, ip
  393710:	e59cc000 	ldr	ip, [ip]
  393714:	e1a0e00f 	mov	lr, pc
  393718:	e59cf07c 	ldr	pc, [ip, #124]
  39371c:	eaffffb7 	b	393600 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x3e4>
  393720:	3feccccd 	.word	0x3feccccd
  393724:	3fb47ae1 	.word	0x3fb47ae1
  393728:	00af2274 	.word	0x00af2274
  39372c:	00004038 	.word	0x00004038
  393730:	009d1a78 	.word	0x009d1a78
  393734:	00000dcc 	.word	0x00000dcc
  393738:	000031a8 	.word	0x000031a8
  39373c:	008fca24 	.word	0x008fca24
  393740:	00996ddc 	.word	0x00996ddc
  393744:	00996dd8 	.word	0x00996dd8
  393748:	00996dd8 	.word	0x00996dd8
  39374c:	00996dd8 	.word	0x00996dd8
  393750:	00996d94 	.word	0x00996d94
  393754:	00996d28 	.word	0x00996d28
  393758:	00996d54 	.word	0x00996d54
  39375c:	00996c98 	.word	0x00996c98
  393760:	00996cac 	.word	0x00996cac
  393764:	00996cdc 	.word	0x00996cdc
  393768:	00996ce8 	.word	0x00996ce8
  39376c:	0000062c 	.word	0x0000062c
  393770:	00996d1c 	.word	0x00996d1c
  393774:	00996cec 	.word	0x00996cec
  393778:	00996cb0 	.word	0x00996cb0
  39377c:	00996cbc 	.word	0x00996cbc
  393780:	000019f8 	.word	0x000019f8
  393784:	00996c90 	.word	0x00996c90
  393788:	00000ff0 	.word	0x00000ff0
  39378c:	00000794 	.word	0x00000794
  393790:	00996bac 	.word	0x00996bac
  393794:	00996ba8 	.word	0x00996ba8
  393798:	00996a30 	.word	0x00996a30
  39379c:	009969e4 	.word	0x009969e4
  3937a0:	009969e8 	.word	0x009969e8
  3937a4:	00996974 	.word	0x00996974
  3937a8:	000047e0 	.word	0x000047e0
  3937ac:	00996940 	.word	0x00996940
  3937b0:	00996924 	.word	0x00996924
  3937b4:	00996920 	.word	0x00996920
  3937b8:	009d1368 	.word	0x009d1368
  3937bc:	008fc9c0 	.word	0x008fc9c0
  3937c0:	009963a4 	.word	0x009963a4
  3937c4:	009a29b4 	.word	0x009a29b4
  3937c8:	009963d8 	.word	0x009963d8
  3937cc:	0099637c 	.word	0x0099637c
  3937d0:	009a298c 	.word	0x009a298c
  3937d4:	009963b0 	.word	0x009963b0
  3937d8:	00996344 	.word	0x00996344
  3937dc:	009a2774 	.word	0x009a2774
  3937e0:	00996378 	.word	0x00996378
  3937e4:	00996308 	.word	0x00996308
  3937e8:	009a2918 	.word	0x009a2918
  3937ec:	0099633c 	.word	0x0099633c
  3937f0:	009962d0 	.word	0x009962d0
  3937f4:	009a2700 	.word	0x009a2700
  3937f8:	00996304 	.word	0x00996304
  3937fc:	009962a8 	.word	0x009962a8
  393800:	009a28b8 	.word	0x009a28b8
  393804:	009962dc 	.word	0x009962dc
  393808:	009966c0 	.word	0x009966c0
  39380c:	0099668c 	.word	0x0099668c
  393810:	009965fc 	.word	0x009965fc
  393814:	009965e0 	.word	0x009965e0
  393818:	00996590 	.word	0x00996590
  39381c:	000037e0 	.word	0x000037e0
  393820:	00996578 	.word	0x00996578
  393824:	000010bc 	.word	0x000010bc
  393828:	3feccccd 	.word	0x3feccccd
  39382c:	e51f009c 	ldr	r0, [pc, #-156]	; 393798 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x57c>
  393830:	e3075acc 	movw	r5, #31436	; 0x7acc
  393834:	e3405001 	movt	r5, #1	; 0x1
  393838:	e08f0000 	add	r0, pc, r0
  39383c:	eb06d058 	bl	5479a4 <_Z21getAndroidObbFileNamePKc>
  393840:	e1a0b000 	mov	fp, r0
  393844:	e51f00b0 	ldr	r0, [pc, #-176]	; 39379c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x580>
  393848:	e08f0000 	add	r0, pc, r0
  39384c:	eb06d08e 	bl	547a8c <_Z26getAndroidObbPatchFileNamePKc>
  393850:	e3a02001 	mov	r2, #1	; 0x1
  393854:	e3a03000 	mov	r3, #0	; 0x0
  393858:	e1a01000 	mov	r1, r0
  39385c:	e51f00bc 	ldr	r0, [pc, #-188]	; 3937a8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x58c>
  393860:	e7946000 	ldr	r6, [r4, r0]
  393864:	e5960000 	ldr	r0, [r6]
  393868:	e790c005 	ldr	ip, [r0, r5]
  39386c:	e1a0000c 	mov	r0, ip
  393870:	e59cc000 	ldr	ip, [ip]
  393874:	e1a0e00f 	mov	lr, pc
  393878:	e59cf07c 	ldr	pc, [ip, #124]
  39387c:	e5960000 	ldr	r0, [r6]
  393880:	e51f60e8 	ldr	r6, [pc, #-232]	; 3937a0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x584>
  393884:	e1a0100b 	mov	r1, fp
  393888:	e3a02001 	mov	r2, #1	; 0x1
  39388c:	e3a03000 	mov	r3, #0	; 0x0
  393890:	e790c005 	ldr	ip, [r0, r5]
  393894:	e08f6006 	add	r6, pc, r6
  393898:	e1a0000c 	mov	r0, ip
  39389c:	e59cc000 	ldr	ip, [ip]
  3938a0:	e1a0e00f 	mov	lr, pc
  3938a4:	e59cf07c 	ldr	pc, [ip, #124]
  3938a8:	eaffff54 	b	393600 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x3e4>
  3938ac:	e51f0110 	ldr	r0, [pc, #-272]	; 3937a4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x588>
  3938b0:	e3076acc 	movw	r6, #31436	; 0x7acc
  3938b4:	e3406001 	movt	r6, #1	; 0x1
  3938b8:	e08f0000 	add	r0, pc, r0
  3938bc:	eb06d072 	bl	547a8c <_Z26getAndroidObbPatchFileNamePKc>
  3938c0:	e3a02001 	mov	r2, #1	; 0x1
  3938c4:	e3a03000 	mov	r3, #0	; 0x0
  3938c8:	e1a01000 	mov	r1, r0
  3938cc:	e51f012c 	ldr	r0, [pc, #-300]	; 3937a8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x58c>
  3938d0:	e7945000 	ldr	r5, [r4, r0]
  3938d4:	e5950000 	ldr	r0, [r5]
  3938d8:	e790c006 	ldr	ip, [r0, r6]
  3938dc:	e1a0000c 	mov	r0, ip
  3938e0:	e59cc000 	ldr	ip, [ip]
  3938e4:	e1a0e00f 	mov	lr, pc
  3938e8:	e59cf07c 	ldr	pc, [ip, #124]
  3938ec:	e5951000 	ldr	r1, [r5]
  3938f0:	e3a02001 	mov	r2, #1	; 0x1
  3938f4:	e3a03000 	mov	r3, #0	; 0x0
  3938f8:	e791c006 	ldr	ip, [r1, r6]
  3938fc:	e51f1158 	ldr	r1, [pc, #-344]	; 3937ac <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x590>
  393900:	e1a0000c 	mov	r0, ip
  393904:	e08f1001 	add	r1, pc, r1
  393908:	e59cc000 	ldr	ip, [ip]
  39390c:	e1a0e00f 	mov	lr, pc
  393910:	e59cf07c 	ldr	pc, [ip, #124]
  393914:	e5951000 	ldr	r1, [r5]
  393918:	e3a02001 	mov	r2, #1	; 0x1
  39391c:	e3a03000 	mov	r3, #0	; 0x0
  393920:	e791c006 	ldr	ip, [r1, r6]
  393924:	e51f117c 	ldr	r1, [pc, #-380]	; 3937b0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x594>
  393928:	e51f617c 	ldr	r6, [pc, #-380]	; 3937b4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x598>
  39392c:	e1a0000c 	mov	r0, ip
  393930:	e08f1001 	add	r1, pc, r1
  393934:	e59cc000 	ldr	ip, [ip]
  393938:	e1a0e00f 	mov	lr, pc
  39393c:	e59cf07c 	ldr	pc, [ip, #124]
  393940:	e08f6006 	add	r6, pc, r6
  393944:	eaffff2d 	b	393600 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x3e4>
  393948:	e3a06000 	mov	r6, #0	; 0x0
  39394c:	eaffff2b 	b	393600 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x3e4>
  393950:	e28db018 	add	fp, sp, #24	; 0x18
  393954:	e51f31a4 	ldr	r3, [pc, #-420]	; 3937b8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x59c>
  393958:	e24bb004 	sub	fp, fp, #4	; 0x4
  39395c:	e3a01c02 	mov	r1, #512	; 0x200
  393960:	e08f3003 	add	r3, pc, r3
  393964:	e3a02002 	mov	r2, #2	; 0x2
  393968:	e1a0000b 	mov	r0, fp
  39396c:	e58d5000 	str	r5, [sp]
  393970:	eb15e150 	bl	90beb8 <_ZN3glf9VJoinPathEPcjjz>
  393974:	e1a0000b 	mov	r0, fp
  393978:	eb008de1 	bl	3b7104 <_Z16LoadPerfProfilesPKc>
  39397c:	e3500000 	cmp	r0, #0	; 0x0
  393980:	1affff24 	bne	393618 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x3fc>
  393984:	e1a03009 	mov	r3, r9
  393988:	e3a01c02 	mov	r1, #512	; 0x200
  39398c:	e3a02002 	mov	r2, #2	; 0x2
  393990:	e1a0000b 	mov	r0, fp
  393994:	e58d5000 	str	r5, [sp]
  393998:	eb15e146 	bl	90beb8 <_ZN3glf9VJoinPathEPcjjz>
  39399c:	e1a0000b 	mov	r0, fp
  3939a0:	eb008dd7 	bl	3b7104 <_Z16LoadPerfProfilesPKc>
  3939a4:	e3500000 	cmp	r0, #0	; 0x0
  3939a8:	1affff1a 	bne	393618 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x3fc>
  3939ac:	e51f31f8 	ldr	r3, [pc, #-504]	; 3937bc <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5a0>
  3939b0:	e1a0000b 	mov	r0, fp
  3939b4:	e3a01c02 	mov	r1, #512	; 0x200
  3939b8:	e3a02002 	mov	r2, #2	; 0x2
  3939bc:	e08f3003 	add	r3, pc, r3
  3939c0:	e58d5000 	str	r5, [sp]
  3939c4:	eb15e13b 	bl	90beb8 <_ZN3glf9VJoinPathEPcjjz>
  3939c8:	e1a0000b 	mov	r0, fp
  3939cc:	eb008dcc 	bl	3b7104 <_Z16LoadPerfProfilesPKc>
  3939d0:	eaffff10 	b	393618 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x3fc>
  3939d4:	e1a0000a 	mov	r0, sl
  3939d8:	eb034dde 	bl	467158 <_Z18AddZipFileArchivesPN6glitch2io11IFileSystemE>
  3939dc:	eaffff2b 	b	393690 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x474>
  3939e0:	e51f0228 	ldr	r0, [pc, #-552]	; 3937c0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5a4>
  3939e4:	e3a010a6 	mov	r1, #166	; 0xa6
  3939e8:	e51f222c 	ldr	r2, [pc, #-556]	; 3937c4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5a8>
  3939ec:	e51f322c 	ldr	r3, [pc, #-556]	; 3937c8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5ac>
  3939f0:	e08f0000 	add	r0, pc, r0
  3939f4:	e08f2002 	add	r2, pc, r2
  3939f8:	e08f3003 	add	r3, pc, r3
  3939fc:	ebff765f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  393a00:	e5963000 	ldr	r3, [r6]
  393a04:	eafffece 	b	393544 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x328>
  393a08:	e51f0244 	ldr	r0, [pc, #-580]	; 3937cc <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5b0>
  393a0c:	e3a010a6 	mov	r1, #166	; 0xa6
  393a10:	e51f2248 	ldr	r2, [pc, #-584]	; 3937d0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5b4>
  393a14:	e51f3248 	ldr	r3, [pc, #-584]	; 3937d4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5b8>
  393a18:	e08f0000 	add	r0, pc, r0
  393a1c:	e08f2002 	add	r2, pc, r2
  393a20:	e08f3003 	add	r3, pc, r3
  393a24:	ebff7655 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  393a28:	e5963000 	ldr	r3, [r6]
  393a2c:	e5932008 	ldr	r2, [r3, #8]
  393a30:	e59250b4 	ldr	r5, [r2, #180]
  393a34:	e5152004 	ldr	r2, [r5, #-4]
  393a38:	e3520000 	cmp	r2, #0	; 0x0
  393a3c:	1afffe23 	bne	3932d0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb4>
  393a40:	e51f0270 	ldr	r0, [pc, #-624]	; 3937d8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5bc>
  393a44:	e3a010a6 	mov	r1, #166	; 0xa6
  393a48:	e51f2274 	ldr	r2, [pc, #-628]	; 3937dc <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5c0>
  393a4c:	e51f3274 	ldr	r3, [pc, #-628]	; 3937e0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5c4>
  393a50:	e08f0000 	add	r0, pc, r0
  393a54:	e08f2002 	add	r2, pc, r2
  393a58:	e08f3003 	add	r3, pc, r3
  393a5c:	ebff7647 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  393a60:	e5152004 	ldr	r2, [r5, #-4]
  393a64:	e5963000 	ldr	r3, [r6]
  393a68:	e5921014 	ldr	r1, [r2, #20]
  393a6c:	e3530000 	cmp	r3, #0	; 0x0
  393a70:	e592501c 	ldr	r5, [r2, #28]
  393a74:	e0615005 	rsb	r5, r1, r5
  393a78:	1afffe19 	bne	3932e4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xc8>
  393a7c:	e51f02a0 	ldr	r0, [pc, #-672]	; 3937e4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5c8>
  393a80:	e3a010a6 	mov	r1, #166	; 0xa6
  393a84:	e51f22a4 	ldr	r2, [pc, #-676]	; 3937e8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5cc>
  393a88:	e51f32a4 	ldr	r3, [pc, #-676]	; 3937ec <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5d0>
  393a8c:	e08f0000 	add	r0, pc, r0
  393a90:	e08f2002 	add	r2, pc, r2
  393a94:	e08f3003 	add	r3, pc, r3
  393a98:	ebff7638 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  393a9c:	e5963000 	ldr	r3, [r6]
  393aa0:	e5933008 	ldr	r3, [r3, #8]
  393aa4:	e59370b4 	ldr	r7, [r3, #180]
  393aa8:	e5173004 	ldr	r3, [r7, #-4]
  393aac:	e3530000 	cmp	r3, #0	; 0x0
  393ab0:	1afffe10 	bne	3932f8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xdc>
  393ab4:	e51f02cc 	ldr	r0, [pc, #-716]	; 3937f0 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5d4>
  393ab8:	e3a010a6 	mov	r1, #166	; 0xa6
  393abc:	e51f22d0 	ldr	r2, [pc, #-720]	; 3937f4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5d8>
  393ac0:	e51f32d0 	ldr	r3, [pc, #-720]	; 3937f8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5dc>
  393ac4:	e08f0000 	add	r0, pc, r0
  393ac8:	e08f2002 	add	r2, pc, r2
  393acc:	e08f3003 	add	r3, pc, r3
  393ad0:	ebff762a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  393ad4:	e5173004 	ldr	r3, [r7, #-4]
  393ad8:	eafffe06 	b	3932f8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xdc>
  393adc:	e51f02e8 	ldr	r0, [pc, #-744]	; 3937fc <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5e0>
  393ae0:	e3a010a6 	mov	r1, #166	; 0xa6
  393ae4:	e51f22ec 	ldr	r2, [pc, #-748]	; 393800 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5e4>
  393ae8:	e51f32ec 	ldr	r3, [pc, #-748]	; 393804 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5e8>
  393aec:	e08f0000 	add	r0, pc, r0
  393af0:	e08f2002 	add	r2, pc, r2
  393af4:	e08f3003 	add	r3, pc, r3
  393af8:	ebff7620 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  393afc:	e5963000 	ldr	r3, [r6]
  393b00:	eafffde4 	b	393298 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x7c>
  393b04:	eb06cd1c 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  393b08:	e51f1308 	ldr	r1, [pc, #-776]	; 393808 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5ec>
  393b0c:	e08f1001 	add	r1, pc, r1
  393b10:	ebff75f9 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  393b14:	e3500000 	cmp	r0, #0	; 0x0
  393b18:	0a00007a 	beq	393d08 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xaec>
  393b1c:	ed5f7abf 	flds	s15, [pc, #-764]
  393b20:	eeb48ae7 	fcmpes	s16, s15
  393b24:	e51f7320 	ldr	r7, [pc, #-800]	; 39380c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5f0>
  393b28:	e08f7007 	add	r7, pc, r7
  393b2c:	eef1fa10 	fmstat
  393b30:	b3a03000 	movlt	r3, #0	; 0x0
  393b34:	a3a03001 	movge	r3, #1	; 0x1
  393b38:	e58d300c 	str	r3, [sp, #12]
  393b3c:	eafffe74 	b	393514 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2f8>
  393b40:	e51f7338 	ldr	r7, [pc, #-824]	; 393810 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5f4>
  393b44:	e08f7007 	add	r7, pc, r7
  393b48:	ed5f7aca 	flds	s15, [pc, #-808]
  393b4c:	eeb48ae7 	fcmpes	s16, s15
  393b50:	eef1fa10 	fmstat
  393b54:	b3a03000 	movlt	r3, #0	; 0x0
  393b58:	a3a03001 	movge	r3, #1	; 0x1
  393b5c:	e58d300c 	str	r3, [sp, #12]
  393b60:	eafffe6b 	b	393514 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2f8>
  393b64:	e3550e47 	cmp	r5, #1136	; 0x470
  393b68:	0a000029 	beq	393c14 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x9f8>
  393b6c:	e3550c05 	cmp	r5, #1280	; 0x500
  393b70:	1afffe2b 	bne	393424 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x208>
  393b74:	ed5f7ad5 	flds	s15, [pc, #-852]
  393b78:	eeb48ae7 	fcmpes	s16, s15
  393b7c:	e51f7370 	ldr	r7, [pc, #-880]	; 393814 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5f8>
  393b80:	e08f7007 	add	r7, pc, r7
  393b84:	eef1fa10 	fmstat
  393b88:	b3a03000 	movlt	r3, #0	; 0x0
  393b8c:	a3a03001 	movge	r3, #1	; 0x1
  393b90:	e58d300c 	str	r3, [sp, #12]
  393b94:	eafffe53 	b	3934e8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2cc>
  393b98:	e3550d05 	cmp	r5, #320	; 0x140
  393b9c:	1afffe20 	bne	393424 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x208>
  393ba0:	e51f7390 	ldr	r7, [pc, #-912]	; 393818 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5fc>
  393ba4:	e08f7007 	add	r7, pc, r7
  393ba8:	eaffffe6 	b	393b48 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x92c>
  393bac:	e3550e96 	cmp	r5, #2400	; 0x960
  393bb0:	0afffdef 	beq	393374 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x158>
  393bb4:	e3550c0a 	cmp	r5, #2560	; 0xa00
  393bb8:	1afffe19 	bne	393424 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x208>
  393bbc:	eafffdec 	b	393374 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x158>
  393bc0:	e3003702 	movw	r3, #1794	; 0x702
  393bc4:	e1550003 	cmp	r5, r3
  393bc8:	1afffe15 	bne	393424 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x208>
  393bcc:	eafffde8 	b	393374 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x158>
  393bd0:	ed5f7aec 	flds	s15, [pc, #-944]
  393bd4:	eeb48ae7 	fcmpes	s16, s15
  393bd8:	e51f33c4 	ldr	r3, [pc, #-964]	; 39381c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x600>
  393bdc:	e3a01001 	mov	r1, #1	; 0x1
  393be0:	e51f73c8 	ldr	r7, [pc, #-968]	; 393820 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x604>
  393be4:	eef07a00 	fconsts	s15, #0
  393be8:	e7942003 	ldr	r2, [r4, r3]
  393bec:	e51f33d0 	ldr	r3, [pc, #-976]	; 393824 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x608>
  393bf0:	eef1fa10 	fmstat
  393bf4:	e08f7007 	add	r7, pc, r7
  393bf8:	e5c21000 	strb	r1, [r2]
  393bfc:	e7943003 	ldr	r3, [r4, r3]
  393c00:	edc37a00 	fsts	s15, [r3]
  393c04:	b3a03000 	movlt	r3, #0	; 0x0
  393c08:	a3a03001 	movge	r3, #1	; 0x1
  393c0c:	e58d300c 	str	r3, [sp, #12]
  393c10:	eafffe34 	b	3934e8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2cc>
  393c14:	e3003225 	movw	r3, #549	; 0x225
  393c18:	e15a0003 	cmp	sl, r3
  393c1c:	da000020 	ble	393ca4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa88>
  393c20:	eddf7a49 	flds	s15, [pc, #292]
  393c24:	eeb48ae7 	fcmpes	s16, s15
  393c28:	e59f7120 	ldr	r7, [pc, #288]	; 393d50 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb34>
  393c2c:	e08f7007 	add	r7, pc, r7
  393c30:	eef1fa10 	fmstat
  393c34:	b3a03000 	movlt	r3, #0	; 0x0
  393c38:	a3a03001 	movge	r3, #1	; 0x1
  393c3c:	e58d300c 	str	r3, [sp, #12]
  393c40:	eafffe28 	b	3934e8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2cc>
  393c44:	eddf7a40 	flds	s15, [pc, #256]
  393c48:	eeb48ae7 	fcmpes	s16, s15
  393c4c:	e59f7100 	ldr	r7, [pc, #256]	; 393d54 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb38>
  393c50:	e08f7007 	add	r7, pc, r7
  393c54:	eef1fa10 	fmstat
  393c58:	b3a03000 	movlt	r3, #0	; 0x0
  393c5c:	a3a03001 	movge	r3, #1	; 0x1
  393c60:	e58d300c 	str	r3, [sp, #12]
  393c64:	eafffe2a 	b	393514 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2f8>
  393c68:	e59f70e8 	ldr	r7, [pc, #232]	; 393d58 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb3c>
  393c6c:	e08f7007 	add	r7, pc, r7
  393c70:	eaffffb4 	b	393b48 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x92c>
  393c74:	eddf7a34 	flds	s15, [pc, #208]
  393c78:	eeb48ae7 	fcmpes	s16, s15
  393c7c:	e59f70d8 	ldr	r7, [pc, #216]	; 393d5c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb40>
  393c80:	e08f7007 	add	r7, pc, r7
  393c84:	eef1fa10 	fmstat
  393c88:	b3a03000 	movlt	r3, #0	; 0x0
  393c8c:	a3a03001 	movge	r3, #1	; 0x1
  393c90:	e58d300c 	str	r3, [sp, #12]
  393c94:	eafffe13 	b	3934e8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2cc>
  393c98:	e59f70c0 	ldr	r7, [pc, #192]	; 393d60 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb44>
  393c9c:	e08f7007 	add	r7, pc, r7
  393ca0:	eaffffa8 	b	393b48 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x92c>
  393ca4:	eddf7a28 	flds	s15, [pc, #160]
  393ca8:	eeb48ae7 	fcmpes	s16, s15
  393cac:	e59f70b0 	ldr	r7, [pc, #176]	; 393d64 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb48>
  393cb0:	e08f7007 	add	r7, pc, r7
  393cb4:	eef1fa10 	fmstat
  393cb8:	b3a03000 	movlt	r3, #0	; 0x0
  393cbc:	a3a03001 	movge	r3, #1	; 0x1
  393cc0:	e58d300c 	str	r3, [sp, #12]
  393cc4:	eafffe07 	b	3934e8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2cc>
  393cc8:	e59f7098 	ldr	r7, [pc, #152]	; 393d68 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb4c>
  393ccc:	e08f7007 	add	r7, pc, r7
  393cd0:	eafffdaf 	b	393394 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x178>
  393cd4:	eb06cca8 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  393cd8:	e59f108c 	ldr	r1, [pc, #140]	; 393d6c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb50>
  393cdc:	e08f1001 	add	r1, pc, r1
  393ce0:	ebff7585 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  393ce4:	e3500000 	cmp	r0, #0	; 0x0
  393ce8:	1afffdb9 	bne	3933d4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1b8>
  393cec:	eddf7a16 	flds	s15, [pc, #88]
  393cf0:	eeb48ae7 	fcmpes	s16, s15
  393cf4:	eef1fa10 	fmstat
  393cf8:	b3a03000 	movlt	r3, #0	; 0x0
  393cfc:	a3a03001 	movge	r3, #1	; 0x1
  393d00:	e58d300c 	str	r3, [sp, #12]
  393d04:	eafffdf7 	b	3934e8 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2cc>
  393d08:	eb06cc9b 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  393d0c:	e59f105c 	ldr	r1, [pc, #92]	; 393d70 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb54>
  393d10:	e08f1001 	add	r1, pc, r1
  393d14:	ebff7578 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  393d18:	e3500000 	cmp	r0, #0	; 0x0
  393d1c:	1affff7e 	bne	393b1c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x900>
  393d20:	e59f704c 	ldr	r7, [pc, #76]	; 393d74 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb58>
  393d24:	e08f7007 	add	r7, pc, r7
  393d28:	eaffff86 	b	393b48 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x92c>
  393d2c:	eb06cc92 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  393d30:	e59f1040 	ldr	r1, [pc, #64]	; 393d78 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb5c>
  393d34:	e08f1001 	add	r1, pc, r1
  393d38:	ebff756f 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  393d3c:	e3500000 	cmp	r0, #0	; 0x0
  393d40:	1afffd9b 	bne	3933b4 <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x198>
  393d44:	eafffd9c 	b	3933bc <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1a0>
  393d48:	ebff7337 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  393d4c:	3feccccd 	.word	0x3feccccd
  393d50:	00996588 	.word	0x00996588
  393d54:	00996500 	.word	0x00996500
  393d58:	00996688 	.word	0x00996688
  393d5c:	00996534 	.word	0x00996534
  393d60:	008fc094 	.word	0x008fc094
  393d64:	0099650c 	.word	0x0099650c
  393d68:	009964a8 	.word	0x009964a8
  393d6c:	009964c8 	.word	0x009964c8
  393d70:	009964cc 	.word	0x009964cc
  393d74:	0099642c 	.word	0x0099642c
  393d78:	00996454 	.word	0x00996454
