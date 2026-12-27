/* _ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoE
 * SCustomSegmentCompileCallback::operator()(glitch::scene::SCompileInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34367
 * Address: 0x0052a270  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomSegmentCompileCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34367
 * Status: analysis listing
 */

0052a270 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoE>:
  52a270:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  52a274:	e5917000 	ldr	r7, [r1]
  52a278:	e24dd010 	sub	sp, sp, #16	; 0x10
  52a27c:	e1a06000 	mov	r6, r0
  52a280:	e1a00007 	mov	r0, r7
  52a284:	e1a04001 	mov	r4, r1
  52a288:	e5973000 	ldr	r3, [r7]
  52a28c:	e5915004 	ldr	r5, [r1, #4]
  52a290:	e1a0e00f 	mov	lr, pc
  52a294:	e593f038 	ldr	pc, [r3, #56]
  52a298:	e5973000 	ldr	r3, [r7]
  52a29c:	e1a00007 	mov	r0, r7
  52a2a0:	e1a0e00f 	mov	lr, pc
  52a2a4:	e593f068 	ldr	pc, [r3, #104]
  52a2a8:	e5973000 	ldr	r3, [r7]
  52a2ac:	e1a08000 	mov	r8, r0
  52a2b0:	e1a00007 	mov	r0, r7
  52a2b4:	e1a0e00f 	mov	lr, pc
  52a2b8:	e593f0c4 	ldr	pc, [r3, #196]
  52a2bc:	e3063164 	movw	r3, #24932	; 0x6164
  52a2c0:	e3463c65 	movt	r3, #27749	; 0x6c65
  52a2c4:	e1500003 	cmp	r0, r3
  52a2c8:	0a00001a 	beq	52a338 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoE+0xc8>
  52a2cc:	e3a0002c 	mov	r0, #44	; 0x2c
  52a2d0:	ebf988e1 	bl	38c65c <_Znwj>
  52a2d4:	e1a05000 	mov	r5, r0
  52a2d8:	eb00065c 	bl	52bc50 <_ZN11SSegmentExtC1Ev>
  52a2dc:	e594c008 	ldr	ip, [r4, #8]
  52a2e0:	e1a03005 	mov	r3, r5
  52a2e4:	e1a02007 	mov	r2, r7
  52a2e8:	e1a00006 	mov	r0, r6
  52a2ec:	e1a01004 	mov	r1, r4
  52a2f0:	e585c014 	str	ip, [r5, #20]
  52a2f4:	e3e0c000 	mvn	ip, #0	; 0x0
  52a2f8:	e88d1020 	stm	sp, {r5, ip}
  52a2fc:	ebfffe5c 	bl	529c74 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i>
  52a300:	e1d530f0 	ldrsh	r3, [r5]
  52a304:	e3730001 	cmn	r3, #1	; 0x1
  52a308:	1a000005 	bne	52a324 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoE+0xb4>
  52a30c:	e1a00005 	mov	r0, r5
  52a310:	eb000697 	bl	52bd74 <_ZN11SSegmentExtD1Ev>
  52a314:	e1a00005 	mov	r0, r5
  52a318:	ebf988d1 	bl	38c664 <_ZdlPv>
  52a31c:	e28dd010 	add	sp, sp, #16	; 0x10
  52a320:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  52a324:	e2860014 	add	r0, r6, #20	; 0x14
  52a328:	e2841008 	add	r1, r4, #8	; 0x8
  52a32c:	eb00779b 	bl	5481a0 <_ZNSt3mapIjP11SSegmentExtSt4lessIjESaISt4pairIKjS1_EEEixERS5_>
  52a330:	e5805000 	str	r5, [r0]
  52a334:	eafffff8 	b	52a31c <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoE+0xac>
  52a338:	e1a00008 	mov	r0, r8
  52a33c:	ebfffcd4 	bl	529694 <_Z11isBillboardPKc>
  52a340:	e3500000 	cmp	r0, #0	; 0x0
  52a344:	0afffff4 	beq	52a31c <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoE+0xac>
  52a348:	e59780fc 	ldr	r8, [r7, #252]
  52a34c:	e3580000 	cmp	r8, #0	; 0x0
  52a350:	0a000014 	beq	52a3a8 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoE+0x138>
  52a354:	e1a05c25 	lsr	r5, r5, #24
  52a358:	e5943008 	ldr	r3, [r4, #8]
  52a35c:	e28d1010 	add	r1, sp, #16	; 0x10
  52a360:	e0855085 	add	r5, r5, r5, lsl #1
  52a364:	e5213004 	str	r3, [r1, #-4]!
  52a368:	e0888105 	add	r8, r8, r5, lsl #2
  52a36c:	e2880014 	add	r0, r8, #20	; 0x14
  52a370:	eb00773f 	bl	548074 <_ZNSt6vectorIiSaIiEE9push_backERKi>
  52a374:	e3a0002c 	mov	r0, #44	; 0x2c
  52a378:	ebf988b7 	bl	38c65c <_Znwj>
  52a37c:	e1a05000 	mov	r5, r0
  52a380:	eb000632 	bl	52bc50 <_ZN11SSegmentExtC1Ev>
  52a384:	e1a01004 	mov	r1, r4
  52a388:	e3a03001 	mov	r3, #1	; 0x1
  52a38c:	e1c530b0 	strh	r3, [r5]
  52a390:	e2860014 	add	r0, r6, #20	; 0x14
  52a394:	e5b13008 	ldr	r3, [r1, #8]!
  52a398:	e5853014 	str	r3, [r5, #20]
  52a39c:	eb00777f 	bl	5481a0 <_ZNSt3mapIjP11SSegmentExtSt4lessIjESaISt4pairIKjS1_EEEixERS5_>
  52a3a0:	e5805000 	str	r5, [r0]
  52a3a4:	eaffffdc 	b	52a31c <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoE+0xac>
  52a3a8:	e3a0008c 	mov	r0, #140	; 0x8c
  52a3ac:	ebf988aa 	bl	38c65c <_Znwj>
  52a3b0:	e3a01000 	mov	r1, #0	; 0x0
  52a3b4:	e3a0208c 	mov	r2, #140	; 0x8c
  52a3b8:	e1a08000 	mov	r8, r0
  52a3bc:	ebf919eb 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  52a3c0:	e1a00008 	mov	r0, r8
  52a3c4:	ebfffe12 	bl	529c14 <_ZN13BatchUserDataC1Ev>
  52a3c8:	e1a00007 	mov	r0, r7
  52a3cc:	e1a01008 	mov	r1, r8
  52a3d0:	ebffd77d 	bl	5201cc <_ZN6glitch5scene10ISceneNode11setUserDataEPNS_9IUserDataE>
  52a3d4:	eaffffde 	b	52a354 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoE+0xe4>
