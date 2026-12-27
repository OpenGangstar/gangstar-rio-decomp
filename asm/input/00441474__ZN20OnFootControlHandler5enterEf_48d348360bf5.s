/* _ZN20OnFootControlHandler5enterEf
 * OnFootControlHandler::enter(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 400
 * Address: 0x00441474  Size: 0x154
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 400
 * Status: analysis listing
 */

00441474 <_ZN20OnFootControlHandler5enterEf>:
  441474:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  441478:	e24dd00c 	sub	sp, sp, #12	; 0xc
  44147c:	e1a06001 	mov	r6, r1
  441480:	e1a05000 	mov	r5, r0
  441484:	e59f4120 	ldr	r4, [pc, #288]	; 4415ac <_ZN20OnFootControlHandler5enterEf+0x138>
  441488:	eb030045 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  44148c:	e3a01000 	mov	r1, #0	; 0x0
  441490:	eb030388 	bl	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  441494:	e59f2114 	ldr	r2, [pc, #276]	; 4415b0 <_ZN20OnFootControlHandler5enterEf+0x13c>
  441498:	e08f4004 	add	r4, pc, r4
  44149c:	e3073af4 	movw	r3, #31476	; 0x7af4
  4414a0:	e3403001 	movt	r3, #1	; 0x1
  4414a4:	e7942002 	ldr	r2, [r4, r2]
  4414a8:	e5922000 	ldr	r2, [r2]
  4414ac:	e7923003 	ldr	r3, [r2, r3]
  4414b0:	e5d33022 	ldrb	r3, [r3, #34]
  4414b4:	e3530000 	cmp	r3, #0	; 0x0
  4414b8:	1a00002c 	bne	441570 <_ZN20OnFootControlHandler5enterEf+0xfc>
  4414bc:	e5953004 	ldr	r3, [r5, #4]
  4414c0:	e1a00003 	mov	r0, r3
  4414c4:	e5933000 	ldr	r3, [r3]
  4414c8:	e1a0e00f 	mov	lr, pc
  4414cc:	e593f068 	ldr	pc, [r3, #104]
  4414d0:	e2501000 	subs	r1, r0, #0	; 0x0
  4414d4:	0a00001a 	beq	441544 <_ZN20OnFootControlHandler5enterEf+0xd0>
  4414d8:	e59f30d4 	ldr	r3, [pc, #212]	; 4415b4 <_ZN20OnFootControlHandler5enterEf+0x140>
  4414dc:	e7946003 	ldr	r6, [r4, r3]
  4414e0:	e5963000 	ldr	r3, [r6]
  4414e4:	e3130001 	tst	r3, #1	; 0x1
  4414e8:	0a000004 	beq	441500 <_ZN20OnFootControlHandler5enterEf+0x8c>
  4414ec:	e59f50c4 	ldr	r5, [pc, #196]	; 4415b8 <_ZN20OnFootControlHandler5enterEf+0x144>
  4414f0:	e7940005 	ldr	r0, [r4, r5]
  4414f4:	e28dd00c 	add	sp, sp, #12	; 0xc
  4414f8:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  4414fc:	eaff8358 	b	422264 <_ZN11CHudManager7walkingEv>
  441500:	e1a00006 	mov	r0, r6
  441504:	ebfcbe6b 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  441508:	e3500000 	cmp	r0, #0	; 0x0
  44150c:	0afffff6 	beq	4414ec <_ZN20OnFootControlHandler5enterEf+0x78>
  441510:	e59f50a0 	ldr	r5, [pc, #160]	; 4415b8 <_ZN20OnFootControlHandler5enterEf+0x144>
  441514:	e7947005 	ldr	r7, [r4, r5]
  441518:	e1a00007 	mov	r0, r7
  44151c:	ebff7b75 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  441520:	e1a00006 	mov	r0, r6
  441524:	ebfcbf11 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  441528:	e59f308c 	ldr	r3, [pc, #140]	; 4415bc <_ZN20OnFootControlHandler5enterEf+0x148>
  44152c:	e1a00007 	mov	r0, r7
  441530:	e7941003 	ldr	r1, [r4, r3]
  441534:	e59f3084 	ldr	r3, [pc, #132]	; 4415c0 <_ZN20OnFootControlHandler5enterEf+0x14c>
  441538:	e7942003 	ldr	r2, [r4, r3]
  44153c:	ebfcbd37 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  441540:	eaffffea 	b	4414f0 <_ZN20OnFootControlHandler5enterEf+0x7c>
  441544:	e5953004 	ldr	r3, [r5, #4]
  441548:	e1a00003 	mov	r0, r3
  44154c:	e5933000 	ldr	r3, [r3]
  441550:	e1a0e00f 	mov	lr, pc
  441554:	e593f0e0 	ldr	pc, [r3, #224]
  441558:	e59f3054 	ldr	r3, [pc, #84]	; 4415b4 <_ZN20OnFootControlHandler5enterEf+0x140>
  44155c:	e7946003 	ldr	r6, [r4, r3]
  441560:	e5963000 	ldr	r3, [r6]
  441564:	e3130001 	tst	r3, #1	; 0x1
  441568:	1affffdf 	bne	4414ec <_ZN20OnFootControlHandler5enterEf+0x78>
  44156c:	eaffffe3 	b	441500 <_ZN20OnFootControlHandler5enterEf+0x8c>
  441570:	eb03000b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  441574:	e3a02000 	mov	r2, #0	; 0x0
  441578:	e1a01002 	mov	r1, r2
  44157c:	e58d2000 	str	r2, [sp]
  441580:	e59f203c 	ldr	r2, [pc, #60]	; 4415c4 <_ZN20OnFootControlHandler5enterEf+0x150>
  441584:	e1a03006 	mov	r3, r6
  441588:	e7942002 	ldr	r2, [r4, r2]
  44158c:	e5922000 	ldr	r2, [r2]
  441590:	eb03034a 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  441594:	e59f3018 	ldr	r3, [pc, #24]	; 4415b4 <_ZN20OnFootControlHandler5enterEf+0x140>
  441598:	e7946003 	ldr	r6, [r4, r3]
  44159c:	e5963000 	ldr	r3, [r6]
  4415a0:	e3130001 	tst	r3, #1	; 0x1
  4415a4:	1affffd0 	bne	4414ec <_ZN20OnFootControlHandler5enterEf+0x78>
  4415a8:	eaffffd4 	b	441500 <_ZN20OnFootControlHandler5enterEf+0x8c>
  4415ac:	00a4400c 	.word	0x00a4400c
  4415b0:	000047e0 	.word	0x000047e0
  4415b4:	00002200 	.word	0x00002200
  4415b8:	00002558 	.word	0x00002558
  4415bc:	00002714 	.word	0x00002714
  4415c0:	00001838 	.word	0x00001838
  4415c4:	00003748 	.word	0x00003748
