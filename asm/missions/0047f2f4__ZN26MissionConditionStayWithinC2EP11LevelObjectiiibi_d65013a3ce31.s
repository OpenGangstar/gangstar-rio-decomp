/* _ZN26MissionConditionStayWithinC2EP11LevelObjectiiibi
 * MissionConditionStayWithin::MissionConditionStayWithin(LevelObject*, int, int, int, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36313
 * Address: 0x0047f2f4  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayWithin
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36313
 * Status: analysis listing
 */

0047f2f4 <_ZN26MissionConditionStayWithinC2EP11LevelObjectiiibi>:
  47f2f4:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47f2f8:	e1a04000 	mov	r4, r0
  47f2fc:	e1a07001 	mov	r7, r1
  47f300:	e1a00001 	mov	r0, r1
  47f304:	e59d1028 	ldr	r1, [sp, #40]
  47f308:	e302e710 	movw	lr, #10000	; 0x2710
  47f30c:	e59f50bc 	ldr	r5, [pc, #188]	; 47f3d0 <_ZN26MissionConditionStayWithinC2EP11LevelObjectiiibi+0xdc>
  47f310:	e3a06000 	mov	r6, #0	; 0x0
  47f314:	e59fc0b8 	ldr	ip, [pc, #184]	; 47f3d4 <_ZN26MissionConditionStayWithinC2EP11LevelObjectiiibi+0xe0>
  47f318:	e3e08000 	mvn	r8, #0	; 0x0
  47f31c:	e5ddb02c 	ldrb	fp, [sp, #44]
  47f320:	e08f5005 	add	r5, pc, r5
  47f324:	e5841018 	str	r1, [r4, #24]
  47f328:	e1a09003 	mov	r9, r3
  47f32c:	e584e010 	str	lr, [r4, #16]
  47f330:	e1a0a002 	mov	sl, r2
  47f334:	e59d1030 	ldr	r1, [sp, #48]
  47f338:	e795c00c 	ldr	ip, [r5, ip]
  47f33c:	e5848024 	str	r8, [r4, #36]
  47f340:	e28cc008 	add	ip, ip, #8	; 0x8
  47f344:	e584101c 	str	r1, [r4, #28]
  47f348:	e584c000 	str	ip, [r4]
  47f34c:	e3a01001 	mov	r1, #1	; 0x1
  47f350:	e5c4b028 	strb	fp, [r4, #40]
  47f354:	e5c46029 	strb	r6, [r4, #41]
  47f358:	e5847004 	str	r7, [r4, #4]
  47f35c:	e5846008 	str	r6, [r4, #8]
  47f360:	e584e00c 	str	lr, [r4, #12]
  47f364:	e5848020 	str	r8, [r4, #32]
  47f368:	ebfd30a4 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47f36c:	e5940004 	ldr	r0, [r4, #4]
  47f370:	e590304c 	ldr	r3, [r0, #76]
  47f374:	e5933010 	ldr	r3, [r3, #16]
  47f378:	e353000b 	cmp	r3, #11	; 0xb
  47f37c:	0a000005 	beq	47f398 <_ZN26MissionConditionStayWithinC2EP11LevelObjectiiibi+0xa4>
  47f380:	e3a01001 	mov	r1, #1	; 0x1
  47f384:	e1a02001 	mov	r2, r1
  47f388:	ebfe845e 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47f38c:	ebfc459e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f390:	e5941004 	ldr	r1, [r4, #4]
  47f394:	ebff595a 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47f398:	e308351f 	movw	r3, #34079	; 0x851f
  47f39c:	e1a01fca 	asr	r1, sl, #31
  47f3a0:	e34531eb 	movt	r3, #20971	; 0x51eb
  47f3a4:	e5849014 	str	r9, [r4, #20]
  47f3a8:	e1a00004 	mov	r0, r4
  47f3ac:	e0c32a93 	smull	r2, r3, r3, sl
  47f3b0:	e59f2020 	ldr	r2, [pc, #32]	; 47f3d8 <_ZN26MissionConditionStayWithinC2EP11LevelObjectiiibi+0xe4>
  47f3b4:	e7952002 	ldr	r2, [r5, r2]
  47f3b8:	e06132c3 	rsb	r3, r1, r3, asr #5
  47f3bc:	e0030393 	mul	r3, r3, r3
  47f3c0:	e5843008 	str	r3, [r4, #8]
  47f3c4:	e3a03000 	mov	r3, #0	; 0x0
  47f3c8:	e5823000 	str	r3, [r2]
  47f3cc:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47f3d0:	00a06184 	.word	0x00a06184
  47f3d4:	00002c9c 	.word	0x00002c9c
  47f3d8:	000020d8 	.word	0x000020d8
