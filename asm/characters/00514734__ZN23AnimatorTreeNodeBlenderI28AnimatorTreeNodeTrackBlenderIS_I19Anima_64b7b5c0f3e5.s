/* _ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeTrackBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet> >, AnimatorTreeNodeSnapShot>::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28184
 * Address: 0x00514734  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28184
 * Status: analysis listing
 */

00514734 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev>:
  514734:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  514738:	e59f5164 	ldr	r5, [pc, #356]	; 5148a4 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x170>
  51473c:	e59f1164 	ldr	r1, [pc, #356]	; 5148a8 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x174>
  514740:	e1a03000 	mov	r3, r0
  514744:	e59f2160 	ldr	r2, [pc, #352]	; 5148ac <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x178>
  514748:	e08f5005 	add	r5, pc, r5
  51474c:	e1a04000 	mov	r4, r0
  514750:	e7951001 	ldr	r1, [r5, r1]
  514754:	e7952002 	ldr	r2, [r5, r2]
  514758:	e2811008 	add	r1, r1, #8	; 0x8
  51475c:	e4831050 	str	r1, [r3], #80
  514760:	e2822008 	add	r2, r2, #8	; 0x8
  514764:	e5802050 	str	r2, [r0, #80]
  514768:	e5933004 	ldr	r3, [r3, #4]
  51476c:	e3530000 	cmp	r3, #0	; 0x0
  514770:	0a000003 	beq	514784 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x50>
  514774:	e5932000 	ldr	r2, [r3]
  514778:	e512000c 	ldr	r0, [r2, #-12]
  51477c:	e0830000 	add	r0, r3, r0
  514780:	ebf9d395 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  514784:	e59f6124 	ldr	r6, [pc, #292]	; 5148b0 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x17c>
  514788:	e2848008 	add	r8, r4, #8	; 0x8
  51478c:	e59f1120 	ldr	r1, [pc, #288]	; 5148b4 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x180>
  514790:	e284a028 	add	sl, r4, #40	; 0x28
  514794:	e59f211c 	ldr	r2, [pc, #284]	; 5148b8 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x184>
  514798:	e59f311c 	ldr	r3, [pc, #284]	; 5148bc <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x188>
  51479c:	e594004c 	ldr	r0, [r4, #76]
  5147a0:	e7951001 	ldr	r1, [r5, r1]
  5147a4:	e7952002 	ldr	r2, [r5, r2]
  5147a8:	e3500000 	cmp	r0, #0	; 0x0
  5147ac:	e7953003 	ldr	r3, [r5, r3]
  5147b0:	e2811008 	add	r1, r1, #8	; 0x8
  5147b4:	e795c006 	ldr	ip, [r5, r6]
  5147b8:	e2822008 	add	r2, r2, #8	; 0x8
  5147bc:	e2833008 	add	r3, r3, #8	; 0x8
  5147c0:	e5842028 	str	r2, [r4, #40]
  5147c4:	e5841008 	str	r1, [r4, #8]
  5147c8:	e28c2008 	add	r2, ip, #8	; 0x8
  5147cc:	e5843048 	str	r3, [r4, #72]
  5147d0:	e5842050 	str	r2, [r4, #80]
  5147d4:	0a000003 	beq	5147e8 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0xb4>
  5147d8:	e5903000 	ldr	r3, [r0]
  5147dc:	e513300c 	ldr	r3, [r3, #-12]
  5147e0:	e0800003 	add	r0, r0, r3
  5147e4:	ebf9d37c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5147e8:	e7953006 	ldr	r3, [r5, r6]
  5147ec:	e2840030 	add	r0, r4, #48	; 0x30
  5147f0:	e59f70c8 	ldr	r7, [pc, #200]	; 5148c0 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x18c>
  5147f4:	e2833008 	add	r3, r3, #8	; 0x8
  5147f8:	e5843048 	str	r3, [r4, #72]
  5147fc:	eb0012dc 	bl	519374 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  514800:	e7953007 	ldr	r3, [r5, r7]
  514804:	e2833008 	add	r3, r3, #8	; 0x8
  514808:	e5843028 	str	r3, [r4, #40]
  51480c:	e59a3004 	ldr	r3, [sl, #4]
  514810:	e3530000 	cmp	r3, #0	; 0x0
  514814:	0a000003 	beq	514828 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0xf4>
  514818:	e5932000 	ldr	r2, [r3]
  51481c:	e512000c 	ldr	r0, [r2, #-12]
  514820:	e0830000 	add	r0, r3, r0
  514824:	ebf9d36c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  514828:	e7953006 	ldr	r3, [r5, r6]
  51482c:	e2840010 	add	r0, r4, #16	; 0x10
  514830:	e2833008 	add	r3, r3, #8	; 0x8
  514834:	e5843028 	str	r3, [r4, #40]
  514838:	eb0012cd 	bl	519374 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  51483c:	e59f3080 	ldr	r3, [pc, #128]	; 5148c4 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x190>
  514840:	e7953003 	ldr	r3, [r5, r3]
  514844:	e2833008 	add	r3, r3, #8	; 0x8
  514848:	e5843008 	str	r3, [r4, #8]
  51484c:	e5983004 	ldr	r3, [r8, #4]
  514850:	e3530000 	cmp	r3, #0	; 0x0
  514854:	0a000003 	beq	514868 <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x134>
  514858:	e5932000 	ldr	r2, [r3]
  51485c:	e512000c 	ldr	r0, [r2, #-12]
  514860:	e0830000 	add	r0, r3, r0
  514864:	ebf9d35c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  514868:	e5943004 	ldr	r3, [r4, #4]
  51486c:	e7951007 	ldr	r1, [r5, r7]
  514870:	e7952006 	ldr	r2, [r5, r6]
  514874:	e3530000 	cmp	r3, #0	; 0x0
  514878:	e2811008 	add	r1, r1, #8	; 0x8
  51487c:	e5841000 	str	r1, [r4]
  514880:	e2822008 	add	r2, r2, #8	; 0x8
  514884:	e5842008 	str	r2, [r4, #8]
  514888:	0a000003 	beq	51489c <_ZN23AnimatorTreeNodeBlenderI28AnimatorTreeNodeTrackBlenderIS_I19AnimatorTreeNodeSetS1_ES_IS2_S1_EE24AnimatorTreeNodeSnapShotED1Ev+0x168>
  51488c:	e5932000 	ldr	r2, [r3]
  514890:	e512000c 	ldr	r0, [r2, #-12]
  514894:	e0830000 	add	r0, r3, r0
  514898:	ebf9d34f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51489c:	e1a00004 	mov	r0, r4
  5148a0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5148a4:	00970d5c 	.word	0x00970d5c
  5148a8:	000046f0 	.word	0x000046f0
  5148ac:	000042a8 	.word	0x000042a8
  5148b0:	00004280 	.word	0x00004280
  5148b4:	00000f78 	.word	0x00000f78
  5148b8:	0000474c 	.word	0x0000474c
  5148bc:	00002934 	.word	0x00002934
  5148c0:	00001850 	.word	0x00001850
  5148c4:	00001fc4 	.word	0x00001fc4
