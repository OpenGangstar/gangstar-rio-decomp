/* _ZN26MissionConditionStayWithinC1EP11LevelObjectiiibi
 * MissionConditionStayWithin::MissionConditionStayWithin(LevelObject*, int, int, int, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7260
 * Address: 0x0047f3dc  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7260
 * Status: analysis listing
 */

0047f3dc <_ZN26MissionConditionStayWithinC1EP11LevelObjectiiibi>:
  47f3dc:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47f3e0:	e1a04000 	mov	r4, r0
  47f3e4:	e1a07001 	mov	r7, r1
  47f3e8:	e1a00001 	mov	r0, r1
  47f3ec:	e59d1028 	ldr	r1, [sp, #40]
  47f3f0:	e302e710 	movw	lr, #10000	; 0x2710
  47f3f4:	e59f50bc 	ldr	r5, [pc, #188]	; 47f4b8 <_ZN26MissionConditionStayWithinC1EP11LevelObjectiiibi+0xdc>
  47f3f8:	e3a06000 	mov	r6, #0	; 0x0
  47f3fc:	e59fc0b8 	ldr	ip, [pc, #184]	; 47f4bc <_ZN26MissionConditionStayWithinC1EP11LevelObjectiiibi+0xe0>
  47f400:	e3e08000 	mvn	r8, #0	; 0x0
  47f404:	e5ddb02c 	ldrb	fp, [sp, #44]
  47f408:	e08f5005 	add	r5, pc, r5
  47f40c:	e5841018 	str	r1, [r4, #24]
  47f410:	e1a09003 	mov	r9, r3
  47f414:	e584e010 	str	lr, [r4, #16]
  47f418:	e1a0a002 	mov	sl, r2
  47f41c:	e59d1030 	ldr	r1, [sp, #48]
  47f420:	e795c00c 	ldr	ip, [r5, ip]
  47f424:	e5848024 	str	r8, [r4, #36]
  47f428:	e28cc008 	add	ip, ip, #8	; 0x8
  47f42c:	e584101c 	str	r1, [r4, #28]
  47f430:	e584c000 	str	ip, [r4]
  47f434:	e3a01001 	mov	r1, #1	; 0x1
  47f438:	e5c4b028 	strb	fp, [r4, #40]
  47f43c:	e5c46029 	strb	r6, [r4, #41]
  47f440:	e5847004 	str	r7, [r4, #4]
  47f444:	e5846008 	str	r6, [r4, #8]
  47f448:	e584e00c 	str	lr, [r4, #12]
  47f44c:	e5848020 	str	r8, [r4, #32]
  47f450:	ebfd306a 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47f454:	e5940004 	ldr	r0, [r4, #4]
  47f458:	e590304c 	ldr	r3, [r0, #76]
  47f45c:	e5933010 	ldr	r3, [r3, #16]
  47f460:	e353000b 	cmp	r3, #11	; 0xb
  47f464:	0a000005 	beq	47f480 <_ZN26MissionConditionStayWithinC1EP11LevelObjectiiibi+0xa4>
  47f468:	e3a01001 	mov	r1, #1	; 0x1
  47f46c:	e1a02001 	mov	r2, r1
  47f470:	ebfe8424 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47f474:	ebfc4564 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f478:	e5941004 	ldr	r1, [r4, #4]
  47f47c:	ebff5920 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47f480:	e308351f 	movw	r3, #34079	; 0x851f
  47f484:	e1a01fca 	asr	r1, sl, #31
  47f488:	e34531eb 	movt	r3, #20971	; 0x51eb
  47f48c:	e5849014 	str	r9, [r4, #20]
  47f490:	e1a00004 	mov	r0, r4
  47f494:	e0c32a93 	smull	r2, r3, r3, sl
  47f498:	e59f2020 	ldr	r2, [pc, #32]	; 47f4c0 <_ZN26MissionConditionStayWithinC1EP11LevelObjectiiibi+0xe4>
  47f49c:	e7952002 	ldr	r2, [r5, r2]
  47f4a0:	e06132c3 	rsb	r3, r1, r3, asr #5
  47f4a4:	e0030393 	mul	r3, r3, r3
  47f4a8:	e5843008 	str	r3, [r4, #8]
  47f4ac:	e3a03000 	mov	r3, #0	; 0x0
  47f4b0:	e5823000 	str	r3, [r2]
  47f4b4:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47f4b8:	00a0609c 	.word	0x00a0609c
  47f4bc:	00002c9c 	.word	0x00002c9c
  47f4c0:	000020d8 	.word	0x000020d8
