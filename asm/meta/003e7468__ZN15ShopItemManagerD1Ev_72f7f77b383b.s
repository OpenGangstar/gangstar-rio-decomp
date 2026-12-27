/* _ZN15ShopItemManagerD1Ev
 * ShopItemManager::~ShopItemManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4517
 * Address: 0x003e7468  Size: 0x26c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4517
 * Status: analysis listing
 */

003e7468 <_ZN15ShopItemManagerD1Ev>:
  3e7468:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3e746c:	e59f9250 	ldr	r9, [pc, #592]	; 3e76c4 <_ZN15ShopItemManagerD1Ev+0x25c>
  3e7470:	e59f3250 	ldr	r3, [pc, #592]	; 3e76c8 <_ZN15ShopItemManagerD1Ev+0x260>
  3e7474:	e1a06000 	mov	r6, r0
  3e7478:	e08f9009 	add	r9, pc, r9
  3e747c:	e590405c 	ldr	r4, [r0, #92]
  3e7480:	e7997003 	ldr	r7, [r9, r3]
  3e7484:	e244400c 	sub	r4, r4, #12	; 0xc
  3e7488:	e1540007 	cmp	r4, r7
  3e748c:	1a000083 	bne	3e76a0 <_ZN15ShopItemManagerD1Ev+0x238>
  3e7490:	e5964058 	ldr	r4, [r6, #88]
  3e7494:	e244400c 	sub	r4, r4, #12	; 0xc
  3e7498:	e1570004 	cmp	r7, r4
  3e749c:	1a000076 	bne	3e767c <_ZN15ShopItemManagerD1Ev+0x214>
  3e74a0:	e5964054 	ldr	r4, [r6, #84]
  3e74a4:	e244400c 	sub	r4, r4, #12	; 0xc
  3e74a8:	e1570004 	cmp	r7, r4
  3e74ac:	1a000069 	bne	3e7658 <_ZN15ShopItemManagerD1Ev+0x1f0>
  3e74b0:	e5964050 	ldr	r4, [r6, #80]
  3e74b4:	e244400c 	sub	r4, r4, #12	; 0xc
  3e74b8:	e1570004 	cmp	r7, r4
  3e74bc:	1a00005c 	bne	3e7634 <_ZN15ShopItemManagerD1Ev+0x1cc>
  3e74c0:	e596404c 	ldr	r4, [r6, #76]
  3e74c4:	e244400c 	sub	r4, r4, #12	; 0xc
  3e74c8:	e1570004 	cmp	r7, r4
  3e74cc:	1a00004f 	bne	3e7610 <_ZN15ShopItemManagerD1Ev+0x1a8>
  3e74d0:	e5964048 	ldr	r4, [r6, #72]
  3e74d4:	e244400c 	sub	r4, r4, #12	; 0xc
  3e74d8:	e1570004 	cmp	r7, r4
  3e74dc:	1a000042 	bne	3e75ec <_ZN15ShopItemManagerD1Ev+0x184>
  3e74e0:	e596403c 	ldr	r4, [r6, #60]
  3e74e4:	e5968040 	ldr	r8, [r6, #64]
  3e74e8:	e1540008 	cmp	r4, r8
  3e74ec:	0a00000a 	beq	3e751c <_ZN15ShopItemManagerD1Ev+0xb4>
  3e74f0:	e59f31d4 	ldr	r3, [pc, #468]	; 3e76cc <_ZN15ShopItemManagerD1Ev+0x264>
  3e74f4:	e799a003 	ldr	sl, [r9, r3]
  3e74f8:	e28aa008 	add	sl, sl, #8	; 0x8
  3e74fc:	e5945038 	ldr	r5, [r4, #56]
  3e7500:	e584a000 	str	sl, [r4]
  3e7504:	e284403c 	add	r4, r4, #60	; 0x3c
  3e7508:	e245500c 	sub	r5, r5, #12	; 0xc
  3e750c:	e1570005 	cmp	r7, r5
  3e7510:	1a00002c 	bne	3e75c8 <_ZN15ShopItemManagerD1Ev+0x160>
  3e7514:	e1580004 	cmp	r8, r4
  3e7518:	1afffff7 	bne	3e74fc <_ZN15ShopItemManagerD1Ev+0x94>
  3e751c:	e596003c 	ldr	r0, [r6, #60]
  3e7520:	e3500000 	cmp	r0, #0	; 0x0
  3e7524:	0a000001 	beq	3e7530 <_ZN15ShopItemManagerD1Ev+0xc8>
  3e7528:	e3a01000 	mov	r1, #0	; 0x0
  3e752c:	ebfe9393 	bl	38c380 <_Z10CustomFreePvi>
  3e7530:	e2860030 	add	r0, r6, #48	; 0x30
  3e7534:	eb00423b 	bl	3f7e28 <_ZNSt6vectorI10CustomItem13GameAllocatorIS0_EED1Ev>
  3e7538:	e2860024 	add	r0, r6, #36	; 0x24
  3e753c:	eb004239 	bl	3f7e28 <_ZNSt6vectorI10CustomItem13GameAllocatorIS0_EED1Ev>
  3e7540:	e2860018 	add	r0, r6, #24	; 0x18
  3e7544:	eb004237 	bl	3f7e28 <_ZNSt6vectorI10CustomItem13GameAllocatorIS0_EED1Ev>
  3e7548:	e596300c 	ldr	r3, [r6, #12]
  3e754c:	e5962010 	ldr	r2, [r6, #16]
  3e7550:	e1530002 	cmp	r3, r2
  3e7554:	0a000005 	beq	3e7570 <_ZN15ShopItemManagerD1Ev+0x108>
  3e7558:	e59f1170 	ldr	r1, [pc, #368]	; 3e76d0 <_ZN15ShopItemManagerD1Ev+0x268>
  3e755c:	e7991001 	ldr	r1, [r9, r1]
  3e7560:	e2811008 	add	r1, r1, #8	; 0x8
  3e7564:	e4831050 	str	r1, [r3], #80
  3e7568:	e1520003 	cmp	r2, r3
  3e756c:	1afffffc 	bne	3e7564 <_ZN15ShopItemManagerD1Ev+0xfc>
  3e7570:	e596000c 	ldr	r0, [r6, #12]
  3e7574:	e3500000 	cmp	r0, #0	; 0x0
  3e7578:	0a000001 	beq	3e7584 <_ZN15ShopItemManagerD1Ev+0x11c>
  3e757c:	e3a01000 	mov	r1, #0	; 0x0
  3e7580:	ebfe937e 	bl	38c380 <_Z10CustomFreePvi>
  3e7584:	e5963000 	ldr	r3, [r6]
  3e7588:	e5962004 	ldr	r2, [r6, #4]
  3e758c:	e1530002 	cmp	r3, r2
  3e7590:	0a000005 	beq	3e75ac <_ZN15ShopItemManagerD1Ev+0x144>
  3e7594:	e59f1134 	ldr	r1, [pc, #308]	; 3e76d0 <_ZN15ShopItemManagerD1Ev+0x268>
  3e7598:	e7991001 	ldr	r1, [r9, r1]
  3e759c:	e2811008 	add	r1, r1, #8	; 0x8
  3e75a0:	e4831050 	str	r1, [r3], #80
  3e75a4:	e1520003 	cmp	r2, r3
  3e75a8:	1afffffc 	bne	3e75a0 <_ZN15ShopItemManagerD1Ev+0x138>
  3e75ac:	e5960000 	ldr	r0, [r6]
  3e75b0:	e3500000 	cmp	r0, #0	; 0x0
  3e75b4:	0a000001 	beq	3e75c0 <_ZN15ShopItemManagerD1Ev+0x158>
  3e75b8:	e3a01000 	mov	r1, #0	; 0x0
  3e75bc:	ebfe936f 	bl	38c380 <_Z10CustomFreePvi>
  3e75c0:	e1a00006 	mov	r0, r6
  3e75c4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3e75c8:	e3e01000 	mvn	r1, #0	; 0x0
  3e75cc:	e2850008 	add	r0, r5, #8	; 0x8
  3e75d0:	eb227242 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e75d4:	e3500000 	cmp	r0, #0	; 0x0
  3e75d8:	caffffcd 	bgt	3e7514 <_ZN15ShopItemManagerD1Ev+0xac>
  3e75dc:	e1a00005 	mov	r0, r5
  3e75e0:	e3a01000 	mov	r1, #0	; 0x0
  3e75e4:	ebfe9365 	bl	38c380 <_Z10CustomFreePvi>
  3e75e8:	eaffffc9 	b	3e7514 <_ZN15ShopItemManagerD1Ev+0xac>
  3e75ec:	e2840008 	add	r0, r4, #8	; 0x8
  3e75f0:	e3e01000 	mvn	r1, #0	; 0x0
  3e75f4:	eb227239 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e75f8:	e3500000 	cmp	r0, #0	; 0x0
  3e75fc:	caffffb7 	bgt	3e74e0 <_ZN15ShopItemManagerD1Ev+0x78>
  3e7600:	e1a00004 	mov	r0, r4
  3e7604:	e3a01000 	mov	r1, #0	; 0x0
  3e7608:	ebfe935c 	bl	38c380 <_Z10CustomFreePvi>
  3e760c:	eaffffb3 	b	3e74e0 <_ZN15ShopItemManagerD1Ev+0x78>
  3e7610:	e2840008 	add	r0, r4, #8	; 0x8
  3e7614:	e3e01000 	mvn	r1, #0	; 0x0
  3e7618:	eb227230 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e761c:	e3500000 	cmp	r0, #0	; 0x0
  3e7620:	caffffaa 	bgt	3e74d0 <_ZN15ShopItemManagerD1Ev+0x68>
  3e7624:	e1a00004 	mov	r0, r4
  3e7628:	e3a01000 	mov	r1, #0	; 0x0
  3e762c:	ebfe9353 	bl	38c380 <_Z10CustomFreePvi>
  3e7630:	eaffffa6 	b	3e74d0 <_ZN15ShopItemManagerD1Ev+0x68>
  3e7634:	e2840008 	add	r0, r4, #8	; 0x8
  3e7638:	e3e01000 	mvn	r1, #0	; 0x0
  3e763c:	eb227227 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e7640:	e3500000 	cmp	r0, #0	; 0x0
  3e7644:	caffff9d 	bgt	3e74c0 <_ZN15ShopItemManagerD1Ev+0x58>
  3e7648:	e1a00004 	mov	r0, r4
  3e764c:	e3a01000 	mov	r1, #0	; 0x0
  3e7650:	ebfe934a 	bl	38c380 <_Z10CustomFreePvi>
  3e7654:	eaffff99 	b	3e74c0 <_ZN15ShopItemManagerD1Ev+0x58>
  3e7658:	e2840008 	add	r0, r4, #8	; 0x8
  3e765c:	e3e01000 	mvn	r1, #0	; 0x0
  3e7660:	eb22721e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e7664:	e3500000 	cmp	r0, #0	; 0x0
  3e7668:	caffff90 	bgt	3e74b0 <_ZN15ShopItemManagerD1Ev+0x48>
  3e766c:	e1a00004 	mov	r0, r4
  3e7670:	e3a01000 	mov	r1, #0	; 0x0
  3e7674:	ebfe9341 	bl	38c380 <_Z10CustomFreePvi>
  3e7678:	eaffff8c 	b	3e74b0 <_ZN15ShopItemManagerD1Ev+0x48>
  3e767c:	e2840008 	add	r0, r4, #8	; 0x8
  3e7680:	e3e01000 	mvn	r1, #0	; 0x0
  3e7684:	eb227215 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e7688:	e3500000 	cmp	r0, #0	; 0x0
  3e768c:	caffff83 	bgt	3e74a0 <_ZN15ShopItemManagerD1Ev+0x38>
  3e7690:	e1a00004 	mov	r0, r4
  3e7694:	e3a01000 	mov	r1, #0	; 0x0
  3e7698:	ebfe9338 	bl	38c380 <_Z10CustomFreePvi>
  3e769c:	eaffff7f 	b	3e74a0 <_ZN15ShopItemManagerD1Ev+0x38>
  3e76a0:	e2840008 	add	r0, r4, #8	; 0x8
  3e76a4:	e3e01000 	mvn	r1, #0	; 0x0
  3e76a8:	eb22720c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e76ac:	e3500000 	cmp	r0, #0	; 0x0
  3e76b0:	caffff76 	bgt	3e7490 <_ZN15ShopItemManagerD1Ev+0x28>
  3e76b4:	e1a00004 	mov	r0, r4
  3e76b8:	e3a01000 	mov	r1, #0	; 0x0
  3e76bc:	ebfe932f 	bl	38c380 <_Z10CustomFreePvi>
  3e76c0:	eaffff72 	b	3e7490 <_ZN15ShopItemManagerD1Ev+0x28>
  3e76c4:	00a9e02c 	.word	0x00a9e02c
  3e76c8:	000041b8 	.word	0x000041b8
  3e76cc:	00000f34 	.word	0x00000f34
  3e76d0:	00001dcc 	.word	0x00001dcc
