/* _ZN9GSFailure4dtorEPK12StateMachine
 * GSFailure::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5852
 * Address: 0x003c0738  Size: 0x214
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5852
 * Status: analysis listing
 */

003c0738 <_ZN9GSFailure4dtorEPK12StateMachine>:
  3c0738:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3c073c:	e24dd008 	sub	sp, sp, #8	; 0x8
  3c0740:	e1a06000 	mov	r6, r0
  3c0744:	ebff40b0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c0748:	e59f41dc 	ldr	r4, [pc, #476]	; 3c092c <_ZN9GSFailure4dtorEPK12StateMachine+0x1f4>
  3c074c:	e08f4004 	add	r4, pc, r4
  3c0750:	e5903020 	ldr	r3, [r0, #32]
  3c0754:	e1a05000 	mov	r5, r0
  3c0758:	e3530000 	cmp	r3, #0	; 0x0
  3c075c:	0a000003 	beq	3c0770 <_ZN9GSFailure4dtorEPK12StateMachine+0x38>
  3c0760:	e1a00003 	mov	r0, r3
  3c0764:	e5933000 	ldr	r3, [r3]
  3c0768:	e1a0e00f 	mov	lr, pc
  3c076c:	e593f004 	ldr	pc, [r3, #4]
  3c0770:	e3a03000 	mov	r3, #0	; 0x0
  3c0774:	e5853020 	str	r3, [r5, #32]
  3c0778:	ebff416c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c077c:	e59f11ac 	ldr	r1, [pc, #428]	; 3c0930 <_ZN9GSFailure4dtorEPK12StateMachine+0x1f8>
  3c0780:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  3c0784:	e1a0500d 	mov	r5, sp
  3c0788:	e08f1001 	add	r1, pc, r1
  3c078c:	eb06035c 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  3c0790:	ebff4166 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c0794:	e59f1198 	ldr	r1, [pc, #408]	; 3c0934 <_ZN9GSFailure4dtorEPK12StateMachine+0x1fc>
  3c0798:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  3c079c:	e08f1001 	add	r1, pc, r1
  3c07a0:	eb060357 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  3c07a4:	ebff28d3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c07a8:	eb018885 	bl	4229c4 <_ZN11CHudManager4showEv>
  3c07ac:	ebff411b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c07b0:	eb0652ed 	bl	55536c <_ZN13ScriptManager6resumeEv>
  3c07b4:	e1a0000d 	mov	r0, sp
  3c07b8:	eb025b50 	bl	457500 <_ZN8SaveGameC1Ev>
  3c07bc:	e1a0000d 	mov	r0, sp
  3c07c0:	eb027015 	bl	45c81c <_ZNK8SaveGame14MiniSaveExistsEv>
  3c07c4:	e3500000 	cmp	r0, #0	; 0x0
  3c07c8:	1a00000b 	bne	3c07fc <_ZN9GSFailure4dtorEPK12StateMachine+0xc4>
  3c07cc:	eb0281b2 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c07d0:	e59f3160 	ldr	r3, [pc, #352]	; 3c0938 <_ZN9GSFailure4dtorEPK12StateMachine+0x200>
  3c07d4:	e7943003 	ldr	r3, [r4, r3]
  3c07d8:	e5933000 	ldr	r3, [r3]
  3c07dc:	e3530000 	cmp	r3, #0	; 0x0
  3c07e0:	da00002c 	ble	3c0898 <_ZN9GSFailure4dtorEPK12StateMachine+0x160>
  3c07e4:	e3a03000 	mov	r3, #0	; 0x0
  3c07e8:	e1a0000d 	mov	r0, sp
  3c07ec:	e586300c 	str	r3, [r6, #12]
  3c07f0:	eb025b5d 	bl	45756c <_ZN8SaveGameD1Ev>
  3c07f4:	e28dd008 	add	sp, sp, #8	; 0x8
  3c07f8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c07fc:	ebff4107 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c0800:	e1a07000 	mov	r7, r0
  3c0804:	ebff4105 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c0808:	e5901014 	ldr	r1, [r0, #20]
  3c080c:	e1a00007 	mov	r0, r7
  3c0810:	eb065f20 	bl	558498 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  3c0814:	e3500000 	cmp	r0, #0	; 0x0
  3c0818:	1affffeb 	bne	3c07cc <_ZN9GSFailure4dtorEPK12StateMachine+0x94>
  3c081c:	e59f7118 	ldr	r7, [pc, #280]	; 3c093c <_ZN9GSFailure4dtorEPK12StateMachine+0x204>
  3c0820:	ebff28b4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c0824:	eb0187e6 	bl	4227c4 <_ZN11CHudManager12showMinisaveEv>
  3c0828:	e7943007 	ldr	r3, [r4, r7]
  3c082c:	e5d38000 	ldrb	r8, [r3]
  3c0830:	e3580000 	cmp	r8, #0	; 0x0
  3c0834:	1affffe4 	bne	3c07cc <_ZN9GSFailure4dtorEPK12StateMachine+0x94>
  3c0838:	ebff4073 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c083c:	e5903004 	ldr	r3, [r0, #4]
  3c0840:	e3530000 	cmp	r3, #0	; 0x0
  3c0844:	0a00000c 	beq	3c087c <_ZN9GSFailure4dtorEPK12StateMachine+0x144>
  3c0848:	e59f30f0 	ldr	r3, [pc, #240]	; 3c0940 <_ZN9GSFailure4dtorEPK12StateMachine+0x208>
  3c084c:	e7943003 	ldr	r3, [r4, r3]
  3c0850:	e5930000 	ldr	r0, [r3]
  3c0854:	ebff4435 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  3c0858:	e3500000 	cmp	r0, #0	; 0x0
  3c085c:	1a000015 	bne	3c08b8 <_ZN9GSFailure4dtorEPK12StateMachine+0x180>
  3c0860:	e59f80dc 	ldr	r8, [pc, #220]	; 3c0944 <_ZN9GSFailure4dtorEPK12StateMachine+0x20c>
  3c0864:	e7943008 	ldr	r3, [r4, r8]
  3c0868:	e5d3a000 	ldrb	sl, [r3]
  3c086c:	e35a0000 	cmp	sl, #0	; 0x0
  3c0870:	0a000019 	beq	3c08dc <_ZN9GSFailure4dtorEPK12StateMachine+0x1a4>
  3c0874:	e3a02000 	mov	r2, #0	; 0x0
  3c0878:	e5c32000 	strb	r2, [r3]
  3c087c:	ebff289d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c0880:	e3a0100b 	mov	r1, #11	; 0xb
  3c0884:	eb018ebb 	bl	424378 <_ZN11CHudManager5blinkEi>
  3c0888:	e7943007 	ldr	r3, [r4, r7]
  3c088c:	e3a02001 	mov	r2, #1	; 0x1
  3c0890:	e5c32000 	strb	r2, [r3]
  3c0894:	eaffffcc 	b	3c07cc <_ZN9GSFailure4dtorEPK12StateMachine+0x94>
  3c0898:	e59f30a8 	ldr	r3, [pc, #168]	; 3c0948 <_ZN9GSFailure4dtorEPK12StateMachine+0x210>
  3c089c:	e7943003 	ldr	r3, [r4, r3]
  3c08a0:	e5933000 	ldr	r3, [r3]
  3c08a4:	e5d33af2 	ldrb	r3, [r3, #2802]
  3c08a8:	e3530000 	cmp	r3, #0	; 0x0
  3c08ac:	1affffcc 	bne	3c07e4 <_ZN9GSFailure4dtorEPK12StateMachine+0xac>
  3c08b0:	ebffde2a 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3c08b4:	eaffffca 	b	3c07e4 <_ZN9GSFailure4dtorEPK12StateMachine+0xac>
  3c08b8:	ebff4053 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c08bc:	e1a03008 	mov	r3, r8
  3c08c0:	e59f807c 	ldr	r8, [pc, #124]	; 3c0944 <_ZN9GSFailure4dtorEPK12StateMachine+0x20c>
  3c08c4:	e3031134 	movw	r1, #12596	; 0x3134
  3c08c8:	e3032289 	movw	r2, #12937	; 0x3289
  3c08cc:	e5900004 	ldr	r0, [r0, #4]
  3c08d0:	eb07f672 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  3c08d4:	e7943008 	ldr	r3, [r4, r8]
  3c08d8:	eaffffe5 	b	3c0874 <_ZN9GSFailure4dtorEPK12StateMachine+0x13c>
  3c08dc:	ebfed296 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c08e0:	ebfed2c5 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  3c08e4:	e2509000 	subs	r9, r0, #0	; 0x0
  3c08e8:	0a000007 	beq	3c090c <_ZN9GSFailure4dtorEPK12StateMachine+0x1d4>
  3c08ec:	ebff4046 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c08f0:	e1a0300a 	mov	r3, sl
  3c08f4:	e3031134 	movw	r1, #12596	; 0x3134
  3c08f8:	e303226d 	movw	r2, #12909	; 0x326d
  3c08fc:	e5900004 	ldr	r0, [r0, #4]
  3c0900:	eb07f666 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  3c0904:	e7943008 	ldr	r3, [r4, r8]
  3c0908:	eaffffd9 	b	3c0874 <_ZN9GSFailure4dtorEPK12StateMachine+0x13c>
  3c090c:	ebff403e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c0910:	e1a03009 	mov	r3, r9
  3c0914:	e3031134 	movw	r1, #12596	; 0x3134
  3c0918:	e3032135 	movw	r2, #12597	; 0x3135
  3c091c:	e5900004 	ldr	r0, [r0, #4]
  3c0920:	eb07f65e 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  3c0924:	e7943008 	ldr	r3, [r4, r8]
  3c0928:	eaffffd1 	b	3c0874 <_ZN9GSFailure4dtorEPK12StateMachine+0x13c>
  3c092c:	00ac4d58 	.word	0x00ac4d58
  3c0930:	0096ce38 	.word	0x0096ce38
  3c0934:	0096ce34 	.word	0x0096ce34
  3c0938:	00002834 	.word	0x00002834
  3c093c:	00002348 	.word	0x00002348
  3c0940:	000047e0 	.word	0x000047e0
  3c0944:	00003df8 	.word	0x00003df8
  3c0948:	00003748 	.word	0x00003748
