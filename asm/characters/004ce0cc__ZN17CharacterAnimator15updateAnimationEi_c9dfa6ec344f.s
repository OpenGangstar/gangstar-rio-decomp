/* _ZN17CharacterAnimator15updateAnimationEi
 * CharacterAnimator::updateAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17659
 * Address: 0x004ce0cc  Size: 0x934
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17659
 * Status: analysis listing
 */

004ce0cc <_ZN17CharacterAnimator15updateAnimationEi>:
  4ce0cc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ce0d0:	e59033bc 	ldr	r3, [r0, #956]
  4ce0d4:	e1a04000 	mov	r4, r0
  4ce0d8:	e24dd0e8 	sub	sp, sp, #232	; 0xe8
  4ce0dc:	e1a05001 	mov	r5, r1
  4ce0e0:	e5d30980 	ldrb	r0, [r3, #2432]
  4ce0e4:	e3500000 	cmp	r0, #0	; 0x0
  4ce0e8:	0a0001e3 	beq	4ce87c <_ZN17CharacterAnimator15updateAnimationEi+0x7b0>
  4ce0ec:	e59433dc 	ldr	r3, [r4, #988]
  4ce0f0:	e3530000 	cmp	r3, #0	; 0x0
  4ce0f4:	03a00001 	moveq	r0, #1	; 0x1
  4ce0f8:	0a0001dd 	beq	4ce874 <_ZN17CharacterAnimator15updateAnimationEi+0x7a8>
  4ce0fc:	e59403e0 	ldr	r0, [r4, #992]
  4ce100:	ebfff882 	bl	4cc310 <_ZN12AnimatorTree15updateAnimatorsEi>
  4ce104:	e3500000 	cmp	r0, #0	; 0x0
  4ce108:	e5c404b6 	strb	r0, [r4, #1206]
  4ce10c:	0a0001e9 	beq	4ce8b8 <_ZN17CharacterAnimator15updateAnimationEi+0x7ec>
  4ce110:	e5d434b7 	ldrb	r3, [r4, #1207]
  4ce114:	e3530000 	cmp	r3, #0	; 0x0
  4ce118:	03a03001 	moveq	r3, #1	; 0x1
  4ce11c:	05c434b7 	strbeq	r3, [r4, #1207]
  4ce120:	e3a03001 	mov	r3, #1	; 0x1
  4ce124:	e5c434b4 	strb	r3, [r4, #1204]
  4ce128:	e59433c4 	ldr	r3, [r4, #964]
  4ce12c:	e3530000 	cmp	r3, #0	; 0x0
  4ce130:	0a000012 	beq	4ce180 <_ZN17CharacterAnimator15updateAnimationEi+0xb4>
  4ce134:	e5d434b4 	ldrb	r3, [r4, #1204]
  4ce138:	e3530000 	cmp	r3, #0	; 0x0
  4ce13c:	0a00000f 	beq	4ce180 <_ZN17CharacterAnimator15updateAnimationEi+0xb4>
  4ce140:	e59433bc 	ldr	r3, [r4, #956]
  4ce144:	e1a00003 	mov	r0, r3
  4ce148:	e5933000 	ldr	r3, [r3]
  4ce14c:	e1a0e00f 	mov	lr, pc
  4ce150:	e593f144 	ldr	pc, [r3, #324]
  4ce154:	e3500000 	cmp	r0, #0	; 0x0
  4ce158:	0a0001dd 	beq	4ce8d4 <_ZN17CharacterAnimator15updateAnimationEi+0x808>
  4ce15c:	e3a02004 	mov	r2, #4	; 0x4
  4ce160:	e59433bc 	ldr	r3, [r4, #956]
  4ce164:	e5931024 	ldr	r1, [r3, #36]
  4ce168:	e3510000 	cmp	r1, #0	; 0x0
  4ce16c:	0a000003 	beq	4ce180 <_ZN17CharacterAnimator15updateAnimationEi+0xb4>
  4ce170:	e1a00004 	mov	r0, r4
  4ce174:	ebfffe81 	bl	4cdb80 <_ZN17CharacterAnimator11resetMotionEPN6glitch5scene10ISceneNodeEi>
  4ce178:	e3a03000 	mov	r3, #0	; 0x0
  4ce17c:	e5c434b4 	strb	r3, [r4, #1204]
  4ce180:	ee075a10 	fmsr	s14, r5
  4ce184:	eef86ac7 	fsitos	s13, s14
  4ce188:	e2841e4b 	add	r1, r4, #1200	; 0x4b0
  4ce18c:	e2842e4d 	add	r2, r4, #1232	; 0x4d0
  4ce190:	e2811008 	add	r1, r1, #8	; 0x8
  4ce194:	e282200c 	add	r2, r2, #12	; 0xc
  4ce198:	ed917a00 	flds	s14, [r1]
  4ce19c:	edd27a00 	flds	s15, [r2]
  4ce1a0:	e3a01000 	mov	r1, #0	; 0x0
  4ce1a4:	e59403e0 	ldr	r0, [r4, #992]
  4ce1a8:	ee467a87 	fmacs	s15, s13, s14
  4ce1ac:	eefd7ae7 	ftosizs	s15, s15
  4ce1b0:	ee173a90 	fmrs	r3, s15
  4ce1b4:	e58434b0 	str	r3, [r4, #1200]
  4ce1b8:	ebfff361 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4ce1bc:	e3500000 	cmp	r0, #0	; 0x0
  4ce1c0:	0a0001aa 	beq	4ce870 <_ZN17CharacterAnimator15updateAnimationEi+0x7a4>
  4ce1c4:	e3a01000 	mov	r1, #0	; 0x0
  4ce1c8:	e59403e0 	ldr	r0, [r4, #992]
  4ce1cc:	ebfff35c 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4ce1d0:	e5903000 	ldr	r3, [r0]
  4ce1d4:	e1a0e00f 	mov	lr, pc
  4ce1d8:	e593f044 	ldr	pc, [r3, #68]
  4ce1dc:	e5906000 	ldr	r6, [r0]
  4ce1e0:	e1a00006 	mov	r0, r6
  4ce1e4:	e58d60c4 	str	r6, [sp, #196]
  4ce1e8:	edd67a01 	flds	s15, [r6, #4]
  4ce1ec:	eefd7ae7 	ftosizs	s15, s15
  4ce1f0:	edcd7a2c 	fsts	s15, [sp, #176]
  4ce1f4:	e5963000 	ldr	r3, [r6]
  4ce1f8:	e1a0e00f 	mov	lr, pc
  4ce1fc:	e593f03c 	ldr	pc, [r3, #60]
  4ce200:	e5963000 	ldr	r3, [r6]
  4ce204:	e1a00006 	mov	r0, r6
  4ce208:	e1a0e00f 	mov	lr, pc
  4ce20c:	e593f030 	ldr	pc, [r3, #48]
  4ce210:	ee070a10 	fmsr	s14, r0
  4ce214:	eefd7ac7 	ftosizs	s15, s14
  4ce218:	e1a00006 	mov	r0, r6
  4ce21c:	edcd7a27 	fsts	s15, [sp, #156]
  4ce220:	e5963000 	ldr	r3, [r6]
  4ce224:	e1a0e00f 	mov	lr, pc
  4ce228:	e593f034 	ldr	pc, [r3, #52]
  4ce22c:	ee070a10 	fmsr	s14, r0
  4ce230:	eefd7ac7 	ftosizs	s15, s14
  4ce234:	e1a00006 	mov	r0, r6
  4ce238:	edcd7a22 	fsts	s15, [sp, #136]
  4ce23c:	e5963000 	ldr	r3, [r6]
  4ce240:	e1a0e00f 	mov	lr, pc
  4ce244:	e593f038 	ldr	pc, [r3, #56]
  4ce248:	e3a01001 	mov	r1, #1	; 0x1
  4ce24c:	e59403e0 	ldr	r0, [r4, #992]
  4ce250:	ebfff33b 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4ce254:	e5903000 	ldr	r3, [r0]
  4ce258:	e1a0e00f 	mov	lr, pc
  4ce25c:	e593f044 	ldr	pc, [r3, #68]
  4ce260:	e5906000 	ldr	r6, [r0]
  4ce264:	e1a00006 	mov	r0, r6
  4ce268:	e58d60c8 	str	r6, [sp, #200]
  4ce26c:	edd67a01 	flds	s15, [r6, #4]
  4ce270:	eefd7ae7 	ftosizs	s15, s15
  4ce274:	edcd7a2d 	fsts	s15, [sp, #180]
  4ce278:	e5963000 	ldr	r3, [r6]
  4ce27c:	e1a0e00f 	mov	lr, pc
  4ce280:	e593f03c 	ldr	pc, [r3, #60]
  4ce284:	e5963000 	ldr	r3, [r6]
  4ce288:	e1a00006 	mov	r0, r6
  4ce28c:	e1a0e00f 	mov	lr, pc
  4ce290:	e593f030 	ldr	pc, [r3, #48]
  4ce294:	ee070a10 	fmsr	s14, r0
  4ce298:	eefd7ac7 	ftosizs	s15, s14
  4ce29c:	e1a00006 	mov	r0, r6
  4ce2a0:	edcd7a28 	fsts	s15, [sp, #160]
  4ce2a4:	e5963000 	ldr	r3, [r6]
  4ce2a8:	e1a0e00f 	mov	lr, pc
  4ce2ac:	e593f034 	ldr	pc, [r3, #52]
  4ce2b0:	ee070a10 	fmsr	s14, r0
  4ce2b4:	eefd7ac7 	ftosizs	s15, s14
  4ce2b8:	e1a00006 	mov	r0, r6
  4ce2bc:	edcd7a23 	fsts	s15, [sp, #140]
  4ce2c0:	e5963000 	ldr	r3, [r6]
  4ce2c4:	e1a0e00f 	mov	lr, pc
  4ce2c8:	e593f038 	ldr	pc, [r3, #56]
  4ce2cc:	e3a01002 	mov	r1, #2	; 0x2
  4ce2d0:	e59403e0 	ldr	r0, [r4, #992]
  4ce2d4:	ebfff31a 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4ce2d8:	e5903000 	ldr	r3, [r0]
  4ce2dc:	e1a0e00f 	mov	lr, pc
  4ce2e0:	e593f044 	ldr	pc, [r3, #68]
  4ce2e4:	e5906000 	ldr	r6, [r0]
  4ce2e8:	e1a00006 	mov	r0, r6
  4ce2ec:	e58d60cc 	str	r6, [sp, #204]
  4ce2f0:	edd67a01 	flds	s15, [r6, #4]
  4ce2f4:	eefd7ae7 	ftosizs	s15, s15
  4ce2f8:	edcd7a2e 	fsts	s15, [sp, #184]
  4ce2fc:	e5963000 	ldr	r3, [r6]
  4ce300:	e1a0e00f 	mov	lr, pc
  4ce304:	e593f03c 	ldr	pc, [r3, #60]
  4ce308:	e5963000 	ldr	r3, [r6]
  4ce30c:	e1a00006 	mov	r0, r6
  4ce310:	e1a0e00f 	mov	lr, pc
  4ce314:	e593f030 	ldr	pc, [r3, #48]
  4ce318:	ee070a10 	fmsr	s14, r0
  4ce31c:	eefd7ac7 	ftosizs	s15, s14
  4ce320:	e1a00006 	mov	r0, r6
  4ce324:	edcd7a29 	fsts	s15, [sp, #164]
  4ce328:	e5963000 	ldr	r3, [r6]
  4ce32c:	e1a0e00f 	mov	lr, pc
  4ce330:	e593f034 	ldr	pc, [r3, #52]
  4ce334:	ee070a10 	fmsr	s14, r0
  4ce338:	eefd7ac7 	ftosizs	s15, s14
  4ce33c:	e1a00006 	mov	r0, r6
  4ce340:	edcd7a24 	fsts	s15, [sp, #144]
  4ce344:	e5963000 	ldr	r3, [r6]
  4ce348:	e1a0e00f 	mov	lr, pc
  4ce34c:	e593f038 	ldr	pc, [r3, #56]
  4ce350:	e3a01003 	mov	r1, #3	; 0x3
  4ce354:	e59403e0 	ldr	r0, [r4, #992]
  4ce358:	ebfff2f9 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4ce35c:	e5903000 	ldr	r3, [r0]
  4ce360:	e1a0e00f 	mov	lr, pc
  4ce364:	e593f044 	ldr	pc, [r3, #68]
  4ce368:	e5906000 	ldr	r6, [r0]
  4ce36c:	e1a00006 	mov	r0, r6
  4ce370:	e58d60d0 	str	r6, [sp, #208]
  4ce374:	edd67a01 	flds	s15, [r6, #4]
  4ce378:	eefd7ae7 	ftosizs	s15, s15
  4ce37c:	edcd7a2f 	fsts	s15, [sp, #188]
  4ce380:	e5963000 	ldr	r3, [r6]
  4ce384:	e1a0e00f 	mov	lr, pc
  4ce388:	e593f03c 	ldr	pc, [r3, #60]
  4ce38c:	e5963000 	ldr	r3, [r6]
  4ce390:	e1a00006 	mov	r0, r6
  4ce394:	e1a0e00f 	mov	lr, pc
  4ce398:	e593f030 	ldr	pc, [r3, #48]
  4ce39c:	ee070a10 	fmsr	s14, r0
  4ce3a0:	eefd7ac7 	ftosizs	s15, s14
  4ce3a4:	e1a00006 	mov	r0, r6
  4ce3a8:	edcd7a2a 	fsts	s15, [sp, #168]
  4ce3ac:	e5963000 	ldr	r3, [r6]
  4ce3b0:	e1a0e00f 	mov	lr, pc
  4ce3b4:	e593f034 	ldr	pc, [r3, #52]
  4ce3b8:	ee070a10 	fmsr	s14, r0
  4ce3bc:	eefd7ac7 	ftosizs	s15, s14
  4ce3c0:	e1a00006 	mov	r0, r6
  4ce3c4:	edcd7a25 	fsts	s15, [sp, #148]
  4ce3c8:	e5963000 	ldr	r3, [r6]
  4ce3cc:	e1a0e00f 	mov	lr, pc
  4ce3d0:	e593f038 	ldr	pc, [r3, #56]
  4ce3d4:	e3a01004 	mov	r1, #4	; 0x4
  4ce3d8:	e59403e0 	ldr	r0, [r4, #992]
  4ce3dc:	ebfff2d8 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4ce3e0:	e5903000 	ldr	r3, [r0]
  4ce3e4:	e1a0e00f 	mov	lr, pc
  4ce3e8:	e593f044 	ldr	pc, [r3, #68]
  4ce3ec:	e5906000 	ldr	r6, [r0]
  4ce3f0:	e1a00006 	mov	r0, r6
  4ce3f4:	e58d60d4 	str	r6, [sp, #212]
  4ce3f8:	edd67a01 	flds	s15, [r6, #4]
  4ce3fc:	eefd7ae7 	ftosizs	s15, s15
  4ce400:	edcd7a30 	fsts	s15, [sp, #192]
  4ce404:	e5963000 	ldr	r3, [r6]
  4ce408:	ee17aa90 	fmrs	sl, s15
  4ce40c:	e1a0e00f 	mov	lr, pc
  4ce410:	e593f03c 	ldr	pc, [r3, #60]
  4ce414:	e5963000 	ldr	r3, [r6]
  4ce418:	e1a00006 	mov	r0, r6
  4ce41c:	e1a0e00f 	mov	lr, pc
  4ce420:	e593f030 	ldr	pc, [r3, #48]
  4ce424:	ee070a10 	fmsr	s14, r0
  4ce428:	eefd7ac7 	ftosizs	s15, s14
  4ce42c:	e1a00006 	mov	r0, r6
  4ce430:	edcd7a2b 	fsts	s15, [sp, #172]
  4ce434:	e5963000 	ldr	r3, [r6]
  4ce438:	e1a0e00f 	mov	lr, pc
  4ce43c:	e593f034 	ldr	pc, [r3, #52]
  4ce440:	ee070a90 	fmsr	s15, r0
  4ce444:	eefd7ae7 	ftosizs	s15, s15
  4ce448:	e1a00006 	mov	r0, r6
  4ce44c:	edcd7a26 	fsts	s15, [sp, #152]
  4ce450:	e5963000 	ldr	r3, [r6]
  4ce454:	ee177a90 	fmrs	r7, s15
  4ce458:	e1a0e00f 	mov	lr, pc
  4ce45c:	e593f038 	ldr	pc, [r3, #56]
  4ce460:	e59433bc 	ldr	r3, [r4, #956]
  4ce464:	e5931024 	ldr	r1, [r3, #36]
  4ce468:	e3510000 	cmp	r1, #0	; 0x0
  4ce46c:	0a000005 	beq	4ce488 <_ZN17CharacterAnimator15updateAnimationEi+0x3bc>
  4ce470:	e59424b0 	ldr	r2, [r4, #1200]
  4ce474:	ee072a90 	fmsr	s15, r2
  4ce478:	eef87ae7 	fsitos	s15, s15
  4ce47c:	e1a00004 	mov	r0, r4
  4ce480:	ee172a90 	fmrs	r2, s15
  4ce484:	ebfffdae 	bl	4cdb44 <_ZN17CharacterAnimator7animateEPN6glitch5scene10ISceneNodeEf>
  4ce488:	e5940428 	ldr	r0, [r4, #1064]
  4ce48c:	eb045e6e 	bl	5e5e4c <_ZN16AnimationManager16isSynchronizableEi>
  4ce490:	e2508000 	subs	r8, r0, #0	; 0x0
  4ce494:	1a000144 	bne	4ce9ac <_ZN17CharacterAnimator15updateAnimationEi+0x8e0>
  4ce498:	e5940428 	ldr	r0, [r4, #1064]
  4ce49c:	e5941450 	ldr	r1, [r4, #1104]
  4ce4a0:	eb045e59 	bl	5e5e0c <_ZN16AnimationManager16isSynchronizableEii>
  4ce4a4:	e3500000 	cmp	r0, #0	; 0x0
  4ce4a8:	1a00013a 	bne	4ce998 <_ZN17CharacterAnimator15updateAnimationEi+0x8cc>
  4ce4ac:	e59d30c4 	ldr	r3, [sp, #196]
  4ce4b0:	edd37a01 	flds	s15, [r3, #4]
  4ce4b4:	eefd7ae7 	ftosizs	s15, s15
  4ce4b8:	e59dc088 	ldr	ip, [sp, #136]
  4ce4bc:	e59d20b0 	ldr	r2, [sp, #176]
  4ce4c0:	e2471001 	sub	r1, r7, #1	; 0x1
  4ce4c4:	e24cc001 	sub	ip, ip, #1	; 0x1
  4ce4c8:	e59d008c 	ldr	r0, [sp, #140]
  4ce4cc:	e59d70b4 	ldr	r7, [sp, #180]
  4ce4d0:	e2400001 	sub	r0, r0, #1	; 0x1
  4ce4d4:	e59de090 	ldr	lr, [sp, #144]
  4ce4d8:	e24ee001 	sub	lr, lr, #1	; 0x1
  4ce4dc:	edcd7a1d 	fsts	s15, [sp, #116]
  4ce4e0:	ee173a90 	fmrs	r3, s15
  4ce4e4:	e153000c 	cmp	r3, ip
  4ce4e8:	b3a0c000 	movlt	ip, #0	; 0x0
  4ce4ec:	a3a0c001 	movge	ip, #1	; 0x1
  4ce4f0:	e1530002 	cmp	r3, r2
  4ce4f4:	a3a02000 	movge	r2, #0	; 0x0
  4ce4f8:	b3a02001 	movlt	r2, #1	; 0x1
  4ce4fc:	e5cdc0d8 	strb	ip, [sp, #216]
  4ce500:	e5cd20e0 	strb	r2, [sp, #224]
  4ce504:	e59d30c8 	ldr	r3, [sp, #200]
  4ce508:	edd37a01 	flds	s15, [r3, #4]
  4ce50c:	eefd7ae7 	ftosizs	s15, s15
  4ce510:	e5d424b6 	ldrb	r2, [r4, #1206]
  4ce514:	e59dc094 	ldr	ip, [sp, #148]
  4ce518:	e24cc001 	sub	ip, ip, #1	; 0x1
  4ce51c:	ee173a90 	fmrs	r3, s15
  4ce520:	edcd7a1e 	fsts	s15, [sp, #120]
  4ce524:	e1530000 	cmp	r3, r0
  4ce528:	b3a00000 	movlt	r0, #0	; 0x0
  4ce52c:	a3a00001 	movge	r0, #1	; 0x1
  4ce530:	e1530007 	cmp	r3, r7
  4ce534:	a3a03000 	movge	r3, #0	; 0x0
  4ce538:	b3a03001 	movlt	r3, #1	; 0x1
  4ce53c:	e5cd00d9 	strb	r0, [sp, #217]
  4ce540:	e5cd30e1 	strb	r3, [sp, #225]
  4ce544:	e59d30cc 	ldr	r3, [sp, #204]
  4ce548:	edd37a01 	flds	s15, [r3, #4]
  4ce54c:	eefd7ae7 	ftosizs	s15, s15
  4ce550:	e59d00b8 	ldr	r0, [sp, #184]
  4ce554:	ee173a90 	fmrs	r3, s15
  4ce558:	edcd7a1f 	fsts	s15, [sp, #124]
  4ce55c:	e1530000 	cmp	r3, r0
  4ce560:	a3a00000 	movge	r0, #0	; 0x0
  4ce564:	b3a00001 	movlt	r0, #1	; 0x1
  4ce568:	e153000e 	cmp	r3, lr
  4ce56c:	b3a0e000 	movlt	lr, #0	; 0x0
  4ce570:	a3a0e001 	movge	lr, #1	; 0x1
  4ce574:	e5cd00e2 	strb	r0, [sp, #226]
  4ce578:	e5cde0da 	strb	lr, [sp, #218]
  4ce57c:	e59d30d0 	ldr	r3, [sp, #208]
  4ce580:	edd37a01 	flds	s15, [r3, #4]
  4ce584:	eefd7ae7 	ftosizs	s15, s15
  4ce588:	e59d00bc 	ldr	r0, [sp, #188]
  4ce58c:	ee173a90 	fmrs	r3, s15
  4ce590:	edcd7a20 	fsts	s15, [sp, #128]
  4ce594:	e153000c 	cmp	r3, ip
  4ce598:	b3a0c000 	movlt	ip, #0	; 0x0
  4ce59c:	a3a0c001 	movge	ip, #1	; 0x1
  4ce5a0:	e1530000 	cmp	r3, r0
  4ce5a4:	a3a00000 	movge	r0, #0	; 0x0
  4ce5a8:	b3a00001 	movlt	r0, #1	; 0x1
  4ce5ac:	e5cdc0db 	strb	ip, [sp, #219]
  4ce5b0:	e5cd00e3 	strb	r0, [sp, #227]
  4ce5b4:	edd67a01 	flds	s15, [r6, #4]
  4ce5b8:	eefd7ae7 	ftosizs	s15, s15
  4ce5bc:	ee173a90 	fmrs	r3, s15
  4ce5c0:	e1530001 	cmp	r3, r1
  4ce5c4:	b3a01000 	movlt	r1, #0	; 0x0
  4ce5c8:	a3a01001 	movge	r1, #1	; 0x1
  4ce5cc:	e15a0003 	cmp	sl, r3
  4ce5d0:	d3a0a000 	movle	sl, #0	; 0x0
  4ce5d4:	c3a0a001 	movgt	sl, #1	; 0x1
  4ce5d8:	e3520000 	cmp	r2, #0	; 0x0
  4ce5dc:	e5cd10dc 	strb	r1, [sp, #220]
  4ce5e0:	128d10e8 	addne	r1, sp, #232	; 0xe8
  4ce5e4:	e5cda0e4 	strb	sl, [sp, #228]
  4ce5e8:	edcd7a21 	fsts	s15, [sp, #132]
  4ce5ec:	10813008 	addne	r3, r1, r8
  4ce5f0:	1a000009 	bne	4ce61c <_ZN17CharacterAnimator15updateAnimationEi+0x550>
  4ce5f4:	e28de0e8 	add	lr, sp, #232	; 0xe8
  4ce5f8:	e08e3008 	add	r3, lr, r8
  4ce5fc:	e5536008 	ldrb	r6, [r3, #-8]
  4ce600:	e3560000 	cmp	r6, #0	; 0x0
  4ce604:	0a000001 	beq	4ce610 <_ZN17CharacterAnimator15updateAnimationEi+0x544>
  4ce608:	e3a01001 	mov	r1, #1	; 0x1
  4ce60c:	ea000004 	b	4ce624 <_ZN17CharacterAnimator15updateAnimationEi+0x558>
  4ce610:	e5531010 	ldrb	r1, [r3, #-16]
  4ce614:	e3510000 	cmp	r1, #0	; 0x0
  4ce618:	1afffffa 	bne	4ce608 <_ZN17CharacterAnimator15updateAnimationEi+0x53c>
  4ce61c:	e5536008 	ldrb	r6, [r3, #-8]
  4ce620:	e3a01000 	mov	r1, #0	; 0x0
  4ce624:	e5d43439 	ldrb	r3, [r4, #1081]
  4ce628:	e5c41412 	strb	r1, [r4, #1042]
  4ce62c:	e3530000 	cmp	r3, #0	; 0x0
  4ce630:	0a000007 	beq	4ce654 <_ZN17CharacterAnimator15updateAnimationEi+0x588>
  4ce634:	e3520000 	cmp	r2, #0	; 0x0
  4ce638:	13a03000 	movne	r3, #0	; 0x0
  4ce63c:	1a000003 	bne	4ce650 <_ZN17CharacterAnimator15updateAnimationEi+0x584>
  4ce640:	e5dd30e1 	ldrb	r3, [sp, #225]
  4ce644:	e3530000 	cmp	r3, #0	; 0x0
  4ce648:	13a03001 	movne	r3, #1	; 0x1
  4ce64c:	05dd30d9 	ldrbeq	r3, [sp, #217]
  4ce650:	e5c4343a 	strb	r3, [r4, #1082]
  4ce654:	ebfb0971 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4ce658:	eb0220ab 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4ce65c:	e3500000 	cmp	r0, #0	; 0x0
  4ce660:	0a0000a2 	beq	4ce8f0 <_ZN17CharacterAnimator15updateAnimationEi+0x824>
  4ce664:	e5943414 	ldr	r3, [r4, #1044]
  4ce668:	e3530009 	cmp	r3, #9	; 0x9
  4ce66c:	13a02000 	movne	r2, #0	; 0x0
  4ce670:	03a02001 	moveq	r2, #1	; 0x1
  4ce674:	e3530009 	cmp	r3, #9	; 0x9
  4ce678:	13530007 	cmpne	r3, #7	; 0x7
  4ce67c:	1a000011 	bne	4ce6c8 <_ZN17CharacterAnimator15updateAnimationEi+0x5fc>
  4ce680:	e59433c4 	ldr	r3, [r4, #964]
  4ce684:	e3530000 	cmp	r3, #0	; 0x0
  4ce688:	0a00000e 	beq	4ce6c8 <_ZN17CharacterAnimator15updateAnimationEi+0x5fc>
  4ce68c:	e3520000 	cmp	r2, #0	; 0x0
  4ce690:	1a0000d3 	bne	4ce9e4 <_ZN17CharacterAnimator15updateAnimationEi+0x918>
  4ce694:	e59433bc 	ldr	r3, [r4, #956]
  4ce698:	e2267001 	eor	r7, r6, #1	; 0x1
  4ce69c:	e1a00003 	mov	r0, r3
  4ce6a0:	e5933000 	ldr	r3, [r3]
  4ce6a4:	e1a0e00f 	mov	lr, pc
  4ce6a8:	e593f144 	ldr	pc, [r3, #324]
  4ce6ac:	e1a01007 	mov	r1, r7
  4ce6b0:	e3a02001 	mov	r2, #1	; 0x1
  4ce6b4:	e3500000 	cmp	r0, #0	; 0x0
  4ce6b8:	e1a00004 	mov	r0, r4
  4ce6bc:	13a03004 	movne	r3, #4	; 0x4
  4ce6c0:	03a03002 	moveq	r3, #2	; 0x2
  4ce6c4:	ebfffd38 	bl	4cdbac <_ZN17CharacterAnimator12updateMotionEbbi>
  4ce6c8:	e59433bc 	ldr	r3, [r4, #956]
  4ce6cc:	e5d3365c 	ldrb	r3, [r3, #1628]
  4ce6d0:	e3530000 	cmp	r3, #0	; 0x0
  4ce6d4:	0a00000d 	beq	4ce710 <_ZN17CharacterAnimator15updateAnimationEi+0x644>
  4ce6d8:	e5943414 	ldr	r3, [r4, #1044]
  4ce6dc:	e3530006 	cmp	r3, #6	; 0x6
  4ce6e0:	13a01000 	movne	r1, #0	; 0x0
  4ce6e4:	03a01001 	moveq	r1, #1	; 0x1
  4ce6e8:	e3530006 	cmp	r3, #6	; 0x6
  4ce6ec:	13530008 	cmpne	r3, #8	; 0x8
  4ce6f0:	1a000006 	bne	4ce710 <_ZN17CharacterAnimator15updateAnimationEi+0x644>
  4ce6f4:	e59433c4 	ldr	r3, [r4, #964]
  4ce6f8:	e3530000 	cmp	r3, #0	; 0x0
  4ce6fc:	0a000003 	beq	4ce710 <_ZN17CharacterAnimator15updateAnimationEi+0x644>
  4ce700:	e1a00004 	mov	r0, r4
  4ce704:	e1a02001 	mov	r2, r1
  4ce708:	e3a03007 	mov	r3, #7	; 0x7
  4ce70c:	ebfffd26 	bl	4cdbac <_ZN17CharacterAnimator12updateMotionEbbi>
  4ce710:	e3560000 	cmp	r6, #0	; 0x0
  4ce714:	1a000006 	bne	4ce734 <_ZN17CharacterAnimator15updateAnimationEi+0x668>
  4ce718:	e5943414 	ldr	r3, [r4, #1044]
  4ce71c:	e3530008 	cmp	r3, #8	; 0x8
  4ce720:	0a000003 	beq	4ce734 <_ZN17CharacterAnimator15updateAnimationEi+0x668>
  4ce724:	e59414e0 	ldr	r1, [r4, #1248]
  4ce728:	e1a00004 	mov	r0, r4
  4ce72c:	e0851001 	add	r1, r5, r1
  4ce730:	eb0000b2 	bl	4cea00 <_ZN17CharacterAnimator23updateCharacterPositionEi>
  4ce734:	e5d43439 	ldrb	r3, [r4, #1081]
  4ce738:	eddf7aaf 	flds	s15, [pc, #700]
  4ce73c:	ee172a90 	fmrs	r2, s15
  4ce740:	e58424dc 	str	r2, [r4, #1244]
  4ce744:	e3530000 	cmp	r3, #0	; 0x0
  4ce748:	e3a03000 	mov	r3, #0	; 0x0
  4ce74c:	e58434e0 	str	r3, [r4, #1248]
  4ce750:	0a00001b 	beq	4ce7c4 <_ZN17CharacterAnimator15updateAnimationEi+0x6f8>
  4ce754:	e5d4343a 	ldrb	r3, [r4, #1082]
  4ce758:	e3530000 	cmp	r3, #0	; 0x0
  4ce75c:	0a000018 	beq	4ce7c4 <_ZN17CharacterAnimator15updateAnimationEi+0x6f8>
  4ce760:	e594c454 	ldr	ip, [r4, #1108]
  4ce764:	e35c0000 	cmp	ip, #0	; 0x0
  4ce768:	0a000015 	beq	4ce7c4 <_ZN17CharacterAnimator15updateAnimationEi+0x6f8>
  4ce76c:	e284ee43 	add	lr, r4, #1072	; 0x430
  4ce770:	e28d604c 	add	r6, sp, #76	; 0x4c
  4ce774:	e28ee008 	add	lr, lr, #8	; 0x8
  4ce778:	e59483bc 	ldr	r8, [r4, #956]
  4ce77c:	e1a0a006 	mov	sl, r6
  4ce780:	e28d7058 	add	r7, sp, #88	; 0x58
  4ce784:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4ce788:	e8a6000f 	stmia	r6!, {r0, r1, r2, r3}
  4ce78c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4ce790:	e8a6000f 	stmia	r6!, {r0, r1, r2, r3}
  4ce794:	e89e0003 	ldm	lr, {r0, r1}
  4ce798:	e1a0e00d 	mov	lr, sp
  4ce79c:	e4860004 	str	r0, [r6], #4
  4ce7a0:	e5c61000 	strb	r1, [r6]
  4ce7a4:	e8b7000f 	ldm	r7!, {r0, r1, r2, r3}
  4ce7a8:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  4ce7ac:	e8970007 	ldm	r7, {r0, r1, r2}
  4ce7b0:	e88e0007 	stm	lr, {r0, r1, r2}
  4ce7b4:	e1a00008 	mov	r0, r8
  4ce7b8:	e89a000e 	ldm	sl, {r1, r2, r3}
  4ce7bc:	e12fff3c 	blx	ip
  4ce7c0:	e5c40439 	strb	r0, [r4, #1081]
  4ce7c4:	e5d43412 	ldrb	r3, [r4, #1042]
  4ce7c8:	e3530000 	cmp	r3, #0	; 0x0
  4ce7cc:	0a000023 	beq	4ce860 <_ZN17CharacterAnimator15updateAnimationEi+0x794>
  4ce7d0:	e5943414 	ldr	r3, [r4, #1044]
  4ce7d4:	e3530008 	cmp	r3, #8	; 0x8
  4ce7d8:	1a000007 	bne	4ce7fc <_ZN17CharacterAnimator15updateAnimationEi+0x730>
  4ce7dc:	e1a01005 	mov	r1, r5
  4ce7e0:	e1a00004 	mov	r0, r4
  4ce7e4:	eb000085 	bl	4cea00 <_ZN17CharacterAnimator23updateCharacterPositionEi>
  4ce7e8:	e3a01000 	mov	r1, #0	; 0x0
  4ce7ec:	e1a00004 	mov	r0, r4
  4ce7f0:	e3a03004 	mov	r3, #4	; 0x4
  4ce7f4:	e1a02001 	mov	r2, r1
  4ce7f8:	ebfffceb 	bl	4cdbac <_ZN17CharacterAnimator12updateMotionEbbi>
  4ce7fc:	e594c42c 	ldr	ip, [r4, #1068]
  4ce800:	e35c0000 	cmp	ip, #0	; 0x0
  4ce804:	0a000015 	beq	4ce860 <_ZN17CharacterAnimator15updateAnimationEi+0x794>
  4ce808:	e2845e41 	add	r5, r4, #1040	; 0x410
  4ce80c:	e28de024 	add	lr, sp, #36	; 0x24
  4ce810:	e59473bc 	ldr	r7, [r4, #956]
  4ce814:	e1a0800e 	mov	r8, lr
  4ce818:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  4ce81c:	e28d6030 	add	r6, sp, #48	; 0x30
  4ce820:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  4ce824:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  4ce828:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  4ce82c:	e8950003 	ldm	r5, {r0, r1}
  4ce830:	e48e0004 	str	r0, [lr], #4
  4ce834:	e5ce1000 	strb	r1, [lr]
  4ce838:	e1a0e00d 	mov	lr, sp
  4ce83c:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  4ce840:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  4ce844:	e8960007 	ldm	r6, {r0, r1, r2}
  4ce848:	e88e0007 	stm	lr, {r0, r1, r2}
  4ce84c:	e1a00007 	mov	r0, r7
  4ce850:	e898000e 	ldm	r8, {r1, r2, r3}
  4ce854:	e12fff3c 	blx	ip
  4ce858:	e2200001 	eor	r0, r0, #1	; 0x1
  4ce85c:	e5c40412 	strb	r0, [r4, #1042]
  4ce860:	e5d43410 	ldrb	r3, [r4, #1040]
  4ce864:	e3530000 	cmp	r3, #0	; 0x0
  4ce868:	05d40412 	ldrbeq	r0, [r4, #1042]
  4ce86c:	0a000000 	beq	4ce874 <_ZN17CharacterAnimator15updateAnimationEi+0x7a8>
  4ce870:	e3a00000 	mov	r0, #0	; 0x0
  4ce874:	e28dd0e8 	add	sp, sp, #232	; 0xe8
  4ce878:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ce87c:	ee071a10 	fmsr	s14, r1
  4ce880:	eef86ac7 	fsitos	s13, s14
  4ce884:	e2841e4d 	add	r1, r4, #1232	; 0x4d0
  4ce888:	e2842e4b 	add	r2, r4, #1200	; 0x4b0
  4ce88c:	e281100c 	add	r1, r1, #12	; 0xc
  4ce890:	e2822008 	add	r2, r2, #8	; 0x8
  4ce894:	edd17a00 	flds	s15, [r1]
  4ce898:	ed927a00 	flds	s14, [r2]
  4ce89c:	e59434e0 	ldr	r3, [r4, #1248]
  4ce8a0:	e0835005 	add	r5, r3, r5
  4ce8a4:	e58454e0 	str	r5, [r4, #1248]
  4ce8a8:	ee467a87 	fmacs	s15, s13, s14
  4ce8ac:	ee173a90 	fmrs	r3, s15
  4ce8b0:	e58434dc 	str	r3, [r4, #1244]
  4ce8b4:	eaffffee 	b	4ce874 <_ZN17CharacterAnimator15updateAnimationEi+0x7a8>
  4ce8b8:	e5d434b7 	ldrb	r3, [r4, #1207]
  4ce8bc:	e3530000 	cmp	r3, #0	; 0x0
  4ce8c0:	0afffe18 	beq	4ce128 <_ZN17CharacterAnimator15updateAnimationEi+0x5c>
  4ce8c4:	e5c404b7 	strb	r0, [r4, #1207]
  4ce8c8:	e59403bc 	ldr	r0, [r4, #956]
  4ce8cc:	eb025559 	bl	563e38 <_ZN9Character24onAnimationTransitionEndEPS_>
  4ce8d0:	eafffe14 	b	4ce128 <_ZN17CharacterAnimator15updateAnimationEi+0x5c>
  4ce8d4:	e5943414 	ldr	r3, [r4, #1044]
  4ce8d8:	e3530008 	cmp	r3, #8	; 0x8
  4ce8dc:	0afffe1e 	beq	4ce15c <_ZN17CharacterAnimator15updateAnimationEi+0x90>
  4ce8e0:	e3530009 	cmp	r3, #9	; 0x9
  4ce8e4:	13a02002 	movne	r2, #2	; 0x2
  4ce8e8:	1afffe1c 	bne	4ce160 <_ZN17CharacterAnimator15updateAnimationEi+0x94>
  4ce8ec:	eafffe1a 	b	4ce15c <_ZN17CharacterAnimator15updateAnimationEi+0x90>
  4ce8f0:	ebff5459 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  4ce8f4:	e594041c 	ldr	r0, [r4, #1052]
  4ce8f8:	eb045e2f 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  4ce8fc:	e5903014 	ldr	r3, [r0, #20]
  4ce900:	e1a0a000 	mov	sl, r0
  4ce904:	e3730001 	cmn	r3, #1	; 0x1
  4ce908:	0a00000d 	beq	4ce944 <_ZN17CharacterAnimator15updateAnimationEi+0x878>
  4ce90c:	e28d10e8 	add	r1, sp, #232	; 0xe8
  4ce910:	e0813108 	add	r3, r1, r8, lsl #2
  4ce914:	e513204c 	ldr	r2, [r3, #-76]
  4ce918:	e5139038 	ldr	r9, [r3, #-56]
  4ce91c:	e5138074 	ldr	r8, [r3, #-116]
  4ce920:	e0629009 	rsb	r9, r2, r9
  4ce924:	e0628008 	rsb	r8, r2, r8
  4ce928:	ebff82e5 	bl	4af4c4 <_ZN19CharacterSFXManager11getInstanceEv>
  4ce92c:	e59a2014 	ldr	r2, [sl, #20]
  4ce930:	e1a03009 	mov	r3, r9
  4ce934:	e59413bc 	ldr	r1, [r4, #956]
  4ce938:	e58d8000 	str	r8, [sp]
  4ce93c:	e58d6004 	str	r6, [sp, #4]
  4ce940:	eb01bb22 	bl	53d5d0 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib>
  4ce944:	e5943444 	ldr	r3, [r4, #1092]
  4ce948:	e3530000 	cmp	r3, #0	; 0x0
  4ce94c:	baffff44 	blt	4ce664 <_ZN17CharacterAnimator15updateAnimationEi+0x598>
  4ce950:	ebff5441 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  4ce954:	e5940444 	ldr	r0, [r4, #1092]
  4ce958:	eb045e17 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  4ce95c:	e5903014 	ldr	r3, [r0, #20]
  4ce960:	e1a0a000 	mov	sl, r0
  4ce964:	e3730001 	cmn	r3, #1	; 0x1
  4ce968:	0affff3d 	beq	4ce664 <_ZN17CharacterAnimator15updateAnimationEi+0x598>
  4ce96c:	e59d90a0 	ldr	r9, [sp, #160]
  4ce970:	e59d8078 	ldr	r8, [sp, #120]
  4ce974:	ebff82d2 	bl	4af4c4 <_ZN19CharacterSFXManager11getInstanceEv>
  4ce978:	e5ddc0e1 	ldrb	ip, [sp, #225]
  4ce97c:	e0693007 	rsb	r3, r9, r7
  4ce980:	e59a2014 	ldr	r2, [sl, #20]
  4ce984:	e0698008 	rsb	r8, r9, r8
  4ce988:	e59413bc 	ldr	r1, [r4, #956]
  4ce98c:	e88d1100 	stm	sp, {r8, ip}
  4ce990:	eb01bb0e 	bl	53d5d0 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib>
  4ce994:	eaffff32 	b	4ce664 <_ZN17CharacterAnimator15updateAnimationEi+0x598>
  4ce998:	e59403e0 	ldr	r0, [r4, #992]
  4ce99c:	e1a01008 	mov	r1, r8
  4ce9a0:	e3a02001 	mov	r2, #1	; 0x1
  4ce9a4:	ebfff5e0 	bl	4cc12c <_ZN12AnimatorTree20synchronizeAnimatorsEii>
  4ce9a8:	eafffebf 	b	4ce4ac <_ZN17CharacterAnimator15updateAnimationEi+0x3e0>
  4ce9ac:	e59403e0 	ldr	r0, [r4, #992]
  4ce9b0:	e3a01000 	mov	r1, #0	; 0x0
  4ce9b4:	ebfff24b 	bl	4cb2e8 <_ZN12AnimatorTree21getAnimatorClipWeightEi>
  4ce9b8:	ee070a10 	fmsr	s14, r0
  4ce9bc:	eeb57ac0 	fcmpezs	s14
  4ce9c0:	eef1fa10 	fmstat
  4ce9c4:	d3a08004 	movle	r8, #4	; 0x4
  4ce9c8:	dafffeb2 	ble	4ce498 <_ZN17CharacterAnimator15updateAnimationEi+0x3cc>
  4ce9cc:	e3a01000 	mov	r1, #0	; 0x0
  4ce9d0:	e59403e0 	ldr	r0, [r4, #992]
  4ce9d4:	e3a02004 	mov	r2, #4	; 0x4
  4ce9d8:	e1a08001 	mov	r8, r1
  4ce9dc:	ebfff5d2 	bl	4cc12c <_ZN12AnimatorTree20synchronizeAnimatorsEii>
  4ce9e0:	eafffeac 	b	4ce498 <_ZN17CharacterAnimator15updateAnimationEi+0x3cc>
  4ce9e4:	e1a00004 	mov	r0, r4
  4ce9e8:	e2261001 	eor	r1, r6, #1	; 0x1
  4ce9ec:	e3a02001 	mov	r2, #1	; 0x1
  4ce9f0:	e3a03004 	mov	r3, #4	; 0x4
  4ce9f4:	ebfffc6c 	bl	4cdbac <_ZN17CharacterAnimator12updateMotionEbbi>
  4ce9f8:	eaffff32 	b	4ce6c8 <_ZN17CharacterAnimator15updateAnimationEi+0x5fc>
  4ce9fc:	00000000 	.word	0x00000000
