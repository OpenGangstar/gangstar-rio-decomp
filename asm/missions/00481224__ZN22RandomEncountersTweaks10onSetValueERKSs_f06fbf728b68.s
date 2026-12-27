/* _ZN22RandomEncountersTweaks10onSetValueERKSs
 * RandomEncountersTweaks::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23107
 * Address: 0x00481224  Size: 0x458
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncountersTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23107
 * Status: analysis listing
 */

00481224 <_ZN22RandomEncountersTweaks10onSetValueERKSs>:
  481224:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  481228:	e1a07001 	mov	r7, r1
  48122c:	e1a05000 	mov	r5, r0
  481230:	e1a00001 	mov	r0, r1
  481234:	e59f140c 	ldr	r1, [pc, #1036]	; 481648 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x424>
  481238:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  48123c:	e59f4408 	ldr	r4, [pc, #1032]	; 48164c <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x428>
  481240:	e08f1001 	add	r1, pc, r1
  481244:	eb1fb50f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  481248:	e08f4004 	add	r4, pc, r4
  48124c:	e3500000 	cmp	r0, #0	; 0x0
  481250:	1a000028 	bne	4812f8 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xd4>
  481254:	ebfc9566 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  481258:	e5953058 	ldr	r3, [r5, #88]
  48125c:	e28d801c 	add	r8, sp, #28	; 0x1c
  481260:	e5902014 	ldr	r2, [r0, #20]
  481264:	e0823283 	add	r3, r2, r3, lsl #5
  481268:	e593b01c 	ldr	fp, [r3, #28]
  48126c:	ebfc9560 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  481270:	e5953058 	ldr	r3, [r5, #88]
  481274:	e5902014 	ldr	r2, [r0, #20]
  481278:	e0823283 	add	r3, r2, r3, lsl #5
  48127c:	e593a018 	ldr	sl, [r3, #24]
  481280:	ebfc955b 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  481284:	e5953058 	ldr	r3, [r5, #88]
  481288:	e5902014 	ldr	r2, [r0, #20]
  48128c:	e0823283 	add	r3, r2, r3, lsl #5
  481290:	e5936014 	ldr	r6, [r3, #20]
  481294:	ebfc9556 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  481298:	e59f33b0 	ldr	r3, [pc, #944]	; 481650 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x42c>
  48129c:	e7947003 	ldr	r7, [r4, r3]
  4812a0:	e5973000 	ldr	r3, [r7]
  4812a4:	e1a01003 	mov	r1, r3
  4812a8:	e5933000 	ldr	r3, [r3]
  4812ac:	e1a09000 	mov	r9, r0
  4812b0:	e1a00008 	mov	r0, r8
  4812b4:	e1a0e00f 	mov	lr, pc
  4812b8:	e593f06c 	ldr	pc, [r3, #108]
  4812bc:	e1a01008 	mov	r1, r8
  4812c0:	e1a0200a 	mov	r2, sl
  4812c4:	e1a00009 	mov	r0, r9
  4812c8:	eb0002f4 	bl	481ea0 <_ZNK22RandomEncounterManager23findRandomEncounterSpotEN6glitch4core8vector3dIfEEi>
  4812cc:	e585007c 	str	r0, [r5, #124]
  4812d0:	ebfc9547 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  4812d4:	e1a01006 	mov	r1, r6
  4812d8:	eb000388 	bl	482100 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi>
  4812dc:	e595307c 	ldr	r3, [r5, #124]
  4812e0:	e3500000 	cmp	r0, #0	; 0x0
  4812e4:	13530000 	cmpne	r3, #0	; 0x0
  4812e8:	e1a06000 	mov	r6, r0
  4812ec:	1a000034 	bne	4813c4 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x1a0>
  4812f0:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4812f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4812f8:	e59f1354 	ldr	r1, [pc, #852]	; 481654 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x430>
  4812fc:	e1a00007 	mov	r0, r7
  481300:	e08f1001 	add	r1, pc, r1
  481304:	eb1fb4df 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  481308:	e2506000 	subs	r6, r0, #0	; 0x0
  48130c:	0a00001e 	beq	48138c <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x168>
  481310:	e59f1340 	ldr	r1, [pc, #832]	; 481658 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x434>
  481314:	e1a00007 	mov	r0, r7
  481318:	e08f1001 	add	r1, pc, r1
  48131c:	eb1fb4d9 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  481320:	e2506000 	subs	r6, r0, #0	; 0x0
  481324:	0a00005e 	beq	4814a4 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x280>
  481328:	e59f132c 	ldr	r1, [pc, #812]	; 48165c <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x438>
  48132c:	e1a00007 	mov	r0, r7
  481330:	e08f1001 	add	r1, pc, r1
  481334:	eb1fb4d3 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  481338:	e3500000 	cmp	r0, #0	; 0x0
  48133c:	1a00007f 	bne	481540 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x31c>
  481340:	e595107c 	ldr	r1, [r5, #124]
  481344:	e3510000 	cmp	r1, #0	; 0x0
  481348:	0affffe8 	beq	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  48134c:	e59f32fc 	ldr	r3, [pc, #764]	; 481650 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x42c>
  481350:	e7944003 	ldr	r4, [r4, r3]
  481354:	e5943000 	ldr	r3, [r4]
  481358:	e1a00003 	mov	r0, r3
  48135c:	e5933000 	ldr	r3, [r3]
  481360:	e1a0e00f 	mov	lr, pc
  481364:	e593f088 	ldr	pc, [r3, #136]
  481368:	e5943000 	ldr	r3, [r4]
  48136c:	e3001000 	movw	r1, #0	; 0x0
  481370:	e3441396 	movt	r1, #17302	; 0x4396
  481374:	e5d326cc 	ldrb	r2, [r3, #1740]
  481378:	e2222001 	eor	r2, r2, #1	; 0x1
  48137c:	e5c326cc 	strb	r2, [r3, #1740]
  481380:	e5940000 	ldr	r0, [r4]
  481384:	eb03b052 	bl	56d4d4 <_ZN9Character7elevateEf>
  481388:	eaffffd8 	b	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  48138c:	ebfc3e23 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  481390:	e1a04000 	mov	r4, r0
  481394:	ebfc9516 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  481398:	e5951058 	ldr	r1, [r5, #88]
  48139c:	e1a02006 	mov	r2, r6
  4813a0:	e5903014 	ldr	r3, [r0, #20]
  4813a4:	e1a00004 	mov	r0, r4
  4813a8:	e0833281 	add	r3, r3, r1, lsl #5
  4813ac:	e593101c 	ldr	r1, [r3, #28]
  4813b0:	eb0354d2 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  4813b4:	e1a02006 	mov	r2, r6
  4813b8:	e3e01000 	mvn	r1, #0	; 0x0
  4813bc:	eb000747 	bl	4830e0 <_ZN6Script6rewindEib>
  4813c0:	eaffffca 	b	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  4813c4:	e28d8010 	add	r8, sp, #16	; 0x10
  4813c8:	e1a01003 	mov	r1, r3
  4813cc:	e1a00008 	mov	r0, r8
  4813d0:	e5933000 	ldr	r3, [r3]
  4813d4:	e1a0e00f 	mov	lr, pc
  4813d8:	e593f06c 	ldr	pc, [r3, #108]
  4813dc:	e595307c 	ldr	r3, [r5, #124]
  4813e0:	e1a0a00d 	mov	sl, sp
  4813e4:	e59f9274 	ldr	r9, [pc, #628]	; 481660 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x43c>
  4813e8:	e1a00003 	mov	r0, r3
  4813ec:	e5933000 	ldr	r3, [r3]
  4813f0:	e1a0e00f 	mov	lr, pc
  4813f4:	e593f070 	ldr	pc, [r3, #112]
  4813f8:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  4813fc:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  481400:	e1a01008 	mov	r1, r8
  481404:	e1a00006 	mov	r0, r6
  481408:	e5963000 	ldr	r3, [r6]
  48140c:	e1a0e00f 	mov	lr, pc
  481410:	e593f07c 	ldr	pc, [r3, #124]
  481414:	e5963000 	ldr	r3, [r6]
  481418:	e1a0100d 	mov	r1, sp
  48141c:	e1a00006 	mov	r0, r6
  481420:	e1a0e00f 	mov	lr, pc
  481424:	e593f084 	ldr	pc, [r3, #132]
  481428:	e7940009 	ldr	r0, [r4, r9]
  48142c:	e1a01006 	mov	r1, r6
  481430:	eb0576d6 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  481434:	e5d5305d 	ldrb	r3, [r5, #93]
  481438:	e3530000 	cmp	r3, #0	; 0x0
  48143c:	1a000030 	bne	481504 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x2e0>
  481440:	ebfc3df6 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  481444:	e1a0100b 	mov	r1, fp
  481448:	e3a02000 	mov	r2, #0	; 0x0
  48144c:	eb0354ab 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  481450:	e5d5305c 	ldrb	r3, [r5, #92]
  481454:	e3530000 	cmp	r3, #0	; 0x0
  481458:	e1a07000 	mov	r7, r0
  48145c:	0a000006 	beq	48147c <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x258>
  481460:	ebfc3dee 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  481464:	e1a0100b 	mov	r1, fp
  481468:	eb0366e8 	bl	55b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>
  48146c:	e1a01000 	mov	r1, r0
  481470:	e59f01ec 	ldr	r0, [pc, #492]	; 481664 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x440>
  481474:	e08f0000 	add	r0, pc, r0
  481478:	eb120ea2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48147c:	e1a00007 	mov	r0, r7
  481480:	eb000881 	bl	48368c <_ZN6Script3runEv>
  481484:	e1a00007 	mov	r0, r7
  481488:	e3a01000 	mov	r1, #0	; 0x0
  48148c:	eb000768 	bl	483234 <_ZN6Script6updateEi>
  481490:	e7940009 	ldr	r0, [r4, r9]
  481494:	e1a01006 	mov	r1, r6
  481498:	e3a02000 	mov	r2, #0	; 0x0
  48149c:	eb0576e4 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  4814a0:	eaffff92 	b	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  4814a4:	ebfc3ddd 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4814a8:	e1a04000 	mov	r4, r0
  4814ac:	ebfc94d0 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  4814b0:	e5951058 	ldr	r1, [r5, #88]
  4814b4:	e1a02006 	mov	r2, r6
  4814b8:	e5903014 	ldr	r3, [r0, #20]
  4814bc:	e1a00004 	mov	r0, r4
  4814c0:	e0833281 	add	r3, r3, r1, lsl #5
  4814c4:	e593101c 	ldr	r1, [r3, #28]
  4814c8:	eb03548c 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  4814cc:	ebfc3dd3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4814d0:	e1a04000 	mov	r4, r0
  4814d4:	ebfc94c6 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  4814d8:	e5952058 	ldr	r2, [r5, #88]
  4814dc:	e5903014 	ldr	r3, [r0, #20]
  4814e0:	e1a00004 	mov	r0, r4
  4814e4:	e0833282 	add	r3, r3, r2, lsl #5
  4814e8:	e593101c 	ldr	r1, [r3, #28]
  4814ec:	eb0366c7 	bl	55b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>
  4814f0:	e1a01000 	mov	r1, r0
  4814f4:	e59f016c 	ldr	r0, [pc, #364]	; 481668 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x444>
  4814f8:	e08f0000 	add	r0, pc, r0
  4814fc:	eb120e81 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  481500:	eaffff7a 	b	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  481504:	e5973000 	ldr	r3, [r7]
  481508:	e595107c 	ldr	r1, [r5, #124]
  48150c:	e1a00003 	mov	r0, r3
  481510:	e5933000 	ldr	r3, [r3]
  481514:	e1a0e00f 	mov	lr, pc
  481518:	e593f088 	ldr	pc, [r3, #136]
  48151c:	e5973000 	ldr	r3, [r7]
  481520:	e3001000 	movw	r1, #0	; 0x0
  481524:	e3441396 	movt	r1, #17302	; 0x4396
  481528:	e5d326cc 	ldrb	r2, [r3, #1740]
  48152c:	e2222001 	eor	r2, r2, #1	; 0x1
  481530:	e5c326cc 	strb	r2, [r3, #1740]
  481534:	e5970000 	ldr	r0, [r7]
  481538:	eb03afe5 	bl	56d4d4 <_ZN9Character7elevateEf>
  48153c:	eaffffbf 	b	481440 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x21c>
  481540:	e59f1124 	ldr	r1, [pc, #292]	; 48166c <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x448>
  481544:	e1a00007 	mov	r0, r7
  481548:	e08f1001 	add	r1, pc, r1
  48154c:	eb1fb44d 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  481550:	e2505000 	subs	r5, r0, #0	; 0x0
  481554:	0a000018 	beq	4815bc <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x398>
  481558:	e59f1110 	ldr	r1, [pc, #272]	; 481670 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x44c>
  48155c:	e1a00007 	mov	r0, r7
  481560:	e08f1001 	add	r1, pc, r1
  481564:	eb1fb447 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  481568:	e2505000 	subs	r5, r0, #0	; 0x0
  48156c:	1a000021 	bne	4815f8 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x3d4>
  481570:	ebfc949f 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  481574:	e5903028 	ldr	r3, [r0, #40]
  481578:	e3530000 	cmp	r3, #0	; 0x0
  48157c:	0affff5b 	beq	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  481580:	e593401c 	ldr	r4, [r3, #28]
  481584:	e3740001 	cmn	r4, #1	; 0x1
  481588:	0affff58 	beq	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  48158c:	ebfc3da3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  481590:	e1a01004 	mov	r1, r4
  481594:	e1a02005 	mov	r2, r5
  481598:	eb035458 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  48159c:	ebfc3d9f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4815a0:	e1a01004 	mov	r1, r4
  4815a4:	eb036699 	bl	55b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>
  4815a8:	e1a01000 	mov	r1, r0
  4815ac:	e59f00c0 	ldr	r0, [pc, #192]	; 481674 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x450>
  4815b0:	e08f0000 	add	r0, pc, r0
  4815b4:	eb120e53 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4815b8:	eaffff4c 	b	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  4815bc:	ebfc948c 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  4815c0:	e5903028 	ldr	r3, [r0, #40]
  4815c4:	e3530000 	cmp	r3, #0	; 0x0
  4815c8:	0affff48 	beq	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  4815cc:	e593401c 	ldr	r4, [r3, #28]
  4815d0:	e3740001 	cmn	r4, #1	; 0x1
  4815d4:	0affff45 	beq	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  4815d8:	ebfc3d90 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4815dc:	e1a01004 	mov	r1, r4
  4815e0:	e1a02005 	mov	r2, r5
  4815e4:	eb035445 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  4815e8:	e1a02005 	mov	r2, r5
  4815ec:	e3e01000 	mvn	r1, #0	; 0x0
  4815f0:	eb0006ba 	bl	4830e0 <_ZN6Script6rewindEib>
  4815f4:	eaffff3d 	b	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  4815f8:	e59f1078 	ldr	r1, [pc, #120]	; 481678 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x454>
  4815fc:	e1a00007 	mov	r0, r7
  481600:	e08f1001 	add	r1, pc, r1
  481604:	eb1fb41f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  481608:	e3500000 	cmp	r0, #0	; 0x0
  48160c:	1affff37 	bne	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  481610:	ebfc9477 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  481614:	e5903028 	ldr	r3, [r0, #40]
  481618:	e3530000 	cmp	r3, #0	; 0x0
  48161c:	0affff33 	beq	4812f0 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0xcc>
  481620:	e59f3028 	ldr	r3, [pc, #40]	; 481650 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x42c>
  481624:	e7944003 	ldr	r4, [r4, r3]
  481628:	e5946000 	ldr	r6, [r4]
  48162c:	e5963000 	ldr	r3, [r6]
  481630:	e5935088 	ldr	r5, [r3, #136]
  481634:	ebfc946e 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  481638:	e5901020 	ldr	r1, [r0, #32]
  48163c:	e1a00006 	mov	r0, r6
  481640:	e12fff35 	blx	r5
  481644:	eaffff47 	b	481368 <_ZN22RandomEncountersTweaks10onSetValueERKSs+0x144>
  481648:	008b77e0 	.word	0x008b77e0
  48164c:	00a0425c 	.word	0x00a0425c
  481650:	00003748 	.word	0x00003748
  481654:	008b7730 	.word	0x008b7730
  481658:	008b7728 	.word	0x008b7728
  48165c:	008b7720 	.word	0x008b7720
  481660:	00003600 	.word	0x00003600
  481664:	008b7640 	.word	0x008b7640
  481668:	008b75bc 	.word	0x008b75bc
  48166c:	008b7520 	.word	0x008b7520
  481670:	008b7520 	.word	0x008b7520
  481674:	008b7504 	.word	0x008b7504
  481678:	008b7498 	.word	0x008b7498
