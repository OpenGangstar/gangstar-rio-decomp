/* _Z21GetPreferredLanguagesv
 * GetPreferredLanguages()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31166
 * Address: 0x00546198  Size: 0x588
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GetPreferredLanguages
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31166
 * Status: analysis listing
 */

00546198 <_Z21GetPreferredLanguagesv>:
  546198:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  54619c:	e59f64e0 	ldr	r6, [pc, #1248]	; 546684 <_Z21GetPreferredLanguagesv+0x4ec>
  5461a0:	e24dd054 	sub	sp, sp, #84	; 0x54
  5461a4:	e1a05000 	mov	r5, r0
  5461a8:	e08f6006 	add	r6, pc, r6
  5461ac:	e28d400c 	add	r4, sp, #12	; 0xc
  5461b0:	e28d204c 	add	r2, sp, #76	; 0x4c
  5461b4:	e1a01006 	mov	r1, r6
  5461b8:	e1a00004 	mov	r0, r4
  5461bc:	e28d7008 	add	r7, sp, #8	; 0x8
  5461c0:	ebfabba0 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5461c4:	e1a01006 	mov	r1, r6
  5461c8:	e28d2048 	add	r2, sp, #72	; 0x48
  5461cc:	e1a00007 	mov	r0, r7
  5461d0:	ebfabb9c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5461d4:	e59f34ac 	ldr	r3, [pc, #1196]	; 546688 <_Z21GetPreferredLanguagesv+0x4f0>
  5461d8:	e28d1004 	add	r1, sp, #4	; 0x4
  5461dc:	e3a02000 	mov	r2, #0	; 0x0
  5461e0:	e79f3003 	ldr	r3, [pc, r3]
  5461e4:	e5933000 	ldr	r3, [r3]
  5461e8:	e1a00003 	mov	r0, r3
  5461ec:	e5933000 	ldr	r3, [r3]
  5461f0:	e1a0e00f 	mov	lr, pc
  5461f4:	e593f010 	ldr	pc, [r3, #16]
  5461f8:	e59f048c 	ldr	r0, [pc, #1164]	; 54668c <_Z21GetPreferredLanguagesv+0x4f4>
  5461fc:	e59d1004 	ldr	r1, [sp, #4]
  546200:	e08f0000 	add	r0, pc, r0
  546204:	eb0efb3f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546208:	e59d3004 	ldr	r3, [sp, #4]
  54620c:	e3530000 	cmp	r3, #0	; 0x0
  546210:	0a00006b 	beq	5463c4 <_Z21GetPreferredLanguagesv+0x22c>
  546214:	e59f1474 	ldr	r1, [pc, #1140]	; 546690 <_Z21GetPreferredLanguagesv+0x4f8>
  546218:	e1a00003 	mov	r0, r3
  54621c:	e5933000 	ldr	r3, [r3]
  546220:	e08f1001 	add	r1, pc, r1
  546224:	e1a0e00f 	mov	lr, pc
  546228:	e593f018 	ldr	pc, [r3, #24]
  54622c:	e2506000 	subs	r6, r0, #0	; 0x0
  546230:	0a000063 	beq	5463c4 <_Z21GetPreferredLanguagesv+0x22c>
  546234:	e59d3004 	ldr	r3, [sp, #4]
  546238:	e1a01006 	mov	r1, r6
  54623c:	e59f2450 	ldr	r2, [pc, #1104]	; 546694 <_Z21GetPreferredLanguagesv+0x4fc>
  546240:	e1a00003 	mov	r0, r3
  546244:	e593c000 	ldr	ip, [r3]
  546248:	e08f2002 	add	r2, pc, r2
  54624c:	e59f3444 	ldr	r3, [pc, #1092]	; 546698 <_Z21GetPreferredLanguagesv+0x500>
  546250:	e08f3003 	add	r3, pc, r3
  546254:	e1a0e00f 	mov	lr, pc
  546258:	e59cf1c4 	ldr	pc, [ip, #452]
  54625c:	e2509000 	subs	r9, r0, #0	; 0x0
  546260:	0a000057 	beq	5463c4 <_Z21GetPreferredLanguagesv+0x22c>
  546264:	e59d3004 	ldr	r3, [sp, #4]
  546268:	e1a01006 	mov	r1, r6
  54626c:	e59f8428 	ldr	r8, [pc, #1064]	; 54669c <_Z21GetPreferredLanguagesv+0x504>
  546270:	e59f2428 	ldr	r2, [pc, #1064]	; 5466a0 <_Z21GetPreferredLanguagesv+0x508>
  546274:	e1a00003 	mov	r0, r3
  546278:	e08f8008 	add	r8, pc, r8
  54627c:	e593c000 	ldr	ip, [r3]
  546280:	e08f2002 	add	r2, pc, r2
  546284:	e1a03008 	mov	r3, r8
  546288:	e1a0e00f 	mov	lr, pc
  54628c:	e59cf084 	ldr	pc, [ip, #132]
  546290:	e59dc004 	ldr	ip, [sp, #4]
  546294:	e59f2408 	ldr	r2, [pc, #1032]	; 5466a4 <_Z21GetPreferredLanguagesv+0x50c>
  546298:	e1a03008 	mov	r3, r8
  54629c:	e1a01006 	mov	r1, r6
  5462a0:	e08f2002 	add	r2, pc, r2
  5462a4:	e1a0a000 	mov	sl, r0
  5462a8:	e1a0000c 	mov	r0, ip
  5462ac:	e59cc000 	ldr	ip, [ip]
  5462b0:	e1a0e00f 	mov	lr, pc
  5462b4:	e59cf084 	ldr	pc, [ip, #132]
  5462b8:	e35a0000 	cmp	sl, #0	; 0x0
  5462bc:	e1a08000 	mov	r8, r0
  5462c0:	0a000022 	beq	546350 <_Z21GetPreferredLanguagesv+0x1b8>
  5462c4:	e1a01006 	mov	r1, r6
  5462c8:	e59d0004 	ldr	r0, [sp, #4]
  5462cc:	e1a02009 	mov	r2, r9
  5462d0:	ebf8ad20 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  5462d4:	e2501000 	subs	r1, r0, #0	; 0x0
  5462d8:	0a00001c 	beq	546350 <_Z21GetPreferredLanguagesv+0x1b8>
  5462dc:	e1a0200a 	mov	r2, sl
  5462e0:	e59d0004 	ldr	r0, [sp, #4]
  5462e4:	ebf8bfb3 	bl	3761b8 <_ZN7_JNIEnv16CallObjectMethodEP8_jobjectP10_jmethodIDz>
  5462e8:	e250b000 	subs	fp, r0, #0	; 0x0
  5462ec:	0a000017 	beq	546350 <_Z21GetPreferredLanguagesv+0x1b8>
  5462f0:	e59d3004 	ldr	r3, [sp, #4]
  5462f4:	e28d2047 	add	r2, sp, #71	; 0x47
  5462f8:	e3a01000 	mov	r1, #0	; 0x0
  5462fc:	e5cd1047 	strb	r1, [sp, #71]
  546300:	e1a00003 	mov	r0, r3
  546304:	e1a0100b 	mov	r1, fp
  546308:	e5933000 	ldr	r3, [r3]
  54630c:	e1a0e00f 	mov	lr, pc
  546310:	e593f2a4 	ldr	pc, [r3, #676]
  546314:	e1a0a000 	mov	sl, r0
  546318:	e1a00004 	mov	r0, r4
  54631c:	e1a0100a 	mov	r1, sl
  546320:	ebfabf54 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  546324:	e59f037c 	ldr	r0, [pc, #892]	; 5466a8 <_Z21GetPreferredLanguagesv+0x510>
  546328:	e1a0100a 	mov	r1, sl
  54632c:	e08f0000 	add	r0, pc, r0
  546330:	eb0efaf4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546334:	e59d3004 	ldr	r3, [sp, #4]
  546338:	e1a0100b 	mov	r1, fp
  54633c:	e1a0200a 	mov	r2, sl
  546340:	e1a00003 	mov	r0, r3
  546344:	e5933000 	ldr	r3, [r3]
  546348:	e1a0e00f 	mov	lr, pc
  54634c:	e593f2a8 	ldr	pc, [r3, #680]
  546350:	e3580000 	cmp	r8, #0	; 0x0
  546354:	0a00001a 	beq	5463c4 <_Z21GetPreferredLanguagesv+0x22c>
  546358:	e1a01006 	mov	r1, r6
  54635c:	e1a02009 	mov	r2, r9
  546360:	e59d0004 	ldr	r0, [sp, #4]
  546364:	ebf8acfb 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  546368:	e2501000 	subs	r1, r0, #0	; 0x0
  54636c:	0a000014 	beq	5463c4 <_Z21GetPreferredLanguagesv+0x22c>
  546370:	e1a02008 	mov	r2, r8
  546374:	e59d0004 	ldr	r0, [sp, #4]
  546378:	ebf8bf8e 	bl	3761b8 <_ZN7_JNIEnv16CallObjectMethodEP8_jobjectP10_jmethodIDz>
  54637c:	e2501000 	subs	r1, r0, #0	; 0x0
  546380:	0a00000f 	beq	5463c4 <_Z21GetPreferredLanguagesv+0x22c>
  546384:	e59d3004 	ldr	r3, [sp, #4]
  546388:	e28d2047 	add	r2, sp, #71	; 0x47
  54638c:	e3a00000 	mov	r0, #0	; 0x0
  546390:	e5cd0047 	strb	r0, [sp, #71]
  546394:	e1a00003 	mov	r0, r3
  546398:	e5933000 	ldr	r3, [r3]
  54639c:	e1a0e00f 	mov	lr, pc
  5463a0:	e593f2a4 	ldr	pc, [r3, #676]
  5463a4:	e1a06000 	mov	r6, r0
  5463a8:	e1a00007 	mov	r0, r7
  5463ac:	e1a01006 	mov	r1, r6
  5463b0:	ebfabf30 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5463b4:	e59f02f0 	ldr	r0, [pc, #752]	; 5466ac <_Z21GetPreferredLanguagesv+0x514>
  5463b8:	e1a01006 	mov	r1, r6
  5463bc:	e08f0000 	add	r0, pc, r0
  5463c0:	eb0efad0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5463c4:	e59f12e4 	ldr	r1, [pc, #740]	; 5466b0 <_Z21GetPreferredLanguagesv+0x518>
  5463c8:	e1a00004 	mov	r0, r4
  5463cc:	e08f1001 	add	r1, pc, r1
  5463d0:	ebfac733 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5463d4:	e3500000 	cmp	r0, #0	; 0x0
  5463d8:	1a000004 	bne	5463f0 <_Z21GetPreferredLanguagesv+0x258>
  5463dc:	e59f32d0 	ldr	r3, [pc, #720]	; 5466b4 <_Z21GetPreferredLanguagesv+0x51c>
  5463e0:	e79f3003 	ldr	r3, [pc, r3]
  5463e4:	e5d33000 	ldrb	r3, [r3]
  5463e8:	e3530000 	cmp	r3, #0	; 0x0
  5463ec:	0a000014 	beq	546444 <_Z21GetPreferredLanguagesv+0x2ac>
  5463f0:	e59f32c0 	ldr	r3, [pc, #704]	; 5466b8 <_Z21GetPreferredLanguagesv+0x520>
  5463f4:	e79f3003 	ldr	r3, [pc, r3]
  5463f8:	e5d33000 	ldrb	r3, [r3]
  5463fc:	e3530000 	cmp	r3, #0	; 0x0
  546400:	0a000015 	beq	54645c <_Z21GetPreferredLanguagesv+0x2c4>
  546404:	e59f12b0 	ldr	r1, [pc, #688]	; 5466bc <_Z21GetPreferredLanguagesv+0x524>
  546408:	e1a00005 	mov	r0, r5
  54640c:	e28d2018 	add	r2, sp, #24	; 0x18
  546410:	e08f1001 	add	r1, pc, r1
  546414:	ebfabb0b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  546418:	e59d0008 	ldr	r0, [sp, #8]
  54641c:	e28d1014 	add	r1, sp, #20	; 0x14
  546420:	e240000c 	sub	r0, r0, #12	; 0xc
  546424:	ebfafb0d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  546428:	e59d000c 	ldr	r0, [sp, #12]
  54642c:	e28d1010 	add	r1, sp, #16	; 0x10
  546430:	e240000c 	sub	r0, r0, #12	; 0xc
  546434:	ebfafb09 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  546438:	e1a00005 	mov	r0, r5
  54643c:	e28dd054 	add	sp, sp, #84	; 0x54
  546440:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  546444:	e59f1274 	ldr	r1, [pc, #628]	; 5466c0 <_Z21GetPreferredLanguagesv+0x528>
  546448:	e1a00005 	mov	r0, r5
  54644c:	e28d2044 	add	r2, sp, #68	; 0x44
  546450:	e08f1001 	add	r1, pc, r1
  546454:	ebfabafb 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  546458:	eaffffee 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  54645c:	e59f1260 	ldr	r1, [pc, #608]	; 5466c4 <_Z21GetPreferredLanguagesv+0x52c>
  546460:	e1a00004 	mov	r0, r4
  546464:	e08f1001 	add	r1, pc, r1
  546468:	ebfac70d 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  54646c:	e3500000 	cmp	r0, #0	; 0x0
  546470:	1a000005 	bne	54648c <_Z21GetPreferredLanguagesv+0x2f4>
  546474:	e59f124c 	ldr	r1, [pc, #588]	; 5466c8 <_Z21GetPreferredLanguagesv+0x530>
  546478:	e1a00005 	mov	r0, r5
  54647c:	e28d2040 	add	r2, sp, #64	; 0x40
  546480:	e08f1001 	add	r1, pc, r1
  546484:	ebfabaef 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  546488:	eaffffe2 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  54648c:	e59f1238 	ldr	r1, [pc, #568]	; 5466cc <_Z21GetPreferredLanguagesv+0x534>
  546490:	e1a00004 	mov	r0, r4
  546494:	e08f1001 	add	r1, pc, r1
  546498:	ebfac701 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  54649c:	e3500000 	cmp	r0, #0	; 0x0
  5464a0:	1a000005 	bne	5464bc <_Z21GetPreferredLanguagesv+0x324>
  5464a4:	e59f1224 	ldr	r1, [pc, #548]	; 5466d0 <_Z21GetPreferredLanguagesv+0x538>
  5464a8:	e1a00005 	mov	r0, r5
  5464ac:	e28d203c 	add	r2, sp, #60	; 0x3c
  5464b0:	e08f1001 	add	r1, pc, r1
  5464b4:	ebfabae3 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5464b8:	eaffffd6 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  5464bc:	e59f1210 	ldr	r1, [pc, #528]	; 5466d4 <_Z21GetPreferredLanguagesv+0x53c>
  5464c0:	e1a00004 	mov	r0, r4
  5464c4:	e08f1001 	add	r1, pc, r1
  5464c8:	ebfac6f5 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5464cc:	e3500000 	cmp	r0, #0	; 0x0
  5464d0:	1a000005 	bne	5464ec <_Z21GetPreferredLanguagesv+0x354>
  5464d4:	e59f11fc 	ldr	r1, [pc, #508]	; 5466d8 <_Z21GetPreferredLanguagesv+0x540>
  5464d8:	e1a00005 	mov	r0, r5
  5464dc:	e28d2038 	add	r2, sp, #56	; 0x38
  5464e0:	e08f1001 	add	r1, pc, r1
  5464e4:	ebfabad7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5464e8:	eaffffca 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  5464ec:	e59f11e8 	ldr	r1, [pc, #488]	; 5466dc <_Z21GetPreferredLanguagesv+0x544>
  5464f0:	e1a00004 	mov	r0, r4
  5464f4:	e08f1001 	add	r1, pc, r1
  5464f8:	ebfac6e9 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5464fc:	e3500000 	cmp	r0, #0	; 0x0
  546500:	1a000005 	bne	54651c <_Z21GetPreferredLanguagesv+0x384>
  546504:	e59f11d4 	ldr	r1, [pc, #468]	; 5466e0 <_Z21GetPreferredLanguagesv+0x548>
  546508:	e1a00005 	mov	r0, r5
  54650c:	e28d2034 	add	r2, sp, #52	; 0x34
  546510:	e08f1001 	add	r1, pc, r1
  546514:	ebfabacb 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  546518:	eaffffbe 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  54651c:	e59f11c0 	ldr	r1, [pc, #448]	; 5466e4 <_Z21GetPreferredLanguagesv+0x54c>
  546520:	e1a00004 	mov	r0, r4
  546524:	e08f1001 	add	r1, pc, r1
  546528:	ebfac6dd 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  54652c:	e3500000 	cmp	r0, #0	; 0x0
  546530:	1a000005 	bne	54654c <_Z21GetPreferredLanguagesv+0x3b4>
  546534:	e59f11ac 	ldr	r1, [pc, #428]	; 5466e8 <_Z21GetPreferredLanguagesv+0x550>
  546538:	e1a00005 	mov	r0, r5
  54653c:	e28d2030 	add	r2, sp, #48	; 0x30
  546540:	e08f1001 	add	r1, pc, r1
  546544:	ebfababf 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  546548:	eaffffb2 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  54654c:	e59f1198 	ldr	r1, [pc, #408]	; 5466ec <_Z21GetPreferredLanguagesv+0x554>
  546550:	e1a00004 	mov	r0, r4
  546554:	e08f1001 	add	r1, pc, r1
  546558:	ebfac6d1 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  54655c:	e3500000 	cmp	r0, #0	; 0x0
  546560:	1a000005 	bne	54657c <_Z21GetPreferredLanguagesv+0x3e4>
  546564:	e59f1184 	ldr	r1, [pc, #388]	; 5466f0 <_Z21GetPreferredLanguagesv+0x558>
  546568:	e1a00005 	mov	r0, r5
  54656c:	e28d202c 	add	r2, sp, #44	; 0x2c
  546570:	e08f1001 	add	r1, pc, r1
  546574:	ebfabab3 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  546578:	eaffffa6 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  54657c:	e59f1170 	ldr	r1, [pc, #368]	; 5466f4 <_Z21GetPreferredLanguagesv+0x55c>
  546580:	e1a00004 	mov	r0, r4
  546584:	e08f1001 	add	r1, pc, r1
  546588:	ebfac6c5 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  54658c:	e3500000 	cmp	r0, #0	; 0x0
  546590:	0a000017 	beq	5465f4 <_Z21GetPreferredLanguagesv+0x45c>
  546594:	e59f115c 	ldr	r1, [pc, #348]	; 5466f8 <_Z21GetPreferredLanguagesv+0x560>
  546598:	e1a00004 	mov	r0, r4
  54659c:	e08f1001 	add	r1, pc, r1
  5465a0:	ebfac6bf 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5465a4:	e3500000 	cmp	r0, #0	; 0x0
  5465a8:	0a000029 	beq	546654 <_Z21GetPreferredLanguagesv+0x4bc>
  5465ac:	e59f1148 	ldr	r1, [pc, #328]	; 5466fc <_Z21GetPreferredLanguagesv+0x564>
  5465b0:	e1a00004 	mov	r0, r4
  5465b4:	e08f1001 	add	r1, pc, r1
  5465b8:	ebfac6b9 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5465bc:	e3500000 	cmp	r0, #0	; 0x0
  5465c0:	0a000017 	beq	546624 <_Z21GetPreferredLanguagesv+0x48c>
  5465c4:	e59f1134 	ldr	r1, [pc, #308]	; 546700 <_Z21GetPreferredLanguagesv+0x568>
  5465c8:	e1a00004 	mov	r0, r4
  5465cc:	e08f1001 	add	r1, pc, r1
  5465d0:	ebfac6b3 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5465d4:	e3500000 	cmp	r0, #0	; 0x0
  5465d8:	1affff89 	bne	546404 <_Z21GetPreferredLanguagesv+0x26c>
  5465dc:	e59f1120 	ldr	r1, [pc, #288]	; 546704 <_Z21GetPreferredLanguagesv+0x56c>
  5465e0:	e1a00005 	mov	r0, r5
  5465e4:	e28d201c 	add	r2, sp, #28	; 0x1c
  5465e8:	e08f1001 	add	r1, pc, r1
  5465ec:	ebfaba95 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5465f0:	eaffff88 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  5465f4:	e59f110c 	ldr	r1, [pc, #268]	; 546708 <_Z21GetPreferredLanguagesv+0x570>
  5465f8:	e1a00007 	mov	r0, r7
  5465fc:	e08f1001 	add	r1, pc, r1
  546600:	ebfac6a7 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  546604:	e3500000 	cmp	r0, #0	; 0x0
  546608:	1affffe1 	bne	546594 <_Z21GetPreferredLanguagesv+0x3fc>
  54660c:	e59f10f8 	ldr	r1, [pc, #248]	; 54670c <_Z21GetPreferredLanguagesv+0x574>
  546610:	e1a00005 	mov	r0, r5
  546614:	e28d2028 	add	r2, sp, #40	; 0x28
  546618:	e08f1001 	add	r1, pc, r1
  54661c:	ebfaba89 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  546620:	eaffff7c 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  546624:	e59f10e4 	ldr	r1, [pc, #228]	; 546710 <_Z21GetPreferredLanguagesv+0x578>
  546628:	e1a00007 	mov	r0, r7
  54662c:	e08f1001 	add	r1, pc, r1
  546630:	ebfac69b 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  546634:	e3500000 	cmp	r0, #0	; 0x0
  546638:	1affffe1 	bne	5465c4 <_Z21GetPreferredLanguagesv+0x42c>
  54663c:	e59f10d0 	ldr	r1, [pc, #208]	; 546714 <_Z21GetPreferredLanguagesv+0x57c>
  546640:	e1a00005 	mov	r0, r5
  546644:	e28d2020 	add	r2, sp, #32	; 0x20
  546648:	e08f1001 	add	r1, pc, r1
  54664c:	ebfaba7d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  546650:	eaffff70 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  546654:	e59f10bc 	ldr	r1, [pc, #188]	; 546718 <_Z21GetPreferredLanguagesv+0x580>
  546658:	e1a00007 	mov	r0, r7
  54665c:	e08f1001 	add	r1, pc, r1
  546660:	ebfac68f 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  546664:	e3500000 	cmp	r0, #0	; 0x0
  546668:	1affffcf 	bne	5465ac <_Z21GetPreferredLanguagesv+0x414>
  54666c:	e59f10a8 	ldr	r1, [pc, #168]	; 54671c <_Z21GetPreferredLanguagesv+0x584>
  546670:	e1a00005 	mov	r0, r5
  546674:	e28d2024 	add	r2, sp, #36	; 0x24
  546678:	e08f1001 	add	r1, pc, r1
  54667c:	ebfaba71 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  546680:	eaffff64 	b	546418 <_Z21GetPreferredLanguagesv+0x280>
  546684:	00823c30 	.word	0x00823c30
  546688:	00940fc0 	.word	0x00940fc0
  54668c:	0080094c 	.word	0x0080094c
  546690:	00800994 	.word	0x00800994
  546694:	00800980 	.word	0x00800980
  546698:	00800984 	.word	0x00800984
  54669c:	0074a058 	.word	0x0074a058
  5466a0:	0080096c 	.word	0x0080096c
  5466a4:	0080095c 	.word	0x0080095c
  5466a8:	008008e0 	.word	0x008008e0
  5466ac:	00800858 	.word	0x00800858
  5466b0:	00800854 	.word	0x00800854
  5466b4:	00941a80 	.word	0x00941a80
  5466b8:	009437f4 	.word	0x009437f4
  5466bc:	008239c8 	.word	0x008239c8
  5466c0:	007ff17c 	.word	0x007ff17c
  5466c4:	008007c0 	.word	0x008007c0
  5466c8:	007ff120 	.word	0x007ff120
  5466cc:	00800794 	.word	0x00800794
  5466d0:	007ff0f4 	.word	0x007ff0f4
  5466d4:	00800768 	.word	0x00800768
  5466d8:	008055d0 	.word	0x008055d0
  5466dc:	0080073c 	.word	0x0080073c
  5466e0:	00807f00 	.word	0x00807f00
  5466e4:	00800710 	.word	0x00800710
  5466e8:	007ff068 	.word	0x007ff068
  5466ec:	008006e4 	.word	0x008006e4
  5466f0:	007ff03c 	.word	0x007ff03c
  5466f4:	008006b8 	.word	0x008006b8
  5466f8:	008006a0 	.word	0x008006a0
  5466fc:	00800698 	.word	0x00800698
  546700:	00800684 	.word	0x00800684
  546704:	007fefe8 	.word	0x007fefe8
  546708:	00800644 	.word	0x00800644
  54670c:	007fef94 	.word	0x007fef94
  546710:	0080061c 	.word	0x0080061c
  546714:	007fef78 	.word	0x007fef78
  546718:	008005e8 	.word	0x008005e8
  54671c:	00823760 	.word	0x00823760
