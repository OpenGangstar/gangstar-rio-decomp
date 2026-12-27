/* _ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv
 * SceneAnimationSet::createSceneNodeAnimatorSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10173
 * Address: 0x004cf3e0  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 10173
 * Status: analysis listing
 */

004cf3e0 <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv>:
  4cf3e0:	e59f107c 	ldr	r1, [pc, #124]	; 4cf464 <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv+0x84>
  4cf3e4:	e3a0203c 	mov	r2, #60	; 0x3c
  4cf3e8:	e92d4070 	push	{r4, r5, r6, lr}
  4cf3ec:	e3a03001 	mov	r3, #1	; 0x1
  4cf3f0:	e1a05000 	mov	r5, r0
  4cf3f4:	e08f1001 	add	r1, pc, r1
  4cf3f8:	e3a00050 	mov	r0, #80	; 0x50
  4cf3fc:	e59f4064 	ldr	r4, [pc, #100]	; 4cf468 <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv+0x88>
  4cf400:	ebfaf3a9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4cf404:	e59f3060 	ldr	r3, [pc, #96]	; 4cf46c <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv+0x8c>
  4cf408:	e59f1060 	ldr	r1, [pc, #96]	; 4cf470 <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv+0x90>
  4cf40c:	e08f4004 	add	r4, pc, r4
  4cf410:	e2852004 	add	r2, r5, #4	; 0x4
  4cf414:	e3a0e000 	mov	lr, #0	; 0x0
  4cf418:	e7943003 	ldr	r3, [r4, r3]
  4cf41c:	e7941001 	ldr	r1, [r4, r1]
  4cf420:	e2833008 	add	r3, r3, #8	; 0x8
  4cf424:	e2811004 	add	r1, r1, #4	; 0x4
  4cf428:	e280c048 	add	ip, r0, #72	; 0x48
  4cf42c:	e1a06000 	mov	r6, r0
  4cf430:	e58ce004 	str	lr, [ip, #4]
  4cf434:	e5803048 	str	r3, [r0, #72]
  4cf438:	eb0cad12 	bl	7fa888 <_ZN6glitch7collada21CSceneNodeAnimatorSetC2ERKN5boost13intrusive_ptrINS0_13CAnimationSetEEE>
  4cf43c:	e59f3030 	ldr	r3, [pc, #48]	; 4cf474 <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv+0x94>
  4cf440:	e1a00006 	mov	r0, r6
  4cf444:	e7943003 	ldr	r3, [r4, r3]
  4cf448:	e28320d4 	add	r2, r3, #212	; 0xd4
  4cf44c:	e5862004 	str	r2, [r6, #4]
  4cf450:	e283200c 	add	r2, r3, #12	; 0xc
  4cf454:	e28330f0 	add	r3, r3, #240	; 0xf0
  4cf458:	e5862000 	str	r2, [r6]
  4cf45c:	e5863048 	str	r3, [r6, #72]
  4cf460:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cf464:	00873fd4 	.word	0x00873fd4
  4cf468:	009b6098 	.word	0x009b6098
  4cf46c:	00002b58 	.word	0x00002b58
  4cf470:	00003908 	.word	0x00003908
  4cf474:	000036fc 	.word	0x000036fc
