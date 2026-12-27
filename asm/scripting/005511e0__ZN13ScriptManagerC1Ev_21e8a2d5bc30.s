/* _ZN13ScriptManagerC1Ev
 * ScriptManager::ScriptManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19728
 * Address: 0x005511e0  Size: 0x1a30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 19728
 * Status: analysis listing
 */

005511e0 <_ZN13ScriptManagerC1Ev>:
  5511e0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5511e4:	e59f5ff4 	ldr	r5, [pc, #4084]	; 5521e0 <_ZN13ScriptManagerC1Ev+0x1000>
  5511e8:	e59f2ff4 	ldr	r2, [pc, #4084]	; 5521e4 <_ZN13ScriptManagerC1Ev+0x1004>
  5511ec:	e2803e51 	add	r3, r0, #1296	; 0x510
  5511f0:	e08f5005 	add	r5, pc, r5
  5511f4:	e1a04000 	mov	r4, r0
  5511f8:	e2833004 	add	r3, r3, #4	; 0x4
  5511fc:	e59f1fe4 	ldr	r1, [pc, #4068]	; 5521e8 <_ZN13ScriptManagerC1Ev+0x1008>
  551200:	e7952002 	ldr	r2, [r5, r2]
  551204:	e24dd00c 	sub	sp, sp, #12	; 0xc
  551208:	e3a06000 	mov	r6, #0	; 0x0
  55120c:	e3a09008 	mov	r9, #8	; 0x8
  551210:	e5806008 	str	r6, [r0, #8]
  551214:	e3e08000 	mvn	r8, #0	; 0x0
  551218:	e580600c 	str	r6, [r0, #12]
  55121c:	e3a0a001 	mov	sl, #1	; 0x1
  551220:	e5808004 	str	r8, [r0, #4]
  551224:	e08f1001 	add	r1, pc, r1
  551228:	e5806010 	str	r6, [r0, #16]
  55122c:	e2822008 	add	r2, r2, #8	; 0x8
  551230:	e5c06020 	strb	r6, [r0, #32]
  551234:	e2847e5a 	add	r7, r4, #1440	; 0x5a0
  551238:	e5802000 	str	r2, [r0]
  55123c:	e28d2004 	add	r2, sp, #4	; 0x4
  551240:	e5c46021 	strb	r6, [r4, #33]
  551244:	e2800e57 	add	r0, r0, #1392	; 0x570
  551248:	e5c4a022 	strb	sl, [r4, #34]
  55124c:	e5846028 	str	r6, [r4, #40]
  551250:	e584602c 	str	r6, [r4, #44]
  551254:	e584647c 	str	r6, [r4, #1148]
  551258:	e5846480 	str	r6, [r4, #1152]
  55125c:	e584648c 	str	r6, [r4, #1164]
  551260:	e5846490 	str	r6, [r4, #1168]
  551264:	e5846494 	str	r6, [r4, #1172]
  551268:	e5846498 	str	r6, [r4, #1176]
  55126c:	e584649c 	str	r6, [r4, #1180]
  551270:	e5c4a4a0 	strb	sl, [r4, #1184]
  551274:	e58464a4 	str	r6, [r4, #1188]
  551278:	e58464a8 	str	r6, [r4, #1192]
  55127c:	e58464b4 	str	r6, [r4, #1204]
  551280:	e58464c4 	str	r6, [r4, #1220]
  551284:	e58464d4 	str	r6, [r4, #1236]
  551288:	e58464e4 	str	r6, [r4, #1252]
  55128c:	e58464f4 	str	r6, [r4, #1268]
  551290:	e5846504 	str	r6, [r4, #1284]
  551294:	e5846514 	str	r6, [r4, #1300]
  551298:	e5836010 	str	r6, [r3, #16]
  55129c:	e5849534 	str	r9, [r4, #1332]
  5512a0:	e5846538 	str	r6, [r4, #1336]
  5512a4:	e5c4653c 	strb	r6, [r4, #1340]
  5512a8:	e5846540 	str	r6, [r4, #1344]
  5512ac:	e5846544 	str	r6, [r4, #1348]
  5512b0:	e5846550 	str	r6, [r4, #1360]
  5512b4:	e5846554 	str	r6, [r4, #1364]
  5512b8:	e5846558 	str	r6, [r4, #1368]
  5512bc:	e584655c 	str	r6, [r4, #1372]
  5512c0:	e5846560 	str	r6, [r4, #1376]
  5512c4:	e5846564 	str	r6, [r4, #1380]
  5512c8:	ebfa8f5e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5512cc:	e2843e46 	add	r3, r4, #1120	; 0x460
  5512d0:	e2833004 	add	r3, r3, #4	; 0x4
  5512d4:	e284ce47 	add	ip, r4, #1136	; 0x470
  5512d8:	e08cc009 	add	ip, ip, r9
  5512dc:	e284ee45 	add	lr, r4, #1104	; 0x450
  5512e0:	e083b009 	add	fp, r3, r9
  5512e4:	e5848824 	str	r8, [r4, #2084]
  5512e8:	e5c46574 	strb	r6, [r4, #1396]
  5512ec:	e1a01006 	mov	r1, r6
  5512f0:	e5c46575 	strb	r6, [r4, #1397]
  5512f4:	e3002428 	movw	r2, #1064	; 0x428
  5512f8:	e5c46576 	strb	r6, [r4, #1398]
  5512fc:	e2840030 	add	r0, r4, #48	; 0x30
  551300:	e5c46577 	strb	r6, [r4, #1399]
  551304:	e5846578 	str	r6, [r4, #1400]
  551308:	e584657c 	str	r6, [r4, #1404]
  55130c:	e5846580 	str	r6, [r4, #1408]
  551310:	e5846584 	str	r6, [r4, #1412]
  551314:	e5846588 	str	r6, [r4, #1416]
  551318:	e584658c 	str	r6, [r4, #1420]
  55131c:	e5846590 	str	r6, [r4, #1424]
  551320:	e5846594 	str	r6, [r4, #1428]
  551324:	e5846598 	str	r6, [r4, #1432]
  551328:	e5c4659c 	strb	r6, [r4, #1436]
  55132c:	e58475a0 	str	r7, [r4, #1440]
  551330:	e58475a4 	str	r7, [r4, #1444]
  551334:	e5c465a8 	strb	r6, [r4, #1448]
  551338:	e584671c 	str	r6, [r4, #1820]
  55133c:	e5848720 	str	r8, [r4, #1824]
  551340:	e5c46828 	strb	r6, [r4, #2088]
  551344:	e5846458 	str	r6, [r4, #1112]
  551348:	e584645c 	str	r6, [r4, #1116]
  55134c:	e58e6010 	str	r6, [lr, #16]
  551350:	e5846464 	str	r6, [r4, #1124]
  551354:	e5836004 	str	r6, [r3, #4]
  551358:	e58b6000 	str	r6, [fp]
  55135c:	e5846470 	str	r6, [r4, #1136]
  551360:	e5846474 	str	r6, [r4, #1140]
  551364:	e58c6000 	str	r6, [ip]
  551368:	ebf87e00 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  55136c:	e1a01006 	mov	r1, r6
  551370:	e287000c 	add	r0, r7, #12	; 0xc
  551374:	e3a02e17 	mov	r2, #368	; 0x170
  551378:	ebf87dfc 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  55137c:	e59f3e68 	ldr	r3, [pc, #3688]	; 5521ec <_ZN13ScriptManagerC1Ev+0x100c>
  551380:	e1a0100a 	mov	r1, sl
  551384:	e1a00004 	mov	r0, r4
  551388:	e7952003 	ldr	r2, [r5, r3]
  55138c:	eb000860 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551390:	e59f3e58 	ldr	r3, [pc, #3672]	; 5521f0 <_ZN13ScriptManagerC1Ev+0x1010>
  551394:	e1a01009 	mov	r1, r9
  551398:	e1a00004 	mov	r0, r4
  55139c:	e7952003 	ldr	r2, [r5, r3]
  5513a0:	eb00085b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5513a4:	e59f3e48 	ldr	r3, [pc, #3656]	; 5521f4 <_ZN13ScriptManagerC1Ev+0x1014>
  5513a8:	e1a01006 	mov	r1, r6
  5513ac:	e1a00004 	mov	r0, r4
  5513b0:	e7952003 	ldr	r2, [r5, r3]
  5513b4:	eb000856 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5513b8:	e59f3e38 	ldr	r3, [pc, #3640]	; 5521f8 <_ZN13ScriptManagerC1Ev+0x1018>
  5513bc:	e3a01009 	mov	r1, #9	; 0x9
  5513c0:	e1a00004 	mov	r0, r4
  5513c4:	e7952003 	ldr	r2, [r5, r3]
  5513c8:	eb000851 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5513cc:	e59f3e28 	ldr	r3, [pc, #3624]	; 5521fc <_ZN13ScriptManagerC1Ev+0x101c>
  5513d0:	e3a01002 	mov	r1, #2	; 0x2
  5513d4:	e1a00004 	mov	r0, r4
  5513d8:	e7952003 	ldr	r2, [r5, r3]
  5513dc:	eb00084c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5513e0:	e59f3e18 	ldr	r3, [pc, #3608]	; 552200 <_ZN13ScriptManagerC1Ev+0x1020>
  5513e4:	e3a01003 	mov	r1, #3	; 0x3
  5513e8:	e1a00004 	mov	r0, r4
  5513ec:	e7952003 	ldr	r2, [r5, r3]
  5513f0:	eb000847 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5513f4:	e59f3e08 	ldr	r3, [pc, #3592]	; 552204 <_ZN13ScriptManagerC1Ev+0x1024>
  5513f8:	e3a01004 	mov	r1, #4	; 0x4
  5513fc:	e1a00004 	mov	r0, r4
  551400:	e7952003 	ldr	r2, [r5, r3]
  551404:	eb000842 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551408:	e59f3df8 	ldr	r3, [pc, #3576]	; 552208 <_ZN13ScriptManagerC1Ev+0x1028>
  55140c:	e3a01005 	mov	r1, #5	; 0x5
  551410:	e1a00004 	mov	r0, r4
  551414:	e7952003 	ldr	r2, [r5, r3]
  551418:	eb00083d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55141c:	e59f3de8 	ldr	r3, [pc, #3560]	; 55220c <_ZN13ScriptManagerC1Ev+0x102c>
  551420:	e3a01006 	mov	r1, #6	; 0x6
  551424:	e1a00004 	mov	r0, r4
  551428:	e7952003 	ldr	r2, [r5, r3]
  55142c:	eb000838 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551430:	e59f3dd8 	ldr	r3, [pc, #3544]	; 552210 <_ZN13ScriptManagerC1Ev+0x1030>
  551434:	e3a01007 	mov	r1, #7	; 0x7
  551438:	e1a00004 	mov	r0, r4
  55143c:	e7952003 	ldr	r2, [r5, r3]
  551440:	eb000833 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551444:	e59f3dc8 	ldr	r3, [pc, #3528]	; 552214 <_ZN13ScriptManagerC1Ev+0x1034>
  551448:	e3a01010 	mov	r1, #16	; 0x10
  55144c:	e1a00004 	mov	r0, r4
  551450:	e7952003 	ldr	r2, [r5, r3]
  551454:	eb00082e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551458:	e59f3db8 	ldr	r3, [pc, #3512]	; 552218 <_ZN13ScriptManagerC1Ev+0x1038>
  55145c:	e3a01011 	mov	r1, #17	; 0x11
  551460:	e1a00004 	mov	r0, r4
  551464:	e7952003 	ldr	r2, [r5, r3]
  551468:	eb000829 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55146c:	e59f3da8 	ldr	r3, [pc, #3496]	; 55221c <_ZN13ScriptManagerC1Ev+0x103c>
  551470:	e3a01012 	mov	r1, #18	; 0x12
  551474:	e1a00004 	mov	r0, r4
  551478:	e7952003 	ldr	r2, [r5, r3]
  55147c:	eb000824 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551480:	e59f3d98 	ldr	r3, [pc, #3480]	; 552220 <_ZN13ScriptManagerC1Ev+0x1040>
  551484:	e3a01013 	mov	r1, #19	; 0x13
  551488:	e1a00004 	mov	r0, r4
  55148c:	e7952003 	ldr	r2, [r5, r3]
  551490:	eb00081f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551494:	e59f3d88 	ldr	r3, [pc, #3464]	; 552224 <_ZN13ScriptManagerC1Ev+0x1044>
  551498:	e3a0100b 	mov	r1, #11	; 0xb
  55149c:	e1a00004 	mov	r0, r4
  5514a0:	e7952003 	ldr	r2, [r5, r3]
  5514a4:	eb00081a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5514a8:	e59f3d78 	ldr	r3, [pc, #3448]	; 552228 <_ZN13ScriptManagerC1Ev+0x1048>
  5514ac:	e3a0100c 	mov	r1, #12	; 0xc
  5514b0:	e1a00004 	mov	r0, r4
  5514b4:	e7952003 	ldr	r2, [r5, r3]
  5514b8:	eb000815 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5514bc:	e59f3d68 	ldr	r3, [pc, #3432]	; 55222c <_ZN13ScriptManagerC1Ev+0x104c>
  5514c0:	e3a0100d 	mov	r1, #13	; 0xd
  5514c4:	e1a00004 	mov	r0, r4
  5514c8:	e7952003 	ldr	r2, [r5, r3]
  5514cc:	eb000810 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5514d0:	e59f3d58 	ldr	r3, [pc, #3416]	; 552230 <_ZN13ScriptManagerC1Ev+0x1050>
  5514d4:	e3a0100e 	mov	r1, #14	; 0xe
  5514d8:	e1a00004 	mov	r0, r4
  5514dc:	e7952003 	ldr	r2, [r5, r3]
  5514e0:	eb00080b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5514e4:	e59f3d48 	ldr	r3, [pc, #3400]	; 552234 <_ZN13ScriptManagerC1Ev+0x1054>
  5514e8:	e3a0100f 	mov	r1, #15	; 0xf
  5514ec:	e1a00004 	mov	r0, r4
  5514f0:	e7952003 	ldr	r2, [r5, r3]
  5514f4:	eb000806 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5514f8:	e59f3d38 	ldr	r3, [pc, #3384]	; 552238 <_ZN13ScriptManagerC1Ev+0x1058>
  5514fc:	e3a01014 	mov	r1, #20	; 0x14
  551500:	e1a00004 	mov	r0, r4
  551504:	e7952003 	ldr	r2, [r5, r3]
  551508:	eb000801 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55150c:	e59f3d28 	ldr	r3, [pc, #3368]	; 55223c <_ZN13ScriptManagerC1Ev+0x105c>
  551510:	e3a01015 	mov	r1, #21	; 0x15
  551514:	e1a00004 	mov	r0, r4
  551518:	e7952003 	ldr	r2, [r5, r3]
  55151c:	eb0007fc 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551520:	e59f3d18 	ldr	r3, [pc, #3352]	; 552240 <_ZN13ScriptManagerC1Ev+0x1060>
  551524:	e3a01016 	mov	r1, #22	; 0x16
  551528:	e1a00004 	mov	r0, r4
  55152c:	e7952003 	ldr	r2, [r5, r3]
  551530:	eb0007f7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551534:	e59f3d08 	ldr	r3, [pc, #3336]	; 552244 <_ZN13ScriptManagerC1Ev+0x1064>
  551538:	e3a01017 	mov	r1, #23	; 0x17
  55153c:	e1a00004 	mov	r0, r4
  551540:	e7952003 	ldr	r2, [r5, r3]
  551544:	eb0007f2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551548:	e59f3cf8 	ldr	r3, [pc, #3320]	; 552248 <_ZN13ScriptManagerC1Ev+0x1068>
  55154c:	e3a01018 	mov	r1, #24	; 0x18
  551550:	e1a00004 	mov	r0, r4
  551554:	e7952003 	ldr	r2, [r5, r3]
  551558:	eb0007ed 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55155c:	e59f3ce8 	ldr	r3, [pc, #3304]	; 55224c <_ZN13ScriptManagerC1Ev+0x106c>
  551560:	e3a01019 	mov	r1, #25	; 0x19
  551564:	e1a00004 	mov	r0, r4
  551568:	e7952003 	ldr	r2, [r5, r3]
  55156c:	eb0007e8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551570:	e59f3cd8 	ldr	r3, [pc, #3288]	; 552250 <_ZN13ScriptManagerC1Ev+0x1070>
  551574:	e3a0101a 	mov	r1, #26	; 0x1a
  551578:	e1a00004 	mov	r0, r4
  55157c:	e7952003 	ldr	r2, [r5, r3]
  551580:	eb0007e3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551584:	e59f3cc8 	ldr	r3, [pc, #3272]	; 552254 <_ZN13ScriptManagerC1Ev+0x1074>
  551588:	e3a0101b 	mov	r1, #27	; 0x1b
  55158c:	e1a00004 	mov	r0, r4
  551590:	e7952003 	ldr	r2, [r5, r3]
  551594:	eb0007de 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551598:	e59f3cb8 	ldr	r3, [pc, #3256]	; 552258 <_ZN13ScriptManagerC1Ev+0x1078>
  55159c:	e3a0101c 	mov	r1, #28	; 0x1c
  5515a0:	e1a00004 	mov	r0, r4
  5515a4:	e7952003 	ldr	r2, [r5, r3]
  5515a8:	eb0007d9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5515ac:	e59f3ca8 	ldr	r3, [pc, #3240]	; 55225c <_ZN13ScriptManagerC1Ev+0x107c>
  5515b0:	e3a0101d 	mov	r1, #29	; 0x1d
  5515b4:	e1a00004 	mov	r0, r4
  5515b8:	e7952003 	ldr	r2, [r5, r3]
  5515bc:	eb0007d4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5515c0:	e59f3c98 	ldr	r3, [pc, #3224]	; 552260 <_ZN13ScriptManagerC1Ev+0x1080>
  5515c4:	e3a0101e 	mov	r1, #30	; 0x1e
  5515c8:	e1a00004 	mov	r0, r4
  5515cc:	e7952003 	ldr	r2, [r5, r3]
  5515d0:	eb0007cf 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5515d4:	e59f3c88 	ldr	r3, [pc, #3208]	; 552264 <_ZN13ScriptManagerC1Ev+0x1084>
  5515d8:	e3a0101f 	mov	r1, #31	; 0x1f
  5515dc:	e1a00004 	mov	r0, r4
  5515e0:	e7952003 	ldr	r2, [r5, r3]
  5515e4:	eb0007ca 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5515e8:	e59f3c78 	ldr	r3, [pc, #3192]	; 552268 <_ZN13ScriptManagerC1Ev+0x1088>
  5515ec:	e3a01020 	mov	r1, #32	; 0x20
  5515f0:	e1a00004 	mov	r0, r4
  5515f4:	e7952003 	ldr	r2, [r5, r3]
  5515f8:	eb0007c5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5515fc:	e59f3c68 	ldr	r3, [pc, #3176]	; 55226c <_ZN13ScriptManagerC1Ev+0x108c>
  551600:	e3a01021 	mov	r1, #33	; 0x21
  551604:	e1a00004 	mov	r0, r4
  551608:	e7952003 	ldr	r2, [r5, r3]
  55160c:	eb0007c0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551610:	e59f3c58 	ldr	r3, [pc, #3160]	; 552270 <_ZN13ScriptManagerC1Ev+0x1090>
  551614:	e3a01022 	mov	r1, #34	; 0x22
  551618:	e1a00004 	mov	r0, r4
  55161c:	e7952003 	ldr	r2, [r5, r3]
  551620:	eb0007bb 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551624:	e59f3c48 	ldr	r3, [pc, #3144]	; 552274 <_ZN13ScriptManagerC1Ev+0x1094>
  551628:	e3a01023 	mov	r1, #35	; 0x23
  55162c:	e1a00004 	mov	r0, r4
  551630:	e7952003 	ldr	r2, [r5, r3]
  551634:	eb0007b6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551638:	e59f3c38 	ldr	r3, [pc, #3128]	; 552278 <_ZN13ScriptManagerC1Ev+0x1098>
  55163c:	e3a01024 	mov	r1, #36	; 0x24
  551640:	e1a00004 	mov	r0, r4
  551644:	e7952003 	ldr	r2, [r5, r3]
  551648:	eb0007b1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55164c:	e59f3c28 	ldr	r3, [pc, #3112]	; 55227c <_ZN13ScriptManagerC1Ev+0x109c>
  551650:	e3a01025 	mov	r1, #37	; 0x25
  551654:	e1a00004 	mov	r0, r4
  551658:	e7952003 	ldr	r2, [r5, r3]
  55165c:	eb0007ac 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551660:	e59f3c18 	ldr	r3, [pc, #3096]	; 552280 <_ZN13ScriptManagerC1Ev+0x10a0>
  551664:	e3a01026 	mov	r1, #38	; 0x26
  551668:	e1a00004 	mov	r0, r4
  55166c:	e7952003 	ldr	r2, [r5, r3]
  551670:	eb0007a7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551674:	e59f3c08 	ldr	r3, [pc, #3080]	; 552284 <_ZN13ScriptManagerC1Ev+0x10a4>
  551678:	e3a01027 	mov	r1, #39	; 0x27
  55167c:	e1a00004 	mov	r0, r4
  551680:	e7952003 	ldr	r2, [r5, r3]
  551684:	eb0007a2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551688:	e59f3bf8 	ldr	r3, [pc, #3064]	; 552288 <_ZN13ScriptManagerC1Ev+0x10a8>
  55168c:	e3a01028 	mov	r1, #40	; 0x28
  551690:	e1a00004 	mov	r0, r4
  551694:	e7952003 	ldr	r2, [r5, r3]
  551698:	eb00079d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55169c:	e59f3be8 	ldr	r3, [pc, #3048]	; 55228c <_ZN13ScriptManagerC1Ev+0x10ac>
  5516a0:	e3a0100a 	mov	r1, #10	; 0xa
  5516a4:	e1a00004 	mov	r0, r4
  5516a8:	e7952003 	ldr	r2, [r5, r3]
  5516ac:	eb000798 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5516b0:	e59f3bd8 	ldr	r3, [pc, #3032]	; 552290 <_ZN13ScriptManagerC1Ev+0x10b0>
  5516b4:	e3a0102e 	mov	r1, #46	; 0x2e
  5516b8:	e1a00004 	mov	r0, r4
  5516bc:	e7952003 	ldr	r2, [r5, r3]
  5516c0:	eb000793 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5516c4:	e59f3bc8 	ldr	r3, [pc, #3016]	; 552294 <_ZN13ScriptManagerC1Ev+0x10b4>
  5516c8:	e3a0102f 	mov	r1, #47	; 0x2f
  5516cc:	e1a00004 	mov	r0, r4
  5516d0:	e7952003 	ldr	r2, [r5, r3]
  5516d4:	eb00078e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5516d8:	e59f3bb8 	ldr	r3, [pc, #3000]	; 552298 <_ZN13ScriptManagerC1Ev+0x10b8>
  5516dc:	e3a0102a 	mov	r1, #42	; 0x2a
  5516e0:	e1a00004 	mov	r0, r4
  5516e4:	e7952003 	ldr	r2, [r5, r3]
  5516e8:	eb000789 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5516ec:	e59f3ba8 	ldr	r3, [pc, #2984]	; 55229c <_ZN13ScriptManagerC1Ev+0x10bc>
  5516f0:	e3a0102b 	mov	r1, #43	; 0x2b
  5516f4:	e1a00004 	mov	r0, r4
  5516f8:	e7952003 	ldr	r2, [r5, r3]
  5516fc:	eb000784 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551700:	e59f3b98 	ldr	r3, [pc, #2968]	; 5522a0 <_ZN13ScriptManagerC1Ev+0x10c0>
  551704:	e3a0102c 	mov	r1, #44	; 0x2c
  551708:	e1a00004 	mov	r0, r4
  55170c:	e7952003 	ldr	r2, [r5, r3]
  551710:	eb00077f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551714:	e59f3b88 	ldr	r3, [pc, #2952]	; 5522a4 <_ZN13ScriptManagerC1Ev+0x10c4>
  551718:	e3a0102d 	mov	r1, #45	; 0x2d
  55171c:	e1a00004 	mov	r0, r4
  551720:	e7952003 	ldr	r2, [r5, r3]
  551724:	eb00077a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551728:	e59f3b78 	ldr	r3, [pc, #2936]	; 5522a8 <_ZN13ScriptManagerC1Ev+0x10c8>
  55172c:	e3a01030 	mov	r1, #48	; 0x30
  551730:	e1a00004 	mov	r0, r4
  551734:	e7952003 	ldr	r2, [r5, r3]
  551738:	eb000775 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55173c:	e59f3b68 	ldr	r3, [pc, #2920]	; 5522ac <_ZN13ScriptManagerC1Ev+0x10cc>
  551740:	e3a01031 	mov	r1, #49	; 0x31
  551744:	e1a00004 	mov	r0, r4
  551748:	e7952003 	ldr	r2, [r5, r3]
  55174c:	eb000770 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551750:	e59f3b58 	ldr	r3, [pc, #2904]	; 5522b0 <_ZN13ScriptManagerC1Ev+0x10d0>
  551754:	e3a01032 	mov	r1, #50	; 0x32
  551758:	e1a00004 	mov	r0, r4
  55175c:	e7952003 	ldr	r2, [r5, r3]
  551760:	eb00076b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551764:	e59f3b48 	ldr	r3, [pc, #2888]	; 5522b4 <_ZN13ScriptManagerC1Ev+0x10d4>
  551768:	e3a01033 	mov	r1, #51	; 0x33
  55176c:	e1a00004 	mov	r0, r4
  551770:	e7952003 	ldr	r2, [r5, r3]
  551774:	eb000766 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551778:	e59f3b38 	ldr	r3, [pc, #2872]	; 5522b8 <_ZN13ScriptManagerC1Ev+0x10d8>
  55177c:	e3a01042 	mov	r1, #66	; 0x42
  551780:	e1a00004 	mov	r0, r4
  551784:	e7952003 	ldr	r2, [r5, r3]
  551788:	eb000761 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55178c:	e59f3b28 	ldr	r3, [pc, #2856]	; 5522bc <_ZN13ScriptManagerC1Ev+0x10dc>
  551790:	e3a01043 	mov	r1, #67	; 0x43
  551794:	e1a00004 	mov	r0, r4
  551798:	e7952003 	ldr	r2, [r5, r3]
  55179c:	eb00075c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5517a0:	e59f3b18 	ldr	r3, [pc, #2840]	; 5522c0 <_ZN13ScriptManagerC1Ev+0x10e0>
  5517a4:	e3a01044 	mov	r1, #68	; 0x44
  5517a8:	e1a00004 	mov	r0, r4
  5517ac:	e7952003 	ldr	r2, [r5, r3]
  5517b0:	eb000757 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5517b4:	e59f3b08 	ldr	r3, [pc, #2824]	; 5522c4 <_ZN13ScriptManagerC1Ev+0x10e4>
  5517b8:	e3a01045 	mov	r1, #69	; 0x45
  5517bc:	e1a00004 	mov	r0, r4
  5517c0:	e7952003 	ldr	r2, [r5, r3]
  5517c4:	eb000752 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5517c8:	e59f3af8 	ldr	r3, [pc, #2808]	; 5522c8 <_ZN13ScriptManagerC1Ev+0x10e8>
  5517cc:	e3a01034 	mov	r1, #52	; 0x34
  5517d0:	e1a00004 	mov	r0, r4
  5517d4:	e7952003 	ldr	r2, [r5, r3]
  5517d8:	eb00074d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5517dc:	e59f3ae8 	ldr	r3, [pc, #2792]	; 5522cc <_ZN13ScriptManagerC1Ev+0x10ec>
  5517e0:	e3a01035 	mov	r1, #53	; 0x35
  5517e4:	e1a00004 	mov	r0, r4
  5517e8:	e7952003 	ldr	r2, [r5, r3]
  5517ec:	eb000748 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5517f0:	e59f3ad8 	ldr	r3, [pc, #2776]	; 5522d0 <_ZN13ScriptManagerC1Ev+0x10f0>
  5517f4:	e3a01036 	mov	r1, #54	; 0x36
  5517f8:	e1a00004 	mov	r0, r4
  5517fc:	e7952003 	ldr	r2, [r5, r3]
  551800:	eb000743 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551804:	e59f3ac8 	ldr	r3, [pc, #2760]	; 5522d4 <_ZN13ScriptManagerC1Ev+0x10f4>
  551808:	e3a01037 	mov	r1, #55	; 0x37
  55180c:	e1a00004 	mov	r0, r4
  551810:	e7952003 	ldr	r2, [r5, r3]
  551814:	eb00073e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551818:	e59f3ab8 	ldr	r3, [pc, #2744]	; 5522d8 <_ZN13ScriptManagerC1Ev+0x10f8>
  55181c:	e3a01038 	mov	r1, #56	; 0x38
  551820:	e1a00004 	mov	r0, r4
  551824:	e7952003 	ldr	r2, [r5, r3]
  551828:	eb000739 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55182c:	e59f3aa8 	ldr	r3, [pc, #2728]	; 5522dc <_ZN13ScriptManagerC1Ev+0x10fc>
  551830:	e3a01039 	mov	r1, #57	; 0x39
  551834:	e1a00004 	mov	r0, r4
  551838:	e7952003 	ldr	r2, [r5, r3]
  55183c:	eb000734 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551840:	e59f3a98 	ldr	r3, [pc, #2712]	; 5522e0 <_ZN13ScriptManagerC1Ev+0x1100>
  551844:	e3a0103a 	mov	r1, #58	; 0x3a
  551848:	e1a00004 	mov	r0, r4
  55184c:	e7952003 	ldr	r2, [r5, r3]
  551850:	eb00072f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551854:	e59f3a88 	ldr	r3, [pc, #2696]	; 5522e4 <_ZN13ScriptManagerC1Ev+0x1104>
  551858:	e3a0103b 	mov	r1, #59	; 0x3b
  55185c:	e1a00004 	mov	r0, r4
  551860:	e7952003 	ldr	r2, [r5, r3]
  551864:	eb00072a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551868:	e59f3a78 	ldr	r3, [pc, #2680]	; 5522e8 <_ZN13ScriptManagerC1Ev+0x1108>
  55186c:	e3a0103c 	mov	r1, #60	; 0x3c
  551870:	e1a00004 	mov	r0, r4
  551874:	e7952003 	ldr	r2, [r5, r3]
  551878:	eb000725 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55187c:	e59f3a68 	ldr	r3, [pc, #2664]	; 5522ec <_ZN13ScriptManagerC1Ev+0x110c>
  551880:	e3a0103d 	mov	r1, #61	; 0x3d
  551884:	e1a00004 	mov	r0, r4
  551888:	e7952003 	ldr	r2, [r5, r3]
  55188c:	eb000720 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551890:	e59f3a58 	ldr	r3, [pc, #2648]	; 5522f0 <_ZN13ScriptManagerC1Ev+0x1110>
  551894:	e3a0103e 	mov	r1, #62	; 0x3e
  551898:	e1a00004 	mov	r0, r4
  55189c:	e7952003 	ldr	r2, [r5, r3]
  5518a0:	eb00071b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5518a4:	e59f3a48 	ldr	r3, [pc, #2632]	; 5522f4 <_ZN13ScriptManagerC1Ev+0x1114>
  5518a8:	e3a0103f 	mov	r1, #63	; 0x3f
  5518ac:	e1a00004 	mov	r0, r4
  5518b0:	e7952003 	ldr	r2, [r5, r3]
  5518b4:	eb000716 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5518b8:	e59f3a38 	ldr	r3, [pc, #2616]	; 5522f8 <_ZN13ScriptManagerC1Ev+0x1118>
  5518bc:	e3a01040 	mov	r1, #64	; 0x40
  5518c0:	e1a00004 	mov	r0, r4
  5518c4:	e7952003 	ldr	r2, [r5, r3]
  5518c8:	eb000711 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5518cc:	e59f3a28 	ldr	r3, [pc, #2600]	; 5522fc <_ZN13ScriptManagerC1Ev+0x111c>
  5518d0:	e3a01041 	mov	r1, #65	; 0x41
  5518d4:	e1a00004 	mov	r0, r4
  5518d8:	e7952003 	ldr	r2, [r5, r3]
  5518dc:	eb00070c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5518e0:	e59f3a18 	ldr	r3, [pc, #2584]	; 552300 <_ZN13ScriptManagerC1Ev+0x1120>
  5518e4:	e3a01046 	mov	r1, #70	; 0x46
  5518e8:	e1a00004 	mov	r0, r4
  5518ec:	e7952003 	ldr	r2, [r5, r3]
  5518f0:	eb000707 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5518f4:	e59f3a08 	ldr	r3, [pc, #2568]	; 552304 <_ZN13ScriptManagerC1Ev+0x1124>
  5518f8:	e3a01047 	mov	r1, #71	; 0x47
  5518fc:	e1a00004 	mov	r0, r4
  551900:	e7952003 	ldr	r2, [r5, r3]
  551904:	eb000702 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551908:	e59f39f8 	ldr	r3, [pc, #2552]	; 552308 <_ZN13ScriptManagerC1Ev+0x1128>
  55190c:	e3a01048 	mov	r1, #72	; 0x48
  551910:	e1a00004 	mov	r0, r4
  551914:	e7952003 	ldr	r2, [r5, r3]
  551918:	eb0006fd 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55191c:	e59f39e8 	ldr	r3, [pc, #2536]	; 55230c <_ZN13ScriptManagerC1Ev+0x112c>
  551920:	e3a01049 	mov	r1, #73	; 0x49
  551924:	e1a00004 	mov	r0, r4
  551928:	e7952003 	ldr	r2, [r5, r3]
  55192c:	eb0006f8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551930:	e59f39d8 	ldr	r3, [pc, #2520]	; 552310 <_ZN13ScriptManagerC1Ev+0x1130>
  551934:	e3a0104a 	mov	r1, #74	; 0x4a
  551938:	e1a00004 	mov	r0, r4
  55193c:	e7952003 	ldr	r2, [r5, r3]
  551940:	eb0006f3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551944:	e59f39c8 	ldr	r3, [pc, #2504]	; 552314 <_ZN13ScriptManagerC1Ev+0x1134>
  551948:	e3a0104b 	mov	r1, #75	; 0x4b
  55194c:	e1a00004 	mov	r0, r4
  551950:	e7952003 	ldr	r2, [r5, r3]
  551954:	eb0006ee 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551958:	e59f39b8 	ldr	r3, [pc, #2488]	; 552318 <_ZN13ScriptManagerC1Ev+0x1138>
  55195c:	e3a0104c 	mov	r1, #76	; 0x4c
  551960:	e1a00004 	mov	r0, r4
  551964:	e7952003 	ldr	r2, [r5, r3]
  551968:	eb0006e9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55196c:	e59f39a8 	ldr	r3, [pc, #2472]	; 55231c <_ZN13ScriptManagerC1Ev+0x113c>
  551970:	e3a0104d 	mov	r1, #77	; 0x4d
  551974:	e1a00004 	mov	r0, r4
  551978:	e7952003 	ldr	r2, [r5, r3]
  55197c:	eb0006e4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551980:	e59f3998 	ldr	r3, [pc, #2456]	; 552320 <_ZN13ScriptManagerC1Ev+0x1140>
  551984:	e3a0104e 	mov	r1, #78	; 0x4e
  551988:	e1a00004 	mov	r0, r4
  55198c:	e7952003 	ldr	r2, [r5, r3]
  551990:	eb0006df 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551994:	e59f3988 	ldr	r3, [pc, #2440]	; 552324 <_ZN13ScriptManagerC1Ev+0x1144>
  551998:	e3a0104f 	mov	r1, #79	; 0x4f
  55199c:	e1a00004 	mov	r0, r4
  5519a0:	e7952003 	ldr	r2, [r5, r3]
  5519a4:	eb0006da 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5519a8:	e59f3978 	ldr	r3, [pc, #2424]	; 552328 <_ZN13ScriptManagerC1Ev+0x1148>
  5519ac:	e3a01050 	mov	r1, #80	; 0x50
  5519b0:	e1a00004 	mov	r0, r4
  5519b4:	e7952003 	ldr	r2, [r5, r3]
  5519b8:	eb0006d5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5519bc:	e59f3968 	ldr	r3, [pc, #2408]	; 55232c <_ZN13ScriptManagerC1Ev+0x114c>
  5519c0:	e3a01051 	mov	r1, #81	; 0x51
  5519c4:	e1a00004 	mov	r0, r4
  5519c8:	e7952003 	ldr	r2, [r5, r3]
  5519cc:	eb0006d0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5519d0:	e59f3958 	ldr	r3, [pc, #2392]	; 552330 <_ZN13ScriptManagerC1Ev+0x1150>
  5519d4:	e3a01052 	mov	r1, #82	; 0x52
  5519d8:	e1a00004 	mov	r0, r4
  5519dc:	e7952003 	ldr	r2, [r5, r3]
  5519e0:	eb0006cb 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5519e4:	e59f3948 	ldr	r3, [pc, #2376]	; 552334 <_ZN13ScriptManagerC1Ev+0x1154>
  5519e8:	e3a01053 	mov	r1, #83	; 0x53
  5519ec:	e1a00004 	mov	r0, r4
  5519f0:	e7952003 	ldr	r2, [r5, r3]
  5519f4:	eb0006c6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5519f8:	e59f3938 	ldr	r3, [pc, #2360]	; 552338 <_ZN13ScriptManagerC1Ev+0x1158>
  5519fc:	e3a01054 	mov	r1, #84	; 0x54
  551a00:	e1a00004 	mov	r0, r4
  551a04:	e7952003 	ldr	r2, [r5, r3]
  551a08:	eb0006c1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551a0c:	e59f3928 	ldr	r3, [pc, #2344]	; 55233c <_ZN13ScriptManagerC1Ev+0x115c>
  551a10:	e3a01055 	mov	r1, #85	; 0x55
  551a14:	e1a00004 	mov	r0, r4
  551a18:	e7952003 	ldr	r2, [r5, r3]
  551a1c:	eb0006bc 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551a20:	e59f3918 	ldr	r3, [pc, #2328]	; 552340 <_ZN13ScriptManagerC1Ev+0x1160>
  551a24:	e3a01056 	mov	r1, #86	; 0x56
  551a28:	e1a00004 	mov	r0, r4
  551a2c:	e7952003 	ldr	r2, [r5, r3]
  551a30:	eb0006b7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551a34:	e59f3908 	ldr	r3, [pc, #2312]	; 552344 <_ZN13ScriptManagerC1Ev+0x1164>
  551a38:	e3a01057 	mov	r1, #87	; 0x57
  551a3c:	e1a00004 	mov	r0, r4
  551a40:	e7952003 	ldr	r2, [r5, r3]
  551a44:	eb0006b2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551a48:	e59f38f8 	ldr	r3, [pc, #2296]	; 552348 <_ZN13ScriptManagerC1Ev+0x1168>
  551a4c:	e3a01058 	mov	r1, #88	; 0x58
  551a50:	e1a00004 	mov	r0, r4
  551a54:	e7952003 	ldr	r2, [r5, r3]
  551a58:	eb0006ad 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551a5c:	e59f38e8 	ldr	r3, [pc, #2280]	; 55234c <_ZN13ScriptManagerC1Ev+0x116c>
  551a60:	e3a01059 	mov	r1, #89	; 0x59
  551a64:	e1a00004 	mov	r0, r4
  551a68:	e7952003 	ldr	r2, [r5, r3]
  551a6c:	eb0006a8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551a70:	e59f38d8 	ldr	r3, [pc, #2264]	; 552350 <_ZN13ScriptManagerC1Ev+0x1170>
  551a74:	e3a0105a 	mov	r1, #90	; 0x5a
  551a78:	e1a00004 	mov	r0, r4
  551a7c:	e7952003 	ldr	r2, [r5, r3]
  551a80:	eb0006a3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551a84:	e59f38c8 	ldr	r3, [pc, #2248]	; 552354 <_ZN13ScriptManagerC1Ev+0x1174>
  551a88:	e3a0105b 	mov	r1, #91	; 0x5b
  551a8c:	e1a00004 	mov	r0, r4
  551a90:	e7952003 	ldr	r2, [r5, r3]
  551a94:	eb00069e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551a98:	e59f38b8 	ldr	r3, [pc, #2232]	; 552358 <_ZN13ScriptManagerC1Ev+0x1178>
  551a9c:	e3a0105c 	mov	r1, #92	; 0x5c
  551aa0:	e1a00004 	mov	r0, r4
  551aa4:	e7952003 	ldr	r2, [r5, r3]
  551aa8:	eb000699 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551aac:	e59f38a8 	ldr	r3, [pc, #2216]	; 55235c <_ZN13ScriptManagerC1Ev+0x117c>
  551ab0:	e3a0105d 	mov	r1, #93	; 0x5d
  551ab4:	e1a00004 	mov	r0, r4
  551ab8:	e7952003 	ldr	r2, [r5, r3]
  551abc:	eb000694 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ac0:	e59f3898 	ldr	r3, [pc, #2200]	; 552360 <_ZN13ScriptManagerC1Ev+0x1180>
  551ac4:	e3a0105e 	mov	r1, #94	; 0x5e
  551ac8:	e1a00004 	mov	r0, r4
  551acc:	e7952003 	ldr	r2, [r5, r3]
  551ad0:	eb00068f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ad4:	e59f3888 	ldr	r3, [pc, #2184]	; 552364 <_ZN13ScriptManagerC1Ev+0x1184>
  551ad8:	e3a0105f 	mov	r1, #95	; 0x5f
  551adc:	e1a00004 	mov	r0, r4
  551ae0:	e7952003 	ldr	r2, [r5, r3]
  551ae4:	eb00068a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ae8:	e59f3878 	ldr	r3, [pc, #2168]	; 552368 <_ZN13ScriptManagerC1Ev+0x1188>
  551aec:	e3a01060 	mov	r1, #96	; 0x60
  551af0:	e1a00004 	mov	r0, r4
  551af4:	e7952003 	ldr	r2, [r5, r3]
  551af8:	eb000685 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551afc:	e59f3868 	ldr	r3, [pc, #2152]	; 55236c <_ZN13ScriptManagerC1Ev+0x118c>
  551b00:	e3a01062 	mov	r1, #98	; 0x62
  551b04:	e1a00004 	mov	r0, r4
  551b08:	e7952003 	ldr	r2, [r5, r3]
  551b0c:	eb000680 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551b10:	e59f3858 	ldr	r3, [pc, #2136]	; 552370 <_ZN13ScriptManagerC1Ev+0x1190>
  551b14:	e3a01061 	mov	r1, #97	; 0x61
  551b18:	e1a00004 	mov	r0, r4
  551b1c:	e7952003 	ldr	r2, [r5, r3]
  551b20:	eb00067b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551b24:	e59f3848 	ldr	r3, [pc, #2120]	; 552374 <_ZN13ScriptManagerC1Ev+0x1194>
  551b28:	e3a01063 	mov	r1, #99	; 0x63
  551b2c:	e1a00004 	mov	r0, r4
  551b30:	e7952003 	ldr	r2, [r5, r3]
  551b34:	eb000676 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551b38:	e59f3838 	ldr	r3, [pc, #2104]	; 552378 <_ZN13ScriptManagerC1Ev+0x1198>
  551b3c:	e3a01064 	mov	r1, #100	; 0x64
  551b40:	e1a00004 	mov	r0, r4
  551b44:	e7952003 	ldr	r2, [r5, r3]
  551b48:	eb000671 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551b4c:	e59f3828 	ldr	r3, [pc, #2088]	; 55237c <_ZN13ScriptManagerC1Ev+0x119c>
  551b50:	e3a01065 	mov	r1, #101	; 0x65
  551b54:	e1a00004 	mov	r0, r4
  551b58:	e7952003 	ldr	r2, [r5, r3]
  551b5c:	eb00066c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551b60:	e59f3818 	ldr	r3, [pc, #2072]	; 552380 <_ZN13ScriptManagerC1Ev+0x11a0>
  551b64:	e3a01066 	mov	r1, #102	; 0x66
  551b68:	e1a00004 	mov	r0, r4
  551b6c:	e7952003 	ldr	r2, [r5, r3]
  551b70:	eb000667 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551b74:	e59f3808 	ldr	r3, [pc, #2056]	; 552384 <_ZN13ScriptManagerC1Ev+0x11a4>
  551b78:	e3a01067 	mov	r1, #103	; 0x67
  551b7c:	e1a00004 	mov	r0, r4
  551b80:	e7952003 	ldr	r2, [r5, r3]
  551b84:	eb000662 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551b88:	e59f37f8 	ldr	r3, [pc, #2040]	; 552388 <_ZN13ScriptManagerC1Ev+0x11a8>
  551b8c:	e3a01068 	mov	r1, #104	; 0x68
  551b90:	e1a00004 	mov	r0, r4
  551b94:	e7952003 	ldr	r2, [r5, r3]
  551b98:	eb00065d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551b9c:	e59f37e8 	ldr	r3, [pc, #2024]	; 55238c <_ZN13ScriptManagerC1Ev+0x11ac>
  551ba0:	e3a01069 	mov	r1, #105	; 0x69
  551ba4:	e1a00004 	mov	r0, r4
  551ba8:	e7952003 	ldr	r2, [r5, r3]
  551bac:	eb000658 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551bb0:	e59f37d8 	ldr	r3, [pc, #2008]	; 552390 <_ZN13ScriptManagerC1Ev+0x11b0>
  551bb4:	e3a0106a 	mov	r1, #106	; 0x6a
  551bb8:	e1a00004 	mov	r0, r4
  551bbc:	e7952003 	ldr	r2, [r5, r3]
  551bc0:	eb000653 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551bc4:	e59f37c8 	ldr	r3, [pc, #1992]	; 552394 <_ZN13ScriptManagerC1Ev+0x11b4>
  551bc8:	e3a0106b 	mov	r1, #107	; 0x6b
  551bcc:	e1a00004 	mov	r0, r4
  551bd0:	e7952003 	ldr	r2, [r5, r3]
  551bd4:	eb00064e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551bd8:	e59f37b8 	ldr	r3, [pc, #1976]	; 552398 <_ZN13ScriptManagerC1Ev+0x11b8>
  551bdc:	e3a0106c 	mov	r1, #108	; 0x6c
  551be0:	e1a00004 	mov	r0, r4
  551be4:	e7952003 	ldr	r2, [r5, r3]
  551be8:	eb000649 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551bec:	e59f37a8 	ldr	r3, [pc, #1960]	; 55239c <_ZN13ScriptManagerC1Ev+0x11bc>
  551bf0:	e3a0106d 	mov	r1, #109	; 0x6d
  551bf4:	e1a00004 	mov	r0, r4
  551bf8:	e7952003 	ldr	r2, [r5, r3]
  551bfc:	eb000644 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551c00:	e59f3798 	ldr	r3, [pc, #1944]	; 5523a0 <_ZN13ScriptManagerC1Ev+0x11c0>
  551c04:	e3a0106e 	mov	r1, #110	; 0x6e
  551c08:	e1a00004 	mov	r0, r4
  551c0c:	e7952003 	ldr	r2, [r5, r3]
  551c10:	eb00063f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551c14:	e59f3788 	ldr	r3, [pc, #1928]	; 5523a4 <_ZN13ScriptManagerC1Ev+0x11c4>
  551c18:	e3a0106f 	mov	r1, #111	; 0x6f
  551c1c:	e1a00004 	mov	r0, r4
  551c20:	e7952003 	ldr	r2, [r5, r3]
  551c24:	eb00063a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551c28:	e59f3778 	ldr	r3, [pc, #1912]	; 5523a8 <_ZN13ScriptManagerC1Ev+0x11c8>
  551c2c:	e3a01070 	mov	r1, #112	; 0x70
  551c30:	e1a00004 	mov	r0, r4
  551c34:	e7952003 	ldr	r2, [r5, r3]
  551c38:	eb000635 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551c3c:	e59f3768 	ldr	r3, [pc, #1896]	; 5523ac <_ZN13ScriptManagerC1Ev+0x11cc>
  551c40:	e3a01071 	mov	r1, #113	; 0x71
  551c44:	e1a00004 	mov	r0, r4
  551c48:	e7952003 	ldr	r2, [r5, r3]
  551c4c:	eb000630 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551c50:	e59f3758 	ldr	r3, [pc, #1880]	; 5523b0 <_ZN13ScriptManagerC1Ev+0x11d0>
  551c54:	e3a01072 	mov	r1, #114	; 0x72
  551c58:	e1a00004 	mov	r0, r4
  551c5c:	e7952003 	ldr	r2, [r5, r3]
  551c60:	eb00062b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551c64:	e59f3748 	ldr	r3, [pc, #1864]	; 5523b4 <_ZN13ScriptManagerC1Ev+0x11d4>
  551c68:	e3a01073 	mov	r1, #115	; 0x73
  551c6c:	e1a00004 	mov	r0, r4
  551c70:	e7952003 	ldr	r2, [r5, r3]
  551c74:	eb000626 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551c78:	e59f3738 	ldr	r3, [pc, #1848]	; 5523b8 <_ZN13ScriptManagerC1Ev+0x11d8>
  551c7c:	e3a01074 	mov	r1, #116	; 0x74
  551c80:	e1a00004 	mov	r0, r4
  551c84:	e7952003 	ldr	r2, [r5, r3]
  551c88:	eb000621 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551c8c:	e59f3728 	ldr	r3, [pc, #1832]	; 5523bc <_ZN13ScriptManagerC1Ev+0x11dc>
  551c90:	e3a01075 	mov	r1, #117	; 0x75
  551c94:	e1a00004 	mov	r0, r4
  551c98:	e7952003 	ldr	r2, [r5, r3]
  551c9c:	eb00061c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ca0:	e59f3718 	ldr	r3, [pc, #1816]	; 5523c0 <_ZN13ScriptManagerC1Ev+0x11e0>
  551ca4:	e3a010fa 	mov	r1, #250	; 0xfa
  551ca8:	e1a00004 	mov	r0, r4
  551cac:	e7952003 	ldr	r2, [r5, r3]
  551cb0:	eb000617 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551cb4:	e59f3708 	ldr	r3, [pc, #1800]	; 5523c4 <_ZN13ScriptManagerC1Ev+0x11e4>
  551cb8:	e3a010fb 	mov	r1, #251	; 0xfb
  551cbc:	e1a00004 	mov	r0, r4
  551cc0:	e7952003 	ldr	r2, [r5, r3]
  551cc4:	eb000612 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551cc8:	e59f36f8 	ldr	r3, [pc, #1784]	; 5523c8 <_ZN13ScriptManagerC1Ev+0x11e8>
  551ccc:	e3a01076 	mov	r1, #118	; 0x76
  551cd0:	e1a00004 	mov	r0, r4
  551cd4:	e7952003 	ldr	r2, [r5, r3]
  551cd8:	eb00060d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551cdc:	e59f36e8 	ldr	r3, [pc, #1768]	; 5523cc <_ZN13ScriptManagerC1Ev+0x11ec>
  551ce0:	e3a01077 	mov	r1, #119	; 0x77
  551ce4:	e1a00004 	mov	r0, r4
  551ce8:	e7952003 	ldr	r2, [r5, r3]
  551cec:	eb000608 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551cf0:	e59f36d8 	ldr	r3, [pc, #1752]	; 5523d0 <_ZN13ScriptManagerC1Ev+0x11f0>
  551cf4:	e3a01078 	mov	r1, #120	; 0x78
  551cf8:	e1a00004 	mov	r0, r4
  551cfc:	e7952003 	ldr	r2, [r5, r3]
  551d00:	eb000603 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551d04:	e59f36c8 	ldr	r3, [pc, #1736]	; 5523d4 <_ZN13ScriptManagerC1Ev+0x11f4>
  551d08:	e3a01079 	mov	r1, #121	; 0x79
  551d0c:	e1a00004 	mov	r0, r4
  551d10:	e7952003 	ldr	r2, [r5, r3]
  551d14:	eb0005fe 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551d18:	e59f36b8 	ldr	r3, [pc, #1720]	; 5523d8 <_ZN13ScriptManagerC1Ev+0x11f8>
  551d1c:	e3a0107a 	mov	r1, #122	; 0x7a
  551d20:	e1a00004 	mov	r0, r4
  551d24:	e7952003 	ldr	r2, [r5, r3]
  551d28:	eb0005f9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551d2c:	e59f36a8 	ldr	r3, [pc, #1704]	; 5523dc <_ZN13ScriptManagerC1Ev+0x11fc>
  551d30:	e3a0107b 	mov	r1, #123	; 0x7b
  551d34:	e1a00004 	mov	r0, r4
  551d38:	e7952003 	ldr	r2, [r5, r3]
  551d3c:	eb0005f4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551d40:	e59f3698 	ldr	r3, [pc, #1688]	; 5523e0 <_ZN13ScriptManagerC1Ev+0x1200>
  551d44:	e3a0107c 	mov	r1, #124	; 0x7c
  551d48:	e1a00004 	mov	r0, r4
  551d4c:	e7952003 	ldr	r2, [r5, r3]
  551d50:	eb0005ef 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551d54:	e59f3688 	ldr	r3, [pc, #1672]	; 5523e4 <_ZN13ScriptManagerC1Ev+0x1204>
  551d58:	e3a0107d 	mov	r1, #125	; 0x7d
  551d5c:	e1a00004 	mov	r0, r4
  551d60:	e7952003 	ldr	r2, [r5, r3]
  551d64:	eb0005ea 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551d68:	e59f3678 	ldr	r3, [pc, #1656]	; 5523e8 <_ZN13ScriptManagerC1Ev+0x1208>
  551d6c:	e3a0107e 	mov	r1, #126	; 0x7e
  551d70:	e1a00004 	mov	r0, r4
  551d74:	e7952003 	ldr	r2, [r5, r3]
  551d78:	eb0005e5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551d7c:	e59f3668 	ldr	r3, [pc, #1640]	; 5523ec <_ZN13ScriptManagerC1Ev+0x120c>
  551d80:	e3a0107f 	mov	r1, #127	; 0x7f
  551d84:	e1a00004 	mov	r0, r4
  551d88:	e7952003 	ldr	r2, [r5, r3]
  551d8c:	eb0005e0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551d90:	e59f3658 	ldr	r3, [pc, #1624]	; 5523f0 <_ZN13ScriptManagerC1Ev+0x1210>
  551d94:	e3a01080 	mov	r1, #128	; 0x80
  551d98:	e1a00004 	mov	r0, r4
  551d9c:	e7952003 	ldr	r2, [r5, r3]
  551da0:	eb0005db 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551da4:	e59f3648 	ldr	r3, [pc, #1608]	; 5523f4 <_ZN13ScriptManagerC1Ev+0x1214>
  551da8:	e3a01081 	mov	r1, #129	; 0x81
  551dac:	e1a00004 	mov	r0, r4
  551db0:	e7952003 	ldr	r2, [r5, r3]
  551db4:	eb0005d6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551db8:	e59f3638 	ldr	r3, [pc, #1592]	; 5523f8 <_ZN13ScriptManagerC1Ev+0x1218>
  551dbc:	e3a01082 	mov	r1, #130	; 0x82
  551dc0:	e1a00004 	mov	r0, r4
  551dc4:	e7952003 	ldr	r2, [r5, r3]
  551dc8:	eb0005d1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551dcc:	e59f3628 	ldr	r3, [pc, #1576]	; 5523fc <_ZN13ScriptManagerC1Ev+0x121c>
  551dd0:	e3a01083 	mov	r1, #131	; 0x83
  551dd4:	e1a00004 	mov	r0, r4
  551dd8:	e7952003 	ldr	r2, [r5, r3]
  551ddc:	eb0005cc 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551de0:	e59f3618 	ldr	r3, [pc, #1560]	; 552400 <_ZN13ScriptManagerC1Ev+0x1220>
  551de4:	e3a01084 	mov	r1, #132	; 0x84
  551de8:	e1a00004 	mov	r0, r4
  551dec:	e7952003 	ldr	r2, [r5, r3]
  551df0:	eb0005c7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551df4:	e59f3608 	ldr	r3, [pc, #1544]	; 552404 <_ZN13ScriptManagerC1Ev+0x1224>
  551df8:	e3a01085 	mov	r1, #133	; 0x85
  551dfc:	e1a00004 	mov	r0, r4
  551e00:	e7952003 	ldr	r2, [r5, r3]
  551e04:	eb0005c2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551e08:	e59f35f8 	ldr	r3, [pc, #1528]	; 552408 <_ZN13ScriptManagerC1Ev+0x1228>
  551e0c:	e3a01086 	mov	r1, #134	; 0x86
  551e10:	e1a00004 	mov	r0, r4
  551e14:	e7952003 	ldr	r2, [r5, r3]
  551e18:	eb0005bd 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551e1c:	e59f35e8 	ldr	r3, [pc, #1512]	; 55240c <_ZN13ScriptManagerC1Ev+0x122c>
  551e20:	e3a01087 	mov	r1, #135	; 0x87
  551e24:	e1a00004 	mov	r0, r4
  551e28:	e7952003 	ldr	r2, [r5, r3]
  551e2c:	eb0005b8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551e30:	e59f35d8 	ldr	r3, [pc, #1496]	; 552410 <_ZN13ScriptManagerC1Ev+0x1230>
  551e34:	e3a01088 	mov	r1, #136	; 0x88
  551e38:	e1a00004 	mov	r0, r4
  551e3c:	e7952003 	ldr	r2, [r5, r3]
  551e40:	eb0005b3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551e44:	e59f35c8 	ldr	r3, [pc, #1480]	; 552414 <_ZN13ScriptManagerC1Ev+0x1234>
  551e48:	e3a01089 	mov	r1, #137	; 0x89
  551e4c:	e1a00004 	mov	r0, r4
  551e50:	e7952003 	ldr	r2, [r5, r3]
  551e54:	eb0005ae 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551e58:	e59f35b8 	ldr	r3, [pc, #1464]	; 552418 <_ZN13ScriptManagerC1Ev+0x1238>
  551e5c:	e3a0108a 	mov	r1, #138	; 0x8a
  551e60:	e1a00004 	mov	r0, r4
  551e64:	e7952003 	ldr	r2, [r5, r3]
  551e68:	eb0005a9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551e6c:	e59f35a8 	ldr	r3, [pc, #1448]	; 55241c <_ZN13ScriptManagerC1Ev+0x123c>
  551e70:	e3a0108b 	mov	r1, #139	; 0x8b
  551e74:	e1a00004 	mov	r0, r4
  551e78:	e7952003 	ldr	r2, [r5, r3]
  551e7c:	eb0005a4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551e80:	e59f3598 	ldr	r3, [pc, #1432]	; 552420 <_ZN13ScriptManagerC1Ev+0x1240>
  551e84:	e3a0108c 	mov	r1, #140	; 0x8c
  551e88:	e1a00004 	mov	r0, r4
  551e8c:	e7952003 	ldr	r2, [r5, r3]
  551e90:	eb00059f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551e94:	e59f3588 	ldr	r3, [pc, #1416]	; 552424 <_ZN13ScriptManagerC1Ev+0x1244>
  551e98:	e3a0108d 	mov	r1, #141	; 0x8d
  551e9c:	e1a00004 	mov	r0, r4
  551ea0:	e7952003 	ldr	r2, [r5, r3]
  551ea4:	eb00059a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ea8:	e59f3578 	ldr	r3, [pc, #1400]	; 552428 <_ZN13ScriptManagerC1Ev+0x1248>
  551eac:	e3a0108e 	mov	r1, #142	; 0x8e
  551eb0:	e1a00004 	mov	r0, r4
  551eb4:	e7952003 	ldr	r2, [r5, r3]
  551eb8:	eb000595 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ebc:	e59f3568 	ldr	r3, [pc, #1384]	; 55242c <_ZN13ScriptManagerC1Ev+0x124c>
  551ec0:	e3a0108f 	mov	r1, #143	; 0x8f
  551ec4:	e1a00004 	mov	r0, r4
  551ec8:	e7952003 	ldr	r2, [r5, r3]
  551ecc:	eb000590 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ed0:	e59f3558 	ldr	r3, [pc, #1368]	; 552430 <_ZN13ScriptManagerC1Ev+0x1250>
  551ed4:	e3a01090 	mov	r1, #144	; 0x90
  551ed8:	e1a00004 	mov	r0, r4
  551edc:	e7952003 	ldr	r2, [r5, r3]
  551ee0:	eb00058b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ee4:	e59f3548 	ldr	r3, [pc, #1352]	; 552434 <_ZN13ScriptManagerC1Ev+0x1254>
  551ee8:	e3a01091 	mov	r1, #145	; 0x91
  551eec:	e1a00004 	mov	r0, r4
  551ef0:	e7952003 	ldr	r2, [r5, r3]
  551ef4:	eb000586 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ef8:	e59f3538 	ldr	r3, [pc, #1336]	; 552438 <_ZN13ScriptManagerC1Ev+0x1258>
  551efc:	e3a01094 	mov	r1, #148	; 0x94
  551f00:	e1a00004 	mov	r0, r4
  551f04:	e7952003 	ldr	r2, [r5, r3]
  551f08:	eb000581 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551f0c:	e59f3528 	ldr	r3, [pc, #1320]	; 55243c <_ZN13ScriptManagerC1Ev+0x125c>
  551f10:	e3a01095 	mov	r1, #149	; 0x95
  551f14:	e1a00004 	mov	r0, r4
  551f18:	e7952003 	ldr	r2, [r5, r3]
  551f1c:	eb00057c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551f20:	e59f3518 	ldr	r3, [pc, #1304]	; 552440 <_ZN13ScriptManagerC1Ev+0x1260>
  551f24:	e3a01092 	mov	r1, #146	; 0x92
  551f28:	e1a00004 	mov	r0, r4
  551f2c:	e7952003 	ldr	r2, [r5, r3]
  551f30:	eb000577 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551f34:	e59f3508 	ldr	r3, [pc, #1288]	; 552444 <_ZN13ScriptManagerC1Ev+0x1264>
  551f38:	e3a01093 	mov	r1, #147	; 0x93
  551f3c:	e1a00004 	mov	r0, r4
  551f40:	e7952003 	ldr	r2, [r5, r3]
  551f44:	eb000572 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551f48:	e59f34f8 	ldr	r3, [pc, #1272]	; 552448 <_ZN13ScriptManagerC1Ev+0x1268>
  551f4c:	e3a01096 	mov	r1, #150	; 0x96
  551f50:	e1a00004 	mov	r0, r4
  551f54:	e7952003 	ldr	r2, [r5, r3]
  551f58:	eb00056d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551f5c:	e59f34e8 	ldr	r3, [pc, #1256]	; 55244c <_ZN13ScriptManagerC1Ev+0x126c>
  551f60:	e3a01098 	mov	r1, #152	; 0x98
  551f64:	e1a00004 	mov	r0, r4
  551f68:	e7952003 	ldr	r2, [r5, r3]
  551f6c:	eb000568 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551f70:	e59f34d8 	ldr	r3, [pc, #1240]	; 552450 <_ZN13ScriptManagerC1Ev+0x1270>
  551f74:	e3a01099 	mov	r1, #153	; 0x99
  551f78:	e1a00004 	mov	r0, r4
  551f7c:	e7952003 	ldr	r2, [r5, r3]
  551f80:	eb000563 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551f84:	e59f34c8 	ldr	r3, [pc, #1224]	; 552454 <_ZN13ScriptManagerC1Ev+0x1274>
  551f88:	e3a0109a 	mov	r1, #154	; 0x9a
  551f8c:	e1a00004 	mov	r0, r4
  551f90:	e7952003 	ldr	r2, [r5, r3]
  551f94:	eb00055e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551f98:	e59f34b8 	ldr	r3, [pc, #1208]	; 552458 <_ZN13ScriptManagerC1Ev+0x1278>
  551f9c:	e3a0109b 	mov	r1, #155	; 0x9b
  551fa0:	e1a00004 	mov	r0, r4
  551fa4:	e7952003 	ldr	r2, [r5, r3]
  551fa8:	eb000559 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551fac:	e59f34a8 	ldr	r3, [pc, #1192]	; 55245c <_ZN13ScriptManagerC1Ev+0x127c>
  551fb0:	e3a0109c 	mov	r1, #156	; 0x9c
  551fb4:	e1a00004 	mov	r0, r4
  551fb8:	e7952003 	ldr	r2, [r5, r3]
  551fbc:	eb000554 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551fc0:	e59f3498 	ldr	r3, [pc, #1176]	; 552460 <_ZN13ScriptManagerC1Ev+0x1280>
  551fc4:	e3a0109d 	mov	r1, #157	; 0x9d
  551fc8:	e1a00004 	mov	r0, r4
  551fcc:	e7952003 	ldr	r2, [r5, r3]
  551fd0:	eb00054f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551fd4:	e59f3488 	ldr	r3, [pc, #1160]	; 552464 <_ZN13ScriptManagerC1Ev+0x1284>
  551fd8:	e3a0109e 	mov	r1, #158	; 0x9e
  551fdc:	e1a00004 	mov	r0, r4
  551fe0:	e7952003 	ldr	r2, [r5, r3]
  551fe4:	eb00054a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551fe8:	e59f3478 	ldr	r3, [pc, #1144]	; 552468 <_ZN13ScriptManagerC1Ev+0x1288>
  551fec:	e3a0109f 	mov	r1, #159	; 0x9f
  551ff0:	e1a00004 	mov	r0, r4
  551ff4:	e7952003 	ldr	r2, [r5, r3]
  551ff8:	eb000545 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  551ffc:	e59f3468 	ldr	r3, [pc, #1128]	; 55246c <_ZN13ScriptManagerC1Ev+0x128c>
  552000:	e3a010a0 	mov	r1, #160	; 0xa0
  552004:	e1a00004 	mov	r0, r4
  552008:	e7952003 	ldr	r2, [r5, r3]
  55200c:	eb000540 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552010:	e59f3458 	ldr	r3, [pc, #1112]	; 552470 <_ZN13ScriptManagerC1Ev+0x1290>
  552014:	e3a010a1 	mov	r1, #161	; 0xa1
  552018:	e1a00004 	mov	r0, r4
  55201c:	e7952003 	ldr	r2, [r5, r3]
  552020:	eb00053b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552024:	e59f3448 	ldr	r3, [pc, #1096]	; 552474 <_ZN13ScriptManagerC1Ev+0x1294>
  552028:	e3a010a2 	mov	r1, #162	; 0xa2
  55202c:	e1a00004 	mov	r0, r4
  552030:	e7952003 	ldr	r2, [r5, r3]
  552034:	eb000536 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552038:	e59f3438 	ldr	r3, [pc, #1080]	; 552478 <_ZN13ScriptManagerC1Ev+0x1298>
  55203c:	e3a010a3 	mov	r1, #163	; 0xa3
  552040:	e1a00004 	mov	r0, r4
  552044:	e7952003 	ldr	r2, [r5, r3]
  552048:	eb000531 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55204c:	e59f3428 	ldr	r3, [pc, #1064]	; 55247c <_ZN13ScriptManagerC1Ev+0x129c>
  552050:	e3a010a4 	mov	r1, #164	; 0xa4
  552054:	e1a00004 	mov	r0, r4
  552058:	e7952003 	ldr	r2, [r5, r3]
  55205c:	eb00052c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552060:	e59f3418 	ldr	r3, [pc, #1048]	; 552480 <_ZN13ScriptManagerC1Ev+0x12a0>
  552064:	e3a010a5 	mov	r1, #165	; 0xa5
  552068:	e1a00004 	mov	r0, r4
  55206c:	e7952003 	ldr	r2, [r5, r3]
  552070:	eb000527 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552074:	e59f3408 	ldr	r3, [pc, #1032]	; 552484 <_ZN13ScriptManagerC1Ev+0x12a4>
  552078:	e3a010a6 	mov	r1, #166	; 0xa6
  55207c:	e1a00004 	mov	r0, r4
  552080:	e7952003 	ldr	r2, [r5, r3]
  552084:	eb000522 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552088:	e59f33f8 	ldr	r3, [pc, #1016]	; 552488 <_ZN13ScriptManagerC1Ev+0x12a8>
  55208c:	e3a010a7 	mov	r1, #167	; 0xa7
  552090:	e1a00004 	mov	r0, r4
  552094:	e7952003 	ldr	r2, [r5, r3]
  552098:	eb00051d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55209c:	e59f33e8 	ldr	r3, [pc, #1000]	; 55248c <_ZN13ScriptManagerC1Ev+0x12ac>
  5520a0:	e3a010a8 	mov	r1, #168	; 0xa8
  5520a4:	e1a00004 	mov	r0, r4
  5520a8:	e7952003 	ldr	r2, [r5, r3]
  5520ac:	eb000518 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5520b0:	e59f33d8 	ldr	r3, [pc, #984]	; 552490 <_ZN13ScriptManagerC1Ev+0x12b0>
  5520b4:	e3a010a9 	mov	r1, #169	; 0xa9
  5520b8:	e1a00004 	mov	r0, r4
  5520bc:	e7952003 	ldr	r2, [r5, r3]
  5520c0:	eb000513 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5520c4:	e59f33c8 	ldr	r3, [pc, #968]	; 552494 <_ZN13ScriptManagerC1Ev+0x12b4>
  5520c8:	e3a010aa 	mov	r1, #170	; 0xaa
  5520cc:	e1a00004 	mov	r0, r4
  5520d0:	e7952003 	ldr	r2, [r5, r3]
  5520d4:	eb00050e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5520d8:	e59f33b8 	ldr	r3, [pc, #952]	; 552498 <_ZN13ScriptManagerC1Ev+0x12b8>
  5520dc:	e3a010ab 	mov	r1, #171	; 0xab
  5520e0:	e1a00004 	mov	r0, r4
  5520e4:	e7952003 	ldr	r2, [r5, r3]
  5520e8:	eb000509 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5520ec:	e59f33a8 	ldr	r3, [pc, #936]	; 55249c <_ZN13ScriptManagerC1Ev+0x12bc>
  5520f0:	e3a010ac 	mov	r1, #172	; 0xac
  5520f4:	e1a00004 	mov	r0, r4
  5520f8:	e7952003 	ldr	r2, [r5, r3]
  5520fc:	eb000504 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552100:	e59f3398 	ldr	r3, [pc, #920]	; 5524a0 <_ZN13ScriptManagerC1Ev+0x12c0>
  552104:	e3a010ad 	mov	r1, #173	; 0xad
  552108:	e1a00004 	mov	r0, r4
  55210c:	e7952003 	ldr	r2, [r5, r3]
  552110:	eb0004ff 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552114:	e59f3388 	ldr	r3, [pc, #904]	; 5524a4 <_ZN13ScriptManagerC1Ev+0x12c4>
  552118:	e3a010ae 	mov	r1, #174	; 0xae
  55211c:	e1a00004 	mov	r0, r4
  552120:	e7952003 	ldr	r2, [r5, r3]
  552124:	eb0004fa 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552128:	e59f3378 	ldr	r3, [pc, #888]	; 5524a8 <_ZN13ScriptManagerC1Ev+0x12c8>
  55212c:	e3a010af 	mov	r1, #175	; 0xaf
  552130:	e1a00004 	mov	r0, r4
  552134:	e7952003 	ldr	r2, [r5, r3]
  552138:	eb0004f5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55213c:	e59f3368 	ldr	r3, [pc, #872]	; 5524ac <_ZN13ScriptManagerC1Ev+0x12cc>
  552140:	e3a010b0 	mov	r1, #176	; 0xb0
  552144:	e1a00004 	mov	r0, r4
  552148:	e7952003 	ldr	r2, [r5, r3]
  55214c:	eb0004f0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552150:	e59f3358 	ldr	r3, [pc, #856]	; 5524b0 <_ZN13ScriptManagerC1Ev+0x12d0>
  552154:	e3a010b3 	mov	r1, #179	; 0xb3
  552158:	e1a00004 	mov	r0, r4
  55215c:	e7952003 	ldr	r2, [r5, r3]
  552160:	eb0004eb 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552164:	e59f3348 	ldr	r3, [pc, #840]	; 5524b4 <_ZN13ScriptManagerC1Ev+0x12d4>
  552168:	e3a010b4 	mov	r1, #180	; 0xb4
  55216c:	e1a00004 	mov	r0, r4
  552170:	e7952003 	ldr	r2, [r5, r3]
  552174:	eb0004e6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552178:	e59f3338 	ldr	r3, [pc, #824]	; 5524b8 <_ZN13ScriptManagerC1Ev+0x12d8>
  55217c:	e3a010b1 	mov	r1, #177	; 0xb1
  552180:	e1a00004 	mov	r0, r4
  552184:	e7952003 	ldr	r2, [r5, r3]
  552188:	eb0004e1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55218c:	e59f3328 	ldr	r3, [pc, #808]	; 5524bc <_ZN13ScriptManagerC1Ev+0x12dc>
  552190:	e3a010b2 	mov	r1, #178	; 0xb2
  552194:	e1a00004 	mov	r0, r4
  552198:	e7952003 	ldr	r2, [r5, r3]
  55219c:	eb0004dc 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5521a0:	e59f3318 	ldr	r3, [pc, #792]	; 5524c0 <_ZN13ScriptManagerC1Ev+0x12e0>
  5521a4:	e3a010b6 	mov	r1, #182	; 0xb6
  5521a8:	e1a00004 	mov	r0, r4
  5521ac:	e7952003 	ldr	r2, [r5, r3]
  5521b0:	eb0004d7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5521b4:	e59f3308 	ldr	r3, [pc, #776]	; 5524c4 <_ZN13ScriptManagerC1Ev+0x12e4>
  5521b8:	e3a010b7 	mov	r1, #183	; 0xb7
  5521bc:	e1a00004 	mov	r0, r4
  5521c0:	e7952003 	ldr	r2, [r5, r3]
  5521c4:	eb0004d2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5521c8:	e59f32f8 	ldr	r3, [pc, #760]	; 5524c8 <_ZN13ScriptManagerC1Ev+0x12e8>
  5521cc:	e3a010b8 	mov	r1, #184	; 0xb8
  5521d0:	e1a00004 	mov	r0, r4
  5521d4:	e7952003 	ldr	r2, [r5, r3]
  5521d8:	eb0004cd 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5521dc:	ea000107 	b	552600 <_ZN13ScriptManagerC1Ev+0x1420>
  5521e0:	009342b4 	.word	0x009342b4
  5521e4:	00001c90 	.word	0x00001c90
  5521e8:	008232c0 	.word	0x008232c0
  5521ec:	00002bbc 	.word	0x00002bbc
  5521f0:	00002f18 	.word	0x00002f18
  5521f4:	00003a54 	.word	0x00003a54
  5521f8:	00004968 	.word	0x00004968
  5521fc:	00000a88 	.word	0x00000a88
  552200:	00001f18 	.word	0x00001f18
  552204:	00004114 	.word	0x00004114
  552208:	00000b34 	.word	0x00000b34
  55220c:	0000128c 	.word	0x0000128c
  552210:	000030b4 	.word	0x000030b4
  552214:	000019c8 	.word	0x000019c8
  552218:	00003494 	.word	0x00003494
  55221c:	00003728 	.word	0x00003728
  552220:	00001e04 	.word	0x00001e04
  552224:	000036b8 	.word	0x000036b8
  552228:	00002f94 	.word	0x00002f94
  55222c:	000005e8 	.word	0x000005e8
  552230:	00001058 	.word	0x00001058
  552234:	00004028 	.word	0x00004028
  552238:	00003ed8 	.word	0x00003ed8
  55223c:	000046b4 	.word	0x000046b4
  552240:	00002598 	.word	0x00002598
  552244:	00002750 	.word	0x00002750
  552248:	00004b1c 	.word	0x00004b1c
  55224c:	00002b68 	.word	0x00002b68
  552250:	0000392c 	.word	0x0000392c
  552254:	0000090c 	.word	0x0000090c
  552258:	00001a8c 	.word	0x00001a8c
  55225c:	00001dd0 	.word	0x00001dd0
  552260:	00000bd8 	.word	0x00000bd8
  552264:	00003520 	.word	0x00003520
  552268:	0000386c 	.word	0x0000386c
  55226c:	00001c28 	.word	0x00001c28
  552270:	00004988 	.word	0x00004988
  552274:	00001e30 	.word	0x00001e30
  552278:	000036f4 	.word	0x000036f4
  55227c:	00003264 	.word	0x00003264
  552280:	000032c4 	.word	0x000032c4
  552284:	00001608 	.word	0x00001608
  552288:	0000447c 	.word	0x0000447c
  55228c:	00003f08 	.word	0x00003f08
  552290:	00003cec 	.word	0x00003cec
  552294:	0000228c 	.word	0x0000228c
  552298:	000016b8 	.word	0x000016b8
  55229c:	0000239c 	.word	0x0000239c
  5522a0:	00000c10 	.word	0x00000c10
  5522a4:	00002508 	.word	0x00002508
  5522a8:	0000178c 	.word	0x0000178c
  5522ac:	00003afc 	.word	0x00003afc
  5522b0:	00004560 	.word	0x00004560
  5522b4:	00002f54 	.word	0x00002f54
  5522b8:	00004010 	.word	0x00004010
  5522bc:	000032e0 	.word	0x000032e0
  5522c0:	00002618 	.word	0x00002618
  5522c4:	000014a4 	.word	0x000014a4
  5522c8:	00002d74 	.word	0x00002d74
  5522cc:	00000fb8 	.word	0x00000fb8
  5522d0:	000032b4 	.word	0x000032b4
  5522d4:	000006c0 	.word	0x000006c0
  5522d8:	00003ab0 	.word	0x00003ab0
  5522dc:	00000bb4 	.word	0x00000bb4
  5522e0:	000029e8 	.word	0x000029e8
  5522e4:	00003290 	.word	0x00003290
  5522e8:	00002470 	.word	0x00002470
  5522ec:	000031b4 	.word	0x000031b4
  5522f0:	000020d0 	.word	0x000020d0
  5522f4:	00004a40 	.word	0x00004a40
  5522f8:	00002ed4 	.word	0x00002ed4
  5522fc:	00000818 	.word	0x00000818
  552300:	000043e8 	.word	0x000043e8
  552304:	00000b3c 	.word	0x00000b3c
  552308:	00001d24 	.word	0x00001d24
  55230c:	00001794 	.word	0x00001794
  552310:	00000e14 	.word	0x00000e14
  552314:	0000340c 	.word	0x0000340c
  552318:	00004910 	.word	0x00004910
  55231c:	0000076c 	.word	0x0000076c
  552320:	00001344 	.word	0x00001344
  552324:	00000a90 	.word	0x00000a90
  552328:	000026ac 	.word	0x000026ac
  55232c:	000038b4 	.word	0x000038b4
  552330:	00004864 	.word	0x00004864
  552334:	00002484 	.word	0x00002484
  552338:	00002db0 	.word	0x00002db0
  55233c:	00003070 	.word	0x00003070
  552340:	00003010 	.word	0x00003010
  552344:	00003c60 	.word	0x00003c60
  552348:	00004a54 	.word	0x00004a54
  55234c:	00003d64 	.word	0x00003d64
  552350:	000036d8 	.word	0x000036d8
  552354:	000018e0 	.word	0x000018e0
  552358:	00003604 	.word	0x00003604
  55235c:	00000820 	.word	0x00000820
  552360:	00001a6c 	.word	0x00001a6c
  552364:	00003d58 	.word	0x00003d58
  552368:	0000323c 	.word	0x0000323c
  55236c:	00003848 	.word	0x00003848
  552370:	00002824 	.word	0x00002824
  552374:	00004170 	.word	0x00004170
  552378:	00000878 	.word	0x00000878
  55237c:	00000b58 	.word	0x00000b58
  552380:	0000187c 	.word	0x0000187c
  552384:	00003508 	.word	0x00003508
  552388:	0000321c 	.word	0x0000321c
  55238c:	000017a4 	.word	0x000017a4
  552390:	00001fbc 	.word	0x00001fbc
  552394:	00002bcc 	.word	0x00002bcc
  552398:	00001b9c 	.word	0x00001b9c
  55239c:	00004b20 	.word	0x00004b20
  5523a0:	00002bac 	.word	0x00002bac
  5523a4:	00004894 	.word	0x00004894
  5523a8:	00002a1c 	.word	0x00002a1c
  5523ac:	00000ad4 	.word	0x00000ad4
  5523b0:	000012f8 	.word	0x000012f8
  5523b4:	00002c34 	.word	0x00002c34
  5523b8:	00001a70 	.word	0x00001a70
  5523bc:	00004828 	.word	0x00004828
  5523c0:	00000a44 	.word	0x00000a44
  5523c4:	00001eb0 	.word	0x00001eb0
  5523c8:	00001470 	.word	0x00001470
  5523cc:	00002a5c 	.word	0x00002a5c
  5523d0:	000025d8 	.word	0x000025d8
  5523d4:	00002ad0 	.word	0x00002ad0
  5523d8:	00002dc0 	.word	0x00002dc0
  5523dc:	00001ff0 	.word	0x00001ff0
  5523e0:	00003b2c 	.word	0x00003b2c
  5523e4:	00000d84 	.word	0x00000d84
  5523e8:	000049b0 	.word	0x000049b0
  5523ec:	000007dc 	.word	0x000007dc
  5523f0:	00001f88 	.word	0x00001f88
  5523f4:	000043ec 	.word	0x000043ec
  5523f8:	000040b0 	.word	0x000040b0
  5523fc:	00000fbc 	.word	0x00000fbc
  552400:	00001b44 	.word	0x00001b44
  552404:	00001140 	.word	0x00001140
  552408:	00001028 	.word	0x00001028
  55240c:	00004adc 	.word	0x00004adc
  552410:	00003a8c 	.word	0x00003a8c
  552414:	00004090 	.word	0x00004090
  552418:	00004174 	.word	0x00004174
  55241c:	000006a0 	.word	0x000006a0
  552420:	000017ec 	.word	0x000017ec
  552424:	00000eb8 	.word	0x00000eb8
  552428:	00002148 	.word	0x00002148
  55242c:	00004b40 	.word	0x00004b40
  552430:	00001494 	.word	0x00001494
  552434:	00002534 	.word	0x00002534
  552438:	00001218 	.word	0x00001218
  55243c:	000047c4 	.word	0x000047c4
  552440:	0000219c 	.word	0x0000219c
  552444:	000008c0 	.word	0x000008c0
  552448:	00002028 	.word	0x00002028
  55244c:	0000437c 	.word	0x0000437c
  552450:	00002160 	.word	0x00002160
  552454:	00002e50 	.word	0x00002e50
  552458:	00004508 	.word	0x00004508
  55245c:	000035dc 	.word	0x000035dc
  552460:	00001e9c 	.word	0x00001e9c
  552464:	0000309c 	.word	0x0000309c
  552468:	00003370 	.word	0x00003370
  55246c:	00003988 	.word	0x00003988
  552470:	00003088 	.word	0x00003088
  552474:	00002e8c 	.word	0x00002e8c
  552478:	00002a28 	.word	0x00002a28
  55247c:	00000db0 	.word	0x00000db0
  552480:	00001d10 	.word	0x00001d10
  552484:	00002668 	.word	0x00002668
  552488:	0000367c 	.word	0x0000367c
  55248c:	00003118 	.word	0x00003118
  552490:	00003a94 	.word	0x00003a94
  552494:	00003614 	.word	0x00003614
  552498:	00003b48 	.word	0x00003b48
  55249c:	0000166c 	.word	0x0000166c
  5524a0:	00000cbc 	.word	0x00000cbc
  5524a4:	00002354 	.word	0x00002354
  5524a8:	00000b78 	.word	0x00000b78
  5524ac:	000043b0 	.word	0x000043b0
  5524b0:	00001ca4 	.word	0x00001ca4
  5524b4:	00000884 	.word	0x00000884
  5524b8:	000023dc 	.word	0x000023dc
  5524bc:	00003bc0 	.word	0x00003bc0
  5524c0:	000029a0 	.word	0x000029a0
  5524c4:	00001734 	.word	0x00001734
  5524c8:	00002860 	.word	0x00002860
  5524cc:	00002108 	.word	0x00002108
  5524d0:	000012d0 	.word	0x000012d0
  5524d4:	0000310c 	.word	0x0000310c
  5524d8:	00000d44 	.word	0x00000d44
  5524dc:	00000ed4 	.word	0x00000ed4
  5524e0:	00003008 	.word	0x00003008
  5524e4:	00001f8c 	.word	0x00001f8c
  5524e8:	0000472c 	.word	0x0000472c
  5524ec:	00001310 	.word	0x00001310
  5524f0:	00004720 	.word	0x00004720
  5524f4:	00000624 	.word	0x00000624
  5524f8:	00000960 	.word	0x00000960
  5524fc:	000046ec 	.word	0x000046ec
  552500:	00000750 	.word	0x00000750
  552504:	0000225c 	.word	0x0000225c
  552508:	000033a8 	.word	0x000033a8
  55250c:	000022f8 	.word	0x000022f8
  552510:	00001cdc 	.word	0x00001cdc
  552514:	00002094 	.word	0x00002094
  552518:	0000095c 	.word	0x0000095c
  55251c:	00003178 	.word	0x00003178
  552520:	000039e4 	.word	0x000039e4
  552524:	0000158c 	.word	0x0000158c
  552528:	00001034 	.word	0x00001034
  55252c:	00003664 	.word	0x00003664
  552530:	00001108 	.word	0x00001108
  552534:	00001198 	.word	0x00001198
  552538:	00001e24 	.word	0x00001e24
  55253c:	0000081c 	.word	0x0000081c
  552540:	0000269c 	.word	0x0000269c
  552544:	000037f0 	.word	0x000037f0
  552548:	00000ef4 	.word	0x00000ef4
  55254c:	00001af4 	.word	0x00001af4
  552550:	000010c4 	.word	0x000010c4
  552554:	00002a50 	.word	0x00002a50
  552558:	00004184 	.word	0x00004184
  55255c:	00002254 	.word	0x00002254
  552560:	00000a14 	.word	0x00000a14
  552564:	0000317c 	.word	0x0000317c
  552568:	00003ec4 	.word	0x00003ec4
  55256c:	00004558 	.word	0x00004558
  552570:	000013b0 	.word	0x000013b0
  552574:	00000ad0 	.word	0x00000ad0
  552578:	0000445c 	.word	0x0000445c
  55257c:	0000466c 	.word	0x0000466c
  552580:	0000492c 	.word	0x0000492c
  552584:	00004168 	.word	0x00004168
  552588:	000010d4 	.word	0x000010d4
  55258c:	0000293c 	.word	0x0000293c
  552590:	00003894 	.word	0x00003894
  552594:	00001ae8 	.word	0x00001ae8
  552598:	00002bf0 	.word	0x00002bf0
  55259c:	00003c68 	.word	0x00003c68
  5525a0:	000033dc 	.word	0x000033dc
  5525a4:	00000f3c 	.word	0x00000f3c
  5525a8:	00004094 	.word	0x00004094
  5525ac:	00000888 	.word	0x00000888
  5525b0:	000024ac 	.word	0x000024ac
  5525b4:	000008e4 	.word	0x000008e4
  5525b8:	00000e04 	.word	0x00000e04
  5525bc:	000032d8 	.word	0x000032d8
  5525c0:	00000bbc 	.word	0x00000bbc
  5525c4:	00003de0 	.word	0x00003de0
  5525c8:	000026f8 	.word	0x000026f8
  5525cc:	000040fc 	.word	0x000040fc
  5525d0:	000009ac 	.word	0x000009ac
  5525d4:	0000170c 	.word	0x0000170c
  5525d8:	000016e4 	.word	0x000016e4
  5525dc:	00001954 	.word	0x00001954
  5525e0:	000037dc 	.word	0x000037dc
  5525e4:	000038f4 	.word	0x000038f4
  5525e8:	00001b54 	.word	0x00001b54
  5525ec:	00004660 	.word	0x00004660
  5525f0:	00001d70 	.word	0x00001d70
  5525f4:	000007f8 	.word	0x000007f8
  5525f8:	00001f6c 	.word	0x00001f6c
  5525fc:	00002238 	.word	0x00002238
  552600:	e51f313c 	ldr	r3, [pc, #-316]	; 5524cc <_ZN13ScriptManagerC1Ev+0x12ec>
  552604:	e3a010ba 	mov	r1, #186	; 0xba
  552608:	e1a00004 	mov	r0, r4
  55260c:	e7952003 	ldr	r2, [r5, r3]
  552610:	eb0003bf 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552614:	e51f314c 	ldr	r3, [pc, #-332]	; 5524d0 <_ZN13ScriptManagerC1Ev+0x12f0>
  552618:	e3a010bb 	mov	r1, #187	; 0xbb
  55261c:	e1a00004 	mov	r0, r4
  552620:	e7952003 	ldr	r2, [r5, r3]
  552624:	eb0003ba 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552628:	e51f315c 	ldr	r3, [pc, #-348]	; 5524d4 <_ZN13ScriptManagerC1Ev+0x12f4>
  55262c:	e3a010bc 	mov	r1, #188	; 0xbc
  552630:	e1a00004 	mov	r0, r4
  552634:	e7952003 	ldr	r2, [r5, r3]
  552638:	eb0003b5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55263c:	e51f316c 	ldr	r3, [pc, #-364]	; 5524d8 <_ZN13ScriptManagerC1Ev+0x12f8>
  552640:	e3a010b9 	mov	r1, #185	; 0xb9
  552644:	e1a00004 	mov	r0, r4
  552648:	e7952003 	ldr	r2, [r5, r3]
  55264c:	eb0003b0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552650:	e51f317c 	ldr	r3, [pc, #-380]	; 5524dc <_ZN13ScriptManagerC1Ev+0x12fc>
  552654:	e3a010f4 	mov	r1, #244	; 0xf4
  552658:	e1a00004 	mov	r0, r4
  55265c:	e7952003 	ldr	r2, [r5, r3]
  552660:	eb0003ab 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552664:	e51f318c 	ldr	r3, [pc, #-396]	; 5524e0 <_ZN13ScriptManagerC1Ev+0x1300>
  552668:	e3a010f3 	mov	r1, #243	; 0xf3
  55266c:	e1a00004 	mov	r0, r4
  552670:	e7952003 	ldr	r2, [r5, r3]
  552674:	eb0003a6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552678:	e51f319c 	ldr	r3, [pc, #-412]	; 5524e4 <_ZN13ScriptManagerC1Ev+0x1304>
  55267c:	e3a010f5 	mov	r1, #245	; 0xf5
  552680:	e1a00004 	mov	r0, r4
  552684:	e7952003 	ldr	r2, [r5, r3]
  552688:	eb0003a1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55268c:	e51f31ac 	ldr	r3, [pc, #-428]	; 5524e8 <_ZN13ScriptManagerC1Ev+0x1308>
  552690:	e3a010bd 	mov	r1, #189	; 0xbd
  552694:	e1a00004 	mov	r0, r4
  552698:	e7952003 	ldr	r2, [r5, r3]
  55269c:	eb00039c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5526a0:	e51f31bc 	ldr	r3, [pc, #-444]	; 5524ec <_ZN13ScriptManagerC1Ev+0x130c>
  5526a4:	e3a010be 	mov	r1, #190	; 0xbe
  5526a8:	e1a00004 	mov	r0, r4
  5526ac:	e7952003 	ldr	r2, [r5, r3]
  5526b0:	eb000397 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5526b4:	e51f31cc 	ldr	r3, [pc, #-460]	; 5524f0 <_ZN13ScriptManagerC1Ev+0x1310>
  5526b8:	e3a010bf 	mov	r1, #191	; 0xbf
  5526bc:	e1a00004 	mov	r0, r4
  5526c0:	e7952003 	ldr	r2, [r5, r3]
  5526c4:	eb000392 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5526c8:	e51f31dc 	ldr	r3, [pc, #-476]	; 5524f4 <_ZN13ScriptManagerC1Ev+0x1314>
  5526cc:	e3a010c0 	mov	r1, #192	; 0xc0
  5526d0:	e1a00004 	mov	r0, r4
  5526d4:	e7952003 	ldr	r2, [r5, r3]
  5526d8:	eb00038d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5526dc:	e51f31ec 	ldr	r3, [pc, #-492]	; 5524f8 <_ZN13ScriptManagerC1Ev+0x1318>
  5526e0:	e3a010c1 	mov	r1, #193	; 0xc1
  5526e4:	e1a00004 	mov	r0, r4
  5526e8:	e7952003 	ldr	r2, [r5, r3]
  5526ec:	eb000388 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5526f0:	e51f31fc 	ldr	r3, [pc, #-508]	; 5524fc <_ZN13ScriptManagerC1Ev+0x131c>
  5526f4:	e3a010c2 	mov	r1, #194	; 0xc2
  5526f8:	e1a00004 	mov	r0, r4
  5526fc:	e7952003 	ldr	r2, [r5, r3]
  552700:	eb000383 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552704:	e51f320c 	ldr	r3, [pc, #-524]	; 552500 <_ZN13ScriptManagerC1Ev+0x1320>
  552708:	e3a010c3 	mov	r1, #195	; 0xc3
  55270c:	e1a00004 	mov	r0, r4
  552710:	e7952003 	ldr	r2, [r5, r3]
  552714:	eb00037e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552718:	e51f321c 	ldr	r3, [pc, #-540]	; 552504 <_ZN13ScriptManagerC1Ev+0x1324>
  55271c:	e3a010c6 	mov	r1, #198	; 0xc6
  552720:	e1a00004 	mov	r0, r4
  552724:	e7952003 	ldr	r2, [r5, r3]
  552728:	eb000379 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55272c:	e51f322c 	ldr	r3, [pc, #-556]	; 552508 <_ZN13ScriptManagerC1Ev+0x1328>
  552730:	e3a010c7 	mov	r1, #199	; 0xc7
  552734:	e1a00004 	mov	r0, r4
  552738:	e7952003 	ldr	r2, [r5, r3]
  55273c:	eb000374 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552740:	e51f323c 	ldr	r3, [pc, #-572]	; 55250c <_ZN13ScriptManagerC1Ev+0x132c>
  552744:	e3a010c8 	mov	r1, #200	; 0xc8
  552748:	e1a00004 	mov	r0, r4
  55274c:	e7952003 	ldr	r2, [r5, r3]
  552750:	eb00036f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552754:	e51f324c 	ldr	r3, [pc, #-588]	; 552510 <_ZN13ScriptManagerC1Ev+0x1330>
  552758:	e3a010c9 	mov	r1, #201	; 0xc9
  55275c:	e1a00004 	mov	r0, r4
  552760:	e7952003 	ldr	r2, [r5, r3]
  552764:	eb00036a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552768:	e51f325c 	ldr	r3, [pc, #-604]	; 552514 <_ZN13ScriptManagerC1Ev+0x1334>
  55276c:	e3a010da 	mov	r1, #218	; 0xda
  552770:	e1a00004 	mov	r0, r4
  552774:	e7952003 	ldr	r2, [r5, r3]
  552778:	eb000365 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55277c:	e51f326c 	ldr	r3, [pc, #-620]	; 552518 <_ZN13ScriptManagerC1Ev+0x1338>
  552780:	e3a010db 	mov	r1, #219	; 0xdb
  552784:	e1a00004 	mov	r0, r4
  552788:	e7952003 	ldr	r2, [r5, r3]
  55278c:	eb000360 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552790:	e51f327c 	ldr	r3, [pc, #-636]	; 55251c <_ZN13ScriptManagerC1Ev+0x133c>
  552794:	e3a010dc 	mov	r1, #220	; 0xdc
  552798:	e1a00004 	mov	r0, r4
  55279c:	e7952003 	ldr	r2, [r5, r3]
  5527a0:	eb00035b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5527a4:	e51f328c 	ldr	r3, [pc, #-652]	; 552520 <_ZN13ScriptManagerC1Ev+0x1340>
  5527a8:	e3a010ca 	mov	r1, #202	; 0xca
  5527ac:	e1a00004 	mov	r0, r4
  5527b0:	e7952003 	ldr	r2, [r5, r3]
  5527b4:	eb000356 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5527b8:	e51f329c 	ldr	r3, [pc, #-668]	; 552524 <_ZN13ScriptManagerC1Ev+0x1344>
  5527bc:	e3a010cb 	mov	r1, #203	; 0xcb
  5527c0:	e1a00004 	mov	r0, r4
  5527c4:	e7952003 	ldr	r2, [r5, r3]
  5527c8:	eb000351 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5527cc:	e51f32ac 	ldr	r3, [pc, #-684]	; 552528 <_ZN13ScriptManagerC1Ev+0x1348>
  5527d0:	e3a010cc 	mov	r1, #204	; 0xcc
  5527d4:	e1a00004 	mov	r0, r4
  5527d8:	e7952003 	ldr	r2, [r5, r3]
  5527dc:	eb00034c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5527e0:	e51f32bc 	ldr	r3, [pc, #-700]	; 55252c <_ZN13ScriptManagerC1Ev+0x134c>
  5527e4:	e3a010cd 	mov	r1, #205	; 0xcd
  5527e8:	e1a00004 	mov	r0, r4
  5527ec:	e7952003 	ldr	r2, [r5, r3]
  5527f0:	eb000347 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5527f4:	e51f32cc 	ldr	r3, [pc, #-716]	; 552530 <_ZN13ScriptManagerC1Ev+0x1350>
  5527f8:	e3a010ce 	mov	r1, #206	; 0xce
  5527fc:	e1a00004 	mov	r0, r4
  552800:	e7952003 	ldr	r2, [r5, r3]
  552804:	eb000342 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552808:	e51f32dc 	ldr	r3, [pc, #-732]	; 552534 <_ZN13ScriptManagerC1Ev+0x1354>
  55280c:	e3a010cf 	mov	r1, #207	; 0xcf
  552810:	e1a00004 	mov	r0, r4
  552814:	e7952003 	ldr	r2, [r5, r3]
  552818:	eb00033d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55281c:	e51f32ec 	ldr	r3, [pc, #-748]	; 552538 <_ZN13ScriptManagerC1Ev+0x1358>
  552820:	e3a010d0 	mov	r1, #208	; 0xd0
  552824:	e1a00004 	mov	r0, r4
  552828:	e7952003 	ldr	r2, [r5, r3]
  55282c:	eb000338 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552830:	e51f32fc 	ldr	r3, [pc, #-764]	; 55253c <_ZN13ScriptManagerC1Ev+0x135c>
  552834:	e3a010d1 	mov	r1, #209	; 0xd1
  552838:	e1a00004 	mov	r0, r4
  55283c:	e7952003 	ldr	r2, [r5, r3]
  552840:	eb000333 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552844:	e51f330c 	ldr	r3, [pc, #-780]	; 552540 <_ZN13ScriptManagerC1Ev+0x1360>
  552848:	e3a010d2 	mov	r1, #210	; 0xd2
  55284c:	e1a00004 	mov	r0, r4
  552850:	e7952003 	ldr	r2, [r5, r3]
  552854:	eb00032e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552858:	e51f331c 	ldr	r3, [pc, #-796]	; 552544 <_ZN13ScriptManagerC1Ev+0x1364>
  55285c:	e3a010d3 	mov	r1, #211	; 0xd3
  552860:	e1a00004 	mov	r0, r4
  552864:	e7952003 	ldr	r2, [r5, r3]
  552868:	eb000329 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55286c:	e51f332c 	ldr	r3, [pc, #-812]	; 552548 <_ZN13ScriptManagerC1Ev+0x1368>
  552870:	e3a010d4 	mov	r1, #212	; 0xd4
  552874:	e1a00004 	mov	r0, r4
  552878:	e7952003 	ldr	r2, [r5, r3]
  55287c:	eb000324 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552880:	e51f333c 	ldr	r3, [pc, #-828]	; 55254c <_ZN13ScriptManagerC1Ev+0x136c>
  552884:	e3a010d5 	mov	r1, #213	; 0xd5
  552888:	e1a00004 	mov	r0, r4
  55288c:	e7952003 	ldr	r2, [r5, r3]
  552890:	eb00031f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552894:	e51f334c 	ldr	r3, [pc, #-844]	; 552550 <_ZN13ScriptManagerC1Ev+0x1370>
  552898:	e3a010d6 	mov	r1, #214	; 0xd6
  55289c:	e1a00004 	mov	r0, r4
  5528a0:	e7952003 	ldr	r2, [r5, r3]
  5528a4:	eb00031a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5528a8:	e51f335c 	ldr	r3, [pc, #-860]	; 552554 <_ZN13ScriptManagerC1Ev+0x1374>
  5528ac:	e3a010d7 	mov	r1, #215	; 0xd7
  5528b0:	e1a00004 	mov	r0, r4
  5528b4:	e7952003 	ldr	r2, [r5, r3]
  5528b8:	eb000315 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5528bc:	e51f336c 	ldr	r3, [pc, #-876]	; 552558 <_ZN13ScriptManagerC1Ev+0x1378>
  5528c0:	e3a010d8 	mov	r1, #216	; 0xd8
  5528c4:	e1a00004 	mov	r0, r4
  5528c8:	e7952003 	ldr	r2, [r5, r3]
  5528cc:	eb000310 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5528d0:	e51f337c 	ldr	r3, [pc, #-892]	; 55255c <_ZN13ScriptManagerC1Ev+0x137c>
  5528d4:	e3a010d9 	mov	r1, #217	; 0xd9
  5528d8:	e1a00004 	mov	r0, r4
  5528dc:	e7952003 	ldr	r2, [r5, r3]
  5528e0:	eb00030b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5528e4:	e51f338c 	ldr	r3, [pc, #-908]	; 552560 <_ZN13ScriptManagerC1Ev+0x1380>
  5528e8:	e3a010dd 	mov	r1, #221	; 0xdd
  5528ec:	e1a00004 	mov	r0, r4
  5528f0:	e7952003 	ldr	r2, [r5, r3]
  5528f4:	eb000306 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5528f8:	e51f339c 	ldr	r3, [pc, #-924]	; 552564 <_ZN13ScriptManagerC1Ev+0x1384>
  5528fc:	e3a010de 	mov	r1, #222	; 0xde
  552900:	e1a00004 	mov	r0, r4
  552904:	e7952003 	ldr	r2, [r5, r3]
  552908:	eb000301 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55290c:	e51f33ac 	ldr	r3, [pc, #-940]	; 552568 <_ZN13ScriptManagerC1Ev+0x1388>
  552910:	e3a010e9 	mov	r1, #233	; 0xe9
  552914:	e1a00004 	mov	r0, r4
  552918:	e7952003 	ldr	r2, [r5, r3]
  55291c:	eb0002fc 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552920:	e51f33bc 	ldr	r3, [pc, #-956]	; 55256c <_ZN13ScriptManagerC1Ev+0x138c>
  552924:	e3a010df 	mov	r1, #223	; 0xdf
  552928:	e1a00004 	mov	r0, r4
  55292c:	e7952003 	ldr	r2, [r5, r3]
  552930:	eb0002f7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552934:	e51f33cc 	ldr	r3, [pc, #-972]	; 552570 <_ZN13ScriptManagerC1Ev+0x1390>
  552938:	e3a010e0 	mov	r1, #224	; 0xe0
  55293c:	e1a00004 	mov	r0, r4
  552940:	e7952003 	ldr	r2, [r5, r3]
  552944:	eb0002f2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552948:	e51f33dc 	ldr	r3, [pc, #-988]	; 552574 <_ZN13ScriptManagerC1Ev+0x1394>
  55294c:	e3a010e1 	mov	r1, #225	; 0xe1
  552950:	e1a00004 	mov	r0, r4
  552954:	e7952003 	ldr	r2, [r5, r3]
  552958:	eb0002ed 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  55295c:	e51f33ec 	ldr	r3, [pc, #-1004]	; 552578 <_ZN13ScriptManagerC1Ev+0x1398>
  552960:	e3a010e2 	mov	r1, #226	; 0xe2
  552964:	e1a00004 	mov	r0, r4
  552968:	e7952003 	ldr	r2, [r5, r3]
  55296c:	eb0002e8 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552970:	e51f33fc 	ldr	r3, [pc, #-1020]	; 55257c <_ZN13ScriptManagerC1Ev+0x139c>
  552974:	e3a010ea 	mov	r1, #234	; 0xea
  552978:	e1a00004 	mov	r0, r4
  55297c:	e7952003 	ldr	r2, [r5, r3]
  552980:	eb0002e3 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552984:	e51f340c 	ldr	r3, [pc, #-1036]	; 552580 <_ZN13ScriptManagerC1Ev+0x13a0>
  552988:	e3a010e5 	mov	r1, #229	; 0xe5
  55298c:	e1a00004 	mov	r0, r4
  552990:	e7952003 	ldr	r2, [r5, r3]
  552994:	eb0002de 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552998:	e51f341c 	ldr	r3, [pc, #-1052]	; 552584 <_ZN13ScriptManagerC1Ev+0x13a4>
  55299c:	e3a010e6 	mov	r1, #230	; 0xe6
  5529a0:	e1a00004 	mov	r0, r4
  5529a4:	e7952003 	ldr	r2, [r5, r3]
  5529a8:	eb0002d9 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5529ac:	e51f342c 	ldr	r3, [pc, #-1068]	; 552588 <_ZN13ScriptManagerC1Ev+0x13a8>
  5529b0:	e3a010e7 	mov	r1, #231	; 0xe7
  5529b4:	e1a00004 	mov	r0, r4
  5529b8:	e7952003 	ldr	r2, [r5, r3]
  5529bc:	eb0002d4 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5529c0:	e51f343c 	ldr	r3, [pc, #-1084]	; 55258c <_ZN13ScriptManagerC1Ev+0x13ac>
  5529c4:	e3a010e8 	mov	r1, #232	; 0xe8
  5529c8:	e1a00004 	mov	r0, r4
  5529cc:	e7952003 	ldr	r2, [r5, r3]
  5529d0:	eb0002cf 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5529d4:	e51f344c 	ldr	r3, [pc, #-1100]	; 552590 <_ZN13ScriptManagerC1Ev+0x13b0>
  5529d8:	e3a010eb 	mov	r1, #235	; 0xeb
  5529dc:	e1a00004 	mov	r0, r4
  5529e0:	e7952003 	ldr	r2, [r5, r3]
  5529e4:	eb0002ca 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5529e8:	e51f345c 	ldr	r3, [pc, #-1116]	; 552594 <_ZN13ScriptManagerC1Ev+0x13b4>
  5529ec:	e3a010ec 	mov	r1, #236	; 0xec
  5529f0:	e1a00004 	mov	r0, r4
  5529f4:	e7952003 	ldr	r2, [r5, r3]
  5529f8:	eb0002c5 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  5529fc:	e51f346c 	ldr	r3, [pc, #-1132]	; 552598 <_ZN13ScriptManagerC1Ev+0x13b8>
  552a00:	e3a010ee 	mov	r1, #238	; 0xee
  552a04:	e1a00004 	mov	r0, r4
  552a08:	e7952003 	ldr	r2, [r5, r3]
  552a0c:	eb0002c0 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552a10:	e51f347c 	ldr	r3, [pc, #-1148]	; 55259c <_ZN13ScriptManagerC1Ev+0x13bc>
  552a14:	e3a010ef 	mov	r1, #239	; 0xef
  552a18:	e1a00004 	mov	r0, r4
  552a1c:	e7952003 	ldr	r2, [r5, r3]
  552a20:	eb0002bb 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552a24:	e51f348c 	ldr	r3, [pc, #-1164]	; 5525a0 <_ZN13ScriptManagerC1Ev+0x13c0>
  552a28:	e3a010f0 	mov	r1, #240	; 0xf0
  552a2c:	e1a00004 	mov	r0, r4
  552a30:	e7952003 	ldr	r2, [r5, r3]
  552a34:	eb0002b6 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552a38:	e51f349c 	ldr	r3, [pc, #-1180]	; 5525a4 <_ZN13ScriptManagerC1Ev+0x13c4>
  552a3c:	e3a010ed 	mov	r1, #237	; 0xed
  552a40:	e1a00004 	mov	r0, r4
  552a44:	e7952003 	ldr	r2, [r5, r3]
  552a48:	eb0002b1 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552a4c:	e51f34ac 	ldr	r3, [pc, #-1196]	; 5525a8 <_ZN13ScriptManagerC1Ev+0x13c8>
  552a50:	e3a010e3 	mov	r1, #227	; 0xe3
  552a54:	e1a00004 	mov	r0, r4
  552a58:	e7952003 	ldr	r2, [r5, r3]
  552a5c:	eb0002ac 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552a60:	e51f34bc 	ldr	r3, [pc, #-1212]	; 5525ac <_ZN13ScriptManagerC1Ev+0x13cc>
  552a64:	e3a010e4 	mov	r1, #228	; 0xe4
  552a68:	e1a00004 	mov	r0, r4
  552a6c:	e7952003 	ldr	r2, [r5, r3]
  552a70:	eb0002a7 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552a74:	e51f34cc 	ldr	r3, [pc, #-1228]	; 5525b0 <_ZN13ScriptManagerC1Ev+0x13d0>
  552a78:	e3a010f1 	mov	r1, #241	; 0xf1
  552a7c:	e1a00004 	mov	r0, r4
  552a80:	e7952003 	ldr	r2, [r5, r3]
  552a84:	eb0002a2 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552a88:	e51f34dc 	ldr	r3, [pc, #-1244]	; 5525b4 <_ZN13ScriptManagerC1Ev+0x13d4>
  552a8c:	e3a010f2 	mov	r1, #242	; 0xf2
  552a90:	e1a00004 	mov	r0, r4
  552a94:	e7952003 	ldr	r2, [r5, r3]
  552a98:	eb00029d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552a9c:	e51f34ec 	ldr	r3, [pc, #-1260]	; 5525b8 <_ZN13ScriptManagerC1Ev+0x13d8>
  552aa0:	e3a010f6 	mov	r1, #246	; 0xf6
  552aa4:	e1a00004 	mov	r0, r4
  552aa8:	e7952003 	ldr	r2, [r5, r3]
  552aac:	eb000298 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552ab0:	e51f34fc 	ldr	r3, [pc, #-1276]	; 5525bc <_ZN13ScriptManagerC1Ev+0x13dc>
  552ab4:	e3a010f7 	mov	r1, #247	; 0xf7
  552ab8:	e1a00004 	mov	r0, r4
  552abc:	e7952003 	ldr	r2, [r5, r3]
  552ac0:	eb000293 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552ac4:	e51f350c 	ldr	r3, [pc, #-1292]	; 5525c0 <_ZN13ScriptManagerC1Ev+0x13e0>
  552ac8:	e3a010f8 	mov	r1, #248	; 0xf8
  552acc:	e1a00004 	mov	r0, r4
  552ad0:	e7952003 	ldr	r2, [r5, r3]
  552ad4:	eb00028e 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552ad8:	e51f351c 	ldr	r3, [pc, #-1308]	; 5525c4 <_ZN13ScriptManagerC1Ev+0x13e4>
  552adc:	e3a010f9 	mov	r1, #249	; 0xf9
  552ae0:	e1a00004 	mov	r0, r4
  552ae4:	e7952003 	ldr	r2, [r5, r3]
  552ae8:	eb000289 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552aec:	e51f352c 	ldr	r3, [pc, #-1324]	; 5525c8 <_ZN13ScriptManagerC1Ev+0x13e8>
  552af0:	e3a010fc 	mov	r1, #252	; 0xfc
  552af4:	e1a00004 	mov	r0, r4
  552af8:	e7952003 	ldr	r2, [r5, r3]
  552afc:	eb000284 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552b00:	e51f353c 	ldr	r3, [pc, #-1340]	; 5525cc <_ZN13ScriptManagerC1Ev+0x13ec>
  552b04:	e3a010fd 	mov	r1, #253	; 0xfd
  552b08:	e1a00004 	mov	r0, r4
  552b0c:	e7952003 	ldr	r2, [r5, r3]
  552b10:	eb00027f 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552b14:	e51f354c 	ldr	r3, [pc, #-1356]	; 5525d0 <_ZN13ScriptManagerC1Ev+0x13f0>
  552b18:	e3a010fe 	mov	r1, #254	; 0xfe
  552b1c:	e1a00004 	mov	r0, r4
  552b20:	e7952003 	ldr	r2, [r5, r3]
  552b24:	eb00027a 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552b28:	e51f355c 	ldr	r3, [pc, #-1372]	; 5525d4 <_ZN13ScriptManagerC1Ev+0x13f4>
  552b2c:	e3a010ff 	mov	r1, #255	; 0xff
  552b30:	e1a00004 	mov	r0, r4
  552b34:	e7952003 	ldr	r2, [r5, r3]
  552b38:	eb000275 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552b3c:	e51f356c 	ldr	r3, [pc, #-1388]	; 5525d8 <_ZN13ScriptManagerC1Ev+0x13f8>
  552b40:	e3a01c01 	mov	r1, #256	; 0x100
  552b44:	e1a00004 	mov	r0, r4
  552b48:	e7952003 	ldr	r2, [r5, r3]
  552b4c:	eb000270 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552b50:	e51f357c 	ldr	r3, [pc, #-1404]	; 5525dc <_ZN13ScriptManagerC1Ev+0x13fc>
  552b54:	e3001101 	movw	r1, #257	; 0x101
  552b58:	e1a00004 	mov	r0, r4
  552b5c:	e7952003 	ldr	r2, [r5, r3]
  552b60:	eb00026b 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552b64:	e51f358c 	ldr	r3, [pc, #-1420]	; 5525e0 <_ZN13ScriptManagerC1Ev+0x1400>
  552b68:	e3001102 	movw	r1, #258	; 0x102
  552b6c:	e1a00004 	mov	r0, r4
  552b70:	e7952003 	ldr	r2, [r5, r3]
  552b74:	eb000266 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552b78:	e51f359c 	ldr	r3, [pc, #-1436]	; 5525e4 <_ZN13ScriptManagerC1Ev+0x1404>
  552b7c:	e3001103 	movw	r1, #259	; 0x103
  552b80:	e1a00004 	mov	r0, r4
  552b84:	e7952003 	ldr	r2, [r5, r3]
  552b88:	eb000261 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552b8c:	e51f35ac 	ldr	r3, [pc, #-1452]	; 5525e8 <_ZN13ScriptManagerC1Ev+0x1408>
  552b90:	e3a01f41 	mov	r1, #260	; 0x104
  552b94:	e1a00004 	mov	r0, r4
  552b98:	e7952003 	ldr	r2, [r5, r3]
  552b9c:	eb00025c 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552ba0:	e51f35bc 	ldr	r3, [pc, #-1468]	; 5525ec <_ZN13ScriptManagerC1Ev+0x140c>
  552ba4:	e3001105 	movw	r1, #261	; 0x105
  552ba8:	e1a00004 	mov	r0, r4
  552bac:	e7952003 	ldr	r2, [r5, r3]
  552bb0:	eb000257 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552bb4:	e51f35cc 	ldr	r3, [pc, #-1484]	; 5525f0 <_ZN13ScriptManagerC1Ev+0x1410>
  552bb8:	e3001106 	movw	r1, #262	; 0x106
  552bbc:	e1a00004 	mov	r0, r4
  552bc0:	e7952003 	ldr	r2, [r5, r3]
  552bc4:	eb000252 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552bc8:	e51f35dc 	ldr	r3, [pc, #-1500]	; 5525f4 <_ZN13ScriptManagerC1Ev+0x1414>
  552bcc:	e3001107 	movw	r1, #263	; 0x107
  552bd0:	e1a00004 	mov	r0, r4
  552bd4:	e7952003 	ldr	r2, [r5, r3]
  552bd8:	eb00024d 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552bdc:	e51f35ec 	ldr	r3, [pc, #-1516]	; 5525f8 <_ZN13ScriptManagerC1Ev+0x1418>
  552be0:	e3a01f42 	mov	r1, #264	; 0x108
  552be4:	e1a00004 	mov	r0, r4
  552be8:	e7952003 	ldr	r2, [r5, r3]
  552bec:	eb000248 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552bf0:	e51f35fc 	ldr	r3, [pc, #-1532]	; 5525fc <_ZN13ScriptManagerC1Ev+0x141c>
  552bf4:	e1a00004 	mov	r0, r4
  552bf8:	e3001109 	movw	r1, #265	; 0x109
  552bfc:	e7952003 	ldr	r2, [r5, r3]
  552c00:	eb000243 	bl	553514 <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  552c04:	e1a00004 	mov	r0, r4
  552c08:	e28dd00c 	add	sp, sp, #12	; 0xc
  552c0c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
