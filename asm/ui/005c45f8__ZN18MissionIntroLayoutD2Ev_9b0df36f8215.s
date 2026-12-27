/* _ZN18MissionIntroLayoutD2Ev
 * MissionIntroLayout::~MissionIntroLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6474
 * Address: 0x005c45f8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionIntroLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6474
 * Status: analysis listing
 */

005c45f8 <_ZN18MissionIntroLayoutD2Ev>:
  5c45f8:	e92d4070 	push	{r4, r5, r6, lr}
  5c45fc:	e59f4050 	ldr	r4, [pc, #80]	; 5c4654 <_ZN18MissionIntroLayoutD2Ev+0x5c>
  5c4600:	e59f3050 	ldr	r3, [pc, #80]	; 5c4658 <_ZN18MissionIntroLayoutD2Ev+0x60>
  5c4604:	e1a05000 	mov	r5, r0
  5c4608:	e08f4004 	add	r4, pc, r4
  5c460c:	e3a00000 	mov	r0, #0	; 0x0
  5c4610:	e7943003 	ldr	r3, [r4, r3]
  5c4614:	e2833008 	add	r3, r3, #8	; 0x8
  5c4618:	e5853000 	str	r3, [r5]
  5c461c:	eb0ed9d5 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c4620:	e3a00000 	mov	r0, #0	; 0x0
  5c4624:	eb0edab1 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c4628:	e59f302c 	ldr	r3, [pc, #44]	; 5c465c <_ZN18MissionIntroLayoutD2Ev+0x64>
  5c462c:	e5d52008 	ldrb	r2, [r5, #8]
  5c4630:	e7943003 	ldr	r3, [r4, r3]
  5c4634:	e3520000 	cmp	r2, #0	; 0x0
  5c4638:	e2833008 	add	r3, r3, #8	; 0x8
  5c463c:	e5853000 	str	r3, [r5]
  5c4640:	0a000001 	beq	5c464c <_ZN18MissionIntroLayoutD2Ev+0x54>
  5c4644:	e1a00005 	mov	r0, r5
  5c4648:	ebffcdd5 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c464c:	e1a00005 	mov	r0, r5
  5c4650:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c4654:	008c0e9c 	.word	0x008c0e9c
  5c4658:	00001fe8 	.word	0x00001fe8
  5c465c:	000038d4 	.word	0x000038d4
