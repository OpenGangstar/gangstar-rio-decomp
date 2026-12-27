/* _ZNK10Background6draw2dEv
 * Background::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19266
 * Address: 0x00428548  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19266
 * Status: analysis listing
 */

00428548 <_ZNK10Background6draw2dEv>:
  428548:	e92d4030 	push	{r4, r5, lr}
  42854c:	e5d03068 	ldrb	r3, [r0, #104]
  428550:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  428554:	e1a04000 	mov	r4, r0
  428558:	e3530000 	cmp	r3, #0	; 0x0
  42855c:	0a00001a 	beq	4285cc <_ZNK10Background6draw2dEv+0x84>
  428560:	e59f0074 	ldr	r0, [pc, #116]	; 4285dc <_ZNK10Background6draw2dEv+0x94>
  428564:	e3073abc 	movw	r3, #31420	; 0x7abc
  428568:	e3403001 	movt	r3, #1	; 0x1
  42856c:	e28d1014 	add	r1, sp, #20	; 0x14
  428570:	e79f0000 	ldr	r0, [pc, r0]
  428574:	e28d2010 	add	r2, sp, #16	; 0x10
  428578:	e590c000 	ldr	ip, [r0]
  42857c:	e1a0000c 	mov	r0, ip
  428580:	e79c3003 	ldr	r3, [ip, r3]
  428584:	e593500c 	ldr	r5, [r3, #12]
  428588:	ebfdc236 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  42858c:	e59de014 	ldr	lr, [sp, #20]
  428590:	e3a01000 	mov	r1, #0	; 0x0
  428594:	e7c7101f 	bfc	r1, #0, #8
  428598:	e3a0c000 	mov	ip, #0	; 0x0
  42859c:	e7cf141f 	bfc	r1, #8, #8
  4285a0:	e1a00005 	mov	r0, r5
  4285a4:	e58de008 	str	lr, [sp, #8]
  4285a8:	e7d7181f 	bfc	r1, #16, #8
  4285ac:	e59de010 	ldr	lr, [sp, #16]
  4285b0:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  4285b4:	e1a0300c 	mov	r3, ip
  4285b8:	e1a0200d 	mov	r2, sp
  4285bc:	e58dc000 	str	ip, [sp]
  4285c0:	e58de00c 	str	lr, [sp, #12]
  4285c4:	e58dc004 	str	ip, [sp, #4]
  4285c8:	eb0dd7a6 	bl	79e468 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  4285cc:	e1a00004 	mov	r0, r4
  4285d0:	eb00296b 	bl	432b84 <_ZNK10HudElement6draw2dEv>
  4285d4:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4285d8:	e8bd8030 	pop	{r4, r5, pc}
  4285dc:	00a61714 	.word	0x00a61714
