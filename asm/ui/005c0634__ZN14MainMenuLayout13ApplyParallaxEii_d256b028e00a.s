/* _ZN14MainMenuLayout13ApplyParallaxEii
 * MainMenuLayout::ApplyParallax(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22572
 * Address: 0x005c0634  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22572
 * Status: analysis listing
 */

005c0634 <_ZN14MainMenuLayout13ApplyParallaxEii>:
  5c0634:	ee072a90 	fmsr	s15, r2
  5c0638:	eeb86be7 	fsitod	d6, s15
  5c063c:	e59f30b0 	ldr	r3, [pc, #176]	; 5c06f4 <_ZN14MainMenuLayout13ApplyParallaxEii+0xc0>
  5c0640:	ee071a10 	fmsr	s14, r1
  5c0644:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5c0648:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5c064c:	e79f6003 	ldr	r6, [pc, r3]
  5c0650:	e28d1018 	add	r1, sp, #24	; 0x18
  5c0654:	e1a0c000 	mov	ip, r0
  5c0658:	e3a03000 	mov	r3, #0	; 0x0
  5c065c:	e596e000 	ldr	lr, [r6]
  5c0660:	e28d2004 	add	r2, sp, #4	; 0x4
  5c0664:	eeb87bc7 	fsitod	d7, s14
  5c0668:	ed8d6b06 	vstr	d6, [sp, #24]
  5c066c:	e5cd300d 	strb	r3, [sp, #13]
  5c0670:	e28d5020 	add	r5, sp, #32	; 0x20
  5c0674:	e8910003 	ldm	r1, {r0, r1}
  5c0678:	e3a07002 	mov	r7, #2	; 0x2
  5c067c:	e58de044 	str	lr, [sp, #68]
  5c0680:	e1a0400d 	mov	r4, sp
  5c0684:	e5cd7000 	strb	r7, [sp]
  5c0688:	e8820003 	stm	r2, {r0, r1}
  5c068c:	e1a00005 	mov	r0, r5
  5c0690:	e59c1004 	ldr	r1, [ip, #4]
  5c0694:	ed8d7b04 	vstr	d7, [sp, #16]
  5c0698:	ed8d7b06 	vstr	d7, [sp, #24]
  5c069c:	e5cd3001 	strb	r3, [sp, #1]
  5c06a0:	e5cd700c 	strb	r7, [sp, #12]
  5c06a4:	eb117757 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c06a8:	e59f1048 	ldr	r1, [pc, #72]	; 5c06f8 <_ZN14MainMenuLayout13ApplyParallaxEii+0xc4>
  5c06ac:	e1a03007 	mov	r3, r7
  5c06b0:	e1a0200d 	mov	r2, sp
  5c06b4:	e1a00005 	mov	r0, r5
  5c06b8:	e08f1001 	add	r1, pc, r1
  5c06bc:	eb0f691a 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c06c0:	e1a00005 	mov	r0, r5
  5c06c4:	eb0f64c7 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c06c8:	e28d000c 	add	r0, sp, #12	; 0xc
  5c06cc:	eb11607d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c06d0:	e1a0000d 	mov	r0, sp
  5c06d4:	eb11607b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c06d8:	e59d2044 	ldr	r2, [sp, #68]
  5c06dc:	e5963000 	ldr	r3, [r6]
  5c06e0:	e1520003 	cmp	r2, r3
  5c06e4:	1a000001 	bne	5c06f0 <_ZN14MainMenuLayout13ApplyParallaxEii+0xbc>
  5c06e8:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5c06ec:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5c06f0:	ebf6c0cd 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c06f4:	008c8e90 	.word	0x008c8e90
  5c06f8:	007914d4 	.word	0x007914d4
