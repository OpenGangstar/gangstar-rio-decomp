/* _ZN7VehicleC1Eb
 * Vehicle::Vehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26488
 * Address: 0x0061a44c  Size: 0x680
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26488
 * Status: analysis listing
 */

0061a44c <_ZN7VehicleC1Eb>:
  61a44c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  61a450:	ed2d8b02 	vstmdb	sp!, {d8}
  61a454:	e59f83f0 	ldr	r8, [pc, #1008]	; 61a84c <_ZN7VehicleC1Eb+0x400>
  61a458:	ed9f8af8 	flds	s16, [pc, #992]
  61a45c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  61a460:	e1a04000 	mov	r4, r0
  61a464:	ebf6c0e0 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  61a468:	e59f33e0 	ldr	r3, [pc, #992]	; 61a850 <_ZN7VehicleC1Eb+0x404>
  61a46c:	e08f8008 	add	r8, pc, r8
  61a470:	e3a05000 	mov	r5, #0	; 0x0
  61a474:	ed848a22 	fsts	s16, [r4, #136]
  61a478:	e584506c 	str	r5, [r4, #108]
  61a47c:	e7983003 	ldr	r3, [r8, r3]
  61a480:	ed848a23 	fsts	s16, [r4, #140]
  61a484:	e5845070 	str	r5, [r4, #112]
  61a488:	ed848a24 	fsts	s16, [r4, #144]
  61a48c:	e2832e1e 	add	r2, r3, #480	; 0x1e0
  61a490:	e5845074 	str	r5, [r4, #116]
  61a494:	e5842004 	str	r2, [r4, #4]
  61a498:	e2833008 	add	r3, r3, #8	; 0x8
  61a49c:	e5845078 	str	r5, [r4, #120]
  61a4a0:	ed848a25 	fsts	s16, [r4, #148]
  61a4a4:	e5843000 	str	r3, [r4]
  61a4a8:	ed848a26 	fsts	s16, [r4, #152]
  61a4ac:	e584507c 	str	r5, [r4, #124]
  61a4b0:	e28400a0 	add	r0, r4, #160	; 0xa0
  61a4b4:	e5845080 	str	r5, [r4, #128]
  61a4b8:	e3e06000 	mvn	r6, #0	; 0x0
  61a4bc:	e584509c 	str	r5, [r4, #156]
  61a4c0:	e3a07001 	mov	r7, #1	; 0x1
  61a4c4:	ebf7242b 	bl	3e3578 <_ZN13CollisionMeshC1Ev>
  61a4c8:	eeff7a00 	fconsts	s15, #240
  61a4cc:	e59fa380 	ldr	sl, [pc, #896]	; 61a854 <_ZN7VehicleC1Eb+0x408>
  61a4d0:	ed848a3d 	fsts	s16, [r4, #244]
  61a4d4:	e58450dc 	str	r5, [r4, #220]
  61a4d8:	ed848a40 	fsts	s16, [r4, #256]
  61a4dc:	e58450e0 	str	r5, [r4, #224]
  61a4e0:	ed848a45 	fsts	s16, [r4, #276]
  61a4e4:	e58460e4 	str	r6, [r4, #228]
  61a4e8:	ed848a46 	fsts	s16, [r4, #280]
  61a4ec:	e5c450e8 	strb	r5, [r4, #232]
  61a4f0:	ed848a47 	fsts	s16, [r4, #284]
  61a4f4:	e5c450fc 	strb	r5, [r4, #252]
  61a4f8:	ed848a4e 	fsts	s16, [r4, #312]
  61a4fc:	e5c45104 	strb	r5, [r4, #260]
  61a500:	ed848a4f 	fsts	s16, [r4, #316]
  61a504:	e5845108 	str	r5, [r4, #264]
  61a508:	ed848a50 	fsts	s16, [r4, #320]
  61a50c:	e584510c 	str	r5, [r4, #268]
  61a510:	ed848a51 	fsts	s16, [r4, #324]
  61a514:	e5c45110 	strb	r5, [r4, #272]
  61a518:	ed848a52 	fsts	s16, [r4, #328]
  61a51c:	e5845120 	str	r5, [r4, #288]
  61a520:	ed848a53 	fsts	s16, [r4, #332]
  61a524:	e5845124 	str	r5, [r4, #292]
  61a528:	ed848a5b 	fsts	s16, [r4, #364]
  61a52c:	e5845128 	str	r5, [r4, #296]
  61a530:	ed848a5c 	fsts	s16, [r4, #368]
  61a534:	e584512c 	str	r5, [r4, #300]
  61a538:	ed848a5d 	fsts	s16, [r4, #372]
  61a53c:	e5845130 	str	r5, [r4, #304]
  61a540:	ed848a5e 	fsts	s16, [r4, #376]
  61a544:	e5845150 	str	r5, [r4, #336]
  61a548:	ed848a5f 	fsts	s16, [r4, #380]
  61a54c:	e5845154 	str	r5, [r4, #340]
  61a550:	e3a01f72 	mov	r1, #456	; 0x1c8
  61a554:	e5845158 	str	r5, [r4, #344]
  61a558:	ed848a60 	fsts	s16, [r4, #384]
  61a55c:	e798a00a 	ldr	sl, [r8, sl]
  61a560:	edc47a6e 	fsts	s15, [r4, #440]
  61a564:	e5845184 	str	r5, [r4, #388]
  61a568:	ed848a62 	fsts	s16, [r4, #392]
  61a56c:	e28aa008 	add	sl, sl, #8	; 0x8
  61a570:	ed848a63 	fsts	s16, [r4, #396]
  61a574:	ed848a64 	fsts	s16, [r4, #400]
  61a578:	ed848a65 	fsts	s16, [r4, #404]
  61a57c:	ed848a66 	fsts	s16, [r4, #408]
  61a580:	ed848a67 	fsts	s16, [r4, #412]
  61a584:	e58451a4 	str	r5, [r4, #420]
  61a588:	e3e02000 	mvn	r2, #0	; 0x0
  61a58c:	e5c451a8 	strb	r5, [r4, #424]
  61a590:	e3e03000 	mvn	r3, #0	; 0x0
  61a594:	e2840f7d 	add	r0, r4, #500	; 0x1f4
  61a598:	e18420f1 	strd	r2, [r4, r1]
  61a59c:	e284105c 	add	r1, r4, #92	; 0x5c
  61a5a0:	e5c451a9 	strb	r5, [r4, #425]
  61a5a4:	e58d100c 	str	r1, [sp, #12]
  61a5a8:	e3a09e41 	mov	r9, #1040	; 0x410
  61a5ac:	e5c451aa 	strb	r5, [r4, #426]
  61a5b0:	e3a0bffa 	mov	fp, #1000	; 0x3e8
  61a5b4:	e5c471ab 	strb	r7, [r4, #427]
  61a5b8:	e58461bc 	str	r6, [r4, #444]
  61a5bc:	e58451d0 	str	r5, [r4, #464]
  61a5c0:	e58451d4 	str	r5, [r4, #468]
  61a5c4:	e58451d8 	str	r5, [r4, #472]
  61a5c8:	e58451dc 	str	r5, [r4, #476]
  61a5cc:	e58451e0 	str	r5, [r4, #480]
  61a5d0:	e584a1c0 	str	sl, [r4, #448]
  61a5d4:	e5c451e8 	strb	r5, [r4, #488]
  61a5d8:	e58451ec 	str	r5, [r4, #492]
  61a5dc:	e5c451f0 	strb	r5, [r4, #496]
  61a5e0:	e58d2008 	str	r2, [sp, #8]
  61a5e4:	e58d3004 	str	r3, [sp, #4]
  61a5e8:	ebfffc7f 	bl	6197ec <_ZN7Vehicle13LightNodeInfoC1Ev>
  61a5ec:	e2840f89 	add	r0, r4, #548	; 0x224
  61a5f0:	ebfffc7d 	bl	6197ec <_ZN7Vehicle13LightNodeInfoC1Ev>
  61a5f4:	e2840f95 	add	r0, r4, #596	; 0x254
  61a5f8:	ebfffc7b 	bl	6197ec <_ZN7Vehicle13LightNodeInfoC1Ev>
  61a5fc:	eef77a00 	fconsts	s15, #112
  61a600:	ed9f7a8f 	flds	s14, [pc, #572]
  61a604:	ed847ab3 	fsts	s14, [r4, #716]
  61a608:	e59fc248 	ldr	ip, [pc, #584]	; 61a858 <_ZN7VehicleC1Eb+0x40c>
  61a60c:	ed848aa4 	fsts	s16, [r4, #656]
  61a610:	e5845284 	str	r5, [r4, #644]
  61a614:	ed848aa6 	fsts	s16, [r4, #664]
  61a618:	e5845288 	str	r5, [r4, #648]
  61a61c:	ed848aa7 	fsts	s16, [r4, #668]
  61a620:	e584528c 	str	r5, [r4, #652]
  61a624:	ed848aa8 	fsts	s16, [r4, #672]
  61a628:	ed848aa9 	fsts	s16, [r4, #676]
  61a62c:	ed848aaa 	fsts	s16, [r4, #680]
  61a630:	ed848aab 	fsts	s16, [r4, #684]
  61a634:	ed848aac 	fsts	s16, [r4, #688]
  61a638:	ed848aad 	fsts	s16, [r4, #692]
  61a63c:	ed848aae 	fsts	s16, [r4, #696]
  61a640:	ed848aaf 	fsts	s16, [r4, #700]
  61a644:	e58452c4 	str	r5, [r4, #708]
  61a648:	eeb67a00 	fconsts	s14, #96
  61a64c:	edc47aa5 	fsts	s15, [r4, #660]
  61a650:	edc47abe 	fsts	s15, [r4, #760]
  61a654:	e58452c8 	str	r5, [r4, #712]
  61a658:	ed848ab4 	fsts	s16, [r4, #720]
  61a65c:	ed848ab5 	fsts	s16, [r4, #724]
  61a660:	ed848ab6 	fsts	s16, [r4, #728]
  61a664:	e58452dc 	str	r5, [r4, #732]
  61a668:	e58452e0 	str	r5, [r4, #736]
  61a66c:	ed848ab9 	fsts	s16, [r4, #740]
  61a670:	ed848aba 	fsts	s16, [r4, #744]
  61a674:	ed848abb 	fsts	s16, [r4, #748]
  61a678:	e58452f0 	str	r5, [r4, #752]
  61a67c:	ed848abd 	fsts	s16, [r4, #756]
  61a680:	ed848ac1 	fsts	s16, [r4, #772]
  61a684:	ed848ac5 	fsts	s16, [r4, #788]
  61a688:	e5c47324 	strb	r7, [r4, #804]
  61a68c:	ed848aca 	fsts	s16, [r4, #808]
  61a690:	ed848acb 	fsts	s16, [r4, #812]
  61a694:	e3a00d0f 	mov	r0, #960	; 0x3c0
  61a698:	ed847ad2 	fsts	s14, [r4, #840]
  61a69c:	e798c00c 	ldr	ip, [r8, ip]
  61a6a0:	e59d2008 	ldr	r2, [sp, #8]
  61a6a4:	ed9f7a67 	flds	s14, [pc, #412]
  61a6a8:	e59d3004 	ldr	r3, [sp, #4]
  61a6ac:	e28cc00c 	add	ip, ip, #12	; 0xc
  61a6b0:	e28d1018 	add	r1, sp, #24	; 0x18
  61a6b4:	e284eb02 	add	lr, r4, #2048	; 0x800
  61a6b8:	e30e8c78 	movw	r8, #60536	; 0xec78
  61a6bc:	e28ee008 	add	lr, lr, #8	; 0x8
  61a6c0:	e18420f0 	strd	r2, [r4, r0]
  61a6c4:	edc47ad8 	fsts	s15, [r4, #864]
  61a6c8:	e584c3b0 	str	ip, [r4, #944]
  61a6cc:	ed848acc 	fsts	s16, [r4, #816]
  61a6d0:	e584c3b4 	str	ip, [r4, #948]
  61a6d4:	ed848acd 	fsts	s16, [r4, #820]
  61a6d8:	e584b370 	str	fp, [r4, #880]
  61a6dc:	ed848acf 	fsts	s16, [r4, #828]
  61a6e0:	ed848ad0 	fsts	s16, [r4, #832]
  61a6e4:	e5845344 	str	r5, [r4, #836]
  61a6e8:	e5c45350 	strb	r5, [r4, #848]
  61a6ec:	ed848ad7 	fsts	s16, [r4, #860]
  61a6f0:	e5845364 	str	r5, [r4, #868]
  61a6f4:	ed848adf 	fsts	s16, [r4, #892]
  61a6f8:	e5845374 	str	r5, [r4, #884]
  61a6fc:	ed848ae0 	fsts	s16, [r4, #896]
  61a700:	ed848ae1 	fsts	s16, [r4, #900]
  61a704:	ed848ae2 	fsts	s16, [r4, #904]
  61a708:	ed848ae3 	fsts	s16, [r4, #908]
  61a70c:	ed848ae4 	fsts	s16, [r4, #912]
  61a710:	e5c45394 	strb	r5, [r4, #916]
  61a714:	e34f8fff 	movt	r8, #65535	; 0xffff
  61a718:	e58453a0 	str	r5, [r4, #928]
  61a71c:	e59d000c 	ldr	r0, [sp, #12]
  61a720:	ed847ad3 	fsts	s14, [r4, #844]
  61a724:	e58453a4 	str	r5, [r4, #932]
  61a728:	e58463a8 	str	r6, [r4, #936]
  61a72c:	e58453ac 	str	r5, [r4, #940]
  61a730:	e58453c8 	str	r5, [r4, #968]
  61a734:	e58453cc 	str	r5, [r4, #972]
  61a738:	e58453d0 	str	r5, [r4, #976]
  61a73c:	e58453d4 	str	r5, [r4, #980]
  61a740:	e58453d8 	str	r5, [r4, #984]
  61a744:	e584a3b8 	str	sl, [r4, #952]
  61a748:	e18420f9 	strd	r2, [r4, r9]
  61a74c:	e3009438 	movw	r9, #1080	; 0x438
  61a750:	e18420f9 	strd	r2, [r4, r9]
  61a754:	e584c46c 	str	ip, [r4, #1132]
  61a758:	e18420fb 	strd	r2, [r4, fp]
  61a75c:	e584c464 	str	ip, [r4, #1124]
  61a760:	e584c468 	str	ip, [r4, #1128]
  61a764:	ee18ca10 	fmrs	ip, s16
  61a768:	e58453f0 	str	r5, [r4, #1008]
  61a76c:	e584c470 	str	ip, [r4, #1136]
  61a770:	e584c474 	str	ip, [r4, #1140]
  61a774:	e584c478 	str	ip, [r4, #1144]
  61a778:	e584c47c 	str	ip, [r4, #1148]
  61a77c:	e58453f4 	str	r5, [r4, #1012]
  61a780:	e58453f8 	str	r5, [r4, #1016]
  61a784:	e58453fc 	str	r5, [r4, #1020]
  61a788:	e5845400 	str	r5, [r4, #1024]
  61a78c:	e584a3e0 	str	sl, [r4, #992]
  61a790:	e5845418 	str	r5, [r4, #1048]
  61a794:	e584541c 	str	r5, [r4, #1052]
  61a798:	e5845420 	str	r5, [r4, #1056]
  61a79c:	e5845424 	str	r5, [r4, #1060]
  61a7a0:	e5845428 	str	r5, [r4, #1064]
  61a7a4:	e584a408 	str	sl, [r4, #1032]
  61a7a8:	e5845440 	str	r5, [r4, #1088]
  61a7ac:	e5845444 	str	r5, [r4, #1092]
  61a7b0:	e5845448 	str	r5, [r4, #1096]
  61a7b4:	e584544c 	str	r5, [r4, #1100]
  61a7b8:	e5845450 	str	r5, [r4, #1104]
  61a7bc:	e584a430 	str	sl, [r4, #1072]
  61a7c0:	e584545c 	str	r5, [r4, #1116]
  61a7c4:	e5c47460 	strb	r7, [r4, #1120]
  61a7c8:	e584c480 	str	ip, [r4, #1152]
  61a7cc:	ee17ca90 	fmrs	ip, s15
  61a7d0:	e5845484 	str	r5, [r4, #1156]
  61a7d4:	e584c498 	str	ip, [r4, #1176]
  61a7d8:	ee18ca10 	fmrs	ip, s16
  61a7dc:	e5845488 	str	r5, [r4, #1160]
  61a7e0:	e584c494 	str	ip, [r4, #1172]
  61a7e4:	e584c4ec 	str	ip, [r4, #1260]
  61a7e8:	e584c4f8 	str	ip, [r4, #1272]
  61a7ec:	e584c510 	str	ip, [r4, #1296]
  61a7f0:	e584c514 	str	ip, [r4, #1300]
  61a7f4:	e584548c 	str	r5, [r4, #1164]
  61a7f8:	e5845490 	str	r5, [r4, #1168]
  61a7fc:	e584549c 	str	r5, [r4, #1180]
  61a800:	e58454a0 	str	r5, [r4, #1184]
  61a804:	e58454a4 	str	r5, [r4, #1188]
  61a808:	e58454a8 	str	r5, [r4, #1192]
  61a80c:	e58454ac 	str	r5, [r4, #1196]
  61a810:	e58454b0 	str	r5, [r4, #1200]
  61a814:	e58454b4 	str	r5, [r4, #1204]
  61a818:	e58454b8 	str	r5, [r4, #1208]
  61a81c:	e58454bc 	str	r5, [r4, #1212]
  61a820:	e58454c0 	str	r5, [r4, #1216]
  61a824:	e58454c4 	str	r5, [r4, #1220]
  61a828:	e58454c8 	str	r5, [r4, #1224]
  61a82c:	e58454cc 	str	r5, [r4, #1228]
  61a830:	e58454d0 	str	r5, [r4, #1232]
  61a834:	e58454d4 	str	r5, [r4, #1236]
  61a838:	e58454d8 	str	r5, [r4, #1240]
  61a83c:	ea000008 	b	61a864 <_ZN7VehicleC1Eb+0x418>
  61a840:	00000000 	.word	0x00000000
  61a844:	3fc90fdb 	.word	0x3fc90fdb
  61a848:	3f19999a 	.word	0x3f19999a
  61a84c:	0086b038 	.word	0x0086b038
  61a850:	00002aac 	.word	0x00002aac
  61a854:	00002e28 	.word	0x00002e28
  61a858:	000041b8 	.word	0x000041b8
  61a85c:	447a0000 	.word	0x447a0000
  61a860:	40b1c71c 	.word	0x40b1c71c
  61a864:	e58454dc 	str	r5, [r4, #1244]
  61a868:	e58454e0 	str	r5, [r4, #1248]
  61a86c:	e58454e4 	str	r5, [r4, #1252]
  61a870:	e58464e8 	str	r6, [r4, #1256]
  61a874:	e5c454f4 	strb	r5, [r4, #1268]
  61a878:	e5c454f5 	strb	r5, [r4, #1269]
  61a87c:	e5c4750c 	strb	r7, [r4, #1292]
  61a880:	e5845518 	str	r5, [r4, #1304]
  61a884:	e584c520 	str	ip, [r4, #1312]
  61a888:	e584c524 	str	ip, [r4, #1316]
  61a88c:	ee17ca90 	fmrs	ip, s15
  61a890:	e584651c 	str	r6, [r4, #1308]
  61a894:	ed5f7a10 	flds	s15, [pc, #-64]
  61a898:	e584c5a0 	str	ip, [r4, #1440]
  61a89c:	ee18ca10 	fmrs	ip, s16
  61a8a0:	e5847530 	str	r7, [r4, #1328]
  61a8a4:	e584c52c 	str	ip, [r4, #1324]
  61a8a8:	e584c534 	str	ip, [r4, #1332]
  61a8ac:	e584c538 	str	ip, [r4, #1336]
  61a8b0:	e584c53c 	str	ip, [r4, #1340]
  61a8b4:	e584c550 	str	ip, [r4, #1360]
  61a8b8:	e584c554 	str	ip, [r4, #1364]
  61a8bc:	e584c5a4 	str	ip, [r4, #1444]
  61a8c0:	e584c5a8 	str	ip, [r4, #1448]
  61a8c4:	e584c5bc 	str	ip, [r4, #1468]
  61a8c8:	e584c5c0 	str	ip, [r4, #1472]
  61a8cc:	e584c5c4 	str	ip, [r4, #1476]
  61a8d0:	e3a0c064 	mov	ip, #100	; 0x64
  61a8d4:	e5c47544 	strb	r7, [r4, #1348]
  61a8d8:	e5c4554c 	strb	r5, [r4, #1356]
  61a8dc:	e5c4554d 	strb	r5, [r4, #1357]
  61a8e0:	e5c4554e 	strb	r5, [r4, #1358]
  61a8e4:	e5845558 	str	r5, [r4, #1368]
  61a8e8:	e584555c 	str	r5, [r4, #1372]
  61a8ec:	e5845560 	str	r5, [r4, #1376]
  61a8f0:	e5845564 	str	r5, [r4, #1380]
  61a8f4:	e5c4556c 	strb	r5, [r4, #1388]
  61a8f8:	e5c4556d 	strb	r5, [r4, #1389]
  61a8fc:	e5846570 	str	r6, [r4, #1392]
  61a900:	e584557c 	str	r5, [r4, #1404]
  61a904:	e5845580 	str	r5, [r4, #1408]
  61a908:	e5845590 	str	r5, [r4, #1424]
  61a90c:	e5c45594 	strb	r5, [r4, #1428]
  61a910:	e5c455c8 	strb	r5, [r4, #1480]
  61a914:	e5c455c9 	strb	r5, [r4, #1481]
  61a918:	e58455cc 	str	r5, [r4, #1484]
  61a91c:	e584c5d8 	str	ip, [r4, #1496]
  61a920:	e584c5dc 	str	ip, [r4, #1500]
  61a924:	e3a0cc06 	mov	ip, #1536	; 0x600
  61a928:	e5c455d0 	strb	r5, [r4, #1488]
  61a92c:	e5c455d1 	strb	r5, [r4, #1489]
  61a930:	e18420fc 	strd	r2, [r4, ip]
  61a934:	e300c628 	movw	ip, #1576	; 0x628
  61a938:	e18420fc 	strd	r2, [r4, ip]
  61a93c:	e3a0ce65 	mov	ip, #1616	; 0x650
  61a940:	e18420fc 	strd	r2, [r4, ip]
  61a944:	e300c678 	movw	ip, #1656	; 0x678
  61a948:	e18420fc 	strd	r2, [r4, ip]
  61a94c:	e3a0ce7a 	mov	ip, #1952	; 0x7a0
  61a950:	e58455e0 	str	r5, [r4, #1504]
  61a954:	e58465e8 	str	r6, [r4, #1512]
  61a958:	e58455ec 	str	r5, [r4, #1516]
  61a95c:	e5845608 	str	r5, [r4, #1544]
  61a960:	e584560c 	str	r5, [r4, #1548]
  61a964:	e5845610 	str	r5, [r4, #1552]
  61a968:	e5845614 	str	r5, [r4, #1556]
  61a96c:	e5845618 	str	r5, [r4, #1560]
  61a970:	e584a5f8 	str	sl, [r4, #1528]
  61a974:	e5845630 	str	r5, [r4, #1584]
  61a978:	e5845634 	str	r5, [r4, #1588]
  61a97c:	e5845638 	str	r5, [r4, #1592]
  61a980:	e584563c 	str	r5, [r4, #1596]
  61a984:	e5845640 	str	r5, [r4, #1600]
  61a988:	e584a620 	str	sl, [r4, #1568]
  61a98c:	e5845658 	str	r5, [r4, #1624]
  61a990:	e584565c 	str	r5, [r4, #1628]
  61a994:	e5845660 	str	r5, [r4, #1632]
  61a998:	e5845664 	str	r5, [r4, #1636]
  61a99c:	e5845668 	str	r5, [r4, #1640]
  61a9a0:	e584a648 	str	sl, [r4, #1608]
  61a9a4:	e5845680 	str	r5, [r4, #1664]
  61a9a8:	e5845684 	str	r5, [r4, #1668]
  61a9ac:	e5845688 	str	r5, [r4, #1672]
  61a9b0:	e584568c 	str	r5, [r4, #1676]
  61a9b4:	e5845690 	str	r5, [r4, #1680]
  61a9b8:	e584a670 	str	sl, [r4, #1648]
  61a9bc:	e58456b0 	str	r5, [r4, #1712]
  61a9c0:	e58486b8 	str	r8, [r4, #1720]
  61a9c4:	e18420fc 	strd	r2, [r4, ip]
  61a9c8:	ee18ca10 	fmrs	ip, s16
  61a9cc:	ee173a90 	fmrs	r3, s15
  61a9d0:	e584c708 	str	ip, [r4, #1800]
  61a9d4:	e58436d4 	str	r3, [r4, #1748]
  61a9d8:	ed5f7a60 	flds	s15, [pc, #-384]
  61a9dc:	e584c6c4 	str	ip, [r4, #1732]
  61a9e0:	e584c704 	str	ip, [r4, #1796]
  61a9e4:	e584b6bc 	str	fp, [r4, #1724]
  61a9e8:	e584a798 	str	sl, [r4, #1944]
  61a9ec:	e5c456c0 	strb	r5, [r4, #1728]
  61a9f0:	e5c456c1 	strb	r5, [r4, #1729]
  61a9f4:	e5c456c2 	strb	r5, [r4, #1730]
  61a9f8:	e5c456d0 	strb	r5, [r4, #1744]
  61a9fc:	e58456ec 	str	r5, [r4, #1772]
  61aa00:	e58456f0 	str	r5, [r4, #1776]
  61aa04:	e58456f4 	str	r5, [r4, #1780]
  61aa08:	e5c47700 	strb	r7, [r4, #1792]
  61aa0c:	e5c4570c 	strb	r5, [r4, #1804]
  61aa10:	e5c45790 	strb	r5, [r4, #1936]
  61aa14:	e5c45791 	strb	r5, [r4, #1937]
  61aa18:	e5c45792 	strb	r5, [r4, #1938]
  61aa1c:	e5c45793 	strb	r5, [r4, #1939]
  61aa20:	e5c45794 	strb	r5, [r4, #1940]
  61aa24:	e5c45795 	strb	r5, [r4, #1941]
  61aa28:	e58457a8 	str	r5, [r4, #1960]
  61aa2c:	e58457ac 	str	r5, [r4, #1964]
  61aa30:	e58457b0 	str	r5, [r4, #1968]
  61aa34:	e58457b4 	str	r5, [r4, #1972]
  61aa38:	e58457b8 	str	r5, [r4, #1976]
  61aa3c:	e5c457c0 	strb	r5, [r4, #1984]
  61aa40:	e58467c4 	str	r6, [r4, #1988]
  61aa44:	e58467c8 	str	r6, [r4, #1992]
  61aa48:	e5c457d8 	strb	r5, [r4, #2008]
  61aa4c:	edc47ac7 	fsts	s15, [r4, #796]
  61aa50:	e5c457d9 	strb	r5, [r4, #2009]
  61aa54:	e5c457e0 	strb	r5, [r4, #2016]
  61aa58:	e5c457ec 	strb	r5, [r4, #2028]
  61aa5c:	e521e004 	str	lr, [r1, #-4]!
  61aa60:	e5846810 	str	r6, [r4, #2064]
  61aa64:	e5845500 	str	r5, [r4, #1280]
  61aa68:	e5c476c8 	strb	r7, [r4, #1736]
  61aa6c:	e5c457ed 	strb	r5, [r4, #2029]
  61aa70:	e5c457ee 	strb	r5, [r4, #2030]
  61aa74:	e5c457ef 	strb	r5, [r4, #2031]
  61aa78:	e5c457f0 	strb	r5, [r4, #2032]
  61aa7c:	e58457f8 	str	r5, [r4, #2040]
  61aa80:	e58457fc 	str	r5, [r4, #2044]
  61aa84:	e5846800 	str	r6, [r4, #2048]
  61aa88:	e5c47804 	strb	r7, [r4, #2052]
  61aa8c:	e5845808 	str	r5, [r4, #2056]
  61aa90:	e584580c 	str	r5, [r4, #2060]
  61aa94:	e5c47814 	strb	r7, [r4, #2068]
  61aa98:	e5845818 	str	r5, [r4, #2072]
  61aa9c:	e5c454fc 	strb	r5, [r4, #1276]
  61aaa0:	ebfdec14 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  61aaa4:	e28d1018 	add	r1, sp, #24	; 0x18
  61aaa8:	e2843e7f 	add	r3, r4, #2032	; 0x7f0
  61aaac:	e59d000c 	ldr	r0, [sp, #12]
  61aab0:	e2833008 	add	r3, r3, #8	; 0x8
  61aab4:	e5213008 	str	r3, [r1, #-8]!
  61aab8:	ebfdec0e 	bl	595af8 <_ZNSt6vectorIPN11LevelObject22AttachedParticleSystemE13GameAllocatorIS2_EE9push_backERKS2_>
  61aabc:	e1a00004 	mov	r0, r4
  61aac0:	e28dd01c 	add	sp, sp, #28	; 0x1c
  61aac4:	ecbd8b02 	vldmia	sp!, {d8}
  61aac8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
