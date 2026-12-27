/* _ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE
 * Character::setNextAnimation(int, float, int, bool (*)(Character*, AnimationManager::Clip))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3447
 * Address: 0x0057768c  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 3447
 * Status: analysis listing
 */

0057768c <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE>:
  57768c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  577690:	e59f5120 	ldr	r5, [pc, #288]	; 5777b8 <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0x12c>
  577694:	e59f7120 	ldr	r7, [pc, #288]	; 5777bc <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0x130>
  577698:	e1a04000 	mov	r4, r0
  57769c:	e08f5005 	add	r5, pc, r5
  5776a0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5776a4:	e1a08001 	mov	r8, r1
  5776a8:	e1a0a002 	mov	sl, r2
  5776ac:	e7956007 	ldr	r6, [r5, r7]
  5776b0:	e1a09003 	mov	r9, r3
  5776b4:	e59db030 	ldr	fp, [sp, #48]
  5776b8:	e5960000 	ldr	r0, [r6]
  5776bc:	e3500000 	cmp	r0, #0	; 0x0
  5776c0:	0a00002e 	beq	577780 <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0xf4>
  5776c4:	e2841070 	add	r1, r4, #112	; 0x70
  5776c8:	e1a02008 	mov	r2, r8
  5776cc:	eb01bde0 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5776d0:	e7955007 	ldr	r5, [r5, r7]
  5776d4:	e5953000 	ldr	r3, [r5]
  5776d8:	e3530000 	cmp	r3, #0	; 0x0
  5776dc:	e1a06000 	mov	r6, r0
  5776e0:	0a00001a 	beq	577750 <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0xc4>
  5776e4:	e1a00006 	mov	r0, r6
  5776e8:	eb01bab3 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  5776ec:	e5905004 	ldr	r5, [r0, #4]
  5776f0:	e1a00006 	mov	r0, r6
  5776f4:	eb01b972 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  5776f8:	e3500000 	cmp	r0, #0	; 0x0
  5776fc:	1a000009 	bne	577728 <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0x9c>
  577700:	e584b4e8 	str	fp, [r4, #1256]
  577704:	e58484e4 	str	r8, [r4, #1252]
  577708:	e58464d8 	str	r6, [r4, #1240]
  57770c:	e58454d4 	str	r5, [r4, #1236]
  577710:	e584a4e0 	str	sl, [r4, #1248]
  577714:	e5c404ce 	strb	r0, [r4, #1230]
  577718:	e58494dc 	str	r9, [r4, #1244]
  57771c:	e5c404cd 	strb	r0, [r4, #1229]
  577720:	e28dd00c 	add	sp, sp, #12	; 0xc
  577724:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  577728:	e3a03000 	mov	r3, #0	; 0x0
  57772c:	e584b510 	str	fp, [r4, #1296]
  577730:	e584850c 	str	r8, [r4, #1292]
  577734:	e5846500 	str	r6, [r4, #1280]
  577738:	e58454fc 	str	r5, [r4, #1276]
  57773c:	e584a508 	str	sl, [r4, #1288]
  577740:	e5c434f6 	strb	r3, [r4, #1270]
  577744:	e5849504 	str	r9, [r4, #1284]
  577748:	e5c434f5 	strb	r3, [r4, #1269]
  57774c:	eafffff3 	b	577720 <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0x94>
  577750:	e59f1068 	ldr	r1, [pc, #104]	; 5777c0 <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0x134>
  577754:	e3a020c0 	mov	r2, #192	; 0xc0
  577758:	e3a03001 	mov	r3, #1	; 0x1
  57775c:	e3a0004c 	mov	r0, #76	; 0x4c
  577760:	e08f1001 	add	r1, pc, r1
  577764:	ebf852d0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  577768:	e1a07000 	mov	r7, r0
  57776c:	eb01b851 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  577770:	e1a00007 	mov	r0, r7
  577774:	e5857000 	str	r7, [r5]
  577778:	eb01b89f 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57777c:	eaffffd8 	b	5776e4 <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0x58>
  577780:	e59f103c 	ldr	r1, [pc, #60]	; 5777c4 <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0x138>
  577784:	e3a020c0 	mov	r2, #192	; 0xc0
  577788:	e3a03001 	mov	r3, #1	; 0x1
  57778c:	e3a0004c 	mov	r0, #76	; 0x4c
  577790:	e08f1001 	add	r1, pc, r1
  577794:	ebf852c4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  577798:	e58d0004 	str	r0, [sp, #4]
  57779c:	eb01b845 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  5777a0:	e59d3004 	ldr	r3, [sp, #4]
  5777a4:	e1a00003 	mov	r0, r3
  5777a8:	e5863000 	str	r3, [r6]
  5777ac:	eb01b892 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5777b0:	e5960000 	ldr	r0, [r6]
  5777b4:	eaffffc2 	b	5776c4 <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE+0x38>
  5777b8:	0090de08 	.word	0x0090de08
  5777bc:	00004638 	.word	0x00004638
  5777c0:	007bf298 	.word	0x007bf298
  5777c4:	007bf268 	.word	0x007bf268
