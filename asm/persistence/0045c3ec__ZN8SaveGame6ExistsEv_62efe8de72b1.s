/* _ZN8SaveGame6ExistsEv
 * SaveGame::Exists()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24423
 * Address: 0x0045c3ec  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24423
 * Status: analysis listing
 */

0045c3ec <_ZN8SaveGame6ExistsEv>:
  45c3ec:	e59f308c 	ldr	r3, [pc, #140]	; 45c480 <_ZN8SaveGame6ExistsEv+0x94>
  45c3f0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  45c3f4:	e79f4003 	ldr	r4, [pc, r3]
  45c3f8:	e24ddc0b 	sub	sp, sp, #2816	; 0xb00
  45c3fc:	e5943000 	ldr	r3, [r4]
  45c400:	e24dd004 	sub	sp, sp, #4	; 0x4
  45c404:	e28d5d16 	add	r5, sp, #1408	; 0x580
  45c408:	e28d6010 	add	r6, sp, #16	; 0x10
  45c40c:	e246600c 	sub	r6, r6, #12	; 0xc
  45c410:	e58d3afc 	str	r3, [sp, #2812]
  45c414:	ebffffec 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  45c418:	e3a02081 	mov	r2, #129	; 0x81
  45c41c:	e1a01000 	mov	r1, r0
  45c420:	e1a00005 	mov	r0, r5
  45c424:	eb0365c5 	bl	535b40 <_ZN10FileStreamC1EPKci>
  45c428:	e5dd7584 	ldrb	r7, [sp, #1412]
  45c42c:	ebffffea 	bl	45c3dc <_ZN8SaveGame25GetDefaultScriptsFilenameEv>
  45c430:	e3a02081 	mov	r2, #129	; 0x81
  45c434:	e1a01000 	mov	r1, r0
  45c438:	e1a00006 	mov	r0, r6
  45c43c:	eb0365bf 	bl	535b40 <_ZN10FileStreamC1EPKci>
  45c440:	e5dd3008 	ldrb	r3, [sp, #8]
  45c444:	e1a00006 	mov	r0, r6
  45c448:	e0037007 	and	r7, r3, r7
  45c44c:	eb0365e5 	bl	535be8 <_ZN10FileStreamD1Ev>
  45c450:	e1a00005 	mov	r0, r5
  45c454:	eb0365e3 	bl	535be8 <_ZN10FileStreamD1Ev>
  45c458:	e59d2afc 	ldr	r2, [sp, #2812]
  45c45c:	e5943000 	ldr	r3, [r4]
  45c460:	e2570000 	subs	r0, r7, #0	; 0x0
  45c464:	13a00001 	movne	r0, #1	; 0x1
  45c468:	e1520003 	cmp	r2, r3
  45c46c:	1a000002 	bne	45c47c <_ZN8SaveGame6ExistsEv+0x90>
  45c470:	e28ddfc1 	add	sp, sp, #772	; 0x304
  45c474:	e28ddb02 	add	sp, sp, #2048	; 0x800
  45c478:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  45c47c:	ebfc516a 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45c480:	00a2d0e8 	.word	0x00a2d0e8
