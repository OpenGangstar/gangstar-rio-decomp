/* _ZN17GameObjectManagerD1Ev
 * GameObjectManager::~GameObjectManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25122
 * Address: 0x005da520  Size: 0x480
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 25122
 * Status: analysis listing
 */

005da520 <_ZN17GameObjectManagerD1Ev>:
  5da520:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5da524:	e59f8468 	ldr	r8, [pc, #1128]	; 5da994 <_ZN17GameObjectManagerD1Ev+0x474>
  5da528:	e59f3468 	ldr	r3, [pc, #1128]	; 5da998 <_ZN17GameObjectManagerD1Ev+0x478>
  5da52c:	e1a07000 	mov	r7, r0
  5da530:	e08f8008 	add	r8, pc, r8
  5da534:	e59060d0 	ldr	r6, [r0, #208]
  5da538:	e590a0d4 	ldr	sl, [r0, #212]
  5da53c:	e7983003 	ldr	r3, [r8, r3]
  5da540:	e156000a 	cmp	r6, sl
  5da544:	e2833008 	add	r3, r3, #8	; 0x8
  5da548:	e5803000 	str	r3, [r0]
  5da54c:	0a000013 	beq	5da5a0 <_ZN17GameObjectManagerD1Ev+0x80>
  5da550:	e8960030 	ldm	r6, {r4, r5}
  5da554:	e1540005 	cmp	r4, r5
  5da558:	0a000008 	beq	5da580 <_ZN17GameObjectManagerD1Ev+0x60>
  5da55c:	e5943000 	ldr	r3, [r4]
  5da560:	e3a01000 	mov	r1, #0	; 0x0
  5da564:	e284400c 	add	r4, r4, #12	; 0xc
  5da568:	e1530001 	cmp	r3, r1
  5da56c:	e1a00003 	mov	r0, r3
  5da570:	0a000000 	beq	5da578 <_ZN17GameObjectManagerD1Ev+0x58>
  5da574:	ebf6c781 	bl	38c380 <_Z10CustomFreePvi>
  5da578:	e1550004 	cmp	r5, r4
  5da57c:	1afffff6 	bne	5da55c <_ZN17GameObjectManagerD1Ev+0x3c>
  5da580:	e5960000 	ldr	r0, [r6]
  5da584:	e3500000 	cmp	r0, #0	; 0x0
  5da588:	0a000001 	beq	5da594 <_ZN17GameObjectManagerD1Ev+0x74>
  5da58c:	e3a01000 	mov	r1, #0	; 0x0
  5da590:	ebf6c77a 	bl	38c380 <_Z10CustomFreePvi>
  5da594:	e286600c 	add	r6, r6, #12	; 0xc
  5da598:	e15a0006 	cmp	sl, r6
  5da59c:	1affffeb 	bne	5da550 <_ZN17GameObjectManagerD1Ev+0x30>
  5da5a0:	e59700d0 	ldr	r0, [r7, #208]
  5da5a4:	e3500000 	cmp	r0, #0	; 0x0
  5da5a8:	0a000001 	beq	5da5b4 <_ZN17GameObjectManagerD1Ev+0x94>
  5da5ac:	e3a01000 	mov	r1, #0	; 0x0
  5da5b0:	ebf6c772 	bl	38c380 <_Z10CustomFreePvi>
  5da5b4:	e59740c0 	ldr	r4, [r7, #192]
  5da5b8:	e59760c4 	ldr	r6, [r7, #196]
  5da5bc:	e1540006 	cmp	r4, r6
  5da5c0:	0a000026 	beq	5da660 <_ZN17GameObjectManagerD1Ev+0x140>
  5da5c4:	e59f33d0 	ldr	r3, [pc, #976]	; 5da99c <_ZN17GameObjectManagerD1Ev+0x47c>
  5da5c8:	e798a003 	ldr	sl, [r8, r3]
  5da5cc:	e5940054 	ldr	r0, [r4, #84]
  5da5d0:	e3500000 	cmp	r0, #0	; 0x0
  5da5d4:	0a000001 	beq	5da5e0 <_ZN17GameObjectManagerD1Ev+0xc0>
  5da5d8:	e3a01000 	mov	r1, #0	; 0x0
  5da5dc:	ebf6c767 	bl	38c380 <_Z10CustomFreePvi>
  5da5e0:	e5940040 	ldr	r0, [r4, #64]
  5da5e4:	e3500000 	cmp	r0, #0	; 0x0
  5da5e8:	0a000001 	beq	5da5f4 <_ZN17GameObjectManagerD1Ev+0xd4>
  5da5ec:	e3a01000 	mov	r1, #0	; 0x0
  5da5f0:	ebf6c762 	bl	38c380 <_Z10CustomFreePvi>
  5da5f4:	e594002c 	ldr	r0, [r4, #44]
  5da5f8:	e3500000 	cmp	r0, #0	; 0x0
  5da5fc:	0a000001 	beq	5da608 <_ZN17GameObjectManagerD1Ev+0xe8>
  5da600:	e3a01000 	mov	r1, #0	; 0x0
  5da604:	ebf6c75d 	bl	38c380 <_Z10CustomFreePvi>
  5da608:	e5940020 	ldr	r0, [r4, #32]
  5da60c:	e3500000 	cmp	r0, #0	; 0x0
  5da610:	0a000001 	beq	5da61c <_ZN17GameObjectManagerD1Ev+0xfc>
  5da614:	e3a01000 	mov	r1, #0	; 0x0
  5da618:	ebf6c758 	bl	38c380 <_Z10CustomFreePvi>
  5da61c:	e5940014 	ldr	r0, [r4, #20]
  5da620:	e3500000 	cmp	r0, #0	; 0x0
  5da624:	0a000001 	beq	5da630 <_ZN17GameObjectManagerD1Ev+0x110>
  5da628:	e3a01000 	mov	r1, #0	; 0x0
  5da62c:	ebf6c753 	bl	38c380 <_Z10CustomFreePvi>
  5da630:	e5945010 	ldr	r5, [r4, #16]
  5da634:	e245500c 	sub	r5, r5, #12	; 0xc
  5da638:	e155000a 	cmp	r5, sl
  5da63c:	1a00009e 	bne	5da8bc <_ZN17GameObjectManagerD1Ev+0x39c>
  5da640:	e5940004 	ldr	r0, [r4, #4]
  5da644:	e3500000 	cmp	r0, #0	; 0x0
  5da648:	0a000001 	beq	5da654 <_ZN17GameObjectManagerD1Ev+0x134>
  5da64c:	e3a01000 	mov	r1, #0	; 0x0
  5da650:	ebf6c74a 	bl	38c380 <_Z10CustomFreePvi>
  5da654:	e2844060 	add	r4, r4, #96	; 0x60
  5da658:	e1560004 	cmp	r6, r4
  5da65c:	1affffda 	bne	5da5cc <_ZN17GameObjectManagerD1Ev+0xac>
  5da660:	e59700c0 	ldr	r0, [r7, #192]
  5da664:	e3500000 	cmp	r0, #0	; 0x0
  5da668:	0a000001 	beq	5da674 <_ZN17GameObjectManagerD1Ev+0x154>
  5da66c:	e3a01000 	mov	r1, #0	; 0x0
  5da670:	ebf6c742 	bl	38c380 <_Z10CustomFreePvi>
  5da674:	e59740b4 	ldr	r4, [r7, #180]
  5da678:	e59760b8 	ldr	r6, [r7, #184]
  5da67c:	e1540006 	cmp	r4, r6
  5da680:	0a000026 	beq	5da720 <_ZN17GameObjectManagerD1Ev+0x200>
  5da684:	e59f3310 	ldr	r3, [pc, #784]	; 5da99c <_ZN17GameObjectManagerD1Ev+0x47c>
  5da688:	e798a003 	ldr	sl, [r8, r3]
  5da68c:	e5940054 	ldr	r0, [r4, #84]
  5da690:	e3500000 	cmp	r0, #0	; 0x0
  5da694:	0a000001 	beq	5da6a0 <_ZN17GameObjectManagerD1Ev+0x180>
  5da698:	e3a01000 	mov	r1, #0	; 0x0
  5da69c:	ebf6c737 	bl	38c380 <_Z10CustomFreePvi>
  5da6a0:	e5940040 	ldr	r0, [r4, #64]
  5da6a4:	e3500000 	cmp	r0, #0	; 0x0
  5da6a8:	0a000001 	beq	5da6b4 <_ZN17GameObjectManagerD1Ev+0x194>
  5da6ac:	e3a01000 	mov	r1, #0	; 0x0
  5da6b0:	ebf6c732 	bl	38c380 <_Z10CustomFreePvi>
  5da6b4:	e594002c 	ldr	r0, [r4, #44]
  5da6b8:	e3500000 	cmp	r0, #0	; 0x0
  5da6bc:	0a000001 	beq	5da6c8 <_ZN17GameObjectManagerD1Ev+0x1a8>
  5da6c0:	e3a01000 	mov	r1, #0	; 0x0
  5da6c4:	ebf6c72d 	bl	38c380 <_Z10CustomFreePvi>
  5da6c8:	e5940020 	ldr	r0, [r4, #32]
  5da6cc:	e3500000 	cmp	r0, #0	; 0x0
  5da6d0:	0a000001 	beq	5da6dc <_ZN17GameObjectManagerD1Ev+0x1bc>
  5da6d4:	e3a01000 	mov	r1, #0	; 0x0
  5da6d8:	ebf6c728 	bl	38c380 <_Z10CustomFreePvi>
  5da6dc:	e5940014 	ldr	r0, [r4, #20]
  5da6e0:	e3500000 	cmp	r0, #0	; 0x0
  5da6e4:	0a000001 	beq	5da6f0 <_ZN17GameObjectManagerD1Ev+0x1d0>
  5da6e8:	e3a01000 	mov	r1, #0	; 0x0
  5da6ec:	ebf6c723 	bl	38c380 <_Z10CustomFreePvi>
  5da6f0:	e5945010 	ldr	r5, [r4, #16]
  5da6f4:	e245500c 	sub	r5, r5, #12	; 0xc
  5da6f8:	e155000a 	cmp	r5, sl
  5da6fc:	1a000077 	bne	5da8e0 <_ZN17GameObjectManagerD1Ev+0x3c0>
  5da700:	e5940004 	ldr	r0, [r4, #4]
  5da704:	e3500000 	cmp	r0, #0	; 0x0
  5da708:	0a000001 	beq	5da714 <_ZN17GameObjectManagerD1Ev+0x1f4>
  5da70c:	e3a01000 	mov	r1, #0	; 0x0
  5da710:	ebf6c71a 	bl	38c380 <_Z10CustomFreePvi>
  5da714:	e2844060 	add	r4, r4, #96	; 0x60
  5da718:	e1560004 	cmp	r6, r4
  5da71c:	1affffda 	bne	5da68c <_ZN17GameObjectManagerD1Ev+0x16c>
  5da720:	e59700b4 	ldr	r0, [r7, #180]
  5da724:	e3500000 	cmp	r0, #0	; 0x0
  5da728:	0a000001 	beq	5da734 <_ZN17GameObjectManagerD1Ev+0x214>
  5da72c:	e3a01000 	mov	r1, #0	; 0x0
  5da730:	ebf6c712 	bl	38c380 <_Z10CustomFreePvi>
  5da734:	e59700a8 	ldr	r0, [r7, #168]
  5da738:	e3500000 	cmp	r0, #0	; 0x0
  5da73c:	0a000001 	beq	5da748 <_ZN17GameObjectManagerD1Ev+0x228>
  5da740:	e3a01000 	mov	r1, #0	; 0x0
  5da744:	ebf6c70d 	bl	38c380 <_Z10CustomFreePvi>
  5da748:	e287009c 	add	r0, r7, #156	; 0x9c
  5da74c:	e287404c 	add	r4, r7, #76	; 0x4c
  5da750:	eb00149b 	bl	5df9c4 <_ZNSt6vectorIN17GameObjectManager5AliasE13GameAllocatorIS1_EED1Ev>
  5da754:	e597308c 	ldr	r3, [r7, #140]
  5da758:	e287008c 	add	r0, r7, #140	; 0x8c
  5da75c:	e1a0e00f 	mov	lr, pc
  5da760:	e593f000 	ldr	pc, [r3]
  5da764:	e597307c 	ldr	r3, [r7, #124]
  5da768:	e287007c 	add	r0, r7, #124	; 0x7c
  5da76c:	e1a0e00f 	mov	lr, pc
  5da770:	e593f000 	ldr	pc, [r3]
  5da774:	e597306c 	ldr	r3, [r7, #108]
  5da778:	e287006c 	add	r0, r7, #108	; 0x6c
  5da77c:	e1a0e00f 	mov	lr, pc
  5da780:	e593f000 	ldr	pc, [r3]
  5da784:	e597305c 	ldr	r3, [r7, #92]
  5da788:	e287005c 	add	r0, r7, #92	; 0x5c
  5da78c:	e1a0e00f 	mov	lr, pc
  5da790:	e593f000 	ldr	pc, [r3]
  5da794:	e1a00004 	mov	r0, r4
  5da798:	e597304c 	ldr	r3, [r7, #76]
  5da79c:	e1a0e00f 	mov	lr, pc
  5da7a0:	e593f000 	ldr	pc, [r3]
  5da7a4:	e5970040 	ldr	r0, [r7, #64]
  5da7a8:	e3500000 	cmp	r0, #0	; 0x0
  5da7ac:	0a000001 	beq	5da7b8 <_ZN17GameObjectManagerD1Ev+0x298>
  5da7b0:	e3a01000 	mov	r1, #0	; 0x0
  5da7b4:	ebf6c6f1 	bl	38c380 <_Z10CustomFreePvi>
  5da7b8:	e5970034 	ldr	r0, [r7, #52]
  5da7bc:	e3500000 	cmp	r0, #0	; 0x0
  5da7c0:	0a000001 	beq	5da7cc <_ZN17GameObjectManagerD1Ev+0x2ac>
  5da7c4:	e3a01000 	mov	r1, #0	; 0x0
  5da7c8:	ebf6c6ec 	bl	38c380 <_Z10CustomFreePvi>
  5da7cc:	e5970028 	ldr	r0, [r7, #40]
  5da7d0:	e3500000 	cmp	r0, #0	; 0x0
  5da7d4:	0a000001 	beq	5da7e0 <_ZN17GameObjectManagerD1Ev+0x2c0>
  5da7d8:	e3a01000 	mov	r1, #0	; 0x0
  5da7dc:	ebf6c6e7 	bl	38c380 <_Z10CustomFreePvi>
  5da7e0:	e597001c 	ldr	r0, [r7, #28]
  5da7e4:	e3500000 	cmp	r0, #0	; 0x0
  5da7e8:	0a000001 	beq	5da7f4 <_ZN17GameObjectManagerD1Ev+0x2d4>
  5da7ec:	e3a01000 	mov	r1, #0	; 0x0
  5da7f0:	ebf6c6e2 	bl	38c380 <_Z10CustomFreePvi>
  5da7f4:	e5974010 	ldr	r4, [r7, #16]
  5da7f8:	e5975014 	ldr	r5, [r7, #20]
  5da7fc:	e1540005 	cmp	r4, r5
  5da800:	0a000004 	beq	5da818 <_ZN17GameObjectManagerD1Ev+0x2f8>
  5da804:	e1a00004 	mov	r0, r4
  5da808:	e2844038 	add	r4, r4, #56	; 0x38
  5da80c:	ebfffae0 	bl	5d9394 <_ZN12MetatypeInfoD1Ev>
  5da810:	e1550004 	cmp	r5, r4
  5da814:	1afffffa 	bne	5da804 <_ZN17GameObjectManagerD1Ev+0x2e4>
  5da818:	e5970010 	ldr	r0, [r7, #16]
  5da81c:	e3500000 	cmp	r0, #0	; 0x0
  5da820:	0a000001 	beq	5da82c <_ZN17GameObjectManagerD1Ev+0x30c>
  5da824:	e3a01000 	mov	r1, #0	; 0x0
  5da828:	ebf6c6d4 	bl	38c380 <_Z10CustomFreePvi>
  5da82c:	e9970410 	ldmib	r7, {r4, sl}
  5da830:	e154000a 	cmp	r4, sl
  5da834:	0a000019 	beq	5da8a0 <_ZN17GameObjectManagerD1Ev+0x380>
  5da838:	e59f315c 	ldr	r3, [pc, #348]	; 5da99c <_ZN17GameObjectManagerD1Ev+0x47c>
  5da83c:	e7985003 	ldr	r5, [r8, r3]
  5da840:	e5946034 	ldr	r6, [r4, #52]
  5da844:	e246600c 	sub	r6, r6, #12	; 0xc
  5da848:	e1560005 	cmp	r6, r5
  5da84c:	1a00002c 	bne	5da904 <_ZN17GameObjectManagerD1Ev+0x3e4>
  5da850:	e5946030 	ldr	r6, [r4, #48]
  5da854:	e246600c 	sub	r6, r6, #12	; 0xc
  5da858:	e1560005 	cmp	r6, r5
  5da85c:	1a000031 	bne	5da928 <_ZN17GameObjectManagerD1Ev+0x408>
  5da860:	e5946028 	ldr	r6, [r4, #40]
  5da864:	e246600c 	sub	r6, r6, #12	; 0xc
  5da868:	e1560005 	cmp	r6, r5
  5da86c:	1a000036 	bne	5da94c <_ZN17GameObjectManagerD1Ev+0x42c>
  5da870:	e594000c 	ldr	r0, [r4, #12]
  5da874:	e3500000 	cmp	r0, #0	; 0x0
  5da878:	0a000001 	beq	5da884 <_ZN17GameObjectManagerD1Ev+0x364>
  5da87c:	e3a01000 	mov	r1, #0	; 0x0
  5da880:	ebf6c6be 	bl	38c380 <_Z10CustomFreePvi>
  5da884:	e5946004 	ldr	r6, [r4, #4]
  5da888:	e246600c 	sub	r6, r6, #12	; 0xc
  5da88c:	e1560005 	cmp	r6, r5
  5da890:	1a000036 	bne	5da970 <_ZN17GameObjectManagerD1Ev+0x450>
  5da894:	e2844064 	add	r4, r4, #100	; 0x64
  5da898:	e15a0004 	cmp	sl, r4
  5da89c:	1affffe7 	bne	5da840 <_ZN17GameObjectManagerD1Ev+0x320>
  5da8a0:	e5970004 	ldr	r0, [r7, #4]
  5da8a4:	e3500000 	cmp	r0, #0	; 0x0
  5da8a8:	0a000001 	beq	5da8b4 <_ZN17GameObjectManagerD1Ev+0x394>
  5da8ac:	e3a01000 	mov	r1, #0	; 0x0
  5da8b0:	ebf6c6b2 	bl	38c380 <_Z10CustomFreePvi>
  5da8b4:	e1a00007 	mov	r0, r7
  5da8b8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5da8bc:	e2850008 	add	r0, r5, #8	; 0x8
  5da8c0:	e3e01000 	mvn	r1, #0	; 0x0
  5da8c4:	eb1aa585 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da8c8:	e3500000 	cmp	r0, #0	; 0x0
  5da8cc:	caffff5b 	bgt	5da640 <_ZN17GameObjectManagerD1Ev+0x120>
  5da8d0:	e1a00005 	mov	r0, r5
  5da8d4:	e3a01000 	mov	r1, #0	; 0x0
  5da8d8:	ebf6c6a8 	bl	38c380 <_Z10CustomFreePvi>
  5da8dc:	eaffff57 	b	5da640 <_ZN17GameObjectManagerD1Ev+0x120>
  5da8e0:	e2850008 	add	r0, r5, #8	; 0x8
  5da8e4:	e3e01000 	mvn	r1, #0	; 0x0
  5da8e8:	eb1aa57c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da8ec:	e3500000 	cmp	r0, #0	; 0x0
  5da8f0:	caffff82 	bgt	5da700 <_ZN17GameObjectManagerD1Ev+0x1e0>
  5da8f4:	e1a00005 	mov	r0, r5
  5da8f8:	e3a01000 	mov	r1, #0	; 0x0
  5da8fc:	ebf6c69f 	bl	38c380 <_Z10CustomFreePvi>
  5da900:	eaffff7e 	b	5da700 <_ZN17GameObjectManagerD1Ev+0x1e0>
  5da904:	e2860008 	add	r0, r6, #8	; 0x8
  5da908:	e3e01000 	mvn	r1, #0	; 0x0
  5da90c:	eb1aa573 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da910:	e3500000 	cmp	r0, #0	; 0x0
  5da914:	caffffcd 	bgt	5da850 <_ZN17GameObjectManagerD1Ev+0x330>
  5da918:	e1a00006 	mov	r0, r6
  5da91c:	e3a01000 	mov	r1, #0	; 0x0
  5da920:	ebf6c696 	bl	38c380 <_Z10CustomFreePvi>
  5da924:	eaffffc9 	b	5da850 <_ZN17GameObjectManagerD1Ev+0x330>
  5da928:	e2860008 	add	r0, r6, #8	; 0x8
  5da92c:	e3e01000 	mvn	r1, #0	; 0x0
  5da930:	eb1aa56a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da934:	e3500000 	cmp	r0, #0	; 0x0
  5da938:	caffffc8 	bgt	5da860 <_ZN17GameObjectManagerD1Ev+0x340>
  5da93c:	e1a00006 	mov	r0, r6
  5da940:	e3a01000 	mov	r1, #0	; 0x0
  5da944:	ebf6c68d 	bl	38c380 <_Z10CustomFreePvi>
  5da948:	eaffffc4 	b	5da860 <_ZN17GameObjectManagerD1Ev+0x340>
  5da94c:	e2860008 	add	r0, r6, #8	; 0x8
  5da950:	e3e01000 	mvn	r1, #0	; 0x0
  5da954:	eb1aa561 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da958:	e3500000 	cmp	r0, #0	; 0x0
  5da95c:	caffffc3 	bgt	5da870 <_ZN17GameObjectManagerD1Ev+0x350>
  5da960:	e1a00006 	mov	r0, r6
  5da964:	e3a01000 	mov	r1, #0	; 0x0
  5da968:	ebf6c684 	bl	38c380 <_Z10CustomFreePvi>
  5da96c:	eaffffbf 	b	5da870 <_ZN17GameObjectManagerD1Ev+0x350>
  5da970:	e2860008 	add	r0, r6, #8	; 0x8
  5da974:	e3e01000 	mvn	r1, #0	; 0x0
  5da978:	eb1aa558 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da97c:	e3500000 	cmp	r0, #0	; 0x0
  5da980:	caffffc3 	bgt	5da894 <_ZN17GameObjectManagerD1Ev+0x374>
  5da984:	e1a00006 	mov	r0, r6
  5da988:	e3a01000 	mov	r1, #0	; 0x0
  5da98c:	ebf6c67b 	bl	38c380 <_Z10CustomFreePvi>
  5da990:	eaffffbf 	b	5da894 <_ZN17GameObjectManagerD1Ev+0x374>
  5da994:	008aaf74 	.word	0x008aaf74
  5da998:	000022a0 	.word	0x000022a0
  5da99c:	000041b8 	.word	0x000041b8
