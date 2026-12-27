/* _ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE
 * WeaponSelector::notify(SlideSelector::eEventType, SlideSelector::eEventAction)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10301
 * Address: 0x0043d2b0  Size: 0x2b8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10301
 * Status: analysis listing
 */

0043d2b0 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE>:
  43d2b0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43d2b4:	e3510001 	cmp	r1, #1	; 0x1
  43d2b8:	e59f4290 	ldr	r4, [pc, #656]	; 43d550 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a0>
  43d2bc:	e24ddf43 	sub	sp, sp, #268	; 0x10c
  43d2c0:	e1a05001 	mov	r5, r1
  43d2c4:	e1a06000 	mov	r6, r0
  43d2c8:	e08f4004 	add	r4, pc, r4
  43d2cc:	0a00001c 	beq	43d344 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x94>
  43d2d0:	e3510002 	cmp	r1, #2	; 0x2
  43d2d4:	0a000012 	beq	43d324 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x74>
  43d2d8:	e3510000 	cmp	r1, #0	; 0x0
  43d2dc:	1a00000e 	bne	43d31c <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  43d2e0:	ebfd4df1 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43d2e4:	e59f3268 	ldr	r3, [pc, #616]	; 43d554 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a4>
  43d2e8:	e28d10f0 	add	r1, sp, #240	; 0xf0
  43d2ec:	e3a0200d 	mov	r2, #13	; 0xd
  43d2f0:	e58d5104 	str	r5, [sp, #260]
  43d2f4:	e7943003 	ldr	r3, [r4, r3]
  43d2f8:	e58d20f4 	str	r2, [sp, #244]
  43d2fc:	e3a02007 	mov	r2, #7	; 0x7
  43d300:	e2833008 	add	r3, r3, #8	; 0x8
  43d304:	e58d20fc 	str	r2, [sp, #252]
  43d308:	e58d50f8 	str	r5, [sp, #248]
  43d30c:	e3e02000 	mvn	r2, #0	; 0x0
  43d310:	e58d30f0 	str	r3, [sp, #240]
  43d314:	e58d2100 	str	r2, [sp, #256]
  43d318:	eb062ee6 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43d31c:	e28ddf43 	add	sp, sp, #268	; 0x10c
  43d320:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43d324:	e2822001 	add	r2, r2, #1	; 0x1
  43d328:	e3520003 	cmp	r2, #3	; 0x3
  43d32c:	908ff102 	addls	pc, pc, r2, lsl #2
  43d330:	eafffff9 	b	43d31c <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  43d334:	ea000073 	b	43d508 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x258>
  43d338:	ea00004f 	b	43d47c <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x1cc>
  43d33c:	ea00002f 	b	43d400 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x150>
  43d340:	ea000010 	b	43d388 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0xd8>
  43d344:	ebfd4dd8 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43d348:	e59f3204 	ldr	r3, [pc, #516]	; 43d554 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a4>
  43d34c:	e28d10d8 	add	r1, sp, #216	; 0xd8
  43d350:	e3a0200d 	mov	r2, #13	; 0xd
  43d354:	e58d50e0 	str	r5, [sp, #224]
  43d358:	e7943003 	ldr	r3, [r4, r3]
  43d35c:	e58d20dc 	str	r2, [sp, #220]
  43d360:	e3a02007 	mov	r2, #7	; 0x7
  43d364:	e2833008 	add	r3, r3, #8	; 0x8
  43d368:	e58d20e4 	str	r2, [sp, #228]
  43d36c:	e58d30d8 	str	r3, [sp, #216]
  43d370:	e3e02000 	mvn	r2, #0	; 0x0
  43d374:	e3a03000 	mov	r3, #0	; 0x0
  43d378:	e58d20e8 	str	r2, [sp, #232]
  43d37c:	e58d30ec 	str	r3, [sp, #236]
  43d380:	eb062ecc 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43d384:	eaffffe4 	b	43d31c <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  43d388:	ebfd4dc7 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43d38c:	e59f31c0 	ldr	r3, [pc, #448]	; 43d554 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a4>
  43d390:	e28d1090 	add	r1, sp, #144	; 0x90
  43d394:	e3a0200d 	mov	r2, #13	; 0xd
  43d398:	e3a0c002 	mov	ip, #2	; 0x2
  43d39c:	e58d209c 	str	r2, [sp, #156]
  43d3a0:	e7943003 	ldr	r3, [r4, r3]
  43d3a4:	e1a0500d 	mov	r5, sp
  43d3a8:	e58d2094 	str	r2, [sp, #148]
  43d3ac:	e58dc098 	str	ip, [sp, #152]
  43d3b0:	e2833008 	add	r3, r3, #8	; 0x8
  43d3b4:	e3e0c000 	mvn	ip, #0	; 0x0
  43d3b8:	e58d3090 	str	r3, [sp, #144]
  43d3bc:	e58dc0a0 	str	ip, [sp, #160]
  43d3c0:	e3a0c000 	mov	ip, #0	; 0x0
  43d3c4:	e58dc0a4 	str	ip, [sp, #164]
  43d3c8:	eb062eba 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43d3cc:	e59f3184 	ldr	r3, [pc, #388]	; 43d558 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a8>
  43d3d0:	e7943003 	ldr	r3, [r4, r3]
  43d3d4:	e2833008 	add	r3, r3, #8	; 0x8
  43d3d8:	e58d3090 	str	r3, [sp, #144]
  43d3dc:	ebfd4e53 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  43d3e0:	e59f2174 	ldr	r2, [pc, #372]	; 43d55c <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2ac>
  43d3e4:	e08f2002 	add	r2, pc, r2
  43d3e8:	e1a01000 	mov	r1, r0
  43d3ec:	e1a0000d 	mov	r0, sp
  43d3f0:	eb005ccb 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  43d3f4:	e1a0000d 	mov	r0, sp
  43d3f8:	eb136cfe 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  43d3fc:	eaffffc6 	b	43d31c <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  43d400:	ebfd4da9 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43d404:	e59f3148 	ldr	r3, [pc, #328]	; 43d554 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a4>
  43d408:	e28d10a8 	add	r1, sp, #168	; 0xa8
  43d40c:	e3a0200d 	mov	r2, #13	; 0xd
  43d410:	e58d20ac 	str	r2, [sp, #172]
  43d414:	e3a02002 	mov	r2, #2	; 0x2
  43d418:	e7943003 	ldr	r3, [r4, r3]
  43d41c:	e28d5028 	add	r5, sp, #40	; 0x28
  43d420:	e58d20b0 	str	r2, [sp, #176]
  43d424:	e3a0200b 	mov	r2, #11	; 0xb
  43d428:	e2833008 	add	r3, r3, #8	; 0x8
  43d42c:	e58d20b4 	str	r2, [sp, #180]
  43d430:	e58d30a8 	str	r3, [sp, #168]
  43d434:	e3e02000 	mvn	r2, #0	; 0x0
  43d438:	e3a03000 	mov	r3, #0	; 0x0
  43d43c:	e58d20b8 	str	r2, [sp, #184]
  43d440:	e58d30bc 	str	r3, [sp, #188]
  43d444:	eb062e9b 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43d448:	e59f3108 	ldr	r3, [pc, #264]	; 43d558 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a8>
  43d44c:	e7943003 	ldr	r3, [r4, r3]
  43d450:	e2833008 	add	r3, r3, #8	; 0x8
  43d454:	e58d30a8 	str	r3, [sp, #168]
  43d458:	ebfd4e34 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  43d45c:	e59f20fc 	ldr	r2, [pc, #252]	; 43d560 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2b0>
  43d460:	e08f2002 	add	r2, pc, r2
  43d464:	e1a01000 	mov	r1, r0
  43d468:	e1a00005 	mov	r0, r5
  43d46c:	eb005cac 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  43d470:	e1a00005 	mov	r0, r5
  43d474:	eb136cdf 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  43d478:	eaffffa7 	b	43d31c <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  43d47c:	ebfd4d8a 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43d480:	e596106c 	ldr	r1, [r6, #108]
  43d484:	e28d5050 	add	r5, sp, #80	; 0x50
  43d488:	e1a07000 	mov	r7, r0
  43d48c:	e1a00006 	mov	r0, r6
  43d490:	ebfffe69 	bl	43ce3c <_ZNK14WeaponSelector20translateWeaponFrameEi>
  43d494:	e59f30b8 	ldr	r3, [pc, #184]	; 43d554 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a4>
  43d498:	e28d10c0 	add	r1, sp, #192	; 0xc0
  43d49c:	e3a0200d 	mov	r2, #13	; 0xd
  43d4a0:	e58d20c4 	str	r2, [sp, #196]
  43d4a4:	e3a02002 	mov	r2, #2	; 0x2
  43d4a8:	e7943003 	ldr	r3, [r4, r3]
  43d4ac:	e58d20c8 	str	r2, [sp, #200]
  43d4b0:	e3a02007 	mov	r2, #7	; 0x7
  43d4b4:	e2833008 	add	r3, r3, #8	; 0x8
  43d4b8:	e58d20cc 	str	r2, [sp, #204]
  43d4bc:	e58d30c0 	str	r3, [sp, #192]
  43d4c0:	e3a02000 	mov	r2, #0	; 0x0
  43d4c4:	e58d20d4 	str	r2, [sp, #212]
  43d4c8:	e58d00d0 	str	r0, [sp, #208]
  43d4cc:	e1a00007 	mov	r0, r7
  43d4d0:	eb062e78 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43d4d4:	e59f307c 	ldr	r3, [pc, #124]	; 43d558 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a8>
  43d4d8:	e7943003 	ldr	r3, [r4, r3]
  43d4dc:	e2833008 	add	r3, r3, #8	; 0x8
  43d4e0:	e58d30c0 	str	r3, [sp, #192]
  43d4e4:	ebfd4e11 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  43d4e8:	e59f2074 	ldr	r2, [pc, #116]	; 43d564 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2b4>
  43d4ec:	e08f2002 	add	r2, pc, r2
  43d4f0:	e1a01000 	mov	r1, r0
  43d4f4:	e1a00005 	mov	r0, r5
  43d4f8:	eb005c89 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  43d4fc:	e1a00005 	mov	r0, r5
  43d500:	eb136cbc 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  43d504:	eaffff84 	b	43d31c <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  43d508:	ebfd4d67 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43d50c:	e59f3040 	ldr	r3, [pc, #64]	; 43d554 <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a4>
  43d510:	e28d1078 	add	r1, sp, #120	; 0x78
  43d514:	e3a0200d 	mov	r2, #13	; 0xd
  43d518:	e58d207c 	str	r2, [sp, #124]
  43d51c:	e3a02002 	mov	r2, #2	; 0x2
  43d520:	e7943003 	ldr	r3, [r4, r3]
  43d524:	e58d2080 	str	r2, [sp, #128]
  43d528:	e3a02009 	mov	r2, #9	; 0x9
  43d52c:	e2833008 	add	r3, r3, #8	; 0x8
  43d530:	e58d2084 	str	r2, [sp, #132]
  43d534:	e58d3078 	str	r3, [sp, #120]
  43d538:	e3e02000 	mvn	r2, #0	; 0x0
  43d53c:	e3a03000 	mov	r3, #0	; 0x0
  43d540:	e58d2088 	str	r2, [sp, #136]
  43d544:	e58d308c 	str	r3, [sp, #140]
  43d548:	eb062e5a 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43d54c:	eaffff72 	b	43d31c <_ZN14WeaponSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  43d550:	00a481dc 	.word	0x00a481dc
  43d554:	00001fc8 	.word	0x00001fc8
  43d558:	00000b74 	.word	0x00000b74
  43d55c:	008f91dc 	.word	0x008f91dc
  43d560:	008f9160 	.word	0x008f9160
  43d564:	008f90d4 	.word	0x008f90d4
