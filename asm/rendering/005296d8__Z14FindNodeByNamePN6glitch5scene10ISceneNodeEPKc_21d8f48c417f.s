/* _Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc
 * FindNodeByName(glitch::scene::ISceneNode*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10496
 * Address: 0x005296d8  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:FindNodeByName
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10496
 * Status: analysis listing
 */

005296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>:
  5296d8:	e92d4070 	push	{r4, r5, r6, lr}
  5296dc:	e2504000 	subs	r4, r0, #0	; 0x0
  5296e0:	e1a05001 	mov	r5, r1
  5296e4:	0a000007 	beq	529708 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc+0x30>
  5296e8:	e5943000 	ldr	r3, [r4]
  5296ec:	e1a0e00f 	mov	lr, pc
  5296f0:	e593f068 	ldr	pc, [r3, #104]
  5296f4:	e1a01005 	mov	r1, r5
  5296f8:	ebffffb8 	bl	5295e0 <_Z7stristrPKcS0_>
  5296fc:	e3500000 	cmp	r0, #0	; 0x0
  529700:	05b460dc 	ldreq	r6, [r4, #220]!
  529704:	0a000008 	beq	52972c <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc+0x54>
  529708:	e1a00004 	mov	r0, r4
  52970c:	e8bd8070 	pop	{r4, r5, r6, pc}
  529710:	e3560000 	cmp	r6, #0	; 0x0
  529714:	e1a01005 	mov	r1, r5
  529718:	01a00006 	moveq	r0, r6
  52971c:	ebffffed 	bl	5296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>
  529720:	e3500000 	cmp	r0, #0	; 0x0
  529724:	1a000005 	bne	529740 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc+0x68>
  529728:	e5966000 	ldr	r6, [r6]
  52972c:	e1540006 	cmp	r4, r6
  529730:	e2460004 	sub	r0, r6, #4	; 0x4
  529734:	1afffff5 	bne	529710 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc+0x38>
  529738:	e3a04000 	mov	r4, #0	; 0x0
  52973c:	eafffff1 	b	529708 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc+0x30>
  529740:	e1a04000 	mov	r4, r0
  529744:	eaffffef 	b	529708 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc+0x30>
