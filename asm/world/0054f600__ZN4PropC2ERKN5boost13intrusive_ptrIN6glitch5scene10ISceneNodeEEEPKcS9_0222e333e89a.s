/* _ZN4PropC2ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_
 * Prop::Prop(boost::intrusive_ptr<glitch::scene::ISceneNode> const&, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33634
 * Address: 0x0054f600  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Prop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33634
 * Status: analysis listing
 */

0054f600 <_ZN4PropC2ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_>:
  54f600:	e59fc0c8 	ldr	ip, [pc, #200]	; 54f6d0 <_ZN4PropC2ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0xd0>
  54f604:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  54f608:	e1a04000 	mov	r4, r0
  54f60c:	e59f00c0 	ldr	r0, [pc, #192]	; 54f6d4 <_ZN4PropC2ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0xd4>
  54f610:	e08fc00c 	add	ip, pc, ip
  54f614:	e3a0e000 	mov	lr, #0	; 0x0
  54f618:	e584e000 	str	lr, [r4]
  54f61c:	e1a05002 	mov	r5, r2
  54f620:	e1a08003 	mov	r8, r3
  54f624:	e79c0000 	ldr	r0, [ip, r0]
  54f628:	e280000c 	add	r0, r0, #12	; 0xc
  54f62c:	e5840008 	str	r0, [r4, #8]
  54f630:	e5840004 	str	r0, [r4, #4]
  54f634:	e5916000 	ldr	r6, [r1]
  54f638:	e156000e 	cmp	r6, lr
  54f63c:	05846000 	streq	r6, [r4]
  54f640:	0a000011 	beq	54f68c <_ZN4PropC2ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0x8c>
  54f644:	e5963000 	ldr	r3, [r6]
  54f648:	e3a01001 	mov	r1, #1	; 0x1
  54f64c:	e513000c 	ldr	r0, [r3, #-12]
  54f650:	e2800004 	add	r0, r0, #4	; 0x4
  54f654:	e0860000 	add	r0, r6, r0
  54f658:	ebf8dd78 	bl	386c40 <__aeabi_uwrite8+0x610>
  54f65c:	e5947000 	ldr	r7, [r4]
  54f660:	e5846000 	str	r6, [r4]
  54f664:	e3570000 	cmp	r7, #0	; 0x0
  54f668:	0a000007 	beq	54f68c <_ZN4PropC2ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0x8c>
  54f66c:	e5973000 	ldr	r3, [r7]
  54f670:	e3a01001 	mov	r1, #1	; 0x1
  54f674:	e513a00c 	ldr	sl, [r3, #-12]
  54f678:	e087600a 	add	r6, r7, sl
  54f67c:	e2860004 	add	r0, r6, #4	; 0x4
  54f680:	ebf8dd7c 	bl	386c78 <__aeabi_uwrite8+0x648>
  54f684:	e3500000 	cmp	r0, #0	; 0x0
  54f688:	0a000007 	beq	54f6ac <_ZN4PropC2ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0xac>
  54f68c:	e1a01005 	mov	r1, r5
  54f690:	e2840004 	add	r0, r4, #4	; 0x4
  54f694:	ebfa9a77 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  54f698:	e1a01008 	mov	r1, r8
  54f69c:	e2840008 	add	r0, r4, #8	; 0x8
  54f6a0:	ebfa9a74 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  54f6a4:	e1a00004 	mov	r0, r4
  54f6a8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  54f6ac:	e1a00006 	mov	r0, r6
  54f6b0:	e797300a 	ldr	r3, [r7, sl]
  54f6b4:	e1a0e00f 	mov	lr, pc
  54f6b8:	e593f008 	ldr	pc, [r3, #8]
  54f6bc:	e797300a 	ldr	r3, [r7, sl]
  54f6c0:	e1a00006 	mov	r0, r6
  54f6c4:	e1a0e00f 	mov	lr, pc
  54f6c8:	e593f004 	ldr	pc, [r3, #4]
  54f6cc:	eaffffee 	b	54f68c <_ZN4PropC2ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0x8c>
  54f6d0:	00935e94 	.word	0x00935e94
  54f6d4:	000041b8 	.word	0x000041b8
