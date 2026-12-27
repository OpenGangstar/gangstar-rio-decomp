/* _ZN14ScriptCommands23ObjectFindClosestByName5setupEv
 * ScriptCommands::ObjectFindClosestByName::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3424
 * Address: 0x0060851c  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3424
 * Status: analysis listing
 */

0060851c <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv>:
  60851c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  608520:	e2801014 	add	r1, r0, #20	; 0x14
  608524:	e1a05000 	mov	r5, r0
  608528:	e24dd008 	sub	sp, sp, #8	; 0x8
  60852c:	e5900004 	ldr	r0, [r0, #4]
  608530:	ebf9e951 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  608534:	e59f40f4 	ldr	r4, [pc, #244]	; 608630 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x114>
  608538:	e59f70f4 	ldr	r7, [pc, #244]	; 608634 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x118>
  60853c:	e3a02000 	mov	r2, #0	; 0x0
  608540:	e59f60f0 	ldr	r6, [pc, #240]	; 608638 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x11c>
  608544:	e08f4004 	add	r4, pc, r4
  608548:	e59f10ec 	ldr	r1, [pc, #236]	; 60863c <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x120>
  60854c:	e7943007 	ldr	r3, [r4, r7]
  608550:	e7948006 	ldr	r8, [r4, r6]
  608554:	e7941001 	ldr	r1, [r4, r1]
  608558:	e5832000 	str	r2, [r3]
  60855c:	e5983000 	ldr	r3, [r8]
  608560:	e5810000 	str	r0, [r1]
  608564:	e5959018 	ldr	r9, [r5, #24]
  608568:	e1530009 	cmp	r3, r9
  60856c:	0a00000e 	beq	6085ac <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x90>
  608570:	e249900c 	sub	r9, r9, #12	; 0xc
  608574:	e5991008 	ldr	r1, [r9, #8]
  608578:	e1510002 	cmp	r1, r2
  60857c:	ba00001e 	blt	6085fc <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0xe0>
  608580:	e59f20b8 	ldr	r2, [pc, #184]	; 608640 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x124>
  608584:	e7942002 	ldr	r2, [r4, r2]
  608588:	e1590002 	cmp	r9, r2
  60858c:	1a000021 	bne	608618 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0xfc>
  608590:	e289900c 	add	r9, r9, #12	; 0xc
  608594:	e28da004 	add	sl, sp, #4	; 0x4
  608598:	e243000c 	sub	r0, r3, #12	; 0xc
  60859c:	e1a0100a 	mov	r1, sl
  6085a0:	ebf7f2ae 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  6085a4:	e7943006 	ldr	r3, [r4, r6]
  6085a8:	e5839000 	str	r9, [r3]
  6085ac:	e59f3090 	ldr	r3, [pc, #144]	; 608644 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x128>
  6085b0:	eddf7a1d 	flds	s15, [pc, #116]
  6085b4:	e59fc08c 	ldr	ip, [pc, #140]	; 608648 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x12c>
  6085b8:	e3a01002 	mov	r1, #2	; 0x2
  6085bc:	e7946003 	ldr	r6, [r4, r3]
  6085c0:	e59f3084 	ldr	r3, [pc, #132]	; 60864c <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x130>
  6085c4:	e1a00006 	mov	r0, r6
  6085c8:	e794c00c 	ldr	ip, [r4, ip]
  6085cc:	edcc7a00 	fsts	s15, [ip]
  6085d0:	e7942003 	ldr	r2, [r4, r3]
  6085d4:	e59f3074 	ldr	r3, [pc, #116]	; 608650 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x134>
  6085d8:	e7943003 	ldr	r3, [r4, r3]
  6085dc:	ebff57ba 	bl	5de4cc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E>
  6085e0:	e7943007 	ldr	r3, [r4, r7]
  6085e4:	e1a00006 	mov	r0, r6
  6085e8:	e5951010 	ldr	r1, [r5, #16]
  6085ec:	e5932000 	ldr	r2, [r3]
  6085f0:	ebff57cd 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  6085f4:	e28dd008 	add	sp, sp, #8	; 0x8
  6085f8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  6085fc:	e28da004 	add	sl, sp, #4	; 0x4
  608600:	e1a00009 	mov	r0, r9
  608604:	e1a0100a 	mov	r1, sl
  608608:	ebf807ec 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  60860c:	e5983000 	ldr	r3, [r8]
  608610:	e1a09000 	mov	r9, r0
  608614:	eaffffdf 	b	608598 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x7c>
  608618:	e2890008 	add	r0, r9, #8	; 0x8
  60861c:	e3a01001 	mov	r1, #1	; 0x1
  608620:	eb19ee77 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  608624:	e5983000 	ldr	r3, [r8]
  608628:	eaffffd8 	b	608590 <_ZN14ScriptCommands23ObjectFindClosestByName5setupEv+0x74>
  60862c:	5368d4a5 	.word	0x5368d4a5
  608630:	0087cf60 	.word	0x0087cf60
  608634:	00001e44 	.word	0x00001e44
  608638:	000013b8 	.word	0x000013b8
  60863c:	00002234 	.word	0x00002234
  608640:	000041b8 	.word	0x000041b8
  608644:	00003600 	.word	0x00003600
  608648:	000009a8 	.word	0x000009a8
  60864c:	00000934 	.word	0x00000934
  608650:	00001084 	.word	0x00001084
