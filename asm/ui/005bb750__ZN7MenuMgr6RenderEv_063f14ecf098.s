/* _ZN7MenuMgr6RenderEv
 * MenuMgr::Render()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20891
 * Address: 0x005bb750  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20891
 * Status: analysis listing
 */

005bb750 <_ZN7MenuMgr6RenderEv>:
  5bb750:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5bb754:	e59020a4 	ldr	r2, [r0, #164]
  5bb758:	e59030a8 	ldr	r3, [r0, #168]
  5bb75c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5bb760:	e59f4100 	ldr	r4, [pc, #256]	; 5bb868 <_ZN7MenuMgr6RenderEv+0x118>
  5bb764:	e1a05000 	mov	r5, r0
  5bb768:	e1520003 	cmp	r2, r3
  5bb76c:	e08f4004 	add	r4, pc, r4
  5bb770:	0a00002e 	beq	5bb830 <_ZN7MenuMgr6RenderEv+0xe0>
  5bb774:	e59f80f0 	ldr	r8, [pc, #240]	; 5bb86c <_ZN7MenuMgr6RenderEv+0x11c>
  5bb778:	ebf6e6ef 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5bb77c:	e3a02001 	mov	r2, #1	; 0x1
  5bb780:	e59f60e8 	ldr	r6, [pc, #232]	; 5bb870 <_ZN7MenuMgr6RenderEv+0x120>
  5bb784:	e7943008 	ldr	r3, [r4, r8]
  5bb788:	e08f6006 	add	r6, pc, r6
  5bb78c:	e5c32000 	strb	r2, [r3]
  5bb790:	ebf757a6 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5bb794:	e1a07000 	mov	r7, r0
  5bb798:	ebf7579c 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  5bb79c:	e595c0a4 	ldr	ip, [r5, #164]
  5bb7a0:	e3a01000 	mov	r1, #0	; 0x0
  5bb7a4:	e1a03007 	mov	r3, r7
  5bb7a8:	e1a02001 	mov	r2, r1
  5bb7ac:	e59cc000 	ldr	ip, [ip]
  5bb7b0:	e58d0000 	str	r0, [sp]
  5bb7b4:	e1a0000c 	mov	r0, ip
  5bb7b8:	eb118f2b 	bl	a1f46c <_ZN7gameswf8RenderFX11setViewportEiiii>
  5bb7bc:	e5963000 	ldr	r3, [r6]
  5bb7c0:	e3130001 	tst	r3, #1	; 0x1
  5bb7c4:	0a00001b 	beq	5bb838 <_ZN7MenuMgr6RenderEv+0xe8>
  5bb7c8:	ee077a90 	fmsr	s15, r7
  5bb7cc:	eeb87ae7 	fsitos	s14, s15
  5bb7d0:	e59f309c 	ldr	r3, [pc, #156]	; 5bb874 <_ZN7MenuMgr6RenderEv+0x124>
  5bb7d4:	e3a01000 	mov	r1, #0	; 0x0
  5bb7d8:	e59500a4 	ldr	r0, [r5, #164]
  5bb7dc:	e1a02001 	mov	r2, r1
  5bb7e0:	e08f3003 	add	r3, pc, r3
  5bb7e4:	edd37a00 	flds	s15, [r3]
  5bb7e8:	e1a03007 	mov	r3, r7
  5bb7ec:	e3a0c001 	mov	ip, #1	; 0x1
  5bb7f0:	e5900000 	ldr	r0, [r0]
  5bb7f4:	e58dc004 	str	ip, [sp, #4]
  5bb7f8:	ee877a27 	fdivs	s14, s14, s15
  5bb7fc:	eef77a00 	fconsts	s15, #112
  5bb800:	ee777a27 	fadds	s15, s14, s15
  5bb804:	eefd7ae7 	ftosizs	s15, s15
  5bb808:	edcd7a00 	fsts	s15, [sp]
  5bb80c:	eb118f32 	bl	a1f4dc <_ZN7gameswf8RenderFX9setBoundsEiiiiNS_9ScaleModeE>
  5bb810:	e59530a4 	ldr	r3, [r5, #164]
  5bb814:	e3a01000 	mov	r1, #0	; 0x0
  5bb818:	e5930000 	ldr	r0, [r3]
  5bb81c:	eb118f84 	bl	a1f634 <_ZN7gameswf8RenderFX6renderENS_10ScreenTypeE>
  5bb820:	ebf6e6c5 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5bb824:	e7943008 	ldr	r3, [r4, r8]
  5bb828:	e3a02000 	mov	r2, #0	; 0x0
  5bb82c:	e5c32000 	strb	r2, [r3]
  5bb830:	e28dd008 	add	sp, sp, #8	; 0x8
  5bb834:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5bb838:	e1a00006 	mov	r0, r6
  5bb83c:	ebf6d59d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5bb840:	e3500000 	cmp	r0, #0	; 0x0
  5bb844:	0affffdf 	beq	5bb7c8 <_ZN7MenuMgr6RenderEv+0x78>
  5bb848:	e59f3028 	ldr	r3, [pc, #40]	; 5bb878 <_ZN7MenuMgr6RenderEv+0x128>
  5bb84c:	eddf7a04 	flds	s15, [pc, #16]
  5bb850:	e1a00006 	mov	r0, r6
  5bb854:	e08f3003 	add	r3, pc, r3
  5bb858:	edc37a00 	fsts	s15, [r3]
  5bb85c:	ebf6d643 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5bb860:	eaffffd8 	b	5bb7c8 <_ZN7MenuMgr6RenderEv+0x78>
  5bb864:	3faaaaab 	.word	0x3faaaaab
  5bb868:	008c9d38 	.word	0x008c9d38
  5bb86c:	00004758 	.word	0x00004758
  5bb870:	00a74f98 	.word	0x00a74f98
  5bb874:	00a74f94 	.word	0x00a74f94
  5bb878:	00a74f20 	.word	0x00a74f20
