/* _ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi
 * SunOcclusionVolume::Load(boost::intrusive_ptr<glitch::io::IReadFile>&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5769
 * Address: 0x0051338c  Size: 0x484
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionVolume; source candidate from embedded path
 * Source file candidate: SunOcclusionVolume.cpp
 * Section: .text
 * Alias symbol indices: 5769
 * Status: analysis listing
 */

0051338c <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi>:
  51338c:	e92d4070 	push	{r4, r5, r6, lr}
  513390:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  513394:	e5903000 	ldr	r3, [r0]
  513398:	e24dd048 	sub	sp, sp, #72	; 0x48
  51339c:	e1a04000 	mov	r4, r0
  5133a0:	e3530000 	cmp	r3, #0	; 0x0
  5133a4:	e1a05001 	mov	r5, r1
  5133a8:	0a0000a6 	beq	513648 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x2bc>
  5133ac:	e1a00003 	mov	r0, r3
  5133b0:	e28d1044 	add	r1, sp, #68	; 0x44
  5133b4:	e5933000 	ldr	r3, [r3]
  5133b8:	e3a02004 	mov	r2, #4	; 0x4
  5133bc:	e1a0e00f 	mov	lr, pc
  5133c0:	e593f00c 	ldr	pc, [r3, #12]
  5133c4:	e5943000 	ldr	r3, [r4]
  5133c8:	e3530000 	cmp	r3, #0	; 0x0
  5133cc:	0a0000a7 	beq	513670 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x2e4>
  5133d0:	e1a00003 	mov	r0, r3
  5133d4:	e28d1040 	add	r1, sp, #64	; 0x40
  5133d8:	e5933000 	ldr	r3, [r3]
  5133dc:	e3a02004 	mov	r2, #4	; 0x4
  5133e0:	e1a0e00f 	mov	lr, pc
  5133e4:	e593f00c 	ldr	pc, [r3, #12]
  5133e8:	e5943000 	ldr	r3, [r4]
  5133ec:	e3530000 	cmp	r3, #0	; 0x0
  5133f0:	0a0000a8 	beq	513698 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x30c>
  5133f4:	e1a00003 	mov	r0, r3
  5133f8:	e28d103c 	add	r1, sp, #60	; 0x3c
  5133fc:	e5933000 	ldr	r3, [r3]
  513400:	e3a02004 	mov	r2, #4	; 0x4
  513404:	e1a0e00f 	mov	lr, pc
  513408:	e593f00c 	ldr	pc, [r3, #12]
  51340c:	e5943000 	ldr	r3, [r4]
  513410:	e3530000 	cmp	r3, #0	; 0x0
  513414:	0a0000a9 	beq	5136c0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x334>
  513418:	e1a00003 	mov	r0, r3
  51341c:	e28d1038 	add	r1, sp, #56	; 0x38
  513420:	e5933000 	ldr	r3, [r3]
  513424:	e3a02004 	mov	r2, #4	; 0x4
  513428:	e1a0e00f 	mov	lr, pc
  51342c:	e593f00c 	ldr	pc, [r3, #12]
  513430:	e5943000 	ldr	r3, [r4]
  513434:	e3530000 	cmp	r3, #0	; 0x0
  513438:	0a0000aa 	beq	5136e8 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x35c>
  51343c:	e1a00003 	mov	r0, r3
  513440:	e28d1034 	add	r1, sp, #52	; 0x34
  513444:	e5933000 	ldr	r3, [r3]
  513448:	e3a02004 	mov	r2, #4	; 0x4
  51344c:	e1a0e00f 	mov	lr, pc
  513450:	e593f00c 	ldr	pc, [r3, #12]
  513454:	e5943000 	ldr	r3, [r4]
  513458:	e3530000 	cmp	r3, #0	; 0x0
  51345c:	0a0000ab 	beq	513710 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x384>
  513460:	e1a00003 	mov	r0, r3
  513464:	e28d1030 	add	r1, sp, #48	; 0x30
  513468:	e5933000 	ldr	r3, [r3]
  51346c:	e3a02004 	mov	r2, #4	; 0x4
  513470:	e1a0e00f 	mov	lr, pc
  513474:	e593f00c 	ldr	pc, [r3, #12]
  513478:	e5943000 	ldr	r3, [r4]
  51347c:	e3530000 	cmp	r3, #0	; 0x0
  513480:	0a0000ac 	beq	513738 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x3ac>
  513484:	e1a00003 	mov	r0, r3
  513488:	e28d102c 	add	r1, sp, #44	; 0x2c
  51348c:	e5933000 	ldr	r3, [r3]
  513490:	e3a02004 	mov	r2, #4	; 0x4
  513494:	e1a0e00f 	mov	lr, pc
  513498:	e593f00c 	ldr	pc, [r3, #12]
  51349c:	e5943000 	ldr	r3, [r4]
  5134a0:	ed9d8a10 	flds	s16, [sp, #64]
  5134a4:	eddd8a0f 	flds	s17, [sp, #60]
  5134a8:	e3530000 	cmp	r3, #0	; 0x0
  5134ac:	ed9d9a0e 	flds	s18, [sp, #56]
  5134b0:	eddd9a0d 	flds	s19, [sp, #52]
  5134b4:	ed9daa0c 	flds	s20, [sp, #48]
  5134b8:	edddaa0b 	flds	s21, [sp, #44]
  5134bc:	0a0000a7 	beq	513760 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x3d4>
  5134c0:	e1a00003 	mov	r0, r3
  5134c4:	e28d1028 	add	r1, sp, #40	; 0x28
  5134c8:	e5933000 	ldr	r3, [r3]
  5134cc:	e3a02004 	mov	r2, #4	; 0x4
  5134d0:	e1a0e00f 	mov	lr, pc
  5134d4:	e593f00c 	ldr	pc, [r3, #12]
  5134d8:	e3550001 	cmp	r5, #1	; 0x1
  5134dc:	e3a03001 	mov	r3, #1	; 0x1
  5134e0:	e58d3024 	str	r3, [sp, #36]
  5134e4:	da000008 	ble	51350c <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x180>
  5134e8:	e5943000 	ldr	r3, [r4]
  5134ec:	e3530000 	cmp	r3, #0	; 0x0
  5134f0:	0a000036 	beq	5135d0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x244>
  5134f4:	e1a00003 	mov	r0, r3
  5134f8:	e28d1024 	add	r1, sp, #36	; 0x24
  5134fc:	e5933000 	ldr	r3, [r3]
  513500:	e3a02004 	mov	r2, #4	; 0x4
  513504:	e1a0e00f 	mov	lr, pc
  513508:	e593f00c 	ldr	pc, [r3, #12]
  51350c:	e59f1274 	ldr	r1, [pc, #628]	; 513788 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x3fc>
  513510:	e3a0204d 	mov	r2, #77	; 0x4d
  513514:	e3a03001 	mov	r3, #1	; 0x1
  513518:	e3a00038 	mov	r0, #56	; 0x38
  51351c:	e08f1001 	add	r1, pc, r1
  513520:	ed8d8a02 	fsts	s16, [sp, #8]
  513524:	edcd8a03 	fsts	s17, [sp, #12]
  513528:	ed8d9a04 	fsts	s18, [sp, #16]
  51352c:	edcd9a05 	fsts	s19, [sp, #20]
  513530:	ed8daa06 	fsts	s20, [sp, #24]
  513534:	edcdaa07 	fsts	s21, [sp, #28]
  513538:	ebf9e35b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  51353c:	e59dc024 	ldr	ip, [sp, #36]
  513540:	e28d2008 	add	r2, sp, #8	; 0x8
  513544:	e59d3028 	ldr	r3, [sp, #40]
  513548:	e59d1044 	ldr	r1, [sp, #68]
  51354c:	e58dc000 	str	ip, [sp]
  513550:	e1a05000 	mov	r5, r0
  513554:	ebffff41 	bl	513260 <_ZN18SunOcclusionVolumeC1EiN6glitch4core8aabbox3dIfEEfi>
  513558:	e5943000 	ldr	r3, [r4]
  51355c:	e3530000 	cmp	r3, #0	; 0x0
  513560:	0a000024 	beq	5135f8 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x26c>
  513564:	e3a02004 	mov	r2, #4	; 0x4
  513568:	e1a00003 	mov	r0, r3
  51356c:	e28d1020 	add	r1, sp, #32	; 0x20
  513570:	e5933000 	ldr	r3, [r3]
  513574:	e1a0e00f 	mov	lr, pc
  513578:	e593f00c 	ldr	pc, [r3, #12]
  51357c:	e1a00005 	mov	r0, r5
  513580:	eb0000a2 	bl	513810 <_ZN18SunOcclusionVolume12CreatePointsEv>
  513584:	e5943000 	ldr	r3, [r4]
  513588:	e5952034 	ldr	r2, [r5, #52]
  51358c:	e595602c 	ldr	r6, [r5, #44]
  513590:	e3530000 	cmp	r3, #0	; 0x0
  513594:	e0060296 	mul	r6, r6, r2
  513598:	0a000020 	beq	513620 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x294>
  51359c:	e2962007 	adds	r2, r6, #7	; 0x7
  5135a0:	e1a00003 	mov	r0, r3
  5135a4:	4286600e 	addmi	r6, r6, #14	; 0xe
  5135a8:	51a06002 	movpl	r6, r2
  5135ac:	e5933000 	ldr	r3, [r3]
  5135b0:	e5951000 	ldr	r1, [r5]
  5135b4:	e1a021c6 	asr	r2, r6, #3
  5135b8:	e1a0e00f 	mov	lr, pc
  5135bc:	e593f00c 	ldr	pc, [r3, #12]
  5135c0:	e1a00005 	mov	r0, r5
  5135c4:	e28dd048 	add	sp, sp, #72	; 0x48
  5135c8:	ecbd8b06 	vldmia	sp!, {d8-d10}
  5135cc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5135d0:	e59f01b4 	ldr	r0, [pc, #436]	; 51378c <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x400>
  5135d4:	e3a010a6 	mov	r1, #166	; 0xa6
  5135d8:	e59f21b0 	ldr	r2, [pc, #432]	; 513790 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x404>
  5135dc:	e59f31b0 	ldr	r3, [pc, #432]	; 513794 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x408>
  5135e0:	e08f0000 	add	r0, pc, r0
  5135e4:	e08f2002 	add	r2, pc, r2
  5135e8:	e08f3003 	add	r3, pc, r3
  5135ec:	ebf97763 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5135f0:	e5943000 	ldr	r3, [r4]
  5135f4:	eaffffbe 	b	5134f4 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x168>
  5135f8:	e59f0198 	ldr	r0, [pc, #408]	; 513798 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x40c>
  5135fc:	e3a010a6 	mov	r1, #166	; 0xa6
  513600:	e59f2194 	ldr	r2, [pc, #404]	; 51379c <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x410>
  513604:	e59f3194 	ldr	r3, [pc, #404]	; 5137a0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x414>
  513608:	e08f0000 	add	r0, pc, r0
  51360c:	e08f2002 	add	r2, pc, r2
  513610:	e08f3003 	add	r3, pc, r3
  513614:	ebf97759 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  513618:	e5943000 	ldr	r3, [r4]
  51361c:	eaffffd0 	b	513564 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x1d8>
  513620:	e59f017c 	ldr	r0, [pc, #380]	; 5137a4 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x418>
  513624:	e3a010a6 	mov	r1, #166	; 0xa6
  513628:	e59f2178 	ldr	r2, [pc, #376]	; 5137a8 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x41c>
  51362c:	e59f3178 	ldr	r3, [pc, #376]	; 5137ac <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x420>
  513630:	e08f0000 	add	r0, pc, r0
  513634:	e08f2002 	add	r2, pc, r2
  513638:	e08f3003 	add	r3, pc, r3
  51363c:	ebf9774f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  513640:	e5943000 	ldr	r3, [r4]
  513644:	eaffffd4 	b	51359c <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x210>
  513648:	e59f0160 	ldr	r0, [pc, #352]	; 5137b0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x424>
  51364c:	e3a010a6 	mov	r1, #166	; 0xa6
  513650:	e59f215c 	ldr	r2, [pc, #348]	; 5137b4 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x428>
  513654:	e59f315c 	ldr	r3, [pc, #348]	; 5137b8 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x42c>
  513658:	e08f0000 	add	r0, pc, r0
  51365c:	e08f2002 	add	r2, pc, r2
  513660:	e08f3003 	add	r3, pc, r3
  513664:	ebf97745 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  513668:	e5943000 	ldr	r3, [r4]
  51366c:	eaffff4e 	b	5133ac <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x20>
  513670:	e59f0144 	ldr	r0, [pc, #324]	; 5137bc <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x430>
  513674:	e3a010a6 	mov	r1, #166	; 0xa6
  513678:	e59f2140 	ldr	r2, [pc, #320]	; 5137c0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x434>
  51367c:	e59f3140 	ldr	r3, [pc, #320]	; 5137c4 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x438>
  513680:	e08f0000 	add	r0, pc, r0
  513684:	e08f2002 	add	r2, pc, r2
  513688:	e08f3003 	add	r3, pc, r3
  51368c:	ebf9773b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  513690:	e5943000 	ldr	r3, [r4]
  513694:	eaffff4d 	b	5133d0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x44>
  513698:	e59f0128 	ldr	r0, [pc, #296]	; 5137c8 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x43c>
  51369c:	e3a010a6 	mov	r1, #166	; 0xa6
  5136a0:	e59f2124 	ldr	r2, [pc, #292]	; 5137cc <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x440>
  5136a4:	e59f3124 	ldr	r3, [pc, #292]	; 5137d0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x444>
  5136a8:	e08f0000 	add	r0, pc, r0
  5136ac:	e08f2002 	add	r2, pc, r2
  5136b0:	e08f3003 	add	r3, pc, r3
  5136b4:	ebf97731 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5136b8:	e5943000 	ldr	r3, [r4]
  5136bc:	eaffff4c 	b	5133f4 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x68>
  5136c0:	e59f010c 	ldr	r0, [pc, #268]	; 5137d4 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x448>
  5136c4:	e3a010a6 	mov	r1, #166	; 0xa6
  5136c8:	e59f2108 	ldr	r2, [pc, #264]	; 5137d8 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x44c>
  5136cc:	e59f3108 	ldr	r3, [pc, #264]	; 5137dc <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x450>
  5136d0:	e08f0000 	add	r0, pc, r0
  5136d4:	e08f2002 	add	r2, pc, r2
  5136d8:	e08f3003 	add	r3, pc, r3
  5136dc:	ebf97727 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5136e0:	e5943000 	ldr	r3, [r4]
  5136e4:	eaffff4b 	b	513418 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x8c>
  5136e8:	e59f00f0 	ldr	r0, [pc, #240]	; 5137e0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x454>
  5136ec:	e3a010a6 	mov	r1, #166	; 0xa6
  5136f0:	e59f20ec 	ldr	r2, [pc, #236]	; 5137e4 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x458>
  5136f4:	e59f30ec 	ldr	r3, [pc, #236]	; 5137e8 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x45c>
  5136f8:	e08f0000 	add	r0, pc, r0
  5136fc:	e08f2002 	add	r2, pc, r2
  513700:	e08f3003 	add	r3, pc, r3
  513704:	ebf9771d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  513708:	e5943000 	ldr	r3, [r4]
  51370c:	eaffff4a 	b	51343c <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0xb0>
  513710:	e59f00d4 	ldr	r0, [pc, #212]	; 5137ec <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x460>
  513714:	e3a010a6 	mov	r1, #166	; 0xa6
  513718:	e59f20d0 	ldr	r2, [pc, #208]	; 5137f0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x464>
  51371c:	e59f30d0 	ldr	r3, [pc, #208]	; 5137f4 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x468>
  513720:	e08f0000 	add	r0, pc, r0
  513724:	e08f2002 	add	r2, pc, r2
  513728:	e08f3003 	add	r3, pc, r3
  51372c:	ebf97713 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  513730:	e5943000 	ldr	r3, [r4]
  513734:	eaffff49 	b	513460 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0xd4>
  513738:	e59f00b8 	ldr	r0, [pc, #184]	; 5137f8 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x46c>
  51373c:	e3a010a6 	mov	r1, #166	; 0xa6
  513740:	e59f20b4 	ldr	r2, [pc, #180]	; 5137fc <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x470>
  513744:	e59f30b4 	ldr	r3, [pc, #180]	; 513800 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x474>
  513748:	e08f0000 	add	r0, pc, r0
  51374c:	e08f2002 	add	r2, pc, r2
  513750:	e08f3003 	add	r3, pc, r3
  513754:	ebf97709 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  513758:	e5943000 	ldr	r3, [r4]
  51375c:	eaffff48 	b	513484 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0xf8>
  513760:	e59f009c 	ldr	r0, [pc, #156]	; 513804 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x478>
  513764:	e3a010a6 	mov	r1, #166	; 0xa6
  513768:	e59f2098 	ldr	r2, [pc, #152]	; 513808 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x47c>
  51376c:	e59f3098 	ldr	r3, [pc, #152]	; 51380c <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x480>
  513770:	e08f0000 	add	r0, pc, r0
  513774:	e08f2002 	add	r2, pc, r2
  513778:	e08f3003 	add	r3, pc, r3
  51377c:	ebf976ff 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  513780:	e5943000 	ldr	r3, [r4]
  513784:	eaffff4d 	b	5134c0 <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi+0x134>
  513788:	00830f94 	.word	0x00830f94
  51378c:	008167b4 	.word	0x008167b4
  513790:	008314f0 	.word	0x008314f0
  513794:	008167e8 	.word	0x008167e8
  513798:	0081678c 	.word	0x0081678c
  51379c:	008314c8 	.word	0x008314c8
  5137a0:	008167c0 	.word	0x008167c0
  5137a4:	00816764 	.word	0x00816764
  5137a8:	008314a0 	.word	0x008314a0
  5137ac:	00816798 	.word	0x00816798
  5137b0:	0081673c 	.word	0x0081673c
  5137b4:	00831478 	.word	0x00831478
  5137b8:	00816770 	.word	0x00816770
  5137bc:	00816714 	.word	0x00816714
  5137c0:	00831450 	.word	0x00831450
  5137c4:	00816748 	.word	0x00816748
  5137c8:	008166ec 	.word	0x008166ec
  5137cc:	00831428 	.word	0x00831428
  5137d0:	00816720 	.word	0x00816720
  5137d4:	008166c4 	.word	0x008166c4
  5137d8:	00831400 	.word	0x00831400
  5137dc:	008166f8 	.word	0x008166f8
  5137e0:	0081669c 	.word	0x0081669c
  5137e4:	008313d8 	.word	0x008313d8
  5137e8:	008166d0 	.word	0x008166d0
  5137ec:	00816674 	.word	0x00816674
  5137f0:	008313b0 	.word	0x008313b0
  5137f4:	008166a8 	.word	0x008166a8
  5137f8:	0081664c 	.word	0x0081664c
  5137fc:	00831388 	.word	0x00831388
  513800:	00816680 	.word	0x00816680
  513804:	00816624 	.word	0x00816624
  513808:	00831360 	.word	0x00831360
  51380c:	00816658 	.word	0x00816658
