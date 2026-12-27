/* _ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv
 * SceneAnimationSet::createSceneNodeAnimatorSnapShot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21238
 * Address: 0x004cf478  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 21238
 * Status: analysis listing
 */

004cf478 <_ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv>:
  4cf478:	e59f102c 	ldr	r1, [pc, #44]	; 4cf4ac <_ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv+0x34>
  4cf47c:	e3a02042 	mov	r2, #66	; 0x42
  4cf480:	e92d4070 	push	{r4, r5, r6, lr}
  4cf484:	e3a03001 	mov	r3, #1	; 0x1
  4cf488:	e1a04000 	mov	r4, r0
  4cf48c:	e08f1001 	add	r1, pc, r1
  4cf490:	e3a00058 	mov	r0, #88	; 0x58
  4cf494:	ebfaf384 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4cf498:	e2841004 	add	r1, r4, #4	; 0x4
  4cf49c:	e1a05000 	mov	r5, r0
  4cf4a0:	eb0cbf7d 	bl	7ff29c <_ZN6glitch7collada26CSceneNodeAnimatorSnapShotC1ERKN5boost13intrusive_ptrINS0_13CAnimationSetEEE>
  4cf4a4:	e1a00005 	mov	r0, r5
  4cf4a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cf4ac:	00873f3c 	.word	0x00873f3c
