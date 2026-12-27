/* _ZN15CinematicLayoutD2Ev
 * CinematicLayout::~CinematicLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18454
 * Address: 0x005bf3d0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18454
 * Status: analysis listing
 */

005bf3d0 <_ZN15CinematicLayoutD2Ev>:
  5bf3d0:	e92d4070 	push	{r4, r5, r6, lr}
  5bf3d4:	e59f4058 	ldr	r4, [pc, #88]	; 5bf434 <_ZN15CinematicLayoutD2Ev+0x64>
  5bf3d8:	e59f3058 	ldr	r3, [pc, #88]	; 5bf438 <_ZN15CinematicLayoutD2Ev+0x68>
  5bf3dc:	e1a05000 	mov	r5, r0
  5bf3e0:	e08f4004 	add	r4, pc, r4
  5bf3e4:	e7943003 	ldr	r3, [r4, r3]
  5bf3e8:	e2833008 	add	r3, r3, #8	; 0x8
  5bf3ec:	e5803000 	str	r3, [r0]
  5bf3f0:	ebf72dc0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf3f4:	ebf98d72 	bl	4229c4 <_ZN11CHudManager4showEv>
  5bf3f8:	ebf72dbe 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf3fc:	ebf994db 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  5bf400:	ebf72dbc 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5bf404:	ebf98e98 	bl	422e6c <_ZN11CHudManager6unlockEv>
  5bf408:	e59f302c 	ldr	r3, [pc, #44]	; 5bf43c <_ZN15CinematicLayoutD2Ev+0x6c>
  5bf40c:	e5d52008 	ldrb	r2, [r5, #8]
  5bf410:	e7943003 	ldr	r3, [r4, r3]
  5bf414:	e3520000 	cmp	r2, #0	; 0x0
  5bf418:	e2833008 	add	r3, r3, #8	; 0x8
  5bf41c:	e5853000 	str	r3, [r5]
  5bf420:	0a000001 	beq	5bf42c <_ZN15CinematicLayoutD2Ev+0x5c>
  5bf424:	e1a00005 	mov	r0, r5
  5bf428:	ebffe25d 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5bf42c:	e1a00005 	mov	r0, r5
  5bf430:	e8bd8070 	pop	{r4, r5, r6, pc}
  5bf434:	008c60c4 	.word	0x008c60c4
  5bf438:	00001324 	.word	0x00001324
  5bf43c:	000038d4 	.word	0x000038d4
