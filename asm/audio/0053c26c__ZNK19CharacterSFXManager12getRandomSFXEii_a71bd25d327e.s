/* _ZNK19CharacterSFXManager12getRandomSFXEii
 * CharacterSFXManager::getRandomSFX(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22054
 * Address: 0x0053c26c  Size: 0xa9c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 22054
 * Status: analysis listing
 */

0053c26c <_ZNK19CharacterSFXManager12getRandomSFXEii>:
  53c26c:	e353005a 	cmp	r3, #90	; 0x5a
  53c270:	e92d4010 	push	{r4, lr}
  53c274:	e1a04000 	mov	r4, r0
  53c278:	e24dd010 	sub	sp, sp, #16	; 0x10
  53c27c:	0a00006c 	beq	53c434 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x1c8>
  53c280:	e3520000 	cmp	r2, #0	; 0x0
  53c284:	ba000002 	blt	53c294 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x28>
  53c288:	e5910000 	ldr	r0, [r1]
  53c28c:	e1520000 	cmp	r2, r0
  53c290:	ba000006 	blt	53c2b0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x44>
  53c294:	e1a00004 	mov	r0, r4
  53c298:	e3a01000 	mov	r1, #0	; 0x0
  53c29c:	e28d200c 	add	r2, sp, #12	; 0xc
  53c2a0:	ebfae368 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  53c2a4:	e1a00004 	mov	r0, r4
  53c2a8:	e28dd010 	add	sp, sp, #16	; 0x10
  53c2ac:	e8bd8010 	pop	{r4, pc}
  53c2b0:	e353005d 	cmp	r3, #93	; 0x5d
  53c2b4:	908ff103 	addls	pc, pc, r3, lsl #2
  53c2b8:	eafffff5 	b	53c294 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x28>
  53c2bc:	ea00006a 	b	53c46c <_ZNK19CharacterSFXManager12getRandomSFXEii+0x200>
  53c2c0:	ea00006f 	b	53c484 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x218>
  53c2c4:	ea000074 	b	53c49c <_ZNK19CharacterSFXManager12getRandomSFXEii+0x230>
  53c2c8:	ea000079 	b	53c4b4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x248>
  53c2cc:	ea00007e 	b	53c4cc <_ZNK19CharacterSFXManager12getRandomSFXEii+0x260>
  53c2d0:	ea000083 	b	53c4e4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x278>
  53c2d4:	ea000088 	b	53c4fc <_ZNK19CharacterSFXManager12getRandomSFXEii+0x290>
  53c2d8:	ea00008d 	b	53c514 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x2a8>
  53c2dc:	ea000092 	b	53c52c <_ZNK19CharacterSFXManager12getRandomSFXEii+0x2c0>
  53c2e0:	ea000097 	b	53c544 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x2d8>
  53c2e4:	ea00009c 	b	53c55c <_ZNK19CharacterSFXManager12getRandomSFXEii+0x2f0>
  53c2e8:	ea0000a0 	b	53c570 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x304>
  53c2ec:	ea0000a5 	b	53c588 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x31c>
  53c2f0:	ea0000aa 	b	53c5a0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x334>
  53c2f4:	ea0000af 	b	53c5b8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x34c>
  53c2f8:	ea0000b4 	b	53c5d0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x364>
  53c2fc:	ea0000b9 	b	53c5e8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x37c>
  53c300:	ea0000be 	b	53c600 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x394>
  53c304:	ea0000c3 	b	53c618 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x3ac>
  53c308:	ea0000c8 	b	53c630 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x3c4>
  53c30c:	ea0000cd 	b	53c648 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x3dc>
  53c310:	ea0000d2 	b	53c660 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x3f4>
  53c314:	ea0000d7 	b	53c678 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x40c>
  53c318:	ea0000dc 	b	53c690 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x424>
  53c31c:	ea0000e1 	b	53c6a8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x43c>
  53c320:	ea0000e6 	b	53c6c0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x454>
  53c324:	ea0000eb 	b	53c6d8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x46c>
  53c328:	ea0000f0 	b	53c6f0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x484>
  53c32c:	ea0000f5 	b	53c708 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x49c>
  53c330:	ea0000fa 	b	53c720 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x4b4>
  53c334:	ea0000ff 	b	53c738 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x4cc>
  53c338:	ea000104 	b	53c750 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x4e4>
  53c33c:	ea000109 	b	53c768 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x4fc>
  53c340:	ea00010e 	b	53c780 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x514>
  53c344:	ea000113 	b	53c798 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x52c>
  53c348:	ea000118 	b	53c7b0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x544>
  53c34c:	ea00011d 	b	53c7c8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x55c>
  53c350:	ea000122 	b	53c7e0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x574>
  53c354:	ea000127 	b	53c7f8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x58c>
  53c358:	ea00012c 	b	53c810 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x5a4>
  53c35c:	ea000131 	b	53c828 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x5bc>
  53c360:	ea000136 	b	53c840 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x5d4>
  53c364:	ea00013b 	b	53c858 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x5ec>
  53c368:	ea000140 	b	53c870 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x604>
  53c36c:	ea000145 	b	53c888 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x61c>
  53c370:	ea00014a 	b	53c8a0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x634>
  53c374:	ea00014f 	b	53c8b8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x64c>
  53c378:	ea000154 	b	53c8d0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x664>
  53c37c:	ea000159 	b	53c8e8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x67c>
  53c380:	ea00015e 	b	53c900 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x694>
  53c384:	ea000163 	b	53c918 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x6ac>
  53c388:	ea000168 	b	53c930 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x6c4>
  53c38c:	ea00016d 	b	53c948 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x6dc>
  53c390:	ea000172 	b	53c960 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x6f4>
  53c394:	ea000177 	b	53c978 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x70c>
  53c398:	ea00017c 	b	53c990 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x724>
  53c39c:	ea000181 	b	53c9a8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x73c>
  53c3a0:	ea000186 	b	53c9c0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x754>
  53c3a4:	ea00018b 	b	53c9d8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x76c>
  53c3a8:	ea000190 	b	53c9f0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x784>
  53c3ac:	ea000195 	b	53ca08 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x79c>
  53c3b0:	ea00019a 	b	53ca20 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x7b4>
  53c3b4:	ea00019f 	b	53ca38 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x7cc>
  53c3b8:	ea0001a4 	b	53ca50 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x7e4>
  53c3bc:	ea0001a9 	b	53ca68 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x7fc>
  53c3c0:	ea0001ae 	b	53ca80 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x814>
  53c3c4:	ea0001b3 	b	53ca98 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x82c>
  53c3c8:	ea0001b8 	b	53cab0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x844>
  53c3cc:	ea0001bd 	b	53cac8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x85c>
  53c3d0:	ea0001c2 	b	53cae0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x874>
  53c3d4:	ea0001c7 	b	53caf8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x88c>
  53c3d8:	ea0001cc 	b	53cb10 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x8a4>
  53c3dc:	ea0001d1 	b	53cb28 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x8bc>
  53c3e0:	ea0001d6 	b	53cb40 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x8d4>
  53c3e4:	ea0001db 	b	53cb58 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x8ec>
  53c3e8:	ea0001e0 	b	53cb70 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x904>
  53c3ec:	ea0001e5 	b	53cb88 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x91c>
  53c3f0:	ea0001ea 	b	53cba0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x934>
  53c3f4:	ea0001ef 	b	53cbb8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x94c>
  53c3f8:	ea0001f4 	b	53cbd0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x964>
  53c3fc:	ea0001f9 	b	53cbe8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x97c>
  53c400:	ea0001fe 	b	53cc00 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x994>
  53c404:	ea000203 	b	53cc18 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x9ac>
  53c408:	ea000208 	b	53cc30 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x9c4>
  53c40c:	ea00020d 	b	53cc48 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x9dc>
  53c410:	ea000212 	b	53cc60 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x9f4>
  53c414:	ea000217 	b	53cc78 <_ZNK19CharacterSFXManager12getRandomSFXEii+0xa0c>
  53c418:	ea00021c 	b	53cc90 <_ZNK19CharacterSFXManager12getRandomSFXEii+0xa24>
  53c41c:	ea000221 	b	53cca8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0xa3c>
  53c420:	ea000226 	b	53ccc0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0xa54>
  53c424:	eaffff9a 	b	53c294 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x28>
  53c428:	ea00022a 	b	53ccd8 <_ZNK19CharacterSFXManager12getRandomSFXEii+0xa6c>
  53c42c:	ea00022f 	b	53ccf0 <_ZNK19CharacterSFXManager12getRandomSFXEii+0xa84>
  53c430:	ea000007 	b	53c454 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x1e8>
  53c434:	e5913008 	ldr	r3, [r1, #8]
  53c438:	e28d2008 	add	r2, sp, #8	; 0x8
  53c43c:	e28d1004 	add	r1, sp, #4	; 0x4
  53c440:	e5930000 	ldr	r0, [r3]
  53c444:	e240000c 	sub	r0, r0, #12	; 0xc
  53c448:	ebfb2314 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  53c44c:	e5840000 	str	r0, [r4]
  53c450:	eaffff93 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c454:	e5913004 	ldr	r3, [r1, #4]
  53c458:	e1a00004 	mov	r0, r4
  53c45c:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c460:	e2811e15 	add	r1, r1, #336	; 0x150
  53c464:	eb002ef6 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c468:	eaffff8d 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c46c:	e5913004 	ldr	r3, [r1, #4]
  53c470:	e1a00004 	mov	r0, r4
  53c474:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c478:	e2811f59 	add	r1, r1, #356	; 0x164
  53c47c:	eb002ef0 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c480:	eaffff87 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c484:	e5913004 	ldr	r3, [r1, #4]
  53c488:	e1a00004 	mov	r0, r4
  53c48c:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c490:	e281103c 	add	r1, r1, #60	; 0x3c
  53c494:	eb002eea 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c498:	eaffff81 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c49c:	e5913004 	ldr	r3, [r1, #4]
  53c4a0:	e1a00004 	mov	r0, r4
  53c4a4:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c4a8:	e2811044 	add	r1, r1, #68	; 0x44
  53c4ac:	eb002ee4 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c4b0:	eaffff7b 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c4b4:	e5913004 	ldr	r3, [r1, #4]
  53c4b8:	e1a00004 	mov	r0, r4
  53c4bc:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c4c0:	e2811060 	add	r1, r1, #96	; 0x60
  53c4c4:	eb002ede 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c4c8:	eaffff75 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c4cc:	e5913004 	ldr	r3, [r1, #4]
  53c4d0:	e1a00004 	mov	r0, r4
  53c4d4:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c4d8:	e2811f5b 	add	r1, r1, #364	; 0x16c
  53c4dc:	eb002ed8 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c4e0:	eaffff6f 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c4e4:	e5913004 	ldr	r3, [r1, #4]
  53c4e8:	e1a00004 	mov	r0, r4
  53c4ec:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c4f0:	e2811f57 	add	r1, r1, #348	; 0x15c
  53c4f4:	eb002ed2 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c4f8:	eaffff69 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c4fc:	e5913004 	ldr	r3, [r1, #4]
  53c500:	e1a00004 	mov	r0, r4
  53c504:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c508:	e2811e16 	add	r1, r1, #352	; 0x160
  53c50c:	eb002ecc 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c510:	eaffff63 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c514:	e5913004 	ldr	r3, [r1, #4]
  53c518:	e1a00004 	mov	r0, r4
  53c51c:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c520:	e2811f5a 	add	r1, r1, #360	; 0x168
  53c524:	eb002ec6 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c528:	eaffff5d 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c52c:	e5913004 	ldr	r3, [r1, #4]
  53c530:	e1a00004 	mov	r0, r4
  53c534:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c538:	e2811040 	add	r1, r1, #64	; 0x40
  53c53c:	eb002ec0 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c540:	eaffff57 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c544:	e5913004 	ldr	r3, [r1, #4]
  53c548:	e1a00004 	mov	r0, r4
  53c54c:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c550:	e2811f56 	add	r1, r1, #344	; 0x158
  53c554:	eb002eba 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c558:	eaffff51 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c55c:	e5913004 	ldr	r3, [r1, #4]
  53c560:	e1a00004 	mov	r0, r4
  53c564:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c568:	eb002eb5 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c56c:	eaffff4c 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c570:	e5913004 	ldr	r3, [r1, #4]
  53c574:	e1a00004 	mov	r0, r4
  53c578:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c57c:	e2811008 	add	r1, r1, #8	; 0x8
  53c580:	eb002eaf 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c584:	eaffff46 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c588:	e5913004 	ldr	r3, [r1, #4]
  53c58c:	e1a00004 	mov	r0, r4
  53c590:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c594:	e281100c 	add	r1, r1, #12	; 0xc
  53c598:	eb002ea9 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c59c:	eaffff40 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c5a0:	e5913004 	ldr	r3, [r1, #4]
  53c5a4:	e1a00004 	mov	r0, r4
  53c5a8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c5ac:	e2811f5d 	add	r1, r1, #372	; 0x174
  53c5b0:	eb002ea3 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c5b4:	eaffff3a 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c5b8:	e5913004 	ldr	r3, [r1, #4]
  53c5bc:	e1a00004 	mov	r0, r4
  53c5c0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c5c4:	e2811004 	add	r1, r1, #4	; 0x4
  53c5c8:	eb002e9d 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c5cc:	eaffff34 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c5d0:	e5913004 	ldr	r3, [r1, #4]
  53c5d4:	e1a00004 	mov	r0, r4
  53c5d8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c5dc:	e2811088 	add	r1, r1, #136	; 0x88
  53c5e0:	eb002e97 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c5e4:	eaffff2e 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c5e8:	e5913004 	ldr	r3, [r1, #4]
  53c5ec:	e1a00004 	mov	r0, r4
  53c5f0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c5f4:	e281108c 	add	r1, r1, #140	; 0x8c
  53c5f8:	eb002e91 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c5fc:	eaffff28 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c600:	e5913004 	ldr	r3, [r1, #4]
  53c604:	e1a00004 	mov	r0, r4
  53c608:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c60c:	e2811058 	add	r1, r1, #88	; 0x58
  53c610:	eb002e8b 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c614:	eaffff22 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c618:	e5913004 	ldr	r3, [r1, #4]
  53c61c:	e1a00004 	mov	r0, r4
  53c620:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c624:	e2811e11 	add	r1, r1, #272	; 0x110
  53c628:	eb002e85 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c62c:	eaffff1c 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c630:	e5913004 	ldr	r3, [r1, #4]
  53c634:	e1a00004 	mov	r0, r4
  53c638:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c63c:	e281105c 	add	r1, r1, #92	; 0x5c
  53c640:	eb002e7f 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c644:	eaffff16 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c648:	e5913004 	ldr	r3, [r1, #4]
  53c64c:	e1a00004 	mov	r0, r4
  53c650:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c654:	e28110b8 	add	r1, r1, #184	; 0xb8
  53c658:	eb002e79 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c65c:	eaffff10 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c660:	e5913004 	ldr	r3, [r1, #4]
  53c664:	e1a00004 	mov	r0, r4
  53c668:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c66c:	e28110c0 	add	r1, r1, #192	; 0xc0
  53c670:	eb002e73 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c674:	eaffff0a 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c678:	e5913004 	ldr	r3, [r1, #4]
  53c67c:	e1a00004 	mov	r0, r4
  53c680:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c684:	e28110e8 	add	r1, r1, #232	; 0xe8
  53c688:	eb002e6d 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c68c:	eaffff04 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c690:	e5913004 	ldr	r3, [r1, #4]
  53c694:	e1a00004 	mov	r0, r4
  53c698:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c69c:	e28110ec 	add	r1, r1, #236	; 0xec
  53c6a0:	eb002e67 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c6a4:	eafffefe 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c6a8:	e5913004 	ldr	r3, [r1, #4]
  53c6ac:	e1a00004 	mov	r0, r4
  53c6b0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c6b4:	e281106c 	add	r1, r1, #108	; 0x6c
  53c6b8:	eb002e61 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c6bc:	eafffef8 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c6c0:	e5913004 	ldr	r3, [r1, #4]
  53c6c4:	e1a00004 	mov	r0, r4
  53c6c8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c6cc:	e2811f4b 	add	r1, r1, #300	; 0x12c
  53c6d0:	eb002e5b 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c6d4:	eafffef2 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c6d8:	e5913004 	ldr	r3, [r1, #4]
  53c6dc:	e1a00004 	mov	r0, r4
  53c6e0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c6e4:	e2811068 	add	r1, r1, #104	; 0x68
  53c6e8:	eb002e55 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c6ec:	eafffeec 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c6f0:	e5913004 	ldr	r3, [r1, #4]
  53c6f4:	e1a00004 	mov	r0, r4
  53c6f8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c6fc:	e28110bc 	add	r1, r1, #188	; 0xbc
  53c700:	eb002e4f 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c704:	eafffee6 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c708:	e5913004 	ldr	r3, [r1, #4]
  53c70c:	e1a00004 	mov	r0, r4
  53c710:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c714:	e281107c 	add	r1, r1, #124	; 0x7c
  53c718:	eb002e49 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c71c:	eafffee0 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c720:	e5913004 	ldr	r3, [r1, #4]
  53c724:	e1a00004 	mov	r0, r4
  53c728:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c72c:	e2811f43 	add	r1, r1, #268	; 0x10c
  53c730:	eb002e43 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c734:	eafffeda 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c738:	e5913004 	ldr	r3, [r1, #4]
  53c73c:	e1a00004 	mov	r0, r4
  53c740:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c744:	e28110ac 	add	r1, r1, #172	; 0xac
  53c748:	eb002e3d 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c74c:	eafffed4 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c750:	e5913004 	ldr	r3, [r1, #4]
  53c754:	e1a00004 	mov	r0, r4
  53c758:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c75c:	e28110b0 	add	r1, r1, #176	; 0xb0
  53c760:	eb002e37 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c764:	eafffece 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c768:	e5913004 	ldr	r3, [r1, #4]
  53c76c:	e1a00004 	mov	r0, r4
  53c770:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c774:	e28110b4 	add	r1, r1, #180	; 0xb4
  53c778:	eb002e31 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c77c:	eafffec8 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c780:	e5913004 	ldr	r3, [r1, #4]
  53c784:	e1a00004 	mov	r0, r4
  53c788:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c78c:	e2811048 	add	r1, r1, #72	; 0x48
  53c790:	eb002e2b 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c794:	eafffec2 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c798:	e5913004 	ldr	r3, [r1, #4]
  53c79c:	e1a00004 	mov	r0, r4
  53c7a0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c7a4:	e281104c 	add	r1, r1, #76	; 0x4c
  53c7a8:	eb002e25 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c7ac:	eafffebc 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c7b0:	e5913004 	ldr	r3, [r1, #4]
  53c7b4:	e1a00004 	mov	r0, r4
  53c7b8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c7bc:	e2811050 	add	r1, r1, #80	; 0x50
  53c7c0:	eb002e1f 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c7c4:	eafffeb6 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c7c8:	e5913004 	ldr	r3, [r1, #4]
  53c7cc:	e1a00004 	mov	r0, r4
  53c7d0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c7d4:	e2811054 	add	r1, r1, #84	; 0x54
  53c7d8:	eb002e19 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c7dc:	eafffeb0 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c7e0:	e5913004 	ldr	r3, [r1, #4]
  53c7e4:	e1a00004 	mov	r0, r4
  53c7e8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c7ec:	e2811064 	add	r1, r1, #100	; 0x64
  53c7f0:	eb002e13 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c7f4:	eafffeaa 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c7f8:	e5913004 	ldr	r3, [r1, #4]
  53c7fc:	e1a00004 	mov	r0, r4
  53c800:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c804:	e2811014 	add	r1, r1, #20	; 0x14
  53c808:	eb002e0d 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c80c:	eafffea4 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c810:	e5913004 	ldr	r3, [r1, #4]
  53c814:	e1a00004 	mov	r0, r4
  53c818:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c81c:	e2811010 	add	r1, r1, #16	; 0x10
  53c820:	eb002e07 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c824:	eafffe9e 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c828:	e5913004 	ldr	r3, [r1, #4]
  53c82c:	e1a00004 	mov	r0, r4
  53c830:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c834:	e28110c4 	add	r1, r1, #196	; 0xc4
  53c838:	eb002e01 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c83c:	eafffe98 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c840:	e5913004 	ldr	r3, [r1, #4]
  53c844:	e1a00004 	mov	r0, r4
  53c848:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c84c:	e2811e13 	add	r1, r1, #304	; 0x130
  53c850:	eb002dfb 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c854:	eafffe92 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c858:	e5913004 	ldr	r3, [r1, #4]
  53c85c:	e1a00004 	mov	r0, r4
  53c860:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c864:	e2811d05 	add	r1, r1, #320	; 0x140
  53c868:	eb002df5 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c86c:	eafffe8c 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c870:	e5913004 	ldr	r3, [r1, #4]
  53c874:	e1a00004 	mov	r0, r4
  53c878:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c87c:	e2811e17 	add	r1, r1, #368	; 0x170
  53c880:	eb002def 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c884:	eafffe86 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c888:	e5913004 	ldr	r3, [r1, #4]
  53c88c:	e1a00004 	mov	r0, r4
  53c890:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c894:	e28110d8 	add	r1, r1, #216	; 0xd8
  53c898:	eb002de9 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c89c:	eafffe80 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c8a0:	e5913004 	ldr	r3, [r1, #4]
  53c8a4:	e1a00004 	mov	r0, r4
  53c8a8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c8ac:	e28110c8 	add	r1, r1, #200	; 0xc8
  53c8b0:	eb002de3 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c8b4:	eafffe7a 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c8b8:	e5913004 	ldr	r3, [r1, #4]
  53c8bc:	e1a00004 	mov	r0, r4
  53c8c0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c8c4:	e28110cc 	add	r1, r1, #204	; 0xcc
  53c8c8:	eb002ddd 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c8cc:	eafffe74 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c8d0:	e5913004 	ldr	r3, [r1, #4]
  53c8d4:	e1a00004 	mov	r0, r4
  53c8d8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c8dc:	e28110d0 	add	r1, r1, #208	; 0xd0
  53c8e0:	eb002dd7 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c8e4:	eafffe6e 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c8e8:	e5913004 	ldr	r3, [r1, #4]
  53c8ec:	e1a00004 	mov	r0, r4
  53c8f0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c8f4:	e28110d4 	add	r1, r1, #212	; 0xd4
  53c8f8:	eb002dd1 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c8fc:	eafffe68 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c900:	e5913004 	ldr	r3, [r1, #4]
  53c904:	e1a00004 	mov	r0, r4
  53c908:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c90c:	e28110dc 	add	r1, r1, #220	; 0xdc
  53c910:	eb002dcb 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c914:	eafffe62 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c918:	e5913004 	ldr	r3, [r1, #4]
  53c91c:	e1a00004 	mov	r0, r4
  53c920:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c924:	e2811084 	add	r1, r1, #132	; 0x84
  53c928:	eb002dc5 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c92c:	eafffe5c 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c930:	e5913004 	ldr	r3, [r1, #4]
  53c934:	e1a00004 	mov	r0, r4
  53c938:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c93c:	e2811f55 	add	r1, r1, #340	; 0x154
  53c940:	eb002dbf 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c944:	eafffe56 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c948:	e5913004 	ldr	r3, [r1, #4]
  53c94c:	e1a00004 	mov	r0, r4
  53c950:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c954:	e2811078 	add	r1, r1, #120	; 0x78
  53c958:	eb002db9 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c95c:	eafffe50 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c960:	e5913004 	ldr	r3, [r1, #4]
  53c964:	e1a00004 	mov	r0, r4
  53c968:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c96c:	e2811074 	add	r1, r1, #116	; 0x74
  53c970:	eb002db3 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c974:	eafffe4a 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c978:	e5913004 	ldr	r3, [r1, #4]
  53c97c:	e1a00004 	mov	r0, r4
  53c980:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c984:	e2811080 	add	r1, r1, #128	; 0x80
  53c988:	eb002dad 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c98c:	eafffe44 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c990:	e5913004 	ldr	r3, [r1, #4]
  53c994:	e1a00004 	mov	r0, r4
  53c998:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c99c:	e2811090 	add	r1, r1, #144	; 0x90
  53c9a0:	eb002da7 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c9a4:	eafffe3e 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c9a8:	e5913004 	ldr	r3, [r1, #4]
  53c9ac:	e1a00004 	mov	r0, r4
  53c9b0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c9b4:	e2811f45 	add	r1, r1, #276	; 0x114
  53c9b8:	eb002da1 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c9bc:	eafffe38 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c9c0:	e5913004 	ldr	r3, [r1, #4]
  53c9c4:	e1a00004 	mov	r0, r4
  53c9c8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c9cc:	e2811f46 	add	r1, r1, #280	; 0x118
  53c9d0:	eb002d9b 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c9d4:	eafffe32 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c9d8:	e5913004 	ldr	r3, [r1, #4]
  53c9dc:	e1a00004 	mov	r0, r4
  53c9e0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c9e4:	e2811f47 	add	r1, r1, #284	; 0x11c
  53c9e8:	eb002d95 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53c9ec:	eafffe2c 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53c9f0:	e5913004 	ldr	r3, [r1, #4]
  53c9f4:	e1a00004 	mov	r0, r4
  53c9f8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53c9fc:	e2811e12 	add	r1, r1, #288	; 0x120
  53ca00:	eb002d8f 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ca04:	eafffe26 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ca08:	e5913004 	ldr	r3, [r1, #4]
  53ca0c:	e1a00004 	mov	r0, r4
  53ca10:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53ca14:	e2811f49 	add	r1, r1, #292	; 0x124
  53ca18:	eb002d89 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ca1c:	eafffe20 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ca20:	e5913004 	ldr	r3, [r1, #4]
  53ca24:	e1a00004 	mov	r0, r4
  53ca28:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53ca2c:	e2811f4a 	add	r1, r1, #296	; 0x128
  53ca30:	eb002d83 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ca34:	eafffe1a 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ca38:	e5913004 	ldr	r3, [r1, #4]
  53ca3c:	e1a00004 	mov	r0, r4
  53ca40:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53ca44:	e28110e0 	add	r1, r1, #224	; 0xe0
  53ca48:	eb002d7d 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ca4c:	eafffe14 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ca50:	e5913004 	ldr	r3, [r1, #4]
  53ca54:	e1a00004 	mov	r0, r4
  53ca58:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53ca5c:	e28110e4 	add	r1, r1, #228	; 0xe4
  53ca60:	eb002d77 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ca64:	eafffe0e 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ca68:	e5913004 	ldr	r3, [r1, #4]
  53ca6c:	e1a00004 	mov	r0, r4
  53ca70:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53ca74:	e2811024 	add	r1, r1, #36	; 0x24
  53ca78:	eb002d71 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ca7c:	eafffe08 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ca80:	e5913004 	ldr	r3, [r1, #4]
  53ca84:	e1a00004 	mov	r0, r4
  53ca88:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53ca8c:	e2811028 	add	r1, r1, #40	; 0x28
  53ca90:	eb002d6b 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ca94:	eafffe02 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ca98:	e5913004 	ldr	r3, [r1, #4]
  53ca9c:	e1a00004 	mov	r0, r4
  53caa0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53caa4:	e281102c 	add	r1, r1, #44	; 0x2c
  53caa8:	eb002d65 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53caac:	eafffdfc 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cab0:	e5913004 	ldr	r3, [r1, #4]
  53cab4:	e1a00004 	mov	r0, r4
  53cab8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cabc:	e2811030 	add	r1, r1, #48	; 0x30
  53cac0:	eb002d5f 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cac4:	eafffdf6 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cac8:	e5913004 	ldr	r3, [r1, #4]
  53cacc:	e1a00004 	mov	r0, r4
  53cad0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cad4:	e2811034 	add	r1, r1, #52	; 0x34
  53cad8:	eb002d59 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cadc:	eafffdf0 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cae0:	e5913004 	ldr	r3, [r1, #4]
  53cae4:	e1a00004 	mov	r0, r4
  53cae8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53caec:	e2811038 	add	r1, r1, #56	; 0x38
  53caf0:	eb002d53 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53caf4:	eafffdea 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53caf8:	e5913004 	ldr	r3, [r1, #4]
  53cafc:	e1a00004 	mov	r0, r4
  53cb00:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cb04:	e2811018 	add	r1, r1, #24	; 0x18
  53cb08:	eb002d4d 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cb0c:	eafffde4 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cb10:	e5913004 	ldr	r3, [r1, #4]
  53cb14:	e1a00004 	mov	r0, r4
  53cb18:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cb1c:	e281101c 	add	r1, r1, #28	; 0x1c
  53cb20:	eb002d47 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cb24:	eafffdde 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cb28:	e5913004 	ldr	r3, [r1, #4]
  53cb2c:	e1a00004 	mov	r0, r4
  53cb30:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cb34:	e2811020 	add	r1, r1, #32	; 0x20
  53cb38:	eb002d41 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cb3c:	eafffdd8 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cb40:	e5913004 	ldr	r3, [r1, #4]
  53cb44:	e1a00004 	mov	r0, r4
  53cb48:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cb4c:	e28110f0 	add	r1, r1, #240	; 0xf0
  53cb50:	eb002d3b 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cb54:	eafffdd2 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cb58:	e5913004 	ldr	r3, [r1, #4]
  53cb5c:	e1a00004 	mov	r0, r4
  53cb60:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cb64:	e28110f4 	add	r1, r1, #244	; 0xf4
  53cb68:	eb002d35 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cb6c:	eafffdcc 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cb70:	e5913004 	ldr	r3, [r1, #4]
  53cb74:	e1a00004 	mov	r0, r4
  53cb78:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cb7c:	e28110f8 	add	r1, r1, #248	; 0xf8
  53cb80:	eb002d2f 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cb84:	eafffdc6 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cb88:	e5913004 	ldr	r3, [r1, #4]
  53cb8c:	e1a00004 	mov	r0, r4
  53cb90:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cb94:	e28110fc 	add	r1, r1, #252	; 0xfc
  53cb98:	eb002d29 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cb9c:	eafffdc0 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cba0:	e5913004 	ldr	r3, [r1, #4]
  53cba4:	e1a00004 	mov	r0, r4
  53cba8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cbac:	e2811c01 	add	r1, r1, #256	; 0x100
  53cbb0:	eb002d23 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cbb4:	eafffdba 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cbb8:	e5913004 	ldr	r3, [r1, #4]
  53cbbc:	e1a00004 	mov	r0, r4
  53cbc0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cbc4:	e2811f41 	add	r1, r1, #260	; 0x104
  53cbc8:	eb002d1d 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cbcc:	eafffdb4 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cbd0:	e5913004 	ldr	r3, [r1, #4]
  53cbd4:	e1a00004 	mov	r0, r4
  53cbd8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cbdc:	e2811094 	add	r1, r1, #148	; 0x94
  53cbe0:	eb002d17 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cbe4:	eafffdae 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cbe8:	e5913004 	ldr	r3, [r1, #4]
  53cbec:	e1a00004 	mov	r0, r4
  53cbf0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cbf4:	e2811098 	add	r1, r1, #152	; 0x98
  53cbf8:	eb002d11 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cbfc:	eafffda8 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cc00:	e5913004 	ldr	r3, [r1, #4]
  53cc04:	e1a00004 	mov	r0, r4
  53cc08:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cc0c:	e281109c 	add	r1, r1, #156	; 0x9c
  53cc10:	eb002d0b 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cc14:	eafffda2 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cc18:	e5913004 	ldr	r3, [r1, #4]
  53cc1c:	e1a00004 	mov	r0, r4
  53cc20:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cc24:	e28110a0 	add	r1, r1, #160	; 0xa0
  53cc28:	eb002d05 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cc2c:	eafffd9c 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cc30:	e5913004 	ldr	r3, [r1, #4]
  53cc34:	e1a00004 	mov	r0, r4
  53cc38:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cc3c:	e28110a4 	add	r1, r1, #164	; 0xa4
  53cc40:	eb002cff 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cc44:	eafffd96 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cc48:	e5913004 	ldr	r3, [r1, #4]
  53cc4c:	e1a00004 	mov	r0, r4
  53cc50:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cc54:	e28110a8 	add	r1, r1, #168	; 0xa8
  53cc58:	eb002cf9 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cc5c:	eafffd90 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cc60:	e5913004 	ldr	r3, [r1, #4]
  53cc64:	e1a00004 	mov	r0, r4
  53cc68:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cc6c:	e2811f51 	add	r1, r1, #324	; 0x144
  53cc70:	eb002cf3 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cc74:	eafffd8a 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cc78:	e5913004 	ldr	r3, [r1, #4]
  53cc7c:	e1a00004 	mov	r0, r4
  53cc80:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cc84:	e2811f4e 	add	r1, r1, #312	; 0x138
  53cc88:	eb002ced 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cc8c:	eafffd84 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cc90:	e5913004 	ldr	r3, [r1, #4]
  53cc94:	e1a00004 	mov	r0, r4
  53cc98:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cc9c:	e2811f4d 	add	r1, r1, #308	; 0x134
  53cca0:	eb002ce7 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cca4:	eafffd7e 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53cca8:	e5913004 	ldr	r3, [r1, #4]
  53ccac:	e1a00004 	mov	r0, r4
  53ccb0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53ccb4:	e2811070 	add	r1, r1, #112	; 0x70
  53ccb8:	eb002ce1 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ccbc:	eafffd78 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ccc0:	e5913004 	ldr	r3, [r1, #4]
  53ccc4:	e1a00004 	mov	r0, r4
  53ccc8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cccc:	e2811f4f 	add	r1, r1, #316	; 0x13c
  53ccd0:	eb002cdb 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ccd4:	eafffd72 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ccd8:	e5913004 	ldr	r3, [r1, #4]
  53ccdc:	e1a00004 	mov	r0, r4
  53cce0:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53cce4:	e2811f52 	add	r1, r1, #328	; 0x148
  53cce8:	eb002cd5 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53ccec:	eafffd6c 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
  53ccf0:	e5913004 	ldr	r3, [r1, #4]
  53ccf4:	e1a00004 	mov	r0, r4
  53ccf8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  53ccfc:	e2811f53 	add	r1, r1, #332	; 0x14c
  53cd00:	eb002ccf 	bl	548044 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1ERKS3_>
  53cd04:	eafffd66 	b	53c2a4 <_ZNK19CharacterSFXManager12getRandomSFXEii+0x38>
