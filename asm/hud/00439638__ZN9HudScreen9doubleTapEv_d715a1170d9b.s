/* _ZN9HudScreen9doubleTapEv
 * HudScreen::doubleTap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27437
 * Address: 0x00439638  Size: 0x1d0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27437
 * Status: analysis listing
 */

00439638 <_ZN9HudScreen9doubleTapEv>:
  439638:	e92d4070 	push	{r4, r5, r6, lr}
  43963c:	e24dd008 	sub	sp, sp, #8	; 0x8
  439640:	eb031fd7 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  439644:	e59f51b0 	ldr	r5, [pc, #432]	; 4397fc <_ZN9HudScreen9doubleTapEv+0x1c4>
  439648:	e08f5005 	add	r5, pc, r5
  43964c:	e5903008 	ldr	r3, [r0, #8]
  439650:	e3530001 	cmp	r3, #1	; 0x1
  439654:	0a000028 	beq	4396fc <_ZN9HudScreen9doubleTapEv+0xc4>
  439658:	eb031fd1 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43965c:	e5903008 	ldr	r3, [r0, #8]
  439660:	e3530002 	cmp	r3, #2	; 0x2
  439664:	0a000024 	beq	4396fc <_ZN9HudScreen9doubleTapEv+0xc4>
  439668:	eb031fcd 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43966c:	e5903008 	ldr	r3, [r0, #8]
  439670:	e3530007 	cmp	r3, #7	; 0x7
  439674:	0a000020 	beq	4396fc <_ZN9HudScreen9doubleTapEv+0xc4>
  439678:	eb031fc9 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43967c:	e3a01000 	mov	r1, #0	; 0x0
  439680:	eb0322ca 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  439684:	e3500000 	cmp	r0, #0	; 0x0
  439688:	0a000019 	beq	4396f4 <_ZN9HudScreen9doubleTapEv+0xbc>
  43968c:	e59f316c 	ldr	r3, [pc, #364]	; 439800 <_ZN9HudScreen9doubleTapEv+0x1c8>
  439690:	e7955003 	ldr	r5, [r5, r3]
  439694:	e5953000 	ldr	r3, [r5]
  439698:	e59368b8 	ldr	r6, [r3, #2232]
  43969c:	e2166001 	ands	r6, r6, #1	; 0x1
  4396a0:	1a000013 	bne	4396f4 <_ZN9HudScreen9doubleTapEv+0xbc>
  4396a4:	eb031fbe 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4396a8:	e3a03001 	mov	r3, #1	; 0x1
  4396ac:	e5c03000 	strb	r3, [r0]
  4396b0:	eb031fbb 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4396b4:	e5955000 	ldr	r5, [r5]
  4396b8:	e5953000 	ldr	r3, [r5]
  4396bc:	e1a04000 	mov	r4, r0
  4396c0:	e1a00005 	mov	r0, r5
  4396c4:	e1a0e00f 	mov	lr, pc
  4396c8:	e593f144 	ldr	pc, [r3, #324]
  4396cc:	e309399a 	movw	r3, #39322	; 0x999a
  4396d0:	e1a01006 	mov	r1, r6
  4396d4:	e1a02005 	mov	r2, r5
  4396d8:	e3433e99 	movt	r3, #16025	; 0x3e99
  4396dc:	e3500000 	cmp	r0, #0	; 0x0
  4396e0:	e1a00004 	mov	r0, r4
  4396e4:	13a0c004 	movne	ip, #4	; 0x4
  4396e8:	03a0c000 	moveq	ip, #0	; 0x0
  4396ec:	e58dc000 	str	ip, [sp]
  4396f0:	eb0322f2 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  4396f4:	e28dd008 	add	sp, sp, #8	; 0x8
  4396f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4396fc:	e59f30fc 	ldr	r3, [pc, #252]	; 439800 <_ZN9HudScreen9doubleTapEv+0x1c8>
  439700:	e7953003 	ldr	r3, [r5, r3]
  439704:	e5933000 	ldr	r3, [r3]
  439708:	e1a00003 	mov	r0, r3
  43970c:	e5933000 	ldr	r3, [r3]
  439710:	e1a0e00f 	mov	lr, pc
  439714:	e593f140 	ldr	pc, [r3, #320]
  439718:	e1a06000 	mov	r6, r0
  43971c:	eb01adef 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  439720:	e3a01000 	mov	r1, #0	; 0x0
  439724:	e3a02001 	mov	r2, #1	; 0x1
  439728:	eb01b1de 	bl	4a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>
  43972c:	e3560000 	cmp	r6, #0	; 0x0
  439730:	0affffef 	beq	4396f4 <_ZN9HudScreen9doubleTapEv+0xbc>
  439734:	e1a00006 	mov	r0, r6
  439738:	eb07ab3e 	bl	624438 <_ZN7Vehicle11getVelDirecEv>
  43973c:	e2504000 	subs	r4, r0, #0	; 0x0
  439740:	1affffeb 	bne	4396f4 <_ZN9HudScreen9doubleTapEv+0xbc>
  439744:	e59f30b8 	ldr	r3, [pc, #184]	; 439804 <_ZN9HudScreen9doubleTapEv+0x1cc>
  439748:	e5960050 	ldr	r0, [r6, #80]
  43974c:	e7952003 	ldr	r2, [r5, r3]
  439750:	e1a03300 	lsl	r3, r0, #6
  439754:	e5922010 	ldr	r2, [r2, #16]
  439758:	e0433180 	sub	r3, r3, r0, lsl #3
  43975c:	e0823003 	add	r3, r2, r3
  439760:	e5933010 	ldr	r3, [r3, #16]
  439764:	e3530007 	cmp	r3, #7	; 0x7
  439768:	0a000018 	beq	4397d0 <_ZN9HudScreen9doubleTapEv+0x198>
  43976c:	eb0684a4 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  439770:	e2505000 	subs	r5, r0, #0	; 0x0
  439774:	1a00000a 	bne	4397a4 <_ZN9HudScreen9doubleTapEv+0x16c>
  439778:	eb031f89 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43977c:	e3a04001 	mov	r4, #1	; 0x1
  439780:	e5c04000 	strb	r4, [r0]
  439784:	eb031f86 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  439788:	e309399a 	movw	r3, #39322	; 0x999a
  43978c:	e1a01004 	mov	r1, r4
  439790:	e1a02006 	mov	r2, r6
  439794:	e3433e99 	movt	r3, #16025	; 0x3e99
  439798:	e58d5000 	str	r5, [sp]
  43979c:	eb0322c7 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  4397a0:	eaffffd3 	b	4396f4 <_ZN9HudScreen9doubleTapEv+0xbc>
  4397a4:	eb031f7e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4397a8:	e3a03001 	mov	r3, #1	; 0x1
  4397ac:	e5c03000 	strb	r3, [r0]
  4397b0:	eb031f7b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4397b4:	e309399a 	movw	r3, #39322	; 0x999a
  4397b8:	e1a02006 	mov	r2, r6
  4397bc:	e3a01007 	mov	r1, #7	; 0x7
  4397c0:	e3433e99 	movt	r3, #16025	; 0x3e99
  4397c4:	e58d4000 	str	r4, [sp]
  4397c8:	eb0322bc 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  4397cc:	eaffffc8 	b	4396f4 <_ZN9HudScreen9doubleTapEv+0xbc>
  4397d0:	eb031f73 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4397d4:	e3a03001 	mov	r3, #1	; 0x1
  4397d8:	e5c03000 	strb	r3, [r0]
  4397dc:	eb031f70 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4397e0:	e309399a 	movw	r3, #39322	; 0x999a
  4397e4:	e1a02006 	mov	r2, r6
  4397e8:	e3a01002 	mov	r1, #2	; 0x2
  4397ec:	e3433e99 	movt	r3, #16025	; 0x3e99
  4397f0:	e58d4000 	str	r4, [sp]
  4397f4:	eb0322b1 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  4397f8:	eaffffbd 	b	4396f4 <_ZN9HudScreen9doubleTapEv+0xbc>
  4397fc:	00a4be5c 	.word	0x00a4be5c
  439800:	00003748 	.word	0x00003748
  439804:	00003600 	.word	0x00003600
