/* _ZN9HudScreen9singleTapEv
 * HudScreen::singleTap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1493
 * Address: 0x0043936c  Size: 0x2cc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1493
 * Status: analysis listing
 */

0043936c <_ZN9HudScreen9singleTapEv>:
  43936c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  439370:	e24dd00c 	sub	sp, sp, #12	; 0xc
  439374:	e1a07000 	mov	r7, r0
  439378:	eb032089 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43937c:	e59f4288 	ldr	r4, [pc, #648]	; 43960c <_ZN9HudScreen9singleTapEv+0x2a0>
  439380:	e08f4004 	add	r4, pc, r4
  439384:	e590301c 	ldr	r3, [r0, #28]
  439388:	e3530000 	cmp	r3, #0	; 0x0
  43938c:	0a000008 	beq	4393b4 <_ZN9HudScreen9singleTapEv+0x48>
  439390:	e59f5278 	ldr	r5, [pc, #632]	; 439610 <_ZN9HudScreen9singleTapEv+0x2a4>
  439394:	e7946005 	ldr	r6, [r4, r5]
  439398:	e5963000 	ldr	r3, [r6]
  43939c:	e1a00003 	mov	r0, r3
  4393a0:	e5933000 	ldr	r3, [r3]
  4393a4:	e1a0e00f 	mov	lr, pc
  4393a8:	e593f184 	ldr	pc, [r3, #388]
  4393ac:	e3500000 	cmp	r0, #0	; 0x0
  4393b0:	0a000001 	beq	4393bc <_ZN9HudScreen9singleTapEv+0x50>
  4393b4:	e28dd00c 	add	sp, sp, #12	; 0xc
  4393b8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4393bc:	eb032078 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4393c0:	e590301c 	ldr	r3, [r0, #28]
  4393c4:	e1a00003 	mov	r0, r3
  4393c8:	e5933000 	ldr	r3, [r3]
  4393cc:	e1a0e00f 	mov	lr, pc
  4393d0:	e593f008 	ldr	pc, [r3, #8]
  4393d4:	e2871074 	add	r1, r7, #116	; 0x74
  4393d8:	e1a02000 	mov	r2, r0
  4393dc:	e1a00007 	mov	r0, r7
  4393e0:	ebfffb92 	bl	438230 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE>
  4393e4:	e2508000 	subs	r8, r0, #0	; 0x0
  4393e8:	0a000050 	beq	439530 <_ZN9HudScreen9singleTapEv+0x1c4>
  4393ec:	e5963000 	ldr	r3, [r6]
  4393f0:	e5d329b4 	ldrb	r2, [r3, #2484]
  4393f4:	e3520000 	cmp	r2, #0	; 0x0
  4393f8:	0a000002 	beq	439408 <_ZN9HudScreen9singleTapEv+0x9c>
  4393fc:	e5932960 	ldr	r2, [r3, #2400]
  439400:	e1580002 	cmp	r8, r2
  439404:	0a00004d 	beq	439540 <_ZN9HudScreen9singleTapEv+0x1d4>
  439408:	e59f7204 	ldr	r7, [pc, #516]	; 439614 <_ZN9HudScreen9singleTapEv+0x2a8>
  43940c:	e7942007 	ldr	r2, [r4, r7]
  439410:	e5922000 	ldr	r2, [r2]
  439414:	e3520000 	cmp	r2, #0	; 0x0
  439418:	0a000005 	beq	439434 <_ZN9HudScreen9singleTapEv+0xc8>
  43941c:	e5923000 	ldr	r3, [r2]
  439420:	e1a00002 	mov	r0, r2
  439424:	e1a0e00f 	mov	lr, pc
  439428:	e593f004 	ldr	pc, [r3, #4]
  43942c:	e7943005 	ldr	r3, [r4, r5]
  439430:	e5933000 	ldr	r3, [r3]
  439434:	e7946007 	ldr	r6, [r4, r7]
  439438:	e1a00003 	mov	r0, r3
  43943c:	e1a01008 	mov	r1, r8
  439440:	e3a03000 	mov	r3, #0	; 0x0
  439444:	e3a02001 	mov	r2, #1	; 0x1
  439448:	e3a08002 	mov	r8, #2	; 0x2
  43944c:	e5863000 	str	r3, [r6]
  439450:	e3a09000 	mov	r9, #0	; 0x0
  439454:	eb01d9d5 	bl	4afbb0 <_ZN6Player10lockTargetEP11LevelObjectb>
  439458:	e7943005 	ldr	r3, [r4, r5]
  43945c:	e5933000 	ldr	r3, [r3]
  439460:	e5937960 	ldr	r7, [r3, #2400]
  439464:	e597104c 	ldr	r1, [r7, #76]
  439468:	e1c1a1d8 	ldrd	sl, [r1, #24]
  43946c:	e00a2008 	and	r2, sl, r8
  439470:	e00b3009 	and	r3, fp, r9
  439474:	e1920003 	orrs	r0, r2, r3
  439478:	1a000045 	bne	439594 <_ZN9HudScreen9singleTapEv+0x228>
  43947c:	e5d13020 	ldrb	r3, [r1, #32]
  439480:	e3530000 	cmp	r3, #0	; 0x0
  439484:	1a000051 	bne	4395d0 <_ZN9HudScreen9singleTapEv+0x264>
  439488:	e59f3188 	ldr	r3, [pc, #392]	; 439618 <_ZN9HudScreen9singleTapEv+0x2ac>
  43948c:	e7943003 	ldr	r3, [r4, r3]
  439490:	e5d33000 	ldrb	r3, [r3]
  439494:	e3530000 	cmp	r3, #0	; 0x0
  439498:	0affffc5 	beq	4393b4 <_ZN9HudScreen9singleTapEv+0x48>
  43949c:	e7943005 	ldr	r3, [r4, r5]
  4394a0:	e5933000 	ldr	r3, [r3]
  4394a4:	e5932884 	ldr	r2, [r3, #2180]
  4394a8:	e3520000 	cmp	r2, #0	; 0x0
  4394ac:	0a000007 	beq	4394d0 <_ZN9HudScreen9singleTapEv+0x164>
  4394b0:	e30028b8 	movw	r2, #2232	; 0x8b8
  4394b4:	e3a00c01 	mov	r0, #256	; 0x100
  4394b8:	e3a01000 	mov	r1, #0	; 0x0
  4394bc:	e18360d2 	ldrd	r6, [r3, r2]
  4394c0:	e0062000 	and	r2, r6, r0
  4394c4:	e0073001 	and	r3, r7, r1
  4394c8:	e3520c01 	cmp	r2, #256	; 0x100
  4394cc:	0a00002d 	beq	439588 <_ZN9HudScreen9singleTapEv+0x21c>
  4394d0:	eb032033 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4394d4:	e3a03001 	mov	r3, #1	; 0x1
  4394d8:	e5c03000 	strb	r3, [r0]
  4394dc:	eb032030 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4394e0:	e7943005 	ldr	r3, [r4, r5]
  4394e4:	e5935000 	ldr	r5, [r3]
  4394e8:	e59f312c 	ldr	r3, [pc, #300]	; 43961c <_ZN9HudScreen9singleTapEv+0x2b0>
  4394ec:	e7943003 	ldr	r3, [r4, r3]
  4394f0:	e5934000 	ldr	r4, [r3]
  4394f4:	e5953000 	ldr	r3, [r5]
  4394f8:	e1a06000 	mov	r6, r0
  4394fc:	e1a00005 	mov	r0, r5
  439500:	e1a0e00f 	mov	lr, pc
  439504:	e593f144 	ldr	pc, [r3, #324]
  439508:	e3a01000 	mov	r1, #0	; 0x0
  43950c:	e1a02005 	mov	r2, r5
  439510:	e1a03004 	mov	r3, r4
  439514:	e1500001 	cmp	r0, r1
  439518:	e1a00006 	mov	r0, r6
  43951c:	13a0c004 	movne	ip, #4	; 0x4
  439520:	01a0c001 	moveq	ip, r1
  439524:	e58dc000 	str	ip, [sp]
  439528:	eb032364 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  43952c:	eaffffa0 	b	4393b4 <_ZN9HudScreen9singleTapEv+0x48>
  439530:	e5963000 	ldr	r3, [r6]
  439534:	e5932960 	ldr	r2, [r3, #2400]
  439538:	e3520000 	cmp	r2, #0	; 0x0
  43953c:	0affff9c 	beq	4393b4 <_ZN9HudScreen9singleTapEv+0x48>
  439540:	e59f70cc 	ldr	r7, [pc, #204]	; 439614 <_ZN9HudScreen9singleTapEv+0x2a8>
  439544:	e7942007 	ldr	r2, [r4, r7]
  439548:	e5922000 	ldr	r2, [r2]
  43954c:	e3520000 	cmp	r2, #0	; 0x0
  439550:	0a000004 	beq	439568 <_ZN9HudScreen9singleTapEv+0x1fc>
  439554:	e5923000 	ldr	r3, [r2]
  439558:	e1a00002 	mov	r0, r2
  43955c:	e1a0e00f 	mov	lr, pc
  439560:	e593f004 	ldr	pc, [r3, #4]
  439564:	e5963000 	ldr	r3, [r6]
  439568:	e7942007 	ldr	r2, [r4, r7]
  43956c:	e1a00003 	mov	r0, r3
  439570:	e3a01000 	mov	r1, #0	; 0x0
  439574:	e5821000 	str	r1, [r2]
  439578:	e5933000 	ldr	r3, [r3]
  43957c:	e1a0e00f 	mov	lr, pc
  439580:	e593f158 	ldr	pc, [r3, #344]
  439584:	eaffff8a 	b	4393b4 <_ZN9HudScreen9singleTapEv+0x48>
  439588:	e3530000 	cmp	r3, #0	; 0x0
  43958c:	0affff88 	beq	4393b4 <_ZN9HudScreen9singleTapEv+0x48>
  439590:	eaffffce 	b	4394d0 <_ZN9HudScreen9singleTapEv+0x164>
  439594:	e59f1084 	ldr	r1, [pc, #132]	; 439620 <_ZN9HudScreen9singleTapEv+0x2b4>
  439598:	e3a02f6d 	mov	r2, #436	; 0x1b4
  43959c:	e3a03001 	mov	r3, #1	; 0x1
  4395a0:	e3a00e1e 	mov	r0, #480	; 0x1e0
  4395a4:	e08f1001 	add	r1, pc, r1
  4395a8:	ebfd4b3f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4395ac:	e59f2070 	ldr	r2, [pc, #112]	; 439624 <_ZN9HudScreen9singleTapEv+0x2b8>
  4395b0:	e59f3070 	ldr	r3, [pc, #112]	; 439628 <_ZN9HudScreen9singleTapEv+0x2bc>
  4395b4:	e1a01007 	mov	r1, r7
  4395b8:	e08f2002 	add	r2, pc, r2
  4395bc:	e08f3003 	add	r3, pc, r3
  4395c0:	e1a08000 	mov	r8, r0
  4395c4:	eb053e51 	bl	588f10 <_ZN12CharacterTabC1EP9CharacterPKcS3_>
  4395c8:	e5868000 	str	r8, [r6]
  4395cc:	eaffffad 	b	439488 <_ZN9HudScreen9singleTapEv+0x11c>
  4395d0:	e59f1054 	ldr	r1, [pc, #84]	; 43962c <_ZN9HudScreen9singleTapEv+0x2c0>
  4395d4:	e30021b9 	movw	r2, #441	; 0x1b9
  4395d8:	e3a03001 	mov	r3, #1	; 0x1
  4395dc:	e3a00080 	mov	r0, #128	; 0x80
  4395e0:	e08f1001 	add	r1, pc, r1
  4395e4:	ebfd4b30 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4395e8:	e59f2040 	ldr	r2, [pc, #64]	; 439630 <_ZN9HudScreen9singleTapEv+0x2c4>
  4395ec:	e59f3040 	ldr	r3, [pc, #64]	; 439634 <_ZN9HudScreen9singleTapEv+0x2c8>
  4395f0:	e1a01007 	mov	r1, r7
  4395f4:	e08f2002 	add	r2, pc, r2
  4395f8:	e08f3003 	add	r3, pc, r3
  4395fc:	e1a08000 	mov	r8, r0
  439600:	eb07cb9c 	bl	62c478 <_ZN10VehicleTabC1EP7VehiclePKcS3_>
  439604:	e5868000 	str	r8, [r6]
  439608:	eaffff9e 	b	439488 <_ZN9HudScreen9singleTapEv+0x11c>
  43960c:	00a4c124 	.word	0x00a4c124
  439610:	00003748 	.word	0x00003748
  439614:	000030fc 	.word	0x000030fc
  439618:	000030a0 	.word	0x000030a0
  43961c:	00002754 	.word	0x00002754
  439620:	008fd104 	.word	0x008fd104
  439624:	0099ac80 	.word	0x0099ac80
  439628:	008fd13c 	.word	0x008fd13c
  43962c:	008fd0c8 	.word	0x008fd0c8
  439630:	0099ac44 	.word	0x0099ac44
  439634:	008fd100 	.word	0x008fd100
