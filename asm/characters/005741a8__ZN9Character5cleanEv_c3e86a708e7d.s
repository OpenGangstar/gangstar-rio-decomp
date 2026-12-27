/* _ZN9Character5cleanEv
 * Character::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5933
 * Address: 0x005741a8  Size: 0x8a4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 5933
 * Status: analysis listing
 */

005741a8 <_ZN9Character5cleanEv>:
  5741a8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5741ac:	e24dd024 	sub	sp, sp, #36	; 0x24
  5741b0:	e5903000 	ldr	r3, [r0]
  5741b4:	e1a04000 	mov	r4, r0
  5741b8:	e1a0e00f 	mov	lr, pc
  5741bc:	e593f164 	ldr	pc, [r3, #356]
  5741c0:	e59f54c8 	ldr	r5, [pc, #1224]	; 574690 <_ZN9Character5cleanEv+0x4e8>
  5741c4:	e08f5005 	add	r5, pc, r5
  5741c8:	e3500000 	cmp	r0, #0	; 0x0
  5741cc:	0a000004 	beq	5741e4 <_ZN9Character5cleanEv+0x3c>
  5741d0:	e59f34bc 	ldr	r3, [pc, #1212]	; 574694 <_ZN9Character5cleanEv+0x4ec>
  5741d4:	e7953003 	ldr	r3, [r5, r3]
  5741d8:	e5d330f0 	ldrb	r3, [r3, #240]
  5741dc:	e3530000 	cmp	r3, #0	; 0x0
  5741e0:	0a000190 	beq	574828 <_ZN9Character5cleanEv+0x680>
  5741e4:	e59f34d0 	ldr	r3, [pc, #1232]	; 5746bc <_ZN9Character5cleanEv+0x514>
  5741e8:	e7956003 	ldr	r6, [r5, r3]
  5741ec:	e5968000 	ldr	r8, [r6]
  5741f0:	e3580000 	cmp	r8, #0	; 0x0
  5741f4:	0a000195 	beq	574850 <_ZN9Character5cleanEv+0x6a8>
  5741f8:	e2841ea7 	add	r1, r4, #2672	; 0xa70
  5741fc:	e1a00008 	mov	r0, r8
  574200:	e2811008 	add	r1, r1, #8	; 0x8
  574204:	e3a02000 	mov	r2, #0	; 0x0
  574208:	ebff34ad 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  57420c:	e5940884 	ldr	r0, [r4, #2180]
  574210:	e3500000 	cmp	r0, #0	; 0x0
  574214:	0a000008 	beq	57423c <_ZN9Character5cleanEv+0x94>
  574218:	e1a01004 	mov	r1, r4
  57421c:	e3e06c01 	mvn	r6, #256	; 0x100
  574220:	eb02af2a 	bl	61fed0 <_ZN7Vehicle14removeOccupantEP9Character>
  574224:	e30038b8 	movw	r3, #2232	; 0x8b8
  574228:	e3e07000 	mvn	r7, #0	; 0x0
  57422c:	e18480d3 	ldrd	r8, [r4, r3]
  574230:	e0080006 	and	r0, r8, r6
  574234:	e0091007 	and	r1, r9, r7
  574238:	e18400f3 	strd	r0, [r4, r3]
  57423c:	e5943000 	ldr	r3, [r4]
  574240:	e1a00004 	mov	r0, r4
  574244:	e1a0e00f 	mov	lr, pc
  574248:	e593f17c 	ldr	pc, [r3, #380]
  57424c:	e3a06000 	mov	r6, #0	; 0x0
  574250:	ebfb6919 	bl	44e6bc <_ZN12AIController5resetEv>
  574254:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  574258:	e3a0307d 	mov	r3, #125	; 0x7d
  57425c:	e3a0104f 	mov	r1, #79	; 0x4f
  574260:	e1a00004 	mov	r0, r4
  574264:	e3a07001 	mov	r7, #1	; 0x1
  574268:	e88d00c0 	stm	sp, {r6, r7}
  57426c:	eb000c03 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  574270:	e1a00004 	mov	r0, r4
  574274:	ebffead5 	bl	56edd0 <_ZN9Character9resetMassEv>
  574278:	e1a00004 	mov	r0, r4
  57427c:	e5c4677d 	strb	r6, [r4, #1917]
  574280:	e5c4677c 	strb	r6, [r4, #1916]
  574284:	e5c4677e 	strb	r6, [r4, #1918]
  574288:	ebffc911 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  57428c:	e1a01007 	mov	r1, r7
  574290:	e1a00004 	mov	r0, r4
  574294:	eb0005a1 	bl	575920 <_ZN9Character16stopAllParticlesEb>
  574298:	e5943008 	ldr	r3, [r4, #8]
  57429c:	e5846008 	str	r6, [r4, #8]
  5742a0:	eddf7af9 	flds	s15, [pc, #996]
  5742a4:	e2130004 	ands	r0, r3, #4	; 0x4
  5742a8:	e2033c01 	and	r3, r3, #256	; 0x100
  5742ac:	13a02004 	movne	r2, #4	; 0x4
  5742b0:	03a01c01 	moveq	r1, #256	; 0x100
  5742b4:	13a01f41 	movne	r1, #260	; 0x104
  5742b8:	ee17ca90 	fmrs	ip, s15
  5742bc:	e584c970 	str	ip, [r4, #2416]
  5742c0:	11a00002 	movne	r0, r2
  5742c4:	15842008 	strne	r2, [r4, #8]
  5742c8:	e594202c 	ldr	r2, [r4, #44]
  5742cc:	e3530000 	cmp	r3, #0	; 0x0
  5742d0:	01a03000 	moveq	r3, r0
  5742d4:	11a03001 	movne	r3, r1
  5742d8:	e3520000 	cmp	r2, #0	; 0x0
  5742dc:	e5843008 	str	r3, [r4, #8]
  5742e0:	ee173a90 	fmrs	r3, s15
  5742e4:	e5843974 	str	r3, [r4, #2420]
  5742e8:	e584396c 	str	r3, [r4, #2412]
  5742ec:	e3a03000 	mov	r3, #0	; 0x0
  5742f0:	e5c4397c 	strb	r3, [r4, #2428]
  5742f4:	0a000017 	beq	574358 <_ZN9Character5cleanEv+0x1b0>
  5742f8:	e5922088 	ldr	r2, [r2, #136]
  5742fc:	e1520003 	cmp	r2, r3
  574300:	0a000014 	beq	574358 <_ZN9Character5cleanEv+0x1b0>
  574304:	e5926000 	ldr	r6, [r2]
  574308:	e1560002 	cmp	r6, r2
  57430c:	0a000011 	beq	574358 <_ZN9Character5cleanEv+0x1b0>
  574310:	e5963008 	ldr	r3, [r6, #8]
  574314:	e1540003 	cmp	r4, r3
  574318:	0a000003 	beq	57432c <_ZN9Character5cleanEv+0x184>
  57431c:	e5966000 	ldr	r6, [r6]
  574320:	e1520006 	cmp	r2, r6
  574324:	1afffff9 	bne	574310 <_ZN9Character5cleanEv+0x168>
  574328:	e1a06002 	mov	r6, r2
  57432c:	e1560002 	cmp	r6, r2
  574330:	0a000008 	beq	574358 <_ZN9Character5cleanEv+0x1b0>
  574334:	e59f335c 	ldr	r3, [pc, #860]	; 574698 <_ZN9Character5cleanEv+0x4f0>
  574338:	e7953003 	ldr	r3, [r5, r3]
  57433c:	e5d33000 	ldrb	r3, [r3]
  574340:	e3530000 	cmp	r3, #0	; 0x0
  574344:	1a0001a6 	bne	5749e4 <_ZN9Character5cleanEv+0x83c>
  574348:	e1a00006 	mov	r0, r6
  57434c:	eb1b1c39 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  574350:	e1a00006 	mov	r0, r6
  574354:	ebf860c2 	bl	38c664 <_ZdlPv>
  574358:	e3a06000 	mov	r6, #0	; 0x0
  57435c:	e1a00004 	mov	r0, r4
  574360:	ebffeacd 	bl	56ee9c <_ZN9Character11cleanPhysicEv>
  574364:	e1a00004 	mov	r0, r4
  574368:	e1a01006 	mov	r1, r6
  57436c:	e5943000 	ldr	r3, [r4]
  574370:	e1a0e00f 	mov	lr, pc
  574374:	e593f13c 	ldr	pc, [r3, #316]
  574378:	eddf7ac3 	flds	s15, [pc, #780]
  57437c:	e1a00004 	mov	r0, r4
  574380:	ee173a90 	fmrs	r3, s15
  574384:	e1a01006 	mov	r1, r6
  574388:	e58436ac 	str	r3, [r4, #1708]
  57438c:	e5846960 	str	r6, [r4, #2400]
  574390:	eb0005ae 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  574394:	e5846960 	str	r6, [r4, #2400]
  574398:	e1a00004 	mov	r0, r4
  57439c:	ebffd5f0 	bl	569b64 <_ZN9Character15clearFollowPathEv>
  5743a0:	e5943844 	ldr	r3, [r4, #2116]
  5743a4:	e1530006 	cmp	r3, r6
  5743a8:	158364e4 	strne	r6, [r3, #1252]
  5743ac:	e59438f0 	ldr	r3, [r4, #2288]
  5743b0:	15846844 	strne	r6, [r4, #2116]
  5743b4:	e3530000 	cmp	r3, #0	; 0x0
  5743b8:	0a000001 	beq	5743c4 <_ZN9Character5cleanEv+0x21c>
  5743bc:	e1a00004 	mov	r0, r4
  5743c0:	eb0027fd 	bl	57e3bc <_ZN9Character10detachPropEv>
  5743c4:	eef77a00 	fconsts	s15, #112
  5743c8:	e3a03000 	mov	r3, #0	; 0x0
  5743cc:	e3e02000 	mvn	r2, #0	; 0x0
  5743d0:	e3a0107d 	mov	r1, #125	; 0x7d
  5743d4:	e5c434c8 	strb	r3, [r4, #1224]
  5743d8:	e1a00004 	mov	r0, r4
  5743dc:	e58424bc 	str	r2, [r4, #1212]
  5743e0:	e58414b4 	str	r1, [r4, #1204]
  5743e4:	e5843840 	str	r3, [r4, #2112]
  5743e8:	e5c436ea 	strb	r3, [r4, #1770]
  5743ec:	e5c436eb 	strb	r3, [r4, #1771]
  5743f0:	e5843670 	str	r3, [r4, #1648]
  5743f4:	e5842484 	str	r2, [r4, #1156]
  5743f8:	ee17ca90 	fmrs	ip, s15
  5743fc:	e5842488 	str	r2, [r4, #1160]
  574400:	e584c4b8 	str	ip, [r4, #1208]
  574404:	e5c4347c 	strb	r3, [r4, #1148]
  574408:	e584c490 	str	ip, [r4, #1168]
  57440c:	e5c4347d 	strb	r3, [r4, #1149]
  574410:	e5c4347e 	strb	r3, [r4, #1150]
  574414:	e5843480 	str	r3, [r4, #1152]
  574418:	e584148c 	str	r1, [r4, #1164]
  57441c:	e5842494 	str	r2, [r4, #1172]
  574420:	e5843498 	str	r3, [r4, #1176]
  574424:	e584349c 	str	r3, [r4, #1180]
  574428:	e5c434a0 	strb	r3, [r4, #1184]
  57442c:	e58424ac 	str	r2, [r4, #1196]
  574430:	e58424b0 	str	r2, [r4, #1200]
  574434:	e5c434a4 	strb	r3, [r4, #1188]
  574438:	e5c434a5 	strb	r3, [r4, #1189]
  57443c:	e5c434a6 	strb	r3, [r4, #1190]
  574440:	e58434a8 	str	r3, [r4, #1192]
  574444:	e58434c0 	str	r3, [r4, #1216]
  574448:	e58434c4 	str	r3, [r4, #1220]
  57444c:	eb01995a 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  574450:	e3500000 	cmp	r0, #0	; 0x0
  574454:	0a00012e 	beq	574914 <_ZN9Character5cleanEv+0x76c>
  574458:	e59fc23c 	ldr	ip, [pc, #572]	; 57469c <_ZN9Character5cleanEv+0x4f4>
  57445c:	e3a0104f 	mov	r1, #79	; 0x4f
  574460:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  574464:	e3a0307d 	mov	r3, #125	; 0x7d
  574468:	e1a00004 	mov	r0, r4
  57446c:	e3a06000 	mov	r6, #0	; 0x0
  574470:	e795700c 	ldr	r7, [r5, ip]
  574474:	e58d6004 	str	r6, [sp, #4]
  574478:	e58d7000 	str	r7, [sp]
  57447c:	eb000b7f 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  574480:	e3a01059 	mov	r1, #89	; 0x59
  574484:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  574488:	e3a0307d 	mov	r3, #125	; 0x7d
  57448c:	e1a00004 	mov	r0, r4
  574490:	e58d7000 	str	r7, [sp]
  574494:	e58d6004 	str	r6, [sp, #4]
  574498:	eb000b78 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57449c:	e3e03000 	mvn	r3, #0	; 0x0
  5744a0:	e1a01006 	mov	r1, r6
  5744a4:	e5843704 	str	r3, [r4, #1796]
  5744a8:	e1a00004 	mov	r0, r4
  5744ac:	e5c466b0 	strb	r6, [r4, #1712]
  5744b0:	e1a02006 	mov	r2, r6
  5744b4:	e5846a58 	str	r6, [r4, #2648]
  5744b8:	e5c4661f 	strb	r6, [r4, #1567]
  5744bc:	eb001d29 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  5744c0:	e5d43554 	ldrb	r3, [r4, #1364]
  5744c4:	e1530006 	cmp	r3, r6
  5744c8:	0a000007 	beq	5744ec <_ZN9Character5cleanEv+0x344>
  5744cc:	e59435ac 	ldr	r3, [r4, #1452]
  5744d0:	e1530006 	cmp	r3, r6
  5744d4:	0a000004 	beq	5744ec <_ZN9Character5cleanEv+0x344>
  5744d8:	e5d3203a 	ldrb	r2, [r3, #58]
  5744dc:	e1520006 	cmp	r2, r6
  5744e0:	05933020 	ldreq	r3, [r3, #32]
  5744e4:	059330a4 	ldreq	r3, [r3, #164]
  5744e8:	0583200c 	streq	r2, [r3, #12]
  5744ec:	e3a06000 	mov	r6, #0	; 0x0
  5744f0:	e3a07001 	mov	r7, #1	; 0x1
  5744f4:	e3e08000 	mvn	r8, #0	; 0x0
  5744f8:	e1a01006 	mov	r1, r6
  5744fc:	eddf7a62 	flds	s15, [pc, #392]
  574500:	e5c46554 	strb	r6, [r4, #1364]
  574504:	e5c46558 	strb	r6, [r4, #1368]
  574508:	e1a00004 	mov	r0, r4
  57450c:	e5c46559 	strb	r6, [r4, #1369]
  574510:	e3a03004 	mov	r3, #4	; 0x4
  574514:	e5c47557 	strb	r7, [r4, #1367]
  574518:	e58465ac 	str	r6, [r4, #1452]
  57451c:	e584355c 	str	r3, [r4, #1372]
  574520:	ee173a90 	fmrs	r3, s15
  574524:	e5c465b0 	strb	r6, [r4, #1456]
  574528:	e5843564 	str	r3, [r4, #1380]
  57452c:	e5848560 	str	r8, [r4, #1376]
  574530:	eb007c79 	bl	59371c <_ZN9Character13setCoverStateEb>
  574534:	e5c47622 	strb	r7, [r4, #1570]
  574538:	e1a01008 	mov	r1, r8
  57453c:	e5c47621 	strb	r7, [r4, #1569]
  574540:	e5848600 	str	r8, [r4, #1536]
  574544:	e1a00004 	mov	r0, r4
  574548:	eb002e8e 	bl	57ff88 <_ZN9Character17setPreviousWeaponEi>
  57454c:	e5941700 	ldr	r1, [r4, #1792]
  574550:	e30038b8 	movw	r3, #2232	; 0x8b8
  574554:	e5c46a08 	strb	r6, [r4, #2568]
  574558:	e1510006 	cmp	r1, r6
  57455c:	e5c46a07 	strb	r6, [r4, #2567]
  574560:	e3a07000 	mov	r7, #0	; 0x0
  574564:	e3a06000 	mov	r6, #0	; 0x0
  574568:	e18460f3 	strd	r6, [r4, r3]
  57456c:	0a000007 	beq	574590 <_ZN9Character5cleanEv+0x3e8>
  574570:	e59f3128 	ldr	r3, [pc, #296]	; 5746a0 <_ZN9Character5cleanEv+0x4f8>
  574574:	e7957003 	ldr	r7, [r5, r3]
  574578:	e5973000 	ldr	r3, [r7]
  57457c:	e3130001 	tst	r3, #1	; 0x1
  574580:	0a0000bf 	beq	574884 <_ZN9Character5cleanEv+0x6dc>
  574584:	e59f6178 	ldr	r6, [pc, #376]	; 574704 <_ZN9Character5cleanEv+0x55c>
  574588:	e7950006 	ldr	r0, [r5, r6]
  57458c:	ebfb622b 	bl	44ce40 <_ZN13WeaponManager18releaseWeaponInfosEP11WeaponInfos>
  574590:	e3a06000 	mov	r6, #0	; 0x0
  574594:	e1a00004 	mov	r0, r4
  574598:	e5846700 	str	r6, [r4, #1792]
  57459c:	e5846888 	str	r6, [r4, #2184]
  5745a0:	e584688c 	str	r6, [r4, #2188]
  5745a4:	e5943000 	ldr	r3, [r4]
  5745a8:	e1a0e00f 	mov	lr, pc
  5745ac:	e593f100 	ldr	pc, [r3, #256]
  5745b0:	e5947024 	ldr	r7, [r4, #36]
  5745b4:	e1570006 	cmp	r7, r6
  5745b8:	0a000080 	beq	5747c0 <_ZN9Character5cleanEv+0x618>
  5745bc:	e59f30e0 	ldr	r3, [pc, #224]	; 5746a4 <_ZN9Character5cleanEv+0x4fc>
  5745c0:	e59fb0e0 	ldr	fp, [pc, #224]	; 5746a8 <_ZN9Character5cleanEv+0x500>
  5745c4:	e08f3003 	add	r3, pc, r3
  5745c8:	e58d3008 	str	r3, [sp, #8]
  5745cc:	e59f30d8 	ldr	r3, [pc, #216]	; 5746ac <_ZN9Character5cleanEv+0x504>
  5745d0:	e08fb00b 	add	fp, pc, fp
  5745d4:	e59f90d4 	ldr	r9, [pc, #212]	; 5746b0 <_ZN9Character5cleanEv+0x508>
  5745d8:	e08f3003 	add	r3, pc, r3
  5745dc:	e58d300c 	str	r3, [sp, #12]
  5745e0:	e5973124 	ldr	r3, [r7, #292]
  5745e4:	e08f9009 	add	r9, pc, r9
  5745e8:	e59fa0c4 	ldr	sl, [pc, #196]	; 5746b4 <_ZN9Character5cleanEv+0x50c>
  5745ec:	e3530000 	cmp	r3, #0	; 0x0
  5745f0:	0a000067 	beq	574794 <_ZN9Character5cleanEv+0x5ec>
  5745f4:	e5933010 	ldr	r3, [r3, #16]
  5745f8:	e5933020 	ldr	r3, [r3, #32]
  5745fc:	e5933064 	ldr	r3, [r3, #100]
  574600:	e1560003 	cmp	r6, r3
  574604:	aa00006d 	bge	5747c0 <_ZN9Character5cleanEv+0x618>
  574608:	e5973000 	ldr	r3, [r7]
  57460c:	e28d0018 	add	r0, sp, #24	; 0x18
  574610:	e1a01007 	mov	r1, r7
  574614:	e1a02006 	mov	r2, r6
  574618:	e1a0e00f 	mov	lr, pc
  57461c:	e593f08c 	ldr	pc, [r3, #140]
  574620:	e59d5018 	ldr	r5, [sp, #24]
  574624:	e3550000 	cmp	r5, #0	; 0x0
  574628:	0a000055 	beq	574784 <_ZN9Character5cleanEv+0x5dc>
  57462c:	e5950004 	ldr	r0, [r5, #4]
  574630:	e3500000 	cmp	r0, #0	; 0x0
  574634:	0a000098 	beq	57489c <_ZN9Character5cleanEv+0x6f4>
  574638:	e1a01009 	mov	r1, r9
  57463c:	e3a02000 	mov	r2, #0	; 0x0
  574640:	eb076803 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  574644:	e30f3fff 	movw	r3, #65535	; 0xffff
  574648:	e1500003 	cmp	r0, r3
  57464c:	e1a05000 	mov	r5, r0
  574650:	0a000009 	beq	57467c <_ZN9Character5cleanEv+0x4d4>
  574654:	e59d0018 	ldr	r0, [sp, #24]
  574658:	e3500000 	cmp	r0, #0	; 0x0
  57465c:	0a0000b4 	beq	574934 <_ZN9Character5cleanEv+0x78c>
  574660:	eef77a00 	fconsts	s15, #112
  574664:	e28d3020 	add	r3, sp, #32	; 0x20
  574668:	e1a01005 	mov	r1, r5
  57466c:	e3a02000 	mov	r2, #0	; 0x0
  574670:	ee17ca90 	fmrs	ip, s15
  574674:	e523c00c 	str	ip, [r3, #-12]!
  574678:	eb083894 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  57467c:	e59d5018 	ldr	r5, [sp, #24]
  574680:	e3550000 	cmp	r5, #0	; 0x0
  574684:	0a000098 	beq	5748ec <_ZN9Character5cleanEv+0x744>
  574688:	ea000025 	b	574724 <_ZN9Character5cleanEv+0x57c>
  57468c:	00000000 	.word	0x00000000
  574690:	009112e0 	.word	0x009112e0
  574694:	00003600 	.word	0x00003600
  574698:	000035d4 	.word	0x000035d4
  57469c:	00002340 	.word	0x00002340
  5746a0:	000021d8 	.word	0x000021d8
  5746a4:	007db4c4 	.word	0x007db4c4
  5746a8:	007b57c4 	.word	0x007b57c4
  5746ac:	007b57f8 	.word	0x007b57f8
  5746b0:	007b8428 	.word	0x007b8428
  5746b4:	007c6588 	.word	0x007c6588
  5746b8:	007b91d4 	.word	0x007b91d4
  5746bc:	00001ad4 	.word	0x00001ad4
  5746c0:	007b56d8 	.word	0x007b56d8
  5746c4:	007b54e8 	.word	0x007b54e8
  5746c8:	007db178 	.word	0x007db178
  5746cc:	007b551c 	.word	0x007b551c
  5746d0:	007b54c0 	.word	0x007b54c0
  5746d4:	007db150 	.word	0x007db150
  5746d8:	007b54f4 	.word	0x007b54f4
  5746dc:	007b5498 	.word	0x007b5498
  5746e0:	007db0d4 	.word	0x007db0d4
  5746e4:	007b54cc 	.word	0x007b54cc
  5746e8:	00004638 	.word	0x00004638
  5746ec:	007b5450 	.word	0x007b5450
  5746f0:	007db08c 	.word	0x007db08c
  5746f4:	007b5484 	.word	0x007b5484
  5746f8:	007b5428 	.word	0x007b5428
  5746fc:	007db064 	.word	0x007db064
  574700:	007b545c 	.word	0x007b545c
  574704:	000020f0 	.word	0x000020f0
  574708:	00001e00 	.word	0x00001e00
  57470c:	00001838 	.word	0x00001838
  574710:	007b53c8 	.word	0x007b53c8
  574714:	007db058 	.word	0x007db058
  574718:	007b53fc 	.word	0x007b53fc
  57471c:	007d9cc8 	.word	0x007d9cc8
  574720:	007c1fd0 	.word	0x007c1fd0
  574724:	e5950004 	ldr	r0, [r5, #4]
  574728:	e3500000 	cmp	r0, #0	; 0x0
  57472c:	0a000064 	beq	5748c4 <_ZN9Character5cleanEv+0x71c>
  574730:	e08f100a 	add	r1, pc, sl
  574734:	eb076664 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  574738:	e35000ff 	cmp	r0, #255	; 0xff
  57473c:	e1a08000 	mov	r8, r0
  574740:	0a000033 	beq	574814 <_ZN9Character5cleanEv+0x66c>
  574744:	e59d5018 	ldr	r5, [sp, #24]
  574748:	e3550000 	cmp	r5, #0	; 0x0
  57474c:	0a000082 	beq	57495c <_ZN9Character5cleanEv+0x7b4>
  574750:	e5d53008 	ldrb	r3, [r5, #8]
  574754:	e1530008 	cmp	r3, r8
  574758:	0a000020 	beq	5747e0 <_ZN9Character5cleanEv+0x638>
  57475c:	e3550000 	cmp	r5, #0	; 0x0
  574760:	0a000007 	beq	574784 <_ZN9Character5cleanEv+0x5dc>
  574764:	e5953000 	ldr	r3, [r5]
  574768:	e3530002 	cmp	r3, #2	; 0x2
  57476c:	0a00002a 	beq	57481c <_ZN9Character5cleanEv+0x674>
  574770:	e1a00005 	mov	r0, r5
  574774:	e3a01001 	mov	r1, #1	; 0x1
  574778:	ebf8493e 	bl	386c78 <__aeabi_uwrite8+0x648>
  57477c:	e3500000 	cmp	r0, #0	; 0x0
  574780:	0a000010 	beq	5747c8 <_ZN9Character5cleanEv+0x620>
  574784:	e2866001 	add	r6, r6, #1	; 0x1
  574788:	e5973124 	ldr	r3, [r7, #292]
  57478c:	e3530000 	cmp	r3, #0	; 0x0
  574790:	1affff97 	bne	5745f4 <_ZN9Character5cleanEv+0x44c>
  574794:	e59d300c 	ldr	r3, [sp, #12]
  574798:	e1a0000b 	mov	r0, fp
  57479c:	e3a010a6 	mov	r1, #166	; 0xa6
  5747a0:	e59d2008 	ldr	r2, [sp, #8]
  5747a4:	ebf7f2f5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5747a8:	e5973124 	ldr	r3, [r7, #292]
  5747ac:	e5933010 	ldr	r3, [r3, #16]
  5747b0:	e5933020 	ldr	r3, [r3, #32]
  5747b4:	e5933064 	ldr	r3, [r3, #100]
  5747b8:	e1560003 	cmp	r6, r3
  5747bc:	baffff91 	blt	574608 <_ZN9Character5cleanEv+0x460>
  5747c0:	e28dd024 	add	sp, sp, #36	; 0x24
  5747c4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5747c8:	e1a00005 	mov	r0, r5
  5747cc:	e2866001 	add	r6, r6, #1	; 0x1
  5747d0:	eb075afb 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5747d4:	e1a00005 	mov	r0, r5
  5747d8:	ebf85fa1 	bl	38c664 <_ZdlPv>
  5747dc:	eaffffe9 	b	574788 <_ZN9Character5cleanEv+0x5e0>
  5747e0:	e5950004 	ldr	r0, [r5, #4]
  5747e4:	e3500000 	cmp	r0, #0	; 0x0
  5747e8:	0a000073 	beq	5749bc <_ZN9Character5cleanEv+0x814>
  5747ec:	e51f113c 	ldr	r1, [pc, #-316]	; 5746b8 <_ZN9Character5cleanEv+0x510>
  5747f0:	e08f1001 	add	r1, pc, r1
  5747f4:	eb076634 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  5747f8:	e5c50008 	strb	r0, [r5, #8]
  5747fc:	ebfc5249 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  574800:	e5903004 	ldr	r3, [r0, #4]
  574804:	e1a00004 	mov	r0, r4
  574808:	e59330e4 	ldr	r3, [r3, #228]
  57480c:	e5d31008 	ldrb	r1, [r3, #8]
  574810:	ebf965a0 	bl	3cde98 <_ZN11LevelObject21updateShaderTechniqueEb>
  574814:	e59d5018 	ldr	r5, [sp, #24]
  574818:	eaffffcf 	b	57475c <_ZN9Character5cleanEv+0x5b4>
  57481c:	e1a00005 	mov	r0, r5
  574820:	eb076172 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  574824:	eaffffd1 	b	574770 <_ZN9Character5cleanEv+0x5c8>
  574828:	e5943000 	ldr	r3, [r4]
  57482c:	e1a00004 	mov	r0, r4
  574830:	e1a0e00f 	mov	lr, pc
  574834:	e593f164 	ldr	pc, [r3, #356]
  574838:	ebfb4a84 	bl	447250 <_ZN6Weapon15cleanShootSoundEv>
  57483c:	e51f3188 	ldr	r3, [pc, #-392]	; 5746bc <_ZN9Character5cleanEv+0x514>
  574840:	e7956003 	ldr	r6, [r5, r3]
  574844:	e5968000 	ldr	r8, [r6]
  574848:	e3580000 	cmp	r8, #0	; 0x0
  57484c:	1afffe69 	bne	5741f8 <_ZN9Character5cleanEv+0x50>
  574850:	eb0e6fa0 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  574854:	e51f119c 	ldr	r1, [pc, #-412]	; 5746c0 <_ZN9Character5cleanEv+0x518>
  574858:	e30021df 	movw	r2, #479	; 0x1df
  57485c:	e3a03001 	mov	r3, #1	; 0x1
  574860:	e08f1001 	add	r1, pc, r1
  574864:	e1a07000 	mov	r7, r0
  574868:	e3a00f56 	mov	r0, #344	; 0x158
  57486c:	ebf85e8e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  574870:	e1a01007 	mov	r1, r7
  574874:	e1a08000 	mov	r8, r0
  574878:	ebff2f64 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  57487c:	e5868000 	str	r8, [r6]
  574880:	eafffe5c 	b	5741f8 <_ZN9Character5cleanEv+0x50>
  574884:	e1a00007 	mov	r0, r7
  574888:	ebf7f18a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  57488c:	e3500000 	cmp	r0, #0	; 0x0
  574890:	1a00003b 	bne	574984 <_ZN9Character5cleanEv+0x7dc>
  574894:	e5941700 	ldr	r1, [r4, #1792]
  574898:	eaffff39 	b	574584 <_ZN9Character5cleanEv+0x3dc>
  57489c:	e51f01e0 	ldr	r0, [pc, #-480]	; 5746c4 <_ZN9Character5cleanEv+0x51c>
  5748a0:	e3a010a6 	mov	r1, #166	; 0xa6
  5748a4:	e51f21e4 	ldr	r2, [pc, #-484]	; 5746c8 <_ZN9Character5cleanEv+0x520>
  5748a8:	e51f31e4 	ldr	r3, [pc, #-484]	; 5746cc <_ZN9Character5cleanEv+0x524>
  5748ac:	e08f0000 	add	r0, pc, r0
  5748b0:	e08f2002 	add	r2, pc, r2
  5748b4:	e08f3003 	add	r3, pc, r3
  5748b8:	ebf7f2b0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5748bc:	e5950004 	ldr	r0, [r5, #4]
  5748c0:	eaffff5c 	b	574638 <_ZN9Character5cleanEv+0x490>
  5748c4:	e51f01fc 	ldr	r0, [pc, #-508]	; 5746d0 <_ZN9Character5cleanEv+0x528>
  5748c8:	e3a010a6 	mov	r1, #166	; 0xa6
  5748cc:	e51f2200 	ldr	r2, [pc, #-512]	; 5746d4 <_ZN9Character5cleanEv+0x52c>
  5748d0:	e51f3200 	ldr	r3, [pc, #-512]	; 5746d8 <_ZN9Character5cleanEv+0x530>
  5748d4:	e08f0000 	add	r0, pc, r0
  5748d8:	e08f2002 	add	r2, pc, r2
  5748dc:	e08f3003 	add	r3, pc, r3
  5748e0:	ebf7f2a6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5748e4:	e5950004 	ldr	r0, [r5, #4]
  5748e8:	eaffff90 	b	574730 <_ZN9Character5cleanEv+0x588>
  5748ec:	e51f0218 	ldr	r0, [pc, #-536]	; 5746dc <_ZN9Character5cleanEv+0x534>
  5748f0:	e3a010a6 	mov	r1, #166	; 0xa6
  5748f4:	e51f221c 	ldr	r2, [pc, #-540]	; 5746e0 <_ZN9Character5cleanEv+0x538>
  5748f8:	e51f321c 	ldr	r3, [pc, #-540]	; 5746e4 <_ZN9Character5cleanEv+0x53c>
  5748fc:	e08f0000 	add	r0, pc, r0
  574900:	e08f2002 	add	r2, pc, r2
  574904:	e08f3003 	add	r3, pc, r3
  574908:	ebf7f29c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  57490c:	e59d5018 	ldr	r5, [sp, #24]
  574910:	eaffff83 	b	574724 <_ZN9Character5cleanEv+0x57c>
  574914:	e51f3234 	ldr	r3, [pc, #-564]	; 5746e8 <_ZN9Character5cleanEv+0x540>
  574918:	e7956003 	ldr	r6, [r5, r3]
  57491c:	e5960000 	ldr	r0, [r6]
  574920:	e3500000 	cmp	r0, #0	; 0x0
  574924:	0a00003b 	beq	574a18 <_ZN9Character5cleanEv+0x870>
  574928:	e1a01004 	mov	r1, r4
  57492c:	eb01c4c1 	bl	5e5c38 <_ZNK16AnimationManager19resetCombatAnimListER9Character>
  574930:	eafffec8 	b	574458 <_ZN9Character5cleanEv+0x2b0>
  574934:	e51f0250 	ldr	r0, [pc, #-592]	; 5746ec <_ZN9Character5cleanEv+0x544>
  574938:	e3a010a6 	mov	r1, #166	; 0xa6
  57493c:	e51f2254 	ldr	r2, [pc, #-596]	; 5746f0 <_ZN9Character5cleanEv+0x548>
  574940:	e51f3254 	ldr	r3, [pc, #-596]	; 5746f4 <_ZN9Character5cleanEv+0x54c>
  574944:	e08f0000 	add	r0, pc, r0
  574948:	e08f2002 	add	r2, pc, r2
  57494c:	e08f3003 	add	r3, pc, r3
  574950:	ebf7f28a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  574954:	e59d0018 	ldr	r0, [sp, #24]
  574958:	eaffff40 	b	574660 <_ZN9Character5cleanEv+0x4b8>
  57495c:	e51f026c 	ldr	r0, [pc, #-620]	; 5746f8 <_ZN9Character5cleanEv+0x550>
  574960:	e3a010a6 	mov	r1, #166	; 0xa6
  574964:	e51f2270 	ldr	r2, [pc, #-624]	; 5746fc <_ZN9Character5cleanEv+0x554>
  574968:	e51f3270 	ldr	r3, [pc, #-624]	; 574700 <_ZN9Character5cleanEv+0x558>
  57496c:	e08f0000 	add	r0, pc, r0
  574970:	e08f2002 	add	r2, pc, r2
  574974:	e08f3003 	add	r3, pc, r3
  574978:	ebf7f280 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  57497c:	e59d5018 	ldr	r5, [sp, #24]
  574980:	eaffff72 	b	574750 <_ZN9Character5cleanEv+0x5a8>
  574984:	e51f6288 	ldr	r6, [pc, #-648]	; 574704 <_ZN9Character5cleanEv+0x55c>
  574988:	e7958006 	ldr	r8, [r5, r6]
  57498c:	e1a00008 	mov	r0, r8
  574990:	ebfb599b 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  574994:	e1a00007 	mov	r0, r7
  574998:	ebf7f1f4 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  57499c:	e51f329c 	ldr	r3, [pc, #-668]	; 574708 <_ZN9Character5cleanEv+0x560>
  5749a0:	e1a00008 	mov	r0, r8
  5749a4:	e7951003 	ldr	r1, [r5, r3]
  5749a8:	e51f32a4 	ldr	r3, [pc, #-676]	; 57470c <_ZN9Character5cleanEv+0x564>
  5749ac:	e7952003 	ldr	r2, [r5, r3]
  5749b0:	ebf7f01a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5749b4:	e5941700 	ldr	r1, [r4, #1792]
  5749b8:	eafffef2 	b	574588 <_ZN9Character5cleanEv+0x3e0>
  5749bc:	e51f02b4 	ldr	r0, [pc, #-692]	; 574710 <_ZN9Character5cleanEv+0x568>
  5749c0:	e3a010a6 	mov	r1, #166	; 0xa6
  5749c4:	e51f22b8 	ldr	r2, [pc, #-696]	; 574714 <_ZN9Character5cleanEv+0x56c>
  5749c8:	e51f32b8 	ldr	r3, [pc, #-696]	; 574718 <_ZN9Character5cleanEv+0x570>
  5749cc:	e08f0000 	add	r0, pc, r0
  5749d0:	e08f2002 	add	r2, pc, r2
  5749d4:	e08f3003 	add	r3, pc, r3
  5749d8:	ebf7f268 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5749dc:	e5950004 	ldr	r0, [r5, #4]
  5749e0:	eaffff81 	b	5747ec <_ZN9Character5cleanEv+0x644>
  5749e4:	e28d701c 	add	r7, sp, #28	; 0x1c
  5749e8:	e5961008 	ldr	r1, [r6, #8]
  5749ec:	e1a00007 	mov	r0, r7
  5749f0:	ebf9648a 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  5749f4:	e594302c 	ldr	r3, [r4, #44]
  5749f8:	e51f02e4 	ldr	r0, [pc, #-740]	; 57471c <_ZN9Character5cleanEv+0x574>
  5749fc:	e59d101c 	ldr	r1, [sp, #28]
  574a00:	e08f0000 	add	r0, pc, r0
  574a04:	e593208c 	ldr	r2, [r3, #140]
  574a08:	eb0e413e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  574a0c:	e1a00007 	mov	r0, r7
  574a10:	ebfb775d 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  574a14:	eafffe4b 	b	574348 <_ZN9Character5cleanEv+0x1a0>
  574a18:	e51f1300 	ldr	r1, [pc, #-768]	; 574720 <_ZN9Character5cleanEv+0x578>
  574a1c:	e3a020c0 	mov	r2, #192	; 0xc0
  574a20:	e3a03001 	mov	r3, #1	; 0x1
  574a24:	e3a0004c 	mov	r0, #76	; 0x4c
  574a28:	e08f1001 	add	r1, pc, r1
  574a2c:	ebf85e1e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  574a30:	e1a07000 	mov	r7, r0
  574a34:	eb01c39f 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  574a38:	e1a00007 	mov	r0, r7
  574a3c:	e5867000 	str	r7, [r6]
  574a40:	eb01c3ed 	bl	5e59fc <_ZN16AnimationManager4initEv>
  574a44:	e5960000 	ldr	r0, [r6]
  574a48:	eaffffb6 	b	574928 <_ZN9Character5cleanEv+0x780>
