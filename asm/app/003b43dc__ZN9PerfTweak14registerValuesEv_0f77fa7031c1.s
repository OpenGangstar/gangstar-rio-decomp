/* _ZN9PerfTweak14registerValuesEv
 * PerfTweak::registerValues()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33107
 * Address: 0x003b43dc  Size: 0x84c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:PerfTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33107
 * Status: analysis listing
 */

003b43dc <_ZN9PerfTweak14registerValuesEv>:
  3b43dc:	e59f37b0 	ldr	r3, [pc, #1968]	; 3b4b94 <_ZN9PerfTweak14registerValuesEv+0x7b8>
  3b43e0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b43e4:	e79fc003 	ldr	ip, [pc, r3]
  3b43e8:	e59f37a8 	ldr	r3, [pc, #1960]	; 3b4b98 <_ZN9PerfTweak14registerValuesEv+0x7bc>
  3b43ec:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  3b43f0:	e59f17a4 	ldr	r1, [pc, #1956]	; 3b4b9c <_ZN9PerfTweak14registerValuesEv+0x7c0>
  3b43f4:	e1a04000 	mov	r4, r0
  3b43f8:	e79f6003 	ldr	r6, [pc, r3]
  3b43fc:	e59c3000 	ldr	r3, [ip]
  3b4400:	e08f1001 	add	r1, pc, r1
  3b4404:	e59f8794 	ldr	r8, [pc, #1940]	; 3b4ba0 <_ZN9PerfTweak14registerValuesEv+0x7c4>
  3b4408:	e5962000 	ldr	r2, [r6]
  3b440c:	e28d5024 	add	r5, sp, #36	; 0x24
  3b4410:	e58dc000 	str	ip, [sp]
  3b4414:	e08f8008 	add	r8, pc, r8
  3b4418:	e28220cc 	add	r2, r2, #204	; 0xcc
  3b441c:	e58d3064 	str	r3, [sp, #100]
  3b4420:	e59f977c 	ldr	r9, [pc, #1916]	; 3b4ba4 <_ZN9PerfTweak14registerValuesEv+0x7c8>
  3b4424:	ebff5cc1 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b4428:	e5967000 	ldr	r7, [r6]
  3b442c:	e30836a0 	movw	r3, #34464	; 0x86a0
  3b4430:	e59fa770 	ldr	sl, [pc, #1904]	; 3b4ba8 <_ZN9PerfTweak14registerValuesEv+0x7cc>
  3b4434:	e3403001 	movt	r3, #1	; 0x1
  3b4438:	e08f9009 	add	r9, pc, r9
  3b443c:	e287705c 	add	r7, r7, #92	; 0x5c
  3b4440:	e1a01008 	mov	r1, r8
  3b4444:	e3a02000 	mov	r2, #0	; 0x0
  3b4448:	e1a00005 	mov	r0, r5
  3b444c:	e08fa00a 	add	sl, pc, sl
  3b4450:	ebfef36d 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4454:	e1a02007 	mov	r2, r7
  3b4458:	e1a01009 	mov	r1, r9
  3b445c:	e1a00004 	mov	r0, r4
  3b4460:	ebff5cb2 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b4464:	e1a01009 	mov	r1, r9
  3b4468:	e1a00004 	mov	r0, r4
  3b446c:	e1a02005 	mov	r2, r5
  3b4470:	e1a0300a 	mov	r3, sl
  3b4474:	e59fb730 	ldr	fp, [pc, #1840]	; 3b4bac <_ZN9PerfTweak14registerValuesEv+0x7d0>
  3b4478:	ebff5dab 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b447c:	e5967000 	ldr	r7, [r6]
  3b4480:	e3003d40 	movw	r3, #3392	; 0xd40
  3b4484:	e08fb00b 	add	fp, pc, fp
  3b4488:	e3403003 	movt	r3, #3	; 0x3
  3b448c:	e1a01008 	mov	r1, r8
  3b4490:	e2877060 	add	r7, r7, #96	; 0x60
  3b4494:	e3a02000 	mov	r2, #0	; 0x0
  3b4498:	e1a00005 	mov	r0, r5
  3b449c:	e59f970c 	ldr	r9, [pc, #1804]	; 3b4bb0 <_ZN9PerfTweak14registerValuesEv+0x7d4>
  3b44a0:	ebfef359 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b44a4:	e1a02007 	mov	r2, r7
  3b44a8:	e1a0100b 	mov	r1, fp
  3b44ac:	e1a00004 	mov	r0, r4
  3b44b0:	ebff5c9e 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b44b4:	e1a0100b 	mov	r1, fp
  3b44b8:	e1a00004 	mov	r0, r4
  3b44bc:	e1a02005 	mov	r2, r5
  3b44c0:	e1a0300a 	mov	r3, sl
  3b44c4:	e08f9009 	add	r9, pc, r9
  3b44c8:	ebff5d97 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b44cc:	e5967000 	ldr	r7, [r6]
  3b44d0:	e3a03064 	mov	r3, #100	; 0x64
  3b44d4:	e1a01008 	mov	r1, r8
  3b44d8:	e2877098 	add	r7, r7, #152	; 0x98
  3b44dc:	e3a02000 	mov	r2, #0	; 0x0
  3b44e0:	e1a00005 	mov	r0, r5
  3b44e4:	e59fb6c8 	ldr	fp, [pc, #1736]	; 3b4bb4 <_ZN9PerfTweak14registerValuesEv+0x7d8>
  3b44e8:	ebfef347 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b44ec:	e1a02007 	mov	r2, r7
  3b44f0:	e1a01009 	mov	r1, r9
  3b44f4:	e1a00004 	mov	r0, r4
  3b44f8:	ebff5c8c 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b44fc:	e1a01009 	mov	r1, r9
  3b4500:	e1a00004 	mov	r0, r4
  3b4504:	e1a02005 	mov	r2, r5
  3b4508:	e1a0300a 	mov	r3, sl
  3b450c:	e59f96a4 	ldr	r9, [pc, #1700]	; 3b4bb8 <_ZN9PerfTweak14registerValuesEv+0x7dc>
  3b4510:	ebff5d85 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4514:	e5967000 	ldr	r7, [r6]
  3b4518:	e08f9009 	add	r9, pc, r9
  3b451c:	e3a03064 	mov	r3, #100	; 0x64
  3b4520:	e1a01008 	mov	r1, r8
  3b4524:	e2877090 	add	r7, r7, #144	; 0x90
  3b4528:	e3a02000 	mov	r2, #0	; 0x0
  3b452c:	e1a00005 	mov	r0, r5
  3b4530:	ebfef335 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4534:	e1a02007 	mov	r2, r7
  3b4538:	e1a01009 	mov	r1, r9
  3b453c:	e1a00004 	mov	r0, r4
  3b4540:	ebff5c7a 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b4544:	e1a01009 	mov	r1, r9
  3b4548:	e1a00004 	mov	r0, r4
  3b454c:	e1a02005 	mov	r2, r5
  3b4550:	e1a0300a 	mov	r3, sl
  3b4554:	e59f9660 	ldr	r9, [pc, #1632]	; 3b4bbc <_ZN9PerfTweak14registerValuesEv+0x7e0>
  3b4558:	ebff5d73 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b455c:	e5967000 	ldr	r7, [r6]
  3b4560:	e08f9009 	add	r9, pc, r9
  3b4564:	e3a03064 	mov	r3, #100	; 0x64
  3b4568:	e1a01008 	mov	r1, r8
  3b456c:	e2877094 	add	r7, r7, #148	; 0x94
  3b4570:	e3a02000 	mov	r2, #0	; 0x0
  3b4574:	e1a00005 	mov	r0, r5
  3b4578:	ebfef323 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b457c:	e1a02007 	mov	r2, r7
  3b4580:	e1a01009 	mov	r1, r9
  3b4584:	e1a00004 	mov	r0, r4
  3b4588:	ebff5c68 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b458c:	e1a01009 	mov	r1, r9
  3b4590:	e1a00004 	mov	r0, r4
  3b4594:	e1a02005 	mov	r2, r5
  3b4598:	e1a0300a 	mov	r3, sl
  3b459c:	e59f961c 	ldr	r9, [pc, #1564]	; 3b4bc0 <_ZN9PerfTweak14registerValuesEv+0x7e4>
  3b45a0:	ebff5d61 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b45a4:	e5967000 	ldr	r7, [r6]
  3b45a8:	e08f9009 	add	r9, pc, r9
  3b45ac:	e3a03064 	mov	r3, #100	; 0x64
  3b45b0:	e1a01008 	mov	r1, r8
  3b45b4:	e287708c 	add	r7, r7, #140	; 0x8c
  3b45b8:	e3a02000 	mov	r2, #0	; 0x0
  3b45bc:	e1a00005 	mov	r0, r5
  3b45c0:	ebfef311 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b45c4:	e1a02007 	mov	r2, r7
  3b45c8:	e1a01009 	mov	r1, r9
  3b45cc:	e1a00004 	mov	r0, r4
  3b45d0:	ebff5c56 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b45d4:	e1a01009 	mov	r1, r9
  3b45d8:	e1a00004 	mov	r0, r4
  3b45dc:	e1a02005 	mov	r2, r5
  3b45e0:	e1a0300a 	mov	r3, sl
  3b45e4:	e59f95d8 	ldr	r9, [pc, #1496]	; 3b4bc4 <_ZN9PerfTweak14registerValuesEv+0x7e8>
  3b45e8:	ebff5d4f 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b45ec:	e5967000 	ldr	r7, [r6]
  3b45f0:	e08f9009 	add	r9, pc, r9
  3b45f4:	e3a03064 	mov	r3, #100	; 0x64
  3b45f8:	e1a01008 	mov	r1, r8
  3b45fc:	e287709c 	add	r7, r7, #156	; 0x9c
  3b4600:	e3a02000 	mov	r2, #0	; 0x0
  3b4604:	e1a00005 	mov	r0, r5
  3b4608:	ebfef2ff 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b460c:	e1a02007 	mov	r2, r7
  3b4610:	e1a01009 	mov	r1, r9
  3b4614:	e1a00004 	mov	r0, r4
  3b4618:	ebff5c44 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b461c:	e1a0300a 	mov	r3, sl
  3b4620:	e1a01009 	mov	r1, r9
  3b4624:	e1a00004 	mov	r0, r4
  3b4628:	e1a02005 	mov	r2, r5
  3b462c:	e59f9594 	ldr	r9, [pc, #1428]	; 3b4bc8 <_ZN9PerfTweak14registerValuesEv+0x7ec>
  3b4630:	ebff5d3d 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4634:	e5962000 	ldr	r2, [r6]
  3b4638:	e59f158c 	ldr	r1, [pc, #1420]	; 3b4bcc <_ZN9PerfTweak14registerValuesEv+0x7f0>
  3b463c:	e1a00004 	mov	r0, r4
  3b4640:	e2822f43 	add	r2, r2, #268	; 0x10c
  3b4644:	e08f9009 	add	r9, pc, r9
  3b4648:	e08f1001 	add	r1, pc, r1
  3b464c:	e2822002 	add	r2, r2, #2	; 0x2
  3b4650:	ebff5ccf 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3b4654:	e5962000 	ldr	r2, [r6]
  3b4658:	e59f1570 	ldr	r1, [pc, #1392]	; 3b4bd0 <_ZN9PerfTweak14registerValuesEv+0x7f4>
  3b465c:	e1a00004 	mov	r0, r4
  3b4660:	e2822f42 	add	r2, r2, #264	; 0x108
  3b4664:	e08fb00b 	add	fp, pc, fp
  3b4668:	e08f1001 	add	r1, pc, r1
  3b466c:	e2822001 	add	r2, r2, #1	; 0x1
  3b4670:	ebff5cc7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3b4674:	e5962000 	ldr	r2, [r6]
  3b4678:	e59f1554 	ldr	r1, [pc, #1364]	; 3b4bd4 <_ZN9PerfTweak14registerValuesEv+0x7f8>
  3b467c:	e1a00004 	mov	r0, r4
  3b4680:	e2822f42 	add	r2, r2, #264	; 0x108
  3b4684:	e08f1001 	add	r1, pc, r1
  3b4688:	e2822002 	add	r2, r2, #2	; 0x2
  3b468c:	ebff5cc0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3b4690:	e5962000 	ldr	r2, [r6]
  3b4694:	e59f353c 	ldr	r3, [pc, #1340]	; 3b4bd8 <_ZN9PerfTweak14registerValuesEv+0x7fc>
  3b4698:	e1a00004 	mov	r0, r4
  3b469c:	e59f1538 	ldr	r1, [pc, #1336]	; 3b4bdc <_ZN9PerfTweak14registerValuesEv+0x800>
  3b46a0:	e2822f43 	add	r2, r2, #268	; 0x10c
  3b46a4:	e2822001 	add	r2, r2, #1	; 0x1
  3b46a8:	e08f1001 	add	r1, pc, r1
  3b46ac:	e58d3004 	str	r3, [sp, #4]
  3b46b0:	ebff5cb7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3b46b4:	e59f3524 	ldr	r3, [pc, #1316]	; 3b4be0 <_ZN9PerfTweak14registerValuesEv+0x804>
  3b46b8:	e5962000 	ldr	r2, [r6]
  3b46bc:	e1a00004 	mov	r0, r4
  3b46c0:	e59f151c 	ldr	r1, [pc, #1308]	; 3b4be4 <_ZN9PerfTweak14registerValuesEv+0x808>
  3b46c4:	e59de004 	ldr	lr, [sp, #4]
  3b46c8:	e2822054 	add	r2, r2, #84	; 0x54
  3b46cc:	e08f1001 	add	r1, pc, r1
  3b46d0:	e58d3008 	str	r3, [sp, #8]
  3b46d4:	e08fe00e 	add	lr, pc, lr
  3b46d8:	e58de004 	str	lr, [sp, #4]
  3b46dc:	ebff5cac 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3b46e0:	e59f3500 	ldr	r3, [pc, #1280]	; 3b4be8 <_ZN9PerfTweak14registerValuesEv+0x80c>
  3b46e4:	e5962000 	ldr	r2, [r6]
  3b46e8:	e1a00004 	mov	r0, r4
  3b46ec:	e59f14f8 	ldr	r1, [pc, #1272]	; 3b4bec <_ZN9PerfTweak14registerValuesEv+0x810>
  3b46f0:	e59de008 	ldr	lr, [sp, #8]
  3b46f4:	e2822064 	add	r2, r2, #100	; 0x64
  3b46f8:	e08f1001 	add	r1, pc, r1
  3b46fc:	e58d300c 	str	r3, [sp, #12]
  3b4700:	e08fe00e 	add	lr, pc, lr
  3b4704:	e58de008 	str	lr, [sp, #8]
  3b4708:	ebff5c3b 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3b470c:	e59f34dc 	ldr	r3, [pc, #1244]	; 3b4bf0 <_ZN9PerfTweak14registerValuesEv+0x814>
  3b4710:	e5962000 	ldr	r2, [r6]
  3b4714:	e1a00004 	mov	r0, r4
  3b4718:	e59f14d4 	ldr	r1, [pc, #1236]	; 3b4bf4 <_ZN9PerfTweak14registerValuesEv+0x818>
  3b471c:	e59de00c 	ldr	lr, [sp, #12]
  3b4720:	e2822f45 	add	r2, r2, #276	; 0x114
  3b4724:	e08f1001 	add	r1, pc, r1
  3b4728:	e58d3010 	str	r3, [sp, #16]
  3b472c:	e08fe00e 	add	lr, pc, lr
  3b4730:	e58de00c 	str	lr, [sp, #12]
  3b4734:	ebff5bfd 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b4738:	e59f34b8 	ldr	r3, [pc, #1208]	; 3b4bf8 <_ZN9PerfTweak14registerValuesEv+0x81c>
  3b473c:	e5962000 	ldr	r2, [r6]
  3b4740:	e1a00004 	mov	r0, r4
  3b4744:	e59f14b0 	ldr	r1, [pc, #1200]	; 3b4bfc <_ZN9PerfTweak14registerValuesEv+0x820>
  3b4748:	e59de010 	ldr	lr, [sp, #16]
  3b474c:	e282204c 	add	r2, r2, #76	; 0x4c
  3b4750:	e08f1001 	add	r1, pc, r1
  3b4754:	e58d3014 	str	r3, [sp, #20]
  3b4758:	e08fe00e 	add	lr, pc, lr
  3b475c:	e58de010 	str	lr, [sp, #16]
  3b4760:	ebff5bf2 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b4764:	e5967000 	ldr	r7, [r6]
  3b4768:	e59de014 	ldr	lr, [sp, #20]
  3b476c:	e3a0300a 	mov	r3, #10	; 0xa
  3b4770:	e1a01008 	mov	r1, r8
  3b4774:	e3a02000 	mov	r2, #0	; 0x0
  3b4778:	e2877074 	add	r7, r7, #116	; 0x74
  3b477c:	e1a00005 	mov	r0, r5
  3b4780:	e08fe00e 	add	lr, pc, lr
  3b4784:	e58de014 	str	lr, [sp, #20]
  3b4788:	ebfef29f 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b478c:	e1a02007 	mov	r2, r7
  3b4790:	e1a01009 	mov	r1, r9
  3b4794:	e1a00004 	mov	r0, r4
  3b4798:	ebff5be4 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b479c:	e59fe45c 	ldr	lr, [pc, #1116]	; 3b4c00 <_ZN9PerfTweak14registerValuesEv+0x824>
  3b47a0:	e1a01009 	mov	r1, r9
  3b47a4:	e1a00004 	mov	r0, r4
  3b47a8:	e1a02005 	mov	r2, r5
  3b47ac:	e1a0300a 	mov	r3, sl
  3b47b0:	e58de018 	str	lr, [sp, #24]
  3b47b4:	ebff5cdc 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b47b8:	e5967000 	ldr	r7, [r6]
  3b47bc:	e3a0300a 	mov	r3, #10	; 0xa
  3b47c0:	e59de018 	ldr	lr, [sp, #24]
  3b47c4:	e1a01008 	mov	r1, r8
  3b47c8:	e3a02000 	mov	r2, #0	; 0x0
  3b47cc:	e287706c 	add	r7, r7, #108	; 0x6c
  3b47d0:	e1a00005 	mov	r0, r5
  3b47d4:	e08fe00e 	add	lr, pc, lr
  3b47d8:	e58de018 	str	lr, [sp, #24]
  3b47dc:	ebfef28a 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b47e0:	e1a02007 	mov	r2, r7
  3b47e4:	e1a0100b 	mov	r1, fp
  3b47e8:	e1a00004 	mov	r0, r4
  3b47ec:	e59f9410 	ldr	r9, [pc, #1040]	; 3b4c04 <_ZN9PerfTweak14registerValuesEv+0x828>
  3b47f0:	ebff5bce 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b47f4:	e59fe40c 	ldr	lr, [pc, #1036]	; 3b4c08 <_ZN9PerfTweak14registerValuesEv+0x82c>
  3b47f8:	e1a0100b 	mov	r1, fp
  3b47fc:	e1a00004 	mov	r0, r4
  3b4800:	e1a02005 	mov	r2, r5
  3b4804:	e1a0300a 	mov	r3, sl
  3b4808:	e58de01c 	str	lr, [sp, #28]
  3b480c:	ebff5cc6 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4810:	e5967000 	ldr	r7, [r6]
  3b4814:	e3a0301e 	mov	r3, #30	; 0x1e
  3b4818:	e59de01c 	ldr	lr, [sp, #28]
  3b481c:	e1a01008 	mov	r1, r8
  3b4820:	e3a02000 	mov	r2, #0	; 0x0
  3b4824:	e2877084 	add	r7, r7, #132	; 0x84
  3b4828:	e1a00005 	mov	r0, r5
  3b482c:	e08fe00e 	add	lr, pc, lr
  3b4830:	e58de01c 	str	lr, [sp, #28]
  3b4834:	ebfef274 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4838:	e1a02007 	mov	r2, r7
  3b483c:	e1a00004 	mov	r0, r4
  3b4840:	e59d1004 	ldr	r1, [sp, #4]
  3b4844:	e08f9009 	add	r9, pc, r9
  3b4848:	ebff5bb8 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b484c:	e59fe3b8 	ldr	lr, [pc, #952]	; 3b4c0c <_ZN9PerfTweak14registerValuesEv+0x830>
  3b4850:	e59d1004 	ldr	r1, [sp, #4]
  3b4854:	e1a00004 	mov	r0, r4
  3b4858:	e1a02005 	mov	r2, r5
  3b485c:	e1a0300a 	mov	r3, sl
  3b4860:	e58de004 	str	lr, [sp, #4]
  3b4864:	ebff5cb0 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4868:	e5967000 	ldr	r7, [r6]
  3b486c:	e3a0301e 	mov	r3, #30	; 0x1e
  3b4870:	e59de004 	ldr	lr, [sp, #4]
  3b4874:	e1a01008 	mov	r1, r8
  3b4878:	e3a02000 	mov	r2, #0	; 0x0
  3b487c:	e2877088 	add	r7, r7, #136	; 0x88
  3b4880:	e1a00005 	mov	r0, r5
  3b4884:	e08fe00e 	add	lr, pc, lr
  3b4888:	e58de004 	str	lr, [sp, #4]
  3b488c:	ebfef25e 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4890:	e1a02007 	mov	r2, r7
  3b4894:	e1a00004 	mov	r0, r4
  3b4898:	e59d1008 	ldr	r1, [sp, #8]
  3b489c:	ebff5ba3 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b48a0:	e1a00004 	mov	r0, r4
  3b48a4:	e59d1008 	ldr	r1, [sp, #8]
  3b48a8:	e1a02005 	mov	r2, r5
  3b48ac:	e1a0300a 	mov	r3, sl
  3b48b0:	e59fb358 	ldr	fp, [pc, #856]	; 3b4c10 <_ZN9PerfTweak14registerValuesEv+0x834>
  3b48b4:	ebff5c9c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b48b8:	e5967000 	ldr	r7, [r6]
  3b48bc:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  3b48c0:	e1a01008 	mov	r1, r8
  3b48c4:	e3a02000 	mov	r2, #0	; 0x0
  3b48c8:	e28770d0 	add	r7, r7, #208	; 0xd0
  3b48cc:	e1a00005 	mov	r0, r5
  3b48d0:	e08fb00b 	add	fp, pc, fp
  3b48d4:	ebfef24c 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b48d8:	e1a02007 	mov	r2, r7
  3b48dc:	e1a00004 	mov	r0, r4
  3b48e0:	e59d100c 	ldr	r1, [sp, #12]
  3b48e4:	ebff5bc4 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3b48e8:	e1a00004 	mov	r0, r4
  3b48ec:	e59d100c 	ldr	r1, [sp, #12]
  3b48f0:	e1a02005 	mov	r2, r5
  3b48f4:	e1a0300a 	mov	r3, sl
  3b48f8:	ebff5c8b 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b48fc:	e5967000 	ldr	r7, [r6]
  3b4900:	e3a03001 	mov	r3, #1	; 0x1
  3b4904:	e1a01008 	mov	r1, r8
  3b4908:	e3a02000 	mov	r2, #0	; 0x0
  3b490c:	e28770d8 	add	r7, r7, #216	; 0xd8
  3b4910:	e1a00005 	mov	r0, r5
  3b4914:	ebfef23c 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4918:	e1a02007 	mov	r2, r7
  3b491c:	e1a00004 	mov	r0, r4
  3b4920:	e59d1010 	ldr	r1, [sp, #16]
  3b4924:	ebff5bb4 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3b4928:	e59fe2e4 	ldr	lr, [pc, #740]	; 3b4c14 <_ZN9PerfTweak14registerValuesEv+0x838>
  3b492c:	e1a00004 	mov	r0, r4
  3b4930:	e59d1010 	ldr	r1, [sp, #16]
  3b4934:	e1a02005 	mov	r2, r5
  3b4938:	e1a0300a 	mov	r3, sl
  3b493c:	e58de008 	str	lr, [sp, #8]
  3b4940:	ebff5c79 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4944:	e5967000 	ldr	r7, [r6]
  3b4948:	e3a03032 	mov	r3, #50	; 0x32
  3b494c:	e59de008 	ldr	lr, [sp, #8]
  3b4950:	e1a01008 	mov	r1, r8
  3b4954:	e3a02000 	mov	r2, #0	; 0x0
  3b4958:	e28770dc 	add	r7, r7, #220	; 0xdc
  3b495c:	e1a00005 	mov	r0, r5
  3b4960:	e08fe00e 	add	lr, pc, lr
  3b4964:	e58de008 	str	lr, [sp, #8]
  3b4968:	ebfef227 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b496c:	e1a02007 	mov	r2, r7
  3b4970:	e1a00004 	mov	r0, r4
  3b4974:	e59d1014 	ldr	r1, [sp, #20]
  3b4978:	ebff5b6c 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b497c:	e1a00004 	mov	r0, r4
  3b4980:	e59d1014 	ldr	r1, [sp, #20]
  3b4984:	e1a02005 	mov	r2, r5
  3b4988:	e1a0300a 	mov	r3, sl
  3b498c:	ebff5c66 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4990:	e5967000 	ldr	r7, [r6]
  3b4994:	e3a03032 	mov	r3, #50	; 0x32
  3b4998:	e1a01008 	mov	r1, r8
  3b499c:	e3a02000 	mov	r2, #0	; 0x0
  3b49a0:	e28770e0 	add	r7, r7, #224	; 0xe0
  3b49a4:	e1a00005 	mov	r0, r5
  3b49a8:	ebfef217 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b49ac:	e1a02007 	mov	r2, r7
  3b49b0:	e1a00004 	mov	r0, r4
  3b49b4:	e59d1018 	ldr	r1, [sp, #24]
  3b49b8:	ebff5b5c 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b49bc:	e1a0300a 	mov	r3, sl
  3b49c0:	e1a00004 	mov	r0, r4
  3b49c4:	e59d1018 	ldr	r1, [sp, #24]
  3b49c8:	e1a02005 	mov	r2, r5
  3b49cc:	ebff5c56 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b49d0:	e5962000 	ldr	r2, [r6]
  3b49d4:	e59f123c 	ldr	r1, [pc, #572]	; 3b4c18 <_ZN9PerfTweak14registerValuesEv+0x83c>
  3b49d8:	e1a00004 	mov	r0, r4
  3b49dc:	e2822f42 	add	r2, r2, #264	; 0x108
  3b49e0:	e08f1001 	add	r1, pc, r1
  3b49e4:	ebff5bea 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3b49e8:	e5967000 	ldr	r7, [r6]
  3b49ec:	e3a03001 	mov	r3, #1	; 0x1
  3b49f0:	e1a01008 	mov	r1, r8
  3b49f4:	e3a02000 	mov	r2, #0	; 0x0
  3b49f8:	e2877c01 	add	r7, r7, #256	; 0x100
  3b49fc:	e1a00005 	mov	r0, r5
  3b4a00:	ebfef201 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4a04:	e1a02007 	mov	r2, r7
  3b4a08:	e1a00004 	mov	r0, r4
  3b4a0c:	e59d101c 	ldr	r1, [sp, #28]
  3b4a10:	ebff5b79 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3b4a14:	e1a00004 	mov	r0, r4
  3b4a18:	e59d101c 	ldr	r1, [sp, #28]
  3b4a1c:	e1a02005 	mov	r2, r5
  3b4a20:	e1a0300a 	mov	r3, sl
  3b4a24:	ebff5c40 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4a28:	e5967000 	ldr	r7, [r6]
  3b4a2c:	e3a03001 	mov	r3, #1	; 0x1
  3b4a30:	e1a01008 	mov	r1, r8
  3b4a34:	e3a02000 	mov	r2, #0	; 0x0
  3b4a38:	e2877f41 	add	r7, r7, #260	; 0x104
  3b4a3c:	e1a00005 	mov	r0, r5
  3b4a40:	ebfef1f1 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4a44:	e1a02007 	mov	r2, r7
  3b4a48:	e1a00004 	mov	r0, r4
  3b4a4c:	e59d1004 	ldr	r1, [sp, #4]
  3b4a50:	ebff5b69 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3b4a54:	e1a00004 	mov	r0, r4
  3b4a58:	e59d1004 	ldr	r1, [sp, #4]
  3b4a5c:	e1a02005 	mov	r2, r5
  3b4a60:	e1a0300a 	mov	r3, sl
  3b4a64:	ebff5c30 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4a68:	e5967000 	ldr	r7, [r6]
  3b4a6c:	e3a03001 	mov	r3, #1	; 0x1
  3b4a70:	e1a01008 	mov	r1, r8
  3b4a74:	e3a02000 	mov	r2, #0	; 0x0
  3b4a78:	e2877f47 	add	r7, r7, #284	; 0x11c
  3b4a7c:	e1a00005 	mov	r0, r5
  3b4a80:	ebfef1e1 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4a84:	e1a02007 	mov	r2, r7
  3b4a88:	e1a00004 	mov	r0, r4
  3b4a8c:	e1a01009 	mov	r1, r9
  3b4a90:	ebff5b59 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3b4a94:	e1a00004 	mov	r0, r4
  3b4a98:	e1a01009 	mov	r1, r9
  3b4a9c:	e1a02005 	mov	r2, r5
  3b4aa0:	e1a0300a 	mov	r3, sl
  3b4aa4:	ebff5c20 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4aa8:	e5967000 	ldr	r7, [r6]
  3b4aac:	e3a03001 	mov	r3, #1	; 0x1
  3b4ab0:	e1a01008 	mov	r1, r8
  3b4ab4:	e3a02000 	mov	r2, #0	; 0x0
  3b4ab8:	e2877e12 	add	r7, r7, #288	; 0x120
  3b4abc:	e1a00005 	mov	r0, r5
  3b4ac0:	ebfef1d1 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4ac4:	e1a02007 	mov	r2, r7
  3b4ac8:	e1a00004 	mov	r0, r4
  3b4acc:	e1a0100b 	mov	r1, fp
  3b4ad0:	ebff5b49 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3b4ad4:	e1a00004 	mov	r0, r4
  3b4ad8:	e1a0100b 	mov	r1, fp
  3b4adc:	e1a02005 	mov	r2, r5
  3b4ae0:	e1a0300a 	mov	r3, sl
  3b4ae4:	ebff5c10 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4ae8:	e5967000 	ldr	r7, [r6]
  3b4aec:	e3a03001 	mov	r3, #1	; 0x1
  3b4af0:	e1a01008 	mov	r1, r8
  3b4af4:	e3a02000 	mov	r2, #0	; 0x0
  3b4af8:	e2877f46 	add	r7, r7, #280	; 0x118
  3b4afc:	e1a00005 	mov	r0, r5
  3b4b00:	ebfef1c1 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3b4b04:	e1a02007 	mov	r2, r7
  3b4b08:	e1a00004 	mov	r0, r4
  3b4b0c:	e59d1008 	ldr	r1, [sp, #8]
  3b4b10:	ebff5b39 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3b4b14:	e1a0300a 	mov	r3, sl
  3b4b18:	e1a00004 	mov	r0, r4
  3b4b1c:	e59d1008 	ldr	r1, [sp, #8]
  3b4b20:	e1a02005 	mov	r2, r5
  3b4b24:	ebff5c00 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3b4b28:	e5962000 	ldr	r2, [r6]
  3b4b2c:	e59f10e8 	ldr	r1, [pc, #232]	; 3b4c1c <_ZN9PerfTweak14registerValuesEv+0x840>
  3b4b30:	e1a00004 	mov	r0, r4
  3b4b34:	e2822f43 	add	r2, r2, #268	; 0x10c
  3b4b38:	e08f1001 	add	r1, pc, r1
  3b4b3c:	e2822003 	add	r2, r2, #3	; 0x3
  3b4b40:	ebff5b93 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3b4b44:	e5962000 	ldr	r2, [r6]
  3b4b48:	e59f10d0 	ldr	r1, [pc, #208]	; 3b4c20 <_ZN9PerfTweak14registerValuesEv+0x844>
  3b4b4c:	e1a00004 	mov	r0, r4
  3b4b50:	e28220e8 	add	r2, r2, #232	; 0xe8
  3b4b54:	e08f1001 	add	r1, pc, r1
  3b4b58:	ebff5af4 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b4b5c:	e5962000 	ldr	r2, [r6]
  3b4b60:	e59f10bc 	ldr	r1, [pc, #188]	; 3b4c24 <_ZN9PerfTweak14registerValuesEv+0x848>
  3b4b64:	e1a00004 	mov	r0, r4
  3b4b68:	e28220ec 	add	r2, r2, #236	; 0xec
  3b4b6c:	e08f1001 	add	r1, pc, r1
  3b4b70:	ebff5aee 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3b4b74:	e59dc000 	ldr	ip, [sp]
  3b4b78:	e59d2064 	ldr	r2, [sp, #100]
  3b4b7c:	e59c3000 	ldr	r3, [ip]
  3b4b80:	e1520003 	cmp	r2, r3
  3b4b84:	1a000001 	bne	3b4b90 <_ZN9PerfTweak14registerValuesEv+0x7b4>
  3b4b88:	e28dd06c 	add	sp, sp, #108	; 0x6c
  3b4b8c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b4b90:	ebfeefa5 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3b4b94:	00ad50f8 	.word	0x00ad50f8
  3b4b98:	00ad2aa4 	.word	0x00ad2aa4
  3b4b9c:	009789d0 	.word	0x009789d0
  3b4ba0:	009789d0 	.word	0x009789d0
  3b4ba4:	009789b4 	.word	0x009789b4
  3b4ba8:	009c0098 	.word	0x009c0098
  3b4bac:	0097897c 	.word	0x0097897c
  3b4bb0:	00978950 	.word	0x00978950
  3b4bb4:	009788cc 	.word	0x009788cc
  3b4bb8:	00978910 	.word	0x00978910
  3b4bbc:	009788dc 	.word	0x009788dc
  3b4bc0:	009788ac 	.word	0x009788ac
  3b4bc4:	00978870 	.word	0x00978870
  3b4bc8:	009788d8 	.word	0x009788d8
  3b4bcc:	0097882c 	.word	0x0097882c
  3b4bd0:	0097881c 	.word	0x0097881c
  3b4bd4:	00978810 	.word	0x00978810
  3b4bd8:	00978870 	.word	0x00978870
  3b4bdc:	00978800 	.word	0x00978800
  3b4be0:	0097886c 	.word	0x0097886c
  3b4be4:	009787ec 	.word	0x009787ec
  3b4be8:	00978864 	.word	0x00978864
  3b4bec:	009787e0 	.word	0x009787e0
  3b4bf0:	00978854 	.word	0x00978854
  3b4bf4:	009787c8 	.word	0x009787c8
  3b4bf8:	0097884c 	.word	0x0097884c
  3b4bfc:	009787b4 	.word	0x009787b4
  3b4c00:	00978810 	.word	0x00978810
  3b4c04:	009787fc 	.word	0x009787fc
  3b4c08:	009787e4 	.word	0x009787e4
  3b4c0c:	009787a4 	.word	0x009787a4
  3b4c10:	00978780 	.word	0x00978780
  3b4c14:	00978700 	.word	0x00978700
  3b4c18:	0097861c 	.word	0x0097861c
  3b4c1c:	00978538 	.word	0x00978538
  3b4c20:	0097852c 	.word	0x0097852c
  3b4c24:	00978530 	.word	0x00978530
