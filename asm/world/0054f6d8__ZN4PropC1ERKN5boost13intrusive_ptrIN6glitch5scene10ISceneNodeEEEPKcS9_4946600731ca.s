/* _ZN4PropC1ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_
 * Prop::Prop(boost::intrusive_ptr<glitch::scene::ISceneNode> const&, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7789
 * Address: 0x0054f6d8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Prop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7789
 * Status: analysis listing
 */

0054f6d8 <_ZN4PropC1ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_>:
  54f6d8:	e59fc0c8 	ldr	ip, [pc, #200]	; 54f7a8 <_ZN4PropC1ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0xd0>
  54f6dc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  54f6e0:	e1a04000 	mov	r4, r0
  54f6e4:	e59f00c0 	ldr	r0, [pc, #192]	; 54f7ac <_ZN4PropC1ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0xd4>
  54f6e8:	e08fc00c 	add	ip, pc, ip
  54f6ec:	e3a0e000 	mov	lr, #0	; 0x0
  54f6f0:	e584e000 	str	lr, [r4]
  54f6f4:	e1a05002 	mov	r5, r2
  54f6f8:	e1a08003 	mov	r8, r3
  54f6fc:	e79c0000 	ldr	r0, [ip, r0]
  54f700:	e280000c 	add	r0, r0, #12	; 0xc
  54f704:	e5840008 	str	r0, [r4, #8]
  54f708:	e5840004 	str	r0, [r4, #4]
  54f70c:	e5916000 	ldr	r6, [r1]
  54f710:	e156000e 	cmp	r6, lr
  54f714:	05846000 	streq	r6, [r4]
  54f718:	0a000011 	beq	54f764 <_ZN4PropC1ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0x8c>
  54f71c:	e5963000 	ldr	r3, [r6]
  54f720:	e3a01001 	mov	r1, #1	; 0x1
  54f724:	e513000c 	ldr	r0, [r3, #-12]
  54f728:	e2800004 	add	r0, r0, #4	; 0x4
  54f72c:	e0860000 	add	r0, r6, r0
  54f730:	ebf8dd42 	bl	386c40 <__aeabi_uwrite8+0x610>
  54f734:	e5947000 	ldr	r7, [r4]
  54f738:	e5846000 	str	r6, [r4]
  54f73c:	e3570000 	cmp	r7, #0	; 0x0
  54f740:	0a000007 	beq	54f764 <_ZN4PropC1ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0x8c>
  54f744:	e5973000 	ldr	r3, [r7]
  54f748:	e3a01001 	mov	r1, #1	; 0x1
  54f74c:	e513a00c 	ldr	sl, [r3, #-12]
  54f750:	e087600a 	add	r6, r7, sl
  54f754:	e2860004 	add	r0, r6, #4	; 0x4
  54f758:	ebf8dd46 	bl	386c78 <__aeabi_uwrite8+0x648>
  54f75c:	e3500000 	cmp	r0, #0	; 0x0
  54f760:	0a000007 	beq	54f784 <_ZN4PropC1ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0xac>
  54f764:	e1a01005 	mov	r1, r5
  54f768:	e2840004 	add	r0, r4, #4	; 0x4
  54f76c:	ebfa9a41 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  54f770:	e1a01008 	mov	r1, r8
  54f774:	e2840008 	add	r0, r4, #8	; 0x8
  54f778:	ebfa9a3e 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  54f77c:	e1a00004 	mov	r0, r4
  54f780:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  54f784:	e1a00006 	mov	r0, r6
  54f788:	e797300a 	ldr	r3, [r7, sl]
  54f78c:	e1a0e00f 	mov	lr, pc
  54f790:	e593f008 	ldr	pc, [r3, #8]
  54f794:	e797300a 	ldr	r3, [r7, sl]
  54f798:	e1a00006 	mov	r0, r6
  54f79c:	e1a0e00f 	mov	lr, pc
  54f7a0:	e593f004 	ldr	pc, [r3, #4]
  54f7a4:	eaffffee 	b	54f764 <_ZN4PropC1ERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKcS9_+0x8c>
  54f7a8:	00935dbc 	.word	0x00935dbc
  54f7ac:	000041b8 	.word	0x000041b8
