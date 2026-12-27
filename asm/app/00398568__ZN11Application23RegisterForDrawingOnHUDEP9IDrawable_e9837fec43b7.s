/* _ZN11Application23RegisterForDrawingOnHUDEP9IDrawable
 * Application::RegisterForDrawingOnHUD(IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33896
 * Address: 0x00398568  Size: 0x32c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 33896
 * Status: analysis listing
 */

00398568 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>:
  398568:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  39856c:	e2514000 	subs	r4, r1, #0	; 0x0
  398570:	e24ddf85 	sub	sp, sp, #532	; 0x214
  398574:	e1a0a000 	mov	sl, r0
  398578:	0a0000c0 	beq	398880 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x318>
  39857c:	e2803b5e 	add	r3, r0, #96256	; 0x17800
  398580:	e3a0000c 	mov	r0, #12	; 0xc
  398584:	e2833fab 	add	r3, r3, #684	; 0x2ac
  398588:	e58d3004 	str	r3, [sp, #4]
  39858c:	ebffcf75 	bl	38c368 <_Z11CustomAllocj>
  398590:	e3700008 	cmn	r0, #8	; 0x8
  398594:	15804008 	strne	r4, [r0, #8]
  398598:	e59d1004 	ldr	r1, [sp, #4]
  39859c:	eb228b9f 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  3985a0:	e3073aac 	movw	r3, #31404	; 0x7aac
  3985a4:	e3403001 	movt	r3, #1	; 0x1
  3985a8:	e59d2004 	ldr	r2, [sp, #4]
  3985ac:	e79a3003 	ldr	r3, [sl, r3]
  3985b0:	e1520003 	cmp	r2, r3
  3985b4:	0a0000b1 	beq	398880 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x318>
  3985b8:	e5933000 	ldr	r3, [r3]
  3985bc:	e1520003 	cmp	r2, r3
  3985c0:	0a0000ae 	beq	398880 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x318>
  3985c4:	e28d9008 	add	r9, sp, #8	; 0x8
  3985c8:	e28d4f82 	add	r4, sp, #520	; 0x208
  3985cc:	e1a03009 	mov	r3, r9
  3985d0:	e2892c02 	add	r2, r9, #512	; 0x200
  3985d4:	e58d4208 	str	r4, [sp, #520]
  3985d8:	e58d420c 	str	r4, [sp, #524]
  3985dc:	e5833000 	str	r3, [r3]
  3985e0:	e5833004 	str	r3, [r3, #4]
  3985e4:	e2833008 	add	r3, r3, #8	; 0x8
  3985e8:	e1530002 	cmp	r3, r2
  3985ec:	1afffffa 	bne	3985dc <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x74>
  3985f0:	e3073aac 	movw	r3, #31404	; 0x7aac
  3985f4:	e1a08009 	mov	r8, r9
  3985f8:	e3403001 	movt	r3, #1	; 0x1
  3985fc:	e79a1003 	ldr	r1, [sl, r3]
  398600:	e59d0208 	ldr	r0, [sp, #520]
  398604:	e5912000 	ldr	r2, [r1]
  398608:	e1500001 	cmp	r0, r1
  39860c:	0a000002 	beq	39861c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xb4>
  398610:	e1500002 	cmp	r0, r2
  398614:	0a000000 	beq	39861c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xb4>
  398618:	eb228b69 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  39861c:	e1580009 	cmp	r8, r9
  398620:	0a000098 	beq	398888 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x320>
  398624:	e59d3008 	ldr	r3, [sp, #8]
  398628:	e1530009 	cmp	r3, r9
  39862c:	11a07009 	movne	r7, r9
  398630:	0a000095 	beq	39888c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x324>
  398634:	e1570004 	cmp	r7, r4
  398638:	0a00002a 	beq	3986e8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x180>
  39863c:	e5975000 	ldr	r5, [r7]
  398640:	e59db208 	ldr	fp, [sp, #520]
  398644:	e1550007 	cmp	r5, r7
  398648:	0a000020 	beq	3986d0 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x168>
  39864c:	e15b0004 	cmp	fp, r4
  398650:	1a000002 	bne	398660 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xf8>
  398654:	ea000023 	b	3986e8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x180>
  398658:	e1560004 	cmp	r6, r4
  39865c:	0a000021 	beq	3986e8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x180>
  398660:	e59b2008 	ldr	r2, [fp, #8]
  398664:	e1a0600b 	mov	r6, fp
  398668:	e5953008 	ldr	r3, [r5, #8]
  39866c:	e1a00002 	mov	r0, r2
  398670:	e5922000 	ldr	r2, [r2]
  398674:	e58d3000 	str	r3, [sp]
  398678:	e1a0e00f 	mov	lr, pc
  39867c:	e592f010 	ldr	pc, [r2, #16]
  398680:	e59d3000 	ldr	r3, [sp]
  398684:	e1a02000 	mov	r2, r0
  398688:	e1a00003 	mov	r0, r3
  39868c:	e5933000 	ldr	r3, [r3]
  398690:	e58d2000 	str	r2, [sp]
  398694:	e1a0e00f 	mov	lr, pc
  398698:	e593f010 	ldr	pc, [r3, #16]
  39869c:	e59d2000 	ldr	r2, [sp]
  3986a0:	e1520000 	cmp	r2, r0
  3986a4:	a5955000 	ldrge	r5, [r5]
  3986a8:	aa000004 	bge	3986c0 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x158>
  3986ac:	e59b6000 	ldr	r6, [fp]
  3986b0:	e1a0100b 	mov	r1, fp
  3986b4:	e1a00005 	mov	r0, r5
  3986b8:	e1a02006 	mov	r2, r6
  3986bc:	eb228b40 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  3986c0:	e1570005 	cmp	r7, r5
  3986c4:	e1a0b006 	mov	fp, r6
  3986c8:	1affffe2 	bne	398658 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xf0>
  3986cc:	e1a0b006 	mov	fp, r6
  3986d0:	e15b0004 	cmp	fp, r4
  3986d4:	0a000003 	beq	3986e8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x180>
  3986d8:	e1a0100b 	mov	r1, fp
  3986dc:	e1a00007 	mov	r0, r7
  3986e0:	e1a02004 	mov	r2, r4
  3986e4:	eb228b36 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  3986e8:	e1a01007 	mov	r1, r7
  3986ec:	e1a00004 	mov	r0, r4
  3986f0:	e2877008 	add	r7, r7, #8	; 0x8
  3986f4:	eb228b08 	bl	c3b31c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31e0>
  3986f8:	e1570008 	cmp	r7, r8
  3986fc:	0a000054 	beq	398854 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2ec>
  398700:	e5973000 	ldr	r3, [r7]
  398704:	e1530007 	cmp	r3, r7
  398708:	1affffc9 	bne	398634 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0xcc>
  39870c:	e1a01007 	mov	r1, r7
  398710:	e1a00004 	mov	r0, r4
  398714:	eb228b00 	bl	c3b31c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31e0>
  398718:	e3073aac 	movw	r3, #31404	; 0x7aac
  39871c:	e3403001 	movt	r3, #1	; 0x1
  398720:	e59d2004 	ldr	r2, [sp, #4]
  398724:	e79a1003 	ldr	r1, [sl, r3]
  398728:	e1520001 	cmp	r2, r1
  39872c:	1affffb3 	bne	398600 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x98>
  398730:	e2897008 	add	r7, r9, #8	; 0x8
  398734:	e1580007 	cmp	r8, r7
  398738:	01a07008 	moveq	r7, r8
  39873c:	0a00002e 	beq	3987fc <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x294>
  398740:	e5975000 	ldr	r5, [r7]
  398744:	e247a008 	sub	sl, r7, #8	; 0x8
  398748:	e517b008 	ldr	fp, [r7, #-8]
  39874c:	e1550007 	cmp	r5, r7
  398750:	0a000020 	beq	3987d8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x270>
  398754:	e15b000a 	cmp	fp, sl
  398758:	1a000002 	bne	398768 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x200>
  39875c:	ea000023 	b	3987f0 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x288>
  398760:	e15a0006 	cmp	sl, r6
  398764:	0a000021 	beq	3987f0 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x288>
  398768:	e59b2008 	ldr	r2, [fp, #8]
  39876c:	e1a0600b 	mov	r6, fp
  398770:	e5953008 	ldr	r3, [r5, #8]
  398774:	e1a00002 	mov	r0, r2
  398778:	e5922000 	ldr	r2, [r2]
  39877c:	e58d3000 	str	r3, [sp]
  398780:	e1a0e00f 	mov	lr, pc
  398784:	e592f010 	ldr	pc, [r2, #16]
  398788:	e59d3000 	ldr	r3, [sp]
  39878c:	e1a02000 	mov	r2, r0
  398790:	e1a00003 	mov	r0, r3
  398794:	e5933000 	ldr	r3, [r3]
  398798:	e58d2000 	str	r2, [sp]
  39879c:	e1a0e00f 	mov	lr, pc
  3987a0:	e593f010 	ldr	pc, [r3, #16]
  3987a4:	e59d2000 	ldr	r2, [sp]
  3987a8:	e1520000 	cmp	r2, r0
  3987ac:	a5955000 	ldrge	r5, [r5]
  3987b0:	aa000004 	bge	3987c8 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x260>
  3987b4:	e59b6000 	ldr	r6, [fp]
  3987b8:	e1a0100b 	mov	r1, fp
  3987bc:	e1a00005 	mov	r0, r5
  3987c0:	e1a02006 	mov	r2, r6
  3987c4:	eb228afe 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  3987c8:	e1550007 	cmp	r5, r7
  3987cc:	e1a0b006 	mov	fp, r6
  3987d0:	1affffe2 	bne	398760 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x1f8>
  3987d4:	e1a0b006 	mov	fp, r6
  3987d8:	e15a000b 	cmp	sl, fp
  3987dc:	0a000003 	beq	3987f0 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x288>
  3987e0:	e1a0100b 	mov	r1, fp
  3987e4:	e1a0200a 	mov	r2, sl
  3987e8:	e1a00007 	mov	r0, r7
  3987ec:	eb228af4 	bl	c3b3c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3288>
  3987f0:	e2877008 	add	r7, r7, #8	; 0x8
  3987f4:	e1570008 	cmp	r7, r8
  3987f8:	1affffd0 	bne	398740 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x1d8>
  3987fc:	e59d0004 	ldr	r0, [sp, #4]
  398800:	e2471008 	sub	r1, r7, #8	; 0x8
  398804:	eb228ac4 	bl	c3b31c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31e0>
  398808:	e2895c02 	add	r5, r9, #512	; 0x200
  39880c:	ea000001 	b	398818 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2b0>
  398810:	e1550009 	cmp	r5, r9
  398814:	0a000010 	beq	39885c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2f4>
  398818:	e5350008 	ldr	r0, [r5, #-8]!
  39881c:	e1500005 	cmp	r0, r5
  398820:	0afffffa 	beq	398810 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2a8>
  398824:	e5906000 	ldr	r6, [r0]
  398828:	e3a01000 	mov	r1, #0	; 0x0
  39882c:	ebffced3 	bl	38c380 <_Z10CustomFreePvi>
  398830:	e1560005 	cmp	r6, r5
  398834:	0afffff5 	beq	398810 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2a8>
  398838:	e1a00006 	mov	r0, r6
  39883c:	e3a01000 	mov	r1, #0	; 0x0
  398840:	e5906000 	ldr	r6, [r0]
  398844:	ebffcecd 	bl	38c380 <_Z10CustomFreePvi>
  398848:	e1560005 	cmp	r6, r5
  39884c:	0affffef 	beq	398810 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2a8>
  398850:	eafffff8 	b	398838 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x2d0>
  398854:	e2878008 	add	r8, r7, #8	; 0x8
  398858:	eaffffab 	b	39870c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x1a4>
  39885c:	e59d0208 	ldr	r0, [sp, #520]
  398860:	e1500004 	cmp	r0, r4
  398864:	0a000005 	beq	398880 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x318>
  398868:	e5905000 	ldr	r5, [r0]
  39886c:	e3a01000 	mov	r1, #0	; 0x0
  398870:	ebffcec2 	bl	38c380 <_Z10CustomFreePvi>
  398874:	e1550004 	cmp	r5, r4
  398878:	e1a00005 	mov	r0, r5
  39887c:	1afffff9 	bne	398868 <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x300>
  398880:	e28ddf85 	add	sp, sp, #532	; 0x214
  398884:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  398888:	e2888008 	add	r8, r8, #8	; 0x8
  39888c:	e1a07009 	mov	r7, r9
  398890:	eaffff9d 	b	39870c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable+0x1a4>
