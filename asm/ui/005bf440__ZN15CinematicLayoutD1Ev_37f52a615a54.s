/* _ZN15CinematicLayoutD1Ev
 * CinematicLayout::~CinematicLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7071
 * Address: 0x005bf440  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7071
 * Status: analysis listing
 */

005bf440 <_ZN15CinematicLayoutD1Ev>:
  5bf440:	e92d4070 	push	{r4, r5, r6, lr}
  5bf444:	e59f4058 	ldr	r4, [pc, #88]	; 5bf4a4 <_ZN15CinematicLayoutD1Ev+0x64>
  5bf448:	e59f3058 	ldr	r3, [pc, #88]	; 5bf4a8 <_ZN15CinematicLayoutD1Ev+0x68>
  5bf44c:	e1a05000 	mov	r5, r0
  5bf450:	e08f4004 	add	r4, pc, r4
  5bf454:	e7943003 	ldr	r3, [r4, r3]
  5bf458:	e2833008 	add	r3, r3, #8	; 0x8
  5bf45c:	e5803000 	str	r3, [r0]
  5bf460:	ebf72da4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf464:	ebf98d56 	bl	4229c4 <_ZN11CHudManager4showEv>
  5bf468:	ebf72da2 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf46c:	ebf994bf 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  5bf470:	ebf72da0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf474:	ebf98e7c 	bl	422e6c <_ZN11CHudManager6unlockEv>
  5bf478:	e59f302c 	ldr	r3, [pc, #44]	; 5bf4ac <_ZN15CinematicLayoutD1Ev+0x6c>
  5bf47c:	e5d52008 	ldrb	r2, [r5, #8]
  5bf480:	e7943003 	ldr	r3, [r4, r3]
  5bf484:	e3520000 	cmp	r2, #0	; 0x0
  5bf488:	e2833008 	add	r3, r3, #8	; 0x8
  5bf48c:	e5853000 	str	r3, [r5]
  5bf490:	0a000001 	beq	5bf49c <_ZN15CinematicLayoutD1Ev+0x5c>
  5bf494:	e1a00005 	mov	r0, r5
  5bf498:	ebffe241 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5bf49c:	e1a00005 	mov	r0, r5
  5bf4a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5bf4a4:	008c6054 	.word	0x008c6054
  5bf4a8:	00001324 	.word	0x00001324
  5bf4ac:	000038d4 	.word	0x000038d4
