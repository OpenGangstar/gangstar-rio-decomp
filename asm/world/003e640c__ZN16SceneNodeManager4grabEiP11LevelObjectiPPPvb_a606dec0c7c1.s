/* _ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb
 * SceneNodeManager::grab(int, LevelObject*, int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1164
 * Address: 0x003e640c  Size: 0x4a8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 1164
 * Status: analysis listing
 */

003e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>:
  3e640c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e6410:	e1a05000 	mov	r5, r0
  3e6414:	e59f046c 	ldr	r0, [pc, #1132]	; 3e6888 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x47c>
  3e6418:	e24dd024 	sub	sp, sp, #36	; 0x24
  3e641c:	e1a04001 	mov	r4, r1
  3e6420:	e1a0a002 	mov	sl, r2
  3e6424:	e08f0000 	add	r0, pc, r0
  3e6428:	e1a08003 	mov	r8, r3
  3e642c:	e59db048 	ldr	fp, [sp, #72]
  3e6430:	e5dd704c 	ldrb	r7, [sp, #76]
  3e6434:	eb145382 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e6438:	e3540000 	cmp	r4, #0	; 0x0
  3e643c:	ba000004 	blt	3e6454 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x48>
  3e6440:	e595201c 	ldr	r2, [r5, #28]
  3e6444:	e5953018 	ldr	r3, [r5, #24]
  3e6448:	e0632002 	rsb	r2, r3, r2
  3e644c:	e1540142 	cmp	r4, r2, asr #2
  3e6450:	3a000006 	bcc	3e6470 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x64>
  3e6454:	e3a04000 	mov	r4, #0	; 0x0
  3e6458:	e59f042c 	ldr	r0, [pc, #1068]	; 3e688c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x480>
  3e645c:	e08f0000 	add	r0, pc, r0
  3e6460:	eb14537f 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e6464:	e1a00004 	mov	r0, r4
  3e6468:	e28dd024 	add	sp, sp, #36	; 0x24
  3e646c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e6470:	e7936104 	ldr	r6, [r3, r4, lsl #2]
  3e6474:	e2869024 	add	r9, r6, #36	; 0x24
  3e6478:	e1a00009 	mov	r0, r9
  3e647c:	eb145370 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e6480:	e5963018 	ldr	r3, [r6, #24]
  3e6484:	e596201c 	ldr	r2, [r6, #28]
  3e6488:	e0632002 	rsb	r2, r3, r2
  3e648c:	e1a02142 	asr	r2, r2, #2
  3e6490:	e3520000 	cmp	r2, #0	; 0x0
  3e6494:	da000003 	ble	3e64a8 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x9c>
  3e6498:	e5935000 	ldr	r5, [r3]
  3e649c:	e5d51000 	ldrb	r1, [r5]
  3e64a0:	e3510000 	cmp	r1, #0	; 0x0
  3e64a4:	1a00005b 	bne	3e6618 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x20c>
  3e64a8:	e28d301c 	add	r3, sp, #28	; 0x1c
  3e64ac:	e3a01000 	mov	r1, #0	; 0x0
  3e64b0:	e1a00003 	mov	r0, r3
  3e64b4:	e58d300c 	str	r3, [sp, #12]
  3e64b8:	eb00ce3a 	bl	419da8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1590>
  3e64bc:	e1a00009 	mov	r0, r9
  3e64c0:	eb145367 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e64c4:	e59f03c4 	ldr	r0, [pc, #964]	; 3e6890 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x484>
  3e64c8:	e28d5018 	add	r5, sp, #24	; 0x18
  3e64cc:	e08f0000 	add	r0, pc, r0
  3e64d0:	eb145363 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e64d4:	e1a00005 	mov	r0, r5
  3e64d8:	e5961000 	ldr	r1, [r6]
  3e64dc:	eb05f0d9 	bl	562848 <_Z12grabAllInOnePKc>
  3e64e0:	e1a01005 	mov	r1, r5
  3e64e4:	e59d000c 	ldr	r0, [sp, #12]
  3e64e8:	eb004039 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  3e64ec:	e1a00005 	mov	r0, r5
  3e64f0:	eb0039f2 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3e64f4:	e59d301c 	ldr	r3, [sp, #28]
  3e64f8:	e3530000 	cmp	r3, #0	; 0x0
  3e64fc:	0a000085 	beq	3e6718 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x30c>
  3e6500:	e59f038c 	ldr	r0, [pc, #908]	; 3e6894 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x488>
  3e6504:	e08f0000 	add	r0, pc, r0
  3e6508:	eb14534d 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e650c:	e1a00009 	mov	r0, r9
  3e6510:	eb14534b 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e6514:	e59f137c 	ldr	r1, [pc, #892]	; 3e6898 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x48c>
  3e6518:	e3a03001 	mov	r3, #1	; 0x1
  3e651c:	e3a00018 	mov	r0, #24	; 0x18
  3e6520:	e08f1001 	add	r1, pc, r1
  3e6524:	e3002276 	movw	r2, #630	; 0x276
  3e6528:	ebfe975f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3e652c:	e3a01001 	mov	r1, #1	; 0x1
  3e6530:	e5c01000 	strb	r1, [r0]
  3e6534:	e1a05000 	mov	r5, r0
  3e6538:	e59d301c 	ldr	r3, [sp, #28]
  3e653c:	e3530000 	cmp	r3, #0	; 0x0
  3e6540:	e5803004 	str	r3, [r0, #4]
  3e6544:	0a000004 	beq	3e655c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x150>
  3e6548:	e5932000 	ldr	r2, [r3]
  3e654c:	e512000c 	ldr	r0, [r2, #-12]
  3e6550:	e2800004 	add	r0, r0, #4	; 0x4
  3e6554:	e0830000 	add	r0, r3, r0
  3e6558:	ebfe81b8 	bl	386c40 <__aeabi_uwrite8+0x610>
  3e655c:	e59f1338 	ldr	r1, [pc, #824]	; 3e689c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x490>
  3e6560:	e3a03000 	mov	r3, #0	; 0x0
  3e6564:	e3072abc 	movw	r2, #31420	; 0x7abc
  3e6568:	e5853008 	str	r3, [r5, #8]
  3e656c:	e79f1001 	ldr	r1, [pc, r1]
  3e6570:	e3402001 	movt	r2, #1	; 0x1
  3e6574:	e5911000 	ldr	r1, [r1]
  3e6578:	e7912002 	ldr	r2, [r1, r2]
  3e657c:	e592201c 	ldr	r2, [r2, #28]
  3e6580:	e1a00002 	mov	r0, r2
  3e6584:	e5922000 	ldr	r2, [r2]
  3e6588:	e58d3008 	str	r3, [sp, #8]
  3e658c:	e1a0e00f 	mov	lr, pc
  3e6590:	e592f00c 	ldr	pc, [r2, #12]
  3e6594:	e59d3008 	ldr	r3, [sp, #8]
  3e6598:	e5853014 	str	r3, [r5, #20]
  3e659c:	e5c53010 	strb	r3, [r5, #16]
  3e65a0:	e585000c 	str	r0, [r5, #12]
  3e65a4:	e2850004 	add	r0, r5, #4	; 0x4
  3e65a8:	eb0039b2 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3e65ac:	e1a00005 	mov	r0, r5
  3e65b0:	e1a01008 	mov	r1, r8
  3e65b4:	ebfffadd 	bl	3e5130 <_ZN4Node14setupUnmanagedEi>
  3e65b8:	e35a0000 	cmp	sl, #0	; 0x0
  3e65bc:	0a000009 	beq	3e65e8 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x1dc>
  3e65c0:	e595e008 	ldr	lr, [r5, #8]
  3e65c4:	e1a0000a 	mov	r0, sl
  3e65c8:	e5952004 	ldr	r2, [r5, #4]
  3e65cc:	e1a01004 	mov	r1, r4
  3e65d0:	e59ac000 	ldr	ip, [sl]
  3e65d4:	e1a03008 	mov	r3, r8
  3e65d8:	e58de000 	str	lr, [sp]
  3e65dc:	e1a0e00f 	mov	lr, pc
  3e65e0:	e59cf00c 	ldr	pc, [ip, #12]
  3e65e4:	e5850014 	str	r0, [r5, #20]
  3e65e8:	e596401c 	ldr	r4, [r6, #28]
  3e65ec:	e5963020 	ldr	r3, [r6, #32]
  3e65f0:	e1540003 	cmp	r4, r3
  3e65f4:	0a00005e 	beq	3e6774 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x368>
  3e65f8:	e3540000 	cmp	r4, #0	; 0x0
  3e65fc:	15845000 	strne	r5, [r4]
  3e6600:	1596401c 	ldrne	r4, [r6, #28]
  3e6604:	e2844004 	add	r4, r4, #4	; 0x4
  3e6608:	e586401c 	str	r4, [r6, #28]
  3e660c:	e59d000c 	ldr	r0, [sp, #12]
  3e6610:	eb0039aa 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3e6614:	ea000013 	b	3e6668 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x25c>
  3e6618:	e5961010 	ldr	r1, [r6, #16]
  3e661c:	e2420001 	sub	r0, r2, #1	; 0x1
  3e6620:	e1500001 	cmp	r0, r1
  3e6624:	da000008 	ble	3e664c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x240>
  3e6628:	e1e01001 	mvn	r1, r1
  3e662c:	e0811002 	add	r1, r1, r2
  3e6630:	e7931101 	ldr	r1, [r3, r1, lsl #2]
  3e6634:	e5831000 	str	r1, [r3]
  3e6638:	e5961010 	ldr	r1, [r6, #16]
  3e663c:	e5963018 	ldr	r3, [r6, #24]
  3e6640:	e1e01001 	mvn	r1, r1
  3e6644:	e0812002 	add	r2, r1, r2
  3e6648:	e7835102 	str	r5, [r3, r2, lsl #2]
  3e664c:	e5952008 	ldr	r2, [r5, #8]
  3e6650:	e2583000 	subs	r3, r8, #0	; 0x0
  3e6654:	13a03001 	movne	r3, #1	; 0x1
  3e6658:	e3520000 	cmp	r2, #0	; 0x0
  3e665c:	13a03000 	movne	r3, #0	; 0x0
  3e6660:	e3530000 	cmp	r3, #0	; 0x0
  3e6664:	1a00001d 	bne	3e66e0 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x2d4>
  3e6668:	e35b0000 	cmp	fp, #0	; 0x0
  3e666c:	e3a03000 	mov	r3, #0	; 0x0
  3e6670:	e5c53000 	strb	r3, [r5]
  3e6674:	e5963010 	ldr	r3, [r6, #16]
  3e6678:	e2833001 	add	r3, r3, #1	; 0x1
  3e667c:	e5863010 	str	r3, [r6, #16]
  3e6680:	15953008 	ldrne	r3, [r5, #8]
  3e6684:	158b3000 	strne	r3, [fp]
  3e6688:	e5953004 	ldr	r3, [r5, #4]
  3e668c:	e3530000 	cmp	r3, #0	; 0x0
  3e6690:	0a000016 	beq	3e66f0 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x2e4>
  3e6694:	e1a00003 	mov	r0, r3
  3e6698:	e3a01001 	mov	r1, #1	; 0x1
  3e669c:	e5933000 	ldr	r3, [r3]
  3e66a0:	e1a0e00f 	mov	lr, pc
  3e66a4:	e593f054 	ldr	pc, [r3, #84]
  3e66a8:	e3570000 	cmp	r7, #0	; 0x0
  3e66ac:	1a000003 	bne	3e66c0 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x2b4>
  3e66b0:	e1a00009 	mov	r0, r9
  3e66b4:	e5954004 	ldr	r4, [r5, #4]
  3e66b8:	eb1452e9 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e66bc:	eaffff65 	b	3e6458 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x4c>
  3e66c0:	e59f31d8 	ldr	r3, [pc, #472]	; 3e68a0 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x494>
  3e66c4:	e79f0003 	ldr	r0, [pc, r3]
  3e66c8:	eb001eca 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  3e66cc:	e2851004 	add	r1, r5, #4	; 0x4
  3e66d0:	e5903000 	ldr	r3, [r0]
  3e66d4:	e1a0e00f 	mov	lr, pc
  3e66d8:	e593f070 	ldr	pc, [r3, #112]
  3e66dc:	eafffff3 	b	3e66b0 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x2a4>
  3e66e0:	e1a01008 	mov	r1, r8
  3e66e4:	e1a00005 	mov	r0, r5
  3e66e8:	ebfffa90 	bl	3e5130 <_ZN4Node14setupUnmanagedEi>
  3e66ec:	eaffffdd 	b	3e6668 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x25c>
  3e66f0:	e59f01ac 	ldr	r0, [pc, #428]	; 3e68a4 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x498>
  3e66f4:	e3a010a6 	mov	r1, #166	; 0xa6
  3e66f8:	e59f21a8 	ldr	r2, [pc, #424]	; 3e68a8 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x49c>
  3e66fc:	e59f31a8 	ldr	r3, [pc, #424]	; 3e68ac <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x4a0>
  3e6700:	e08f0000 	add	r0, pc, r0
  3e6704:	e08f2002 	add	r2, pc, r2
  3e6708:	e08f3003 	add	r3, pc, r3
  3e670c:	ebfe2b1b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e6710:	e5953004 	ldr	r3, [r5, #4]
  3e6714:	eaffffde 	b	3e6694 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x288>
  3e6718:	e28d5014 	add	r5, sp, #20	; 0x14
  3e671c:	e5963004 	ldr	r3, [r6, #4]
  3e6720:	e3a02001 	mov	r2, #1	; 0x1
  3e6724:	e1a00005 	mov	r0, r5
  3e6728:	e5961000 	ldr	r1, [r6]
  3e672c:	ebfeaa93 	bl	391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>
  3e6730:	e1a01005 	mov	r1, r5
  3e6734:	e59d000c 	ldr	r0, [sp, #12]
  3e6738:	eb003fa5 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  3e673c:	e1a00005 	mov	r0, r5
  3e6740:	eb00395e 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3e6744:	e59d301c 	ldr	r3, [sp, #28]
  3e6748:	e3530000 	cmp	r3, #0	; 0x0
  3e674c:	1affff6b 	bne	3e6500 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0xf4>
  3e6750:	e28d5010 	add	r5, sp, #16	; 0x10
  3e6754:	e1a00005 	mov	r0, r5
  3e6758:	eb05f00f 	bl	56279c <_Z10grabAnyOnev>
  3e675c:	e59d000c 	ldr	r0, [sp, #12]
  3e6760:	e1a01005 	mov	r1, r5
  3e6764:	eb003f9a 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  3e6768:	e1a00005 	mov	r0, r5
  3e676c:	eb003953 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3e6770:	eaffff62 	b	3e6500 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0xf4>
  3e6774:	e59f2134 	ldr	r2, [pc, #308]	; 3e68b0 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x4a4>
  3e6778:	e2860018 	add	r0, r6, #24	; 0x18
  3e677c:	e3a01001 	mov	r1, #1	; 0x1
  3e6780:	e08f2002 	add	r2, pc, r2
  3e6784:	eb009f09 	bl	40e3b0 <_ZNKSt6vectorIP4Node13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  3e6788:	e596a018 	ldr	sl, [r6, #24]
  3e678c:	e06aa004 	rsb	sl, sl, r4
  3e6790:	e1a0a14a 	asr	sl, sl, #2
  3e6794:	e2503000 	subs	r3, r0, #0	; 0x0
  3e6798:	01a08003 	moveq	r8, r3
  3e679c:	1a000032 	bne	3e686c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x460>
  3e67a0:	e088210a 	add	r2, r8, sl, lsl #2
  3e67a4:	e3520000 	cmp	r2, #0	; 0x0
  3e67a8:	1788510a 	strne	r5, [r8, sl, lsl #2]
  3e67ac:	e5961018 	ldr	r1, [r6, #24]
  3e67b0:	e1540001 	cmp	r4, r1
  3e67b4:	01a02008 	moveq	r2, r8
  3e67b8:	0a00000d 	beq	3e67f4 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x3e8>
  3e67bc:	e281c004 	add	ip, r1, #4	; 0x4
  3e67c0:	e3a02000 	mov	r2, #0	; 0x0
  3e67c4:	e06cc004 	rsb	ip, ip, r4
  3e67c8:	e3ccc003 	bic	ip, ip, #3	; 0x3
  3e67cc:	e28cc004 	add	ip, ip, #4	; 0x4
  3e67d0:	e0880002 	add	r0, r8, r2
  3e67d4:	e3500000 	cmp	r0, #0	; 0x0
  3e67d8:	17910002 	ldrne	r0, [r1, r2]
  3e67dc:	17880002 	strne	r0, [r8, r2]
  3e67e0:	e2822004 	add	r2, r2, #4	; 0x4
  3e67e4:	e152000c 	cmp	r2, ip
  3e67e8:	1afffff8 	bne	3e67d0 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x3c4>
  3e67ec:	e0814002 	add	r4, r1, r2
  3e67f0:	e0882002 	add	r2, r8, r2
  3e67f4:	e596001c 	ldr	r0, [r6, #28]
  3e67f8:	e282a004 	add	sl, r2, #4	; 0x4
  3e67fc:	e1500004 	cmp	r0, r4
  3e6800:	0a00000d 	beq	3e683c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x430>
  3e6804:	e1a01004 	mov	r1, r4
  3e6808:	e1a0200a 	mov	r2, sl
  3e680c:	e3520000 	cmp	r2, #0	; 0x0
  3e6810:	1591c000 	ldrne	ip, [r1]
  3e6814:	e2811004 	add	r1, r1, #4	; 0x4
  3e6818:	1582c000 	strne	ip, [r2]
  3e681c:	e1500001 	cmp	r0, r1
  3e6820:	e2822004 	add	r2, r2, #4	; 0x4
  3e6824:	1afffff8 	bne	3e680c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x400>
  3e6828:	e2842004 	add	r2, r4, #4	; 0x4
  3e682c:	e0622000 	rsb	r2, r2, r0
  3e6830:	e3c22003 	bic	r2, r2, #3	; 0x3
  3e6834:	e2822004 	add	r2, r2, #4	; 0x4
  3e6838:	e08aa002 	add	sl, sl, r2
  3e683c:	e5960018 	ldr	r0, [r6, #24]
  3e6840:	e3500000 	cmp	r0, #0	; 0x0
  3e6844:	0a000003 	beq	3e6858 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x44c>
  3e6848:	e3a01000 	mov	r1, #0	; 0x0
  3e684c:	e58d3008 	str	r3, [sp, #8]
  3e6850:	ebfe96ca 	bl	38c380 <_Z10CustomFreePvi>
  3e6854:	e59d3008 	ldr	r3, [sp, #8]
  3e6858:	e0883003 	add	r3, r8, r3
  3e685c:	e586a01c 	str	sl, [r6, #28]
  3e6860:	e5863020 	str	r3, [r6, #32]
  3e6864:	e5868018 	str	r8, [r6, #24]
  3e6868:	eaffff67 	b	3e660c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x200>
  3e686c:	e1a03103 	lsl	r3, r3, #2
  3e6870:	e58d3008 	str	r3, [sp, #8]
  3e6874:	e1a00003 	mov	r0, r3
  3e6878:	ebfe96ba 	bl	38c368 <_Z11CustomAllocj>
  3e687c:	e59d3008 	ldr	r3, [sp, #8]
  3e6880:	e1a08000 	mov	r8, r0
  3e6884:	eaffffc5 	b	3e67a0 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb+0x394>
  3e6888:	00ab7de4 	.word	0x00ab7de4
  3e688c:	00ab7dac 	.word	0x00ab7dac
  3e6890:	00ab7d3c 	.word	0x00ab7d3c
  3e6894:	00ab7d04 	.word	0x00ab7d04
  3e6898:	00947a70 	.word	0x00947a70
  3e689c:	00aa3718 	.word	0x00aa3718
  3e68a0:	00aa1394 	.word	0x00aa1394
  3e68a4:	00943694 	.word	0x00943694
  3e68a8:	009486fc 	.word	0x009486fc
  3e68ac:	009436c8 	.word	0x009436c8
  3e68b0:	0094371c 	.word	0x0094371c
