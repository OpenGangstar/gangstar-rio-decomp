/* _ZNK15FactionsManager5debugEv
 * FactionsManager::debug() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10159
 * Address: 0x0048a1f4  Size: 0x448
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10159
 * Status: analysis listing
 */

0048a1f4 <_ZNK15FactionsManager5debugEv>:
  48a1f4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  48a1f8:	e59f1420 	ldr	r1, [pc, #1056]	; 48a620 <_ZNK15FactionsManager5debugEv+0x42c>
  48a1fc:	e1a07000 	mov	r7, r0
  48a200:	e59f041c 	ldr	r0, [pc, #1052]	; 48a624 <_ZNK15FactionsManager5debugEv+0x430>
  48a204:	e08f1001 	add	r1, pc, r1
  48a208:	e59f6418 	ldr	r6, [pc, #1048]	; 48a628 <_ZNK15FactionsManager5debugEv+0x434>
  48a20c:	e08f0000 	add	r0, pc, r0
  48a210:	e59f8414 	ldr	r8, [pc, #1044]	; 48a62c <_ZNK15FactionsManager5debugEv+0x438>
  48a214:	eb11eb3b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a218:	e1a00007 	mov	r0, r7
  48a21c:	e3a01000 	mov	r1, #0	; 0x0
  48a220:	e08f6006 	add	r6, pc, r6
  48a224:	ebffffed 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a228:	e08f8008 	add	r8, pc, r8
  48a22c:	e59fa3fc 	ldr	sl, [pc, #1020]	; 48a630 <_ZNK15FactionsManager5debugEv+0x43c>
  48a230:	e59f43fc 	ldr	r4, [pc, #1020]	; 48a634 <_ZNK15FactionsManager5debugEv+0x440>
  48a234:	e08fa00a 	add	sl, pc, sl
  48a238:	e08f4004 	add	r4, pc, r4
  48a23c:	e1a01000 	mov	r1, r0
  48a240:	e1a00006 	mov	r0, r6
  48a244:	eb11eb2f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a248:	e1a00007 	mov	r0, r7
  48a24c:	e3a01001 	mov	r1, #1	; 0x1
  48a250:	ebffffe2 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a254:	e1a01000 	mov	r1, r0
  48a258:	e1a00006 	mov	r0, r6
  48a25c:	eb11eb29 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a260:	e1a00007 	mov	r0, r7
  48a264:	e3a01002 	mov	r1, #2	; 0x2
  48a268:	ebffffdc 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a26c:	e1a01000 	mov	r1, r0
  48a270:	e1a00006 	mov	r0, r6
  48a274:	eb11eb23 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a278:	e1a00007 	mov	r0, r7
  48a27c:	e3a01003 	mov	r1, #3	; 0x3
  48a280:	ebffffd6 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a284:	e1a01000 	mov	r1, r0
  48a288:	e1a00006 	mov	r0, r6
  48a28c:	eb11eb1d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a290:	e1a00007 	mov	r0, r7
  48a294:	e3a01004 	mov	r1, #4	; 0x4
  48a298:	ebffffd0 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a29c:	e1a01000 	mov	r1, r0
  48a2a0:	e1a00006 	mov	r0, r6
  48a2a4:	eb11eb17 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a2a8:	e1a00007 	mov	r0, r7
  48a2ac:	e3a01005 	mov	r1, #5	; 0x5
  48a2b0:	ebffffca 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a2b4:	e1a01000 	mov	r1, r0
  48a2b8:	e1a00006 	mov	r0, r6
  48a2bc:	eb11eb11 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a2c0:	e1a00007 	mov	r0, r7
  48a2c4:	e3a01006 	mov	r1, #6	; 0x6
  48a2c8:	ebffffc4 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a2cc:	e1a01000 	mov	r1, r0
  48a2d0:	e1a00006 	mov	r0, r6
  48a2d4:	eb11eb0b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a2d8:	e1a00008 	mov	r0, r8
  48a2dc:	eb11eb09 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a2e0:	e1a00007 	mov	r0, r7
  48a2e4:	e3a01000 	mov	r1, #0	; 0x0
  48a2e8:	ebffffbc 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a2ec:	e1a01000 	mov	r1, r0
  48a2f0:	e1a00006 	mov	r0, r6
  48a2f4:	eb11eb03 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a2f8:	e1a00006 	mov	r0, r6
  48a2fc:	e1a0100a 	mov	r1, sl
  48a300:	eb11eb00 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a304:	e59f332c 	ldr	r3, [pc, #812]	; 48a638 <_ZNK15FactionsManager5debugEv+0x444>
  48a308:	e1a00004 	mov	r0, r4
  48a30c:	e79f5003 	ldr	r5, [pc, r3]
  48a310:	e5951004 	ldr	r1, [r5, #4]
  48a314:	eb11eafb 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a318:	e1a00004 	mov	r0, r4
  48a31c:	e5951008 	ldr	r1, [r5, #8]
  48a320:	eb11eaf8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a324:	e1a00004 	mov	r0, r4
  48a328:	e595100c 	ldr	r1, [r5, #12]
  48a32c:	eb11eaf5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a330:	e1a00004 	mov	r0, r4
  48a334:	e5951010 	ldr	r1, [r5, #16]
  48a338:	eb11eaf2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a33c:	e1a00004 	mov	r0, r4
  48a340:	e5951014 	ldr	r1, [r5, #20]
  48a344:	eb11eaef 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a348:	e5951018 	ldr	r1, [r5, #24]
  48a34c:	e1a00004 	mov	r0, r4
  48a350:	eb11eaec 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a354:	e1a00008 	mov	r0, r8
  48a358:	eb11eaea 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a35c:	e1a00007 	mov	r0, r7
  48a360:	e3a01001 	mov	r1, #1	; 0x1
  48a364:	ebffff9d 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a368:	e1a01000 	mov	r1, r0
  48a36c:	e1a00006 	mov	r0, r6
  48a370:	eb11eae4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a374:	e1a00004 	mov	r0, r4
  48a378:	e595101c 	ldr	r1, [r5, #28]
  48a37c:	eb11eae1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a380:	e1a00006 	mov	r0, r6
  48a384:	e1a0100a 	mov	r1, sl
  48a388:	eb11eade 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a38c:	e1a00004 	mov	r0, r4
  48a390:	e5951024 	ldr	r1, [r5, #36]
  48a394:	eb11eadb 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a398:	e1a00004 	mov	r0, r4
  48a39c:	e5951028 	ldr	r1, [r5, #40]
  48a3a0:	eb11ead8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a3a4:	e1a00004 	mov	r0, r4
  48a3a8:	e595102c 	ldr	r1, [r5, #44]
  48a3ac:	eb11ead5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a3b0:	e1a00004 	mov	r0, r4
  48a3b4:	e5951030 	ldr	r1, [r5, #48]
  48a3b8:	eb11ead2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a3bc:	e5951034 	ldr	r1, [r5, #52]
  48a3c0:	e1a00004 	mov	r0, r4
  48a3c4:	eb11eacf 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a3c8:	e1a00008 	mov	r0, r8
  48a3cc:	eb11eacd 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a3d0:	e1a00007 	mov	r0, r7
  48a3d4:	e3a01002 	mov	r1, #2	; 0x2
  48a3d8:	ebffff80 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a3dc:	e1a01000 	mov	r1, r0
  48a3e0:	e1a00006 	mov	r0, r6
  48a3e4:	eb11eac7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a3e8:	e1a00004 	mov	r0, r4
  48a3ec:	e5951038 	ldr	r1, [r5, #56]
  48a3f0:	eb11eac4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a3f4:	e1a00004 	mov	r0, r4
  48a3f8:	e595103c 	ldr	r1, [r5, #60]
  48a3fc:	eb11eac1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a400:	e1a00006 	mov	r0, r6
  48a404:	e1a0100a 	mov	r1, sl
  48a408:	eb11eabe 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a40c:	e1a00004 	mov	r0, r4
  48a410:	e5951044 	ldr	r1, [r5, #68]
  48a414:	eb11eabb 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a418:	e1a00004 	mov	r0, r4
  48a41c:	e5951048 	ldr	r1, [r5, #72]
  48a420:	eb11eab8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a424:	e1a00004 	mov	r0, r4
  48a428:	e595104c 	ldr	r1, [r5, #76]
  48a42c:	eb11eab5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a430:	e5951050 	ldr	r1, [r5, #80]
  48a434:	e1a00004 	mov	r0, r4
  48a438:	eb11eab2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a43c:	e1a00008 	mov	r0, r8
  48a440:	eb11eab0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a444:	e1a00007 	mov	r0, r7
  48a448:	e3a01003 	mov	r1, #3	; 0x3
  48a44c:	ebffff63 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a450:	e1a01000 	mov	r1, r0
  48a454:	e1a00006 	mov	r0, r6
  48a458:	eb11eaaa 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a45c:	e1a00004 	mov	r0, r4
  48a460:	e5951054 	ldr	r1, [r5, #84]
  48a464:	eb11eaa7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a468:	e1a00004 	mov	r0, r4
  48a46c:	e5951058 	ldr	r1, [r5, #88]
  48a470:	eb11eaa4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a474:	e1a00004 	mov	r0, r4
  48a478:	e595105c 	ldr	r1, [r5, #92]
  48a47c:	eb11eaa1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a480:	e1a00006 	mov	r0, r6
  48a484:	e1a0100a 	mov	r1, sl
  48a488:	eb11ea9e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a48c:	e1a00004 	mov	r0, r4
  48a490:	e5951064 	ldr	r1, [r5, #100]
  48a494:	eb11ea9b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a498:	e1a00004 	mov	r0, r4
  48a49c:	e5951068 	ldr	r1, [r5, #104]
  48a4a0:	eb11ea98 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a4a4:	e595106c 	ldr	r1, [r5, #108]
  48a4a8:	e1a00004 	mov	r0, r4
  48a4ac:	eb11ea95 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a4b0:	e1a00008 	mov	r0, r8
  48a4b4:	eb11ea93 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a4b8:	e1a00007 	mov	r0, r7
  48a4bc:	e3a01004 	mov	r1, #4	; 0x4
  48a4c0:	ebffff46 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a4c4:	e1a01000 	mov	r1, r0
  48a4c8:	e1a00006 	mov	r0, r6
  48a4cc:	eb11ea8d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a4d0:	e1a00004 	mov	r0, r4
  48a4d4:	e5951070 	ldr	r1, [r5, #112]
  48a4d8:	eb11ea8a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a4dc:	e1a00004 	mov	r0, r4
  48a4e0:	e5951074 	ldr	r1, [r5, #116]
  48a4e4:	eb11ea87 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a4e8:	e1a00004 	mov	r0, r4
  48a4ec:	e5951078 	ldr	r1, [r5, #120]
  48a4f0:	eb11ea84 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a4f4:	e1a00004 	mov	r0, r4
  48a4f8:	e595107c 	ldr	r1, [r5, #124]
  48a4fc:	eb11ea81 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a500:	e1a00006 	mov	r0, r6
  48a504:	e1a0100a 	mov	r1, sl
  48a508:	eb11ea7e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a50c:	e1a00004 	mov	r0, r4
  48a510:	e5951084 	ldr	r1, [r5, #132]
  48a514:	eb11ea7b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a518:	e5951088 	ldr	r1, [r5, #136]
  48a51c:	e1a00004 	mov	r0, r4
  48a520:	eb11ea78 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a524:	e1a00008 	mov	r0, r8
  48a528:	eb11ea76 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a52c:	e1a00007 	mov	r0, r7
  48a530:	e3a01005 	mov	r1, #5	; 0x5
  48a534:	ebffff29 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a538:	e1a01000 	mov	r1, r0
  48a53c:	e1a00006 	mov	r0, r6
  48a540:	eb11ea70 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a544:	e1a00004 	mov	r0, r4
  48a548:	e595108c 	ldr	r1, [r5, #140]
  48a54c:	eb11ea6d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a550:	e1a00004 	mov	r0, r4
  48a554:	e5951090 	ldr	r1, [r5, #144]
  48a558:	eb11ea6a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a55c:	e1a00004 	mov	r0, r4
  48a560:	e5951094 	ldr	r1, [r5, #148]
  48a564:	eb11ea67 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a568:	e1a00004 	mov	r0, r4
  48a56c:	e5951098 	ldr	r1, [r5, #152]
  48a570:	eb11ea64 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a574:	e1a00004 	mov	r0, r4
  48a578:	e595109c 	ldr	r1, [r5, #156]
  48a57c:	eb11ea61 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a580:	e1a00006 	mov	r0, r6
  48a584:	e1a0100a 	mov	r1, sl
  48a588:	eb11ea5e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a58c:	e59510a4 	ldr	r1, [r5, #164]
  48a590:	e1a00004 	mov	r0, r4
  48a594:	eb11ea5b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a598:	e1a00008 	mov	r0, r8
  48a59c:	eb11ea59 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a5a0:	e1a00007 	mov	r0, r7
  48a5a4:	e3a01006 	mov	r1, #6	; 0x6
  48a5a8:	ebffff0c 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  48a5ac:	e1a01000 	mov	r1, r0
  48a5b0:	e1a00006 	mov	r0, r6
  48a5b4:	eb11ea53 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a5b8:	e1a00004 	mov	r0, r4
  48a5bc:	e59510a8 	ldr	r1, [r5, #168]
  48a5c0:	eb11ea50 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a5c4:	e1a00004 	mov	r0, r4
  48a5c8:	e59510ac 	ldr	r1, [r5, #172]
  48a5cc:	eb11ea4d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a5d0:	e1a00004 	mov	r0, r4
  48a5d4:	e59510b0 	ldr	r1, [r5, #176]
  48a5d8:	eb11ea4a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a5dc:	e1a00004 	mov	r0, r4
  48a5e0:	e59510b4 	ldr	r1, [r5, #180]
  48a5e4:	eb11ea47 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a5e8:	e1a00004 	mov	r0, r4
  48a5ec:	e59510b8 	ldr	r1, [r5, #184]
  48a5f0:	eb11ea44 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a5f4:	e1a00004 	mov	r0, r4
  48a5f8:	e59510bc 	ldr	r1, [r5, #188]
  48a5fc:	eb11ea41 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a600:	e1a00006 	mov	r0, r6
  48a604:	e1a0100a 	mov	r1, sl
  48a608:	eb11ea3e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a60c:	e1a00008 	mov	r0, r8
  48a610:	eb11ea3c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a614:	e1a00008 	mov	r0, r8
  48a618:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  48a61c:	ea11ea39 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48a620:	0091c318 	.word	0x0091c318
  48a624:	008aee10 	.word	0x008aee10
  48a628:	008aee04 	.word	0x008aee04
  48a62c:	0090badc 	.word	0x0090badc
  48a630:	0091017c 	.word	0x0091017c
  48a634:	008aedf0 	.word	0x008aedf0
  48a638:	009fc5c0 	.word	0x009fc5c0
