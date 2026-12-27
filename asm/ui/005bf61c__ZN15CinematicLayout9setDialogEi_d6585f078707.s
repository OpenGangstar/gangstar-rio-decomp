/* _ZN15CinematicLayout9setDialogEi
 * CinematicLayout::setDialog(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1758
 * Address: 0x005bf61c  Size: 0x1e8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1758
 * Status: analysis listing
 */

005bf61c <_ZN15CinematicLayout9setDialogEi>:
  5bf61c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5bf620:	e59f41b8 	ldr	r4, [pc, #440]	; 5bf7e0 <_ZN15CinematicLayout9setDialogEi+0x1c4>
  5bf624:	e59f81b8 	ldr	r8, [pc, #440]	; 5bf7e4 <_ZN15CinematicLayout9setDialogEi+0x1c8>
  5bf628:	e1a0a000 	mov	sl, r0
  5bf62c:	e08f4004 	add	r4, pc, r4
  5bf630:	e24ddf42 	sub	sp, sp, #264	; 0x108
  5bf634:	e59a2004 	ldr	r2, [sl, #4]
  5bf638:	e7943008 	ldr	r3, [r4, r8]
  5bf63c:	e3520000 	cmp	r2, #0	; 0x0
  5bf640:	e5933000 	ldr	r3, [r3]
  5bf644:	e58d3104 	str	r3, [sp, #260]
  5bf648:	0a000047 	beq	5bf76c <_ZN15CinematicLayout9setDialogEi+0x150>
  5bf64c:	e3710001 	cmn	r1, #1	; 0x1
  5bf650:	0a00004c 	beq	5bf788 <_ZN15CinematicLayout9setDialogEi+0x16c>
  5bf654:	e59f218c 	ldr	r2, [pc, #396]	; 5bf7e8 <_ZN15CinematicLayout9setDialogEi+0x1cc>
  5bf658:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bf65c:	e3403001 	movt	r3, #1	; 0x1
  5bf660:	e7942002 	ldr	r2, [r4, r2]
  5bf664:	e5922000 	ldr	r2, [r2]
  5bf668:	e7920003 	ldr	r0, [r2, r3]
  5bf66c:	ebfd93b5 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bf670:	e1a01000 	mov	r1, r0
  5bf674:	e28d70d0 	add	r7, sp, #208	; 0xd0
  5bf678:	e28d20dc 	add	r2, sp, #220	; 0xdc
  5bf67c:	e28d5004 	add	r5, sp, #4	; 0x4
  5bf680:	e1a00007 	mov	r0, r7
  5bf684:	eb1abca4 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5bf688:	e1a00005 	mov	r0, r5
  5bf68c:	eb002245 	bl	5c7fa8 <_ZN15MyHostInterfaceD0Ev+0x5b8>
  5bf690:	e59f1154 	ldr	r1, [pc, #340]	; 5bf7ec <_ZN15CinematicLayout9setDialogEi+0x1d0>
  5bf694:	e2850008 	add	r0, r5, #8	; 0x8
  5bf698:	e28d60cc 	add	r6, sp, #204	; 0xcc
  5bf69c:	e08f1001 	add	r1, pc, r1
  5bf6a0:	eb1a9cf0 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  5bf6a4:	e3a01014 	mov	r1, #20	; 0x14
  5bf6a8:	eb1a990d 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5bf6ac:	e59f113c 	ldr	r1, [pc, #316]	; 5bf7f0 <_ZN15CinematicLayout9setDialogEi+0x1d4>
  5bf6b0:	e08f1001 	add	r1, pc, r1
  5bf6b4:	eb1a9ceb 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  5bf6b8:	e59d10d0 	ldr	r1, [sp, #208]
  5bf6bc:	e511200c 	ldr	r2, [r1, #-12]
  5bf6c0:	eb1a9bc4 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  5bf6c4:	e59f1128 	ldr	r1, [pc, #296]	; 5bf7f4 <_ZN15CinematicLayout9setDialogEi+0x1d8>
  5bf6c8:	e08f1001 	add	r1, pc, r1
  5bf6cc:	eb1a9ce5 	bl	c66a68 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e92c>
  5bf6d0:	e1a00006 	mov	r0, r6
  5bf6d4:	e285100c 	add	r1, r5, #12	; 0xc
  5bf6d8:	eb1aae8e 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  5bf6dc:	e1a01006 	mov	r1, r6
  5bf6e0:	e1a00007 	mov	r0, r7
  5bf6e4:	eb1abfe4 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  5bf6e8:	e59f3108 	ldr	r3, [pc, #264]	; 5bf7f8 <_ZN15CinematicLayout9setDialogEi+0x1dc>
  5bf6ec:	e59d60cc 	ldr	r6, [sp, #204]
  5bf6f0:	e7949003 	ldr	r9, [r4, r3]
  5bf6f4:	e246600c 	sub	r6, r6, #12	; 0xc
  5bf6f8:	e1560009 	cmp	r6, r9
  5bf6fc:	1a00002e 	bne	5bf7bc <_ZN15CinematicLayout9setDialogEi+0x1a0>
  5bf700:	e28d60c0 	add	r6, sp, #192	; 0xc0
  5bf704:	e28d70e0 	add	r7, sp, #224	; 0xe0
  5bf708:	e1a00006 	mov	r0, r6
  5bf70c:	e59d10d0 	ldr	r1, [sp, #208]
  5bf710:	e3a03000 	mov	r3, #0	; 0x0
  5bf714:	e5cd30c1 	strb	r3, [sp, #193]
  5bf718:	e5cd30c0 	strb	r3, [sp, #192]
  5bf71c:	eb1166e2 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bf720:	e59a1004 	ldr	r1, [sl, #4]
  5bf724:	e1a00007 	mov	r0, r7
  5bf728:	eb117b36 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bf72c:	e59f10c8 	ldr	r1, [pc, #200]	; 5bf7fc <_ZN15CinematicLayout9setDialogEi+0x1e0>
  5bf730:	e1a02006 	mov	r2, r6
  5bf734:	e3a03001 	mov	r3, #1	; 0x1
  5bf738:	e08f1001 	add	r1, pc, r1
  5bf73c:	e1a00007 	mov	r0, r7
  5bf740:	eb0f6cf9 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bf744:	e1a00007 	mov	r0, r7
  5bf748:	eb0f68a6 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bf74c:	e1a00006 	mov	r0, r6
  5bf750:	eb11645c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bf754:	e1a00005 	mov	r0, r5
  5bf758:	eb1aa840 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5bf75c:	e59d50d0 	ldr	r5, [sp, #208]
  5bf760:	e245500c 	sub	r5, r5, #12	; 0xc
  5bf764:	e1590005 	cmp	r9, r5
  5bf768:	1a000009 	bne	5bf794 <_ZN15CinematicLayout9setDialogEi+0x178>
  5bf76c:	e7943008 	ldr	r3, [r4, r8]
  5bf770:	e59d2104 	ldr	r2, [sp, #260]
  5bf774:	e5933000 	ldr	r3, [r3]
  5bf778:	e1520003 	cmp	r2, r3
  5bf77c:	1a00000d 	bne	5bf7b8 <_ZN15CinematicLayout9setDialogEi+0x19c>
  5bf780:	e28ddf42 	add	sp, sp, #264	; 0x108
  5bf784:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5bf788:	e59f1070 	ldr	r1, [pc, #112]	; 5bf800 <_ZN15CinematicLayout9setDialogEi+0x1e4>
  5bf78c:	e08f1001 	add	r1, pc, r1
  5bf790:	eaffffb7 	b	5bf674 <_ZN15CinematicLayout9setDialogEi+0x58>
  5bf794:	e2850008 	add	r0, r5, #8	; 0x8
  5bf798:	e3e01000 	mvn	r1, #0	; 0x0
  5bf79c:	eb1b11cf 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bf7a0:	e3500000 	cmp	r0, #0	; 0x0
  5bf7a4:	cafffff0 	bgt	5bf76c <_ZN15CinematicLayout9setDialogEi+0x150>
  5bf7a8:	e1a00005 	mov	r0, r5
  5bf7ac:	e28d10d4 	add	r1, sp, #212	; 0xd4
  5bf7b0:	eb1ab9ef 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5bf7b4:	eaffffec 	b	5bf76c <_ZN15CinematicLayout9setDialogEi+0x150>
  5bf7b8:	ebf6c49b 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bf7bc:	e2860008 	add	r0, r6, #8	; 0x8
  5bf7c0:	e3e01000 	mvn	r1, #0	; 0x0
  5bf7c4:	eb1b11c5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bf7c8:	e3500000 	cmp	r0, #0	; 0x0
  5bf7cc:	caffffcb 	bgt	5bf700 <_ZN15CinematicLayout9setDialogEi+0xe4>
  5bf7d0:	e1a00006 	mov	r0, r6
  5bf7d4:	e28d10d8 	add	r1, sp, #216	; 0xd8
  5bf7d8:	eb1ab9e5 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5bf7dc:	eaffffc7 	b	5bf700 <_ZN15CinematicLayout9setDialogEi+0xe4>
  5bf7e0:	008c5e78 	.word	0x008c5e78
  5bf7e4:	00004038 	.word	0x00004038
  5bf7e8:	000047e0 	.word	0x000047e0
  5bf7ec:	00792454 	.word	0x00792454
  5bf7f0:	00785edc 	.word	0x00785edc
  5bf7f4:	00785ec8 	.word	0x00785ec8
  5bf7f8:	00004b4c 	.word	0x00004b4c
  5bf7fc:	007923c8 	.word	0x007923c8
  5bf800:	007b4d58 	.word	0x007b4d58
