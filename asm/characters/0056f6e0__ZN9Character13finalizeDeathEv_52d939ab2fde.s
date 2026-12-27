/* _ZN9Character13finalizeDeathEv
 * Character::finalizeDeath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32653
 * Address: 0x0056f6e0  Size: 0x3b4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 32653
 * Status: analysis listing
 */

0056f6e0 <_ZN9Character13finalizeDeathEv>:
  56f6e0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  56f6e4:	e59f5360 	ldr	r5, [pc, #864]	; 56fa4c <_ZN9Character13finalizeDeathEv+0x36c>
  56f6e8:	e59f2360 	ldr	r2, [pc, #864]	; 56fa50 <_ZN9Character13finalizeDeathEv+0x370>
  56f6ec:	e30038b8 	movw	r3, #2232	; 0x8b8
  56f6f0:	e08f5005 	add	r5, pc, r5
  56f6f4:	e3e06a01 	mvn	r6, #4096	; 0x1000
  56f6f8:	e18080d3 	ldrd	r8, [r0, r3]
  56f6fc:	e3e07000 	mvn	r7, #0	; 0x0
  56f700:	e7952002 	ldr	r2, [r5, r2]
  56f704:	e24dd00c 	sub	sp, sp, #12	; 0xc
  56f708:	e008a006 	and	sl, r8, r6
  56f70c:	e009b007 	and	fp, r9, r7
  56f710:	e3a08a02 	mov	r8, #8192	; 0x2000
  56f714:	e3a09000 	mov	r9, #0	; 0x0
  56f718:	e18a6008 	orr	r6, sl, r8
  56f71c:	e18b7009 	orr	r7, fp, r9
  56f720:	e18060f3 	strd	r6, [r0, r3]
  56f724:	e1a04000 	mov	r4, r0
  56f728:	e5d23000 	ldrb	r3, [r2]
  56f72c:	e3530000 	cmp	r3, #0	; 0x0
  56f730:	1a00005a 	bne	56f8a0 <_ZN9Character13finalizeDeathEv+0x1c0>
  56f734:	e5943024 	ldr	r3, [r4, #36]
  56f738:	e28d0004 	add	r0, sp, #4	; 0x4
  56f73c:	e3a02000 	mov	r2, #0	; 0x0
  56f740:	e1a01003 	mov	r1, r3
  56f744:	e5933000 	ldr	r3, [r3]
  56f748:	e1a0e00f 	mov	lr, pc
  56f74c:	e593f08c 	ldr	pc, [r3, #140]
  56f750:	e59d6004 	ldr	r6, [sp, #4]
  56f754:	e3560000 	cmp	r6, #0	; 0x0
  56f758:	0a00001d 	beq	56f7d4 <_ZN9Character13finalizeDeathEv+0xf4>
  56f75c:	e596001c 	ldr	r0, [r6, #28]
  56f760:	e59f12ec 	ldr	r1, [pc, #748]	; 56fa54 <_ZN9Character13finalizeDeathEv+0x374>
  56f764:	e3500000 	cmp	r0, #0	; 0x0
  56f768:	12800004 	addne	r0, r0, #4	; 0x4
  56f76c:	e08f1001 	add	r1, pc, r1
  56f770:	ebf806e1 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  56f774:	e3500000 	cmp	r0, #0	; 0x0
  56f778:	0a00005b 	beq	56f8ec <_ZN9Character13finalizeDeathEv+0x20c>
  56f77c:	e3560000 	cmp	r6, #0	; 0x0
  56f780:	0a000013 	beq	56f7d4 <_ZN9Character13finalizeDeathEv+0xf4>
  56f784:	e1a00004 	mov	r0, r4
  56f788:	ebffed5d 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56f78c:	e3500000 	cmp	r0, #0	; 0x0
  56f790:	1a00000f 	bne	56f7d4 <_ZN9Character13finalizeDeathEv+0xf4>
  56f794:	e59d6004 	ldr	r6, [sp, #4]
  56f798:	e3560000 	cmp	r6, #0	; 0x0
  56f79c:	0a000096 	beq	56f9fc <_ZN9Character13finalizeDeathEv+0x31c>
  56f7a0:	e5960004 	ldr	r0, [r6, #4]
  56f7a4:	e3500000 	cmp	r0, #0	; 0x0
  56f7a8:	0a00009d 	beq	56fa24 <_ZN9Character13finalizeDeathEv+0x344>
  56f7ac:	e59f12a4 	ldr	r1, [pc, #676]	; 56fa58 <_ZN9Character13finalizeDeathEv+0x378>
  56f7b0:	e08f1001 	add	r1, pc, r1
  56f7b4:	eb077a44 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  56f7b8:	e35000ff 	cmp	r0, #255	; 0xff
  56f7bc:	e1a06000 	mov	r6, r0
  56f7c0:	0a000003 	beq	56f7d4 <_ZN9Character13finalizeDeathEv+0xf4>
  56f7c4:	e59d3004 	ldr	r3, [sp, #4]
  56f7c8:	e3530000 	cmp	r3, #0	; 0x0
  56f7cc:	0a000079 	beq	56f9b8 <_ZN9Character13finalizeDeathEv+0x2d8>
  56f7d0:	e5c36008 	strb	r6, [r3, #8]
  56f7d4:	e59f3280 	ldr	r3, [pc, #640]	; 56fa5c <_ZN9Character13finalizeDeathEv+0x37c>
  56f7d8:	e5942050 	ldr	r2, [r4, #80]
  56f7dc:	e7953003 	ldr	r3, [r5, r3]
  56f7e0:	e1a01302 	lsl	r1, r2, #6
  56f7e4:	e5933010 	ldr	r3, [r3, #16]
  56f7e8:	e0412182 	sub	r2, r1, r2, lsl #3
  56f7ec:	e0833002 	add	r3, r3, r2
  56f7f0:	e5932028 	ldr	r2, [r3, #40]
  56f7f4:	e5933024 	ldr	r3, [r3, #36]
  56f7f8:	e1530002 	cmp	r3, r2
  56f7fc:	0a000006 	beq	56f81c <_ZN9Character13finalizeDeathEv+0x13c>
  56f800:	e5933000 	ldr	r3, [r3]
  56f804:	e3530000 	cmp	r3, #0	; 0x0
  56f808:	ba000003 	blt	56f81c <_ZN9Character13finalizeDeathEv+0x13c>
  56f80c:	e594304c 	ldr	r3, [r4, #76]
  56f810:	e5d33020 	ldrb	r3, [r3, #32]
  56f814:	e3530000 	cmp	r3, #0	; 0x0
  56f818:	0a000010 	beq	56f860 <_ZN9Character13finalizeDeathEv+0x180>
  56f81c:	e59d4004 	ldr	r4, [sp, #4]
  56f820:	e3540000 	cmp	r4, #0	; 0x0
  56f824:	0a00000b 	beq	56f858 <_ZN9Character13finalizeDeathEv+0x178>
  56f828:	e5943000 	ldr	r3, [r4]
  56f82c:	e3530002 	cmp	r3, #2	; 0x2
  56f830:	0a00005d 	beq	56f9ac <_ZN9Character13finalizeDeathEv+0x2cc>
  56f834:	e1a00004 	mov	r0, r4
  56f838:	e3a01001 	mov	r1, #1	; 0x1
  56f83c:	ebf85d0d 	bl	386c78 <__aeabi_uwrite8+0x648>
  56f840:	e3500000 	cmp	r0, #0	; 0x0
  56f844:	1a000003 	bne	56f858 <_ZN9Character13finalizeDeathEv+0x178>
  56f848:	e1a00004 	mov	r0, r4
  56f84c:	eb076edc 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  56f850:	e1a00004 	mov	r0, r4
  56f854:	ebf87382 	bl	38c664 <_ZdlPv>
  56f858:	e28dd00c 	add	sp, sp, #12	; 0xc
  56f85c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  56f860:	e59f21f8 	ldr	r2, [pc, #504]	; 56fa60 <_ZN9Character13finalizeDeathEv+0x380>
  56f864:	e5943008 	ldr	r3, [r4, #8]
  56f868:	e7957002 	ldr	r7, [r5, r2]
  56f86c:	e3c33020 	bic	r3, r3, #32	; 0x20
  56f870:	e5843008 	str	r3, [r4, #8]
  56f874:	e5973000 	ldr	r3, [r7]
  56f878:	e3130001 	tst	r3, #1	; 0x1
  56f87c:	0a000009 	beq	56f8a8 <_ZN9Character13finalizeDeathEv+0x1c8>
  56f880:	e59f61dc 	ldr	r6, [pc, #476]	; 56fa64 <_ZN9Character13finalizeDeathEv+0x384>
  56f884:	e7953006 	ldr	r3, [r5, r6]
  56f888:	e59300c8 	ldr	r0, [r3, #200]
  56f88c:	e3500000 	cmp	r0, #0	; 0x0
  56f890:	0affffe1 	beq	56f81c <_ZN9Character13finalizeDeathEv+0x13c>
  56f894:	e1a01004 	mov	r1, r4
  56f898:	ebfb1572 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  56f89c:	eaffffde 	b	56f81c <_ZN9Character13finalizeDeathEv+0x13c>
  56f8a0:	eb001610 	bl	5750e8 <_ZN9Character18triggerBloodPuddleEv>
  56f8a4:	eaffffa2 	b	56f734 <_ZN9Character13finalizeDeathEv+0x54>
  56f8a8:	e1a00007 	mov	r0, r7
  56f8ac:	ebf80581 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  56f8b0:	e3500000 	cmp	r0, #0	; 0x0
  56f8b4:	0afffff1 	beq	56f880 <_ZN9Character13finalizeDeathEv+0x1a0>
  56f8b8:	e59f61a4 	ldr	r6, [pc, #420]	; 56fa64 <_ZN9Character13finalizeDeathEv+0x384>
  56f8bc:	e7958006 	ldr	r8, [r5, r6]
  56f8c0:	e1a00008 	mov	r0, r8
  56f8c4:	ebfac28b 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  56f8c8:	e1a00007 	mov	r0, r7
  56f8cc:	ebf80627 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  56f8d0:	e59f3190 	ldr	r3, [pc, #400]	; 56fa68 <_ZN9Character13finalizeDeathEv+0x388>
  56f8d4:	e1a00008 	mov	r0, r8
  56f8d8:	e7951003 	ldr	r1, [r5, r3]
  56f8dc:	e59f3188 	ldr	r3, [pc, #392]	; 56fa6c <_ZN9Character13finalizeDeathEv+0x38c>
  56f8e0:	e7952003 	ldr	r2, [r5, r3]
  56f8e4:	ebf8044d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  56f8e8:	eaffffe5 	b	56f884 <_ZN9Character13finalizeDeathEv+0x1a4>
  56f8ec:	e5943024 	ldr	r3, [r4, #36]
  56f8f0:	e1a0000d 	mov	r0, sp
  56f8f4:	e3a02001 	mov	r2, #1	; 0x1
  56f8f8:	e1a01003 	mov	r1, r3
  56f8fc:	e5933000 	ldr	r3, [r3]
  56f900:	e1a0e00f 	mov	lr, pc
  56f904:	e593f08c 	ldr	pc, [r3, #140]
  56f908:	e59d7000 	ldr	r7, [sp]
  56f90c:	e3570000 	cmp	r7, #0	; 0x0
  56f910:	0a000002 	beq	56f920 <_ZN9Character13finalizeDeathEv+0x240>
  56f914:	e1a00007 	mov	r0, r7
  56f918:	e3a01001 	mov	r1, #1	; 0x1
  56f91c:	ebf85cc7 	bl	386c40 <__aeabi_uwrite8+0x610>
  56f920:	e59d6004 	ldr	r6, [sp, #4]
  56f924:	e58d7004 	str	r7, [sp, #4]
  56f928:	e3560000 	cmp	r6, #0	; 0x0
  56f92c:	0a00000b 	beq	56f960 <_ZN9Character13finalizeDeathEv+0x280>
  56f930:	e5963000 	ldr	r3, [r6]
  56f934:	e3530002 	cmp	r3, #2	; 0x2
  56f938:	0a00002c 	beq	56f9f0 <_ZN9Character13finalizeDeathEv+0x310>
  56f93c:	e1a00006 	mov	r0, r6
  56f940:	e3a01001 	mov	r1, #1	; 0x1
  56f944:	ebf85ccb 	bl	386c78 <__aeabi_uwrite8+0x648>
  56f948:	e3500000 	cmp	r0, #0	; 0x0
  56f94c:	1a000003 	bne	56f960 <_ZN9Character13finalizeDeathEv+0x280>
  56f950:	e1a00006 	mov	r0, r6
  56f954:	eb076e9a 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  56f958:	e1a00006 	mov	r0, r6
  56f95c:	ebf87340 	bl	38c664 <_ZdlPv>
  56f960:	e59d6000 	ldr	r6, [sp]
  56f964:	e3560000 	cmp	r6, #0	; 0x0
  56f968:	0a000007 	beq	56f98c <_ZN9Character13finalizeDeathEv+0x2ac>
  56f96c:	e5963000 	ldr	r3, [r6]
  56f970:	e3530002 	cmp	r3, #2	; 0x2
  56f974:	0a00001a 	beq	56f9e4 <_ZN9Character13finalizeDeathEv+0x304>
  56f978:	e1a00006 	mov	r0, r6
  56f97c:	e3a01001 	mov	r1, #1	; 0x1
  56f980:	ebf85cbc 	bl	386c78 <__aeabi_uwrite8+0x648>
  56f984:	e3500000 	cmp	r0, #0	; 0x0
  56f988:	0a000001 	beq	56f994 <_ZN9Character13finalizeDeathEv+0x2b4>
  56f98c:	e59d6004 	ldr	r6, [sp, #4]
  56f990:	eaffff79 	b	56f77c <_ZN9Character13finalizeDeathEv+0x9c>
  56f994:	e1a00006 	mov	r0, r6
  56f998:	eb076e89 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  56f99c:	e1a00006 	mov	r0, r6
  56f9a0:	ebf8732f 	bl	38c664 <_ZdlPv>
  56f9a4:	e59d6004 	ldr	r6, [sp, #4]
  56f9a8:	eaffff73 	b	56f77c <_ZN9Character13finalizeDeathEv+0x9c>
  56f9ac:	e1a00004 	mov	r0, r4
  56f9b0:	eb07750e 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  56f9b4:	eaffff9e 	b	56f834 <_ZN9Character13finalizeDeathEv+0x154>
  56f9b8:	e59f00b0 	ldr	r0, [pc, #176]	; 56fa70 <_ZN9Character13finalizeDeathEv+0x390>
  56f9bc:	e3a010a6 	mov	r1, #166	; 0xa6
  56f9c0:	e59f20ac 	ldr	r2, [pc, #172]	; 56fa74 <_ZN9Character13finalizeDeathEv+0x394>
  56f9c4:	e59f30ac 	ldr	r3, [pc, #172]	; 56fa78 <_ZN9Character13finalizeDeathEv+0x398>
  56f9c8:	e08f0000 	add	r0, pc, r0
  56f9cc:	e08f2002 	add	r2, pc, r2
  56f9d0:	e08f3003 	add	r3, pc, r3
  56f9d4:	ebf80669 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56f9d8:	e59d3004 	ldr	r3, [sp, #4]
  56f9dc:	e5c36008 	strb	r6, [r3, #8]
  56f9e0:	eaffff7b 	b	56f7d4 <_ZN9Character13finalizeDeathEv+0xf4>
  56f9e4:	e1a00006 	mov	r0, r6
  56f9e8:	eb077500 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  56f9ec:	eaffffe1 	b	56f978 <_ZN9Character13finalizeDeathEv+0x298>
  56f9f0:	e1a00006 	mov	r0, r6
  56f9f4:	eb0774fd 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  56f9f8:	eaffffcf 	b	56f93c <_ZN9Character13finalizeDeathEv+0x25c>
  56f9fc:	e59f0078 	ldr	r0, [pc, #120]	; 56fa7c <_ZN9Character13finalizeDeathEv+0x39c>
  56fa00:	e3a010a6 	mov	r1, #166	; 0xa6
  56fa04:	e59f2074 	ldr	r2, [pc, #116]	; 56fa80 <_ZN9Character13finalizeDeathEv+0x3a0>
  56fa08:	e59f3074 	ldr	r3, [pc, #116]	; 56fa84 <_ZN9Character13finalizeDeathEv+0x3a4>
  56fa0c:	e08f0000 	add	r0, pc, r0
  56fa10:	e08f2002 	add	r2, pc, r2
  56fa14:	e08f3003 	add	r3, pc, r3
  56fa18:	ebf80658 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56fa1c:	e59d6004 	ldr	r6, [sp, #4]
  56fa20:	eaffff5e 	b	56f7a0 <_ZN9Character13finalizeDeathEv+0xc0>
  56fa24:	e59f005c 	ldr	r0, [pc, #92]	; 56fa88 <_ZN9Character13finalizeDeathEv+0x3a8>
  56fa28:	e3a010a6 	mov	r1, #166	; 0xa6
  56fa2c:	e59f2058 	ldr	r2, [pc, #88]	; 56fa8c <_ZN9Character13finalizeDeathEv+0x3ac>
  56fa30:	e59f3058 	ldr	r3, [pc, #88]	; 56fa90 <_ZN9Character13finalizeDeathEv+0x3b0>
  56fa34:	e08f0000 	add	r0, pc, r0
  56fa38:	e08f2002 	add	r2, pc, r2
  56fa3c:	e08f3003 	add	r3, pc, r3
  56fa40:	ebf8064e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56fa44:	e5960004 	ldr	r0, [r6, #4]
  56fa48:	eaffff57 	b	56f7ac <_ZN9Character13finalizeDeathEv+0xcc>
  56fa4c:	00915db4 	.word	0x00915db4
  56fa50:	00002f90 	.word	0x00002f90
  56fa54:	007c9a98 	.word	0x007c9a98
  56fa58:	007cb508 	.word	0x007cb508
  56fa5c:	00003600 	.word	0x00003600
  56fa60:	00002200 	.word	0x00002200
  56fa64:	00002558 	.word	0x00002558
  56fa68:	00002714 	.word	0x00002714
  56fa6c:	00001838 	.word	0x00001838
  56fa70:	007ba3cc 	.word	0x007ba3cc
  56fa74:	007e0008 	.word	0x007e0008
  56fa78:	007ba400 	.word	0x007ba400
  56fa7c:	007ba388 	.word	0x007ba388
  56fa80:	007dffc4 	.word	0x007dffc4
  56fa84:	007ba3bc 	.word	0x007ba3bc
  56fa88:	007ba360 	.word	0x007ba360
  56fa8c:	007dfff0 	.word	0x007dfff0
  56fa90:	007ba394 	.word	0x007ba394
