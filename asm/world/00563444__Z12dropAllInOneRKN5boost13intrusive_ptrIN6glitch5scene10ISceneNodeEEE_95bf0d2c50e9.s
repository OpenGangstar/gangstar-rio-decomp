/* _Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE
 * dropAllInOne(boost::intrusive_ptr<glitch::scene::ISceneNode> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 767
 * Address: 0x00563444  Size: 0x1fc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:dropAllInOne
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 767
 * Status: analysis listing
 */

00563444 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE>:
  563444:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  563448:	e5903000 	ldr	r3, [r0]
  56344c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  563450:	e1a07000 	mov	r7, r0
  563454:	e3530000 	cmp	r3, #0	; 0x0
  563458:	0a00005c 	beq	5635d0 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x18c>
  56345c:	e59320fc 	ldr	r2, [r3, #252]
  563460:	e3520000 	cmp	r2, #0	; 0x0
  563464:	0a000059 	beq	5635d0 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x18c>
  563468:	e59f21b4 	ldr	r2, [pc, #436]	; 563624 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1e0>
  56346c:	e3a08000 	mov	r8, #0	; 0x0
  563470:	e59fa1b0 	ldr	sl, [pc, #432]	; 563628 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1e4>
  563474:	e08f2002 	add	r2, pc, r2
  563478:	e58d2004 	str	r2, [sp, #4]
  56347c:	e59f21a8 	ldr	r2, [pc, #424]	; 56362c <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1e8>
  563480:	e08fa00a 	add	sl, pc, sl
  563484:	e59f91a4 	ldr	r9, [pc, #420]	; 563630 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1ec>
  563488:	e08f2002 	add	r2, pc, r2
  56348c:	e58d2008 	str	r2, [sp, #8]
  563490:	e59f219c 	ldr	r2, [pc, #412]	; 563634 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1f0>
  563494:	e08f2002 	add	r2, pc, r2
  563498:	e58d200c 	str	r2, [sp, #12]
  56349c:	e59360dc 	ldr	r6, [r3, #220]
  5634a0:	e28330dc 	add	r3, r3, #220	; 0xdc
  5634a4:	e1530006 	cmp	r3, r6
  5634a8:	0a000049 	beq	5635d4 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x190>
  5634ac:	e3560000 	cmp	r6, #0	; 0x0
  5634b0:	01a04006 	moveq	r4, r6
  5634b4:	12464004 	subne	r4, r6, #4	; 0x4
  5634b8:	e5966000 	ldr	r6, [r6]
  5634bc:	e59450fc 	ldr	r5, [r4, #252]
  5634c0:	e3550000 	cmp	r5, #0	; 0x0
  5634c4:	0a000024 	beq	56355c <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x118>
  5634c8:	e3a0b000 	mov	fp, #0	; 0x0
  5634cc:	e1a00005 	mov	r0, r5
  5634d0:	e584b0fc 	str	fp, [r4, #252]
  5634d4:	e5953000 	ldr	r3, [r5]
  5634d8:	e1a0e00f 	mov	lr, pc
  5634dc:	e593f00c 	ldr	pc, [r3, #12]
  5634e0:	e595800c 	ldr	r8, [r5, #12]
  5634e4:	e5c5b004 	strb	fp, [r5, #4]
  5634e8:	e158000b 	cmp	r8, fp
  5634ec:	0a000045 	beq	563608 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1c4>
  5634f0:	e5953008 	ldr	r3, [r5, #8]
  5634f4:	e5982000 	ldr	r2, [r8]
  5634f8:	e3530000 	cmp	r3, #0	; 0x0
  5634fc:	e5925070 	ldr	r5, [r2, #112]
  563500:	e58d3014 	str	r3, [sp, #20]
  563504:	0a000005 	beq	563520 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0xdc>
  563508:	e5932000 	ldr	r2, [r3]
  56350c:	e3a01001 	mov	r1, #1	; 0x1
  563510:	e512000c 	ldr	r0, [r2, #-12]
  563514:	e2800004 	add	r0, r0, #4	; 0x4
  563518:	e0830000 	add	r0, r3, r0
  56351c:	ebf88dc7 	bl	386c40 <__aeabi_uwrite8+0x610>
  563520:	e1a00008 	mov	r0, r8
  563524:	e28d1014 	add	r1, sp, #20	; 0x14
  563528:	e12fff35 	blx	r5
  56352c:	e59d5014 	ldr	r5, [sp, #20]
  563530:	e3550000 	cmp	r5, #0	; 0x0
  563534:	0a000007 	beq	563558 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x114>
  563538:	e5953000 	ldr	r3, [r5]
  56353c:	e3a01001 	mov	r1, #1	; 0x1
  563540:	e513b00c 	ldr	fp, [r3, #-12]
  563544:	e085800b 	add	r8, r5, fp
  563548:	e2880004 	add	r0, r8, #4	; 0x4
  56354c:	ebf88dc9 	bl	386c78 <__aeabi_uwrite8+0x648>
  563550:	e3500000 	cmp	r0, #0	; 0x0
  563554:	0a000021 	beq	5635e0 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x19c>
  563558:	e3a08001 	mov	r8, #1	; 0x1
  56355c:	e5943000 	ldr	r3, [r4]
  563560:	e1a00004 	mov	r0, r4
  563564:	e1a0e00f 	mov	lr, pc
  563568:	e593f038 	ldr	pc, [r3, #56]
  56356c:	e1a0100a 	mov	r1, sl
  563570:	ebf83761 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  563574:	e3500000 	cmp	r0, #0	; 0x0
  563578:	0a000008 	beq	5635a0 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x15c>
  56357c:	e1a00004 	mov	r0, r4
  563580:	e5943000 	ldr	r3, [r4]
  563584:	e3a01000 	mov	r1, #0	; 0x0
  563588:	e1a0e00f 	mov	lr, pc
  56358c:	e593f054 	ldr	pc, [r3, #84]
  563590:	e1a00004 	mov	r0, r4
  563594:	e5943000 	ldr	r3, [r4]
  563598:	e1a0e00f 	mov	lr, pc
  56359c:	e593f07c 	ldr	pc, [r3, #124]
  5635a0:	e5973000 	ldr	r3, [r7]
  5635a4:	e3530000 	cmp	r3, #0	; 0x0
  5635a8:	1affffbc 	bne	5634a0 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x5c>
  5635ac:	e59f2084 	ldr	r2, [pc, #132]	; 563638 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1f4>
  5635b0:	e08f0009 	add	r0, pc, r9
  5635b4:	e59f3080 	ldr	r3, [pc, #128]	; 56363c <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1f8>
  5635b8:	e3a010a6 	mov	r1, #166	; 0xa6
  5635bc:	e08f2002 	add	r2, pc, r2
  5635c0:	e08f3003 	add	r3, pc, r3
  5635c4:	ebf8376d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5635c8:	e5973000 	ldr	r3, [r7]
  5635cc:	eaffffb3 	b	5634a0 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x5c>
  5635d0:	e3a08000 	mov	r8, #0	; 0x0
  5635d4:	e1a00008 	mov	r0, r8
  5635d8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5635dc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5635e0:	e1a00008 	mov	r0, r8
  5635e4:	e795300b 	ldr	r3, [r5, fp]
  5635e8:	e1a0e00f 	mov	lr, pc
  5635ec:	e593f008 	ldr	pc, [r3, #8]
  5635f0:	e795300b 	ldr	r3, [r5, fp]
  5635f4:	e1a00008 	mov	r0, r8
  5635f8:	e3a08001 	mov	r8, #1	; 0x1
  5635fc:	e1a0e00f 	mov	lr, pc
  563600:	e593f004 	ldr	pc, [r3, #4]
  563604:	eaffffd4 	b	56355c <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x118>
  563608:	e59d0004 	ldr	r0, [sp, #4]
  56360c:	e3a010a6 	mov	r1, #166	; 0xa6
  563610:	e59d2008 	ldr	r2, [sp, #8]
  563614:	e59d300c 	ldr	r3, [sp, #12]
  563618:	ebf83758 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56361c:	e595800c 	ldr	r8, [r5, #12]
  563620:	eaffffb2 	b	5634f0 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0xac>
  563624:	007c6920 	.word	0x007c6920
  563628:	007d5d84 	.word	0x007d5d84
  56362c:	007ec4f8 	.word	0x007ec4f8
  563630:	007c67e4 	.word	0x007c67e4
  563634:	007c693c 	.word	0x007c693c
  563638:	007ec3c4 	.word	0x007ec3c4
  56363c:	007c6810 	.word	0x007c6810
