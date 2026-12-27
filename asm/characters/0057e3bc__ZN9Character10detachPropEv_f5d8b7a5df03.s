/* _ZN9Character10detachPropEv
 * Character::detachProp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28515
 * Address: 0x0057e3bc  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28515
 * Status: analysis listing
 */

0057e3bc <_ZN9Character10detachPropEv>:
  57e3bc:	e92d4070 	push	{r4, r5, r6, lr}
  57e3c0:	e59038f0 	ldr	r3, [r0, #2288]
  57e3c4:	e24dd008 	sub	sp, sp, #8	; 0x8
  57e3c8:	e1a04000 	mov	r4, r0
  57e3cc:	e3530000 	cmp	r3, #0	; 0x0
  57e3d0:	0a00001a 	beq	57e440 <_ZN9Character10detachPropEv+0x84>
  57e3d4:	e28d5004 	add	r5, sp, #4	; 0x4
  57e3d8:	e5932008 	ldr	r2, [r3, #8]
  57e3dc:	e1a00005 	mov	r0, r5
  57e3e0:	e5941024 	ldr	r1, [r4, #36]
  57e3e4:	eb046975 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  57e3e8:	e59468f0 	ldr	r6, [r4, #2288]
  57e3ec:	e5963000 	ldr	r3, [r6]
  57e3f0:	e3530000 	cmp	r3, #0	; 0x0
  57e3f4:	0a00001c 	beq	57e46c <_ZN9Character10detachPropEv+0xb0>
  57e3f8:	e1a00003 	mov	r0, r3
  57e3fc:	e1a01005 	mov	r1, r5
  57e400:	e5933000 	ldr	r3, [r3]
  57e404:	e1a0e00f 	mov	lr, pc
  57e408:	e593f070 	ldr	pc, [r3, #112]
  57e40c:	e59d5004 	ldr	r5, [sp, #4]
  57e410:	e3a03000 	mov	r3, #0	; 0x0
  57e414:	e58438f0 	str	r3, [r4, #2288]
  57e418:	e1550003 	cmp	r5, r3
  57e41c:	0a000007 	beq	57e440 <_ZN9Character10detachPropEv+0x84>
  57e420:	e5953000 	ldr	r3, [r5]
  57e424:	e3a01001 	mov	r1, #1	; 0x1
  57e428:	e513600c 	ldr	r6, [r3, #-12]
  57e42c:	e0854006 	add	r4, r5, r6
  57e430:	e2840004 	add	r0, r4, #4	; 0x4
  57e434:	ebf8220f 	bl	386c78 <__aeabi_uwrite8+0x648>
  57e438:	e3500000 	cmp	r0, #0	; 0x0
  57e43c:	0a000001 	beq	57e448 <_ZN9Character10detachPropEv+0x8c>
  57e440:	e28dd008 	add	sp, sp, #8	; 0x8
  57e444:	e8bd8070 	pop	{r4, r5, r6, pc}
  57e448:	e1a00004 	mov	r0, r4
  57e44c:	e7953006 	ldr	r3, [r5, r6]
  57e450:	e1a0e00f 	mov	lr, pc
  57e454:	e593f008 	ldr	pc, [r3, #8]
  57e458:	e7953006 	ldr	r3, [r5, r6]
  57e45c:	e1a00004 	mov	r0, r4
  57e460:	e1a0e00f 	mov	lr, pc
  57e464:	e593f004 	ldr	pc, [r3, #4]
  57e468:	eafffff4 	b	57e440 <_ZN9Character10detachPropEv+0x84>
  57e46c:	e59f0020 	ldr	r0, [pc, #32]	; 57e494 <_ZN9Character10detachPropEv+0xd8>
  57e470:	e3a010a6 	mov	r1, #166	; 0xa6
  57e474:	e59f201c 	ldr	r2, [pc, #28]	; 57e498 <_ZN9Character10detachPropEv+0xdc>
  57e478:	e59f301c 	ldr	r3, [pc, #28]	; 57e49c <_ZN9Character10detachPropEv+0xe0>
  57e47c:	e08f0000 	add	r0, pc, r0
  57e480:	e08f2002 	add	r2, pc, r2
  57e484:	e08f3003 	add	r3, pc, r3
  57e488:	ebf7cbbc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  57e48c:	e5963000 	ldr	r3, [r6]
  57e490:	eaffffd8 	b	57e3f8 <_ZN9Character10detachPropEv+0x3c>
  57e494:	007ab918 	.word	0x007ab918
  57e498:	007d1500 	.word	0x007d1500
  57e49c:	007ab94c 	.word	0x007ab94c
