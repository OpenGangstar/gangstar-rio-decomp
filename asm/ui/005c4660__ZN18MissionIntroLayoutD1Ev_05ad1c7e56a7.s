/* _ZN18MissionIntroLayoutD1Ev
 * MissionIntroLayout::~MissionIntroLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18566
 * Address: 0x005c4660  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionIntroLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18566
 * Status: analysis listing
 */

005c4660 <_ZN18MissionIntroLayoutD1Ev>:
  5c4660:	e92d4070 	push	{r4, r5, r6, lr}
  5c4664:	e59f4050 	ldr	r4, [pc, #80]	; 5c46bc <_ZN18MissionIntroLayoutD1Ev+0x5c>
  5c4668:	e59f3050 	ldr	r3, [pc, #80]	; 5c46c0 <_ZN18MissionIntroLayoutD1Ev+0x60>
  5c466c:	e1a05000 	mov	r5, r0
  5c4670:	e08f4004 	add	r4, pc, r4
  5c4674:	e3a00000 	mov	r0, #0	; 0x0
  5c4678:	e7943003 	ldr	r3, [r4, r3]
  5c467c:	e2833008 	add	r3, r3, #8	; 0x8
  5c4680:	e5853000 	str	r3, [r5]
  5c4684:	eb0ed9bb 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c4688:	e3a00000 	mov	r0, #0	; 0x0
  5c468c:	eb0eda97 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c4690:	e59f302c 	ldr	r3, [pc, #44]	; 5c46c4 <_ZN18MissionIntroLayoutD1Ev+0x64>
  5c4694:	e5d52008 	ldrb	r2, [r5, #8]
  5c4698:	e7943003 	ldr	r3, [r4, r3]
  5c469c:	e3520000 	cmp	r2, #0	; 0x0
  5c46a0:	e2833008 	add	r3, r3, #8	; 0x8
  5c46a4:	e5853000 	str	r3, [r5]
  5c46a8:	0a000001 	beq	5c46b4 <_ZN18MissionIntroLayoutD1Ev+0x54>
  5c46ac:	e1a00005 	mov	r0, r5
  5c46b0:	ebffcdbb 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c46b4:	e1a00005 	mov	r0, r5
  5c46b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c46bc:	008c0e34 	.word	0x008c0e34
  5c46c0:	00001fe8 	.word	0x00001fe8
  5c46c4:	000038d4 	.word	0x000038d4
