/* _ZN11MyBillboard15setPositionHackEv
 * MyBillboard::setPositionHack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30806
 * Address: 0x004695f0  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MyBillboard
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30806
 * Status: analysis listing
 */

004695f0 <_ZN11MyBillboard15setPositionHackEv>:
  4695f0:	e92d4030 	push	{r4, r5, lr}
  4695f4:	e59050f4 	ldr	r5, [r0, #244]
  4695f8:	e1a04000 	mov	r4, r0
  4695fc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  469600:	e59500d8 	ldr	r0, [r5, #216]
  469604:	e3500000 	cmp	r0, #0	; 0x0
  469608:	0a00001e 	beq	469688 <_ZN11MyBillboard15setPositionHackEv+0x98>
  46960c:	e3a01001 	mov	r1, #1	; 0x1
  469610:	eb08bdba 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  469614:	e59450f4 	ldr	r5, [r4, #244]
  469618:	e59510d8 	ldr	r1, [r5, #216]
  46961c:	e3510000 	cmp	r1, #0	; 0x0
  469620:	0a000027 	beq	4696c4 <_ZN11MyBillboard15setPositionHackEv+0xd4>
  469624:	e28d000c 	add	r0, sp, #12	; 0xc
  469628:	e2845004 	add	r5, r4, #4	; 0x4
  46962c:	eb08bcab 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  469630:	edd47a74 	flds	s15, [r4, #464]
  469634:	eddd6a03 	flds	s13, [sp, #12]
  469638:	ee766aa7 	fadds	s13, s13, s15
  46963c:	ed947a75 	flds	s14, [r4, #468]
  469640:	edd47a76 	flds	s15, [r4, #472]
  469644:	e5943004 	ldr	r3, [r4, #4]
  469648:	ed9d6a04 	flds	s12, [sp, #16]
  46964c:	e1a0100d 	mov	r1, sp
  469650:	e1a00005 	mov	r0, r5
  469654:	ee367a07 	fadds	s14, s12, s14
  469658:	edcd6a00 	fsts	s13, [sp]
  46965c:	eddd6a05 	flds	s13, [sp, #20]
  469660:	ee767aa7 	fadds	s15, s13, s15
  469664:	ed8d7a01 	fsts	s14, [sp, #4]
  469668:	edcd7a02 	fsts	s15, [sp, #8]
  46966c:	e1a0e00f 	mov	lr, pc
  469670:	e593f0a8 	ldr	pc, [r3, #168]
  469674:	e1a00005 	mov	r0, r5
  469678:	e3a01001 	mov	r1, #1	; 0x1
  46967c:	eb08bd9f 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  469680:	e28dd01c 	add	sp, sp, #28	; 0x1c
  469684:	e8bd8030 	pop	{r4, r5, pc}
  469688:	e59f005c 	ldr	r0, [pc, #92]	; 4696ec <_ZN11MyBillboard15setPositionHackEv+0xfc>
  46968c:	e3a010a6 	mov	r1, #166	; 0xa6
  469690:	e59f2058 	ldr	r2, [pc, #88]	; 4696f0 <_ZN11MyBillboard15setPositionHackEv+0x100>
  469694:	e59f3058 	ldr	r3, [pc, #88]	; 4696f4 <_ZN11MyBillboard15setPositionHackEv+0x104>
  469698:	e08f0000 	add	r0, pc, r0
  46969c:	e08f2002 	add	r2, pc, r2
  4696a0:	e08f3003 	add	r3, pc, r3
  4696a4:	ebfc1f35 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4696a8:	e59500d8 	ldr	r0, [r5, #216]
  4696ac:	e3a01001 	mov	r1, #1	; 0x1
  4696b0:	eb08bd92 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4696b4:	e59450f4 	ldr	r5, [r4, #244]
  4696b8:	e59510d8 	ldr	r1, [r5, #216]
  4696bc:	e3510000 	cmp	r1, #0	; 0x0
  4696c0:	1affffd7 	bne	469624 <_ZN11MyBillboard15setPositionHackEv+0x34>
  4696c4:	e59f002c 	ldr	r0, [pc, #44]	; 4696f8 <_ZN11MyBillboard15setPositionHackEv+0x108>
  4696c8:	e3a010a6 	mov	r1, #166	; 0xa6
  4696cc:	e59f2028 	ldr	r2, [pc, #40]	; 4696fc <_ZN11MyBillboard15setPositionHackEv+0x10c>
  4696d0:	e59f3028 	ldr	r3, [pc, #40]	; 469700 <_ZN11MyBillboard15setPositionHackEv+0x110>
  4696d4:	e08f0000 	add	r0, pc, r0
  4696d8:	e08f2002 	add	r2, pc, r2
  4696dc:	e08f3003 	add	r3, pc, r3
  4696e0:	ebfc1f26 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4696e4:	e59510d8 	ldr	r1, [r5, #216]
  4696e8:	eaffffcd 	b	469624 <_ZN11MyBillboard15setPositionHackEv+0x34>
  4696ec:	008c06fc 	.word	0x008c06fc
  4696f0:	008d003c 	.word	0x008d003c
  4696f4:	008c0730 	.word	0x008c0730
  4696f8:	008c06c0 	.word	0x008c06c0
  4696fc:	008d0000 	.word	0x008d0000
  469700:	008c06f4 	.word	0x008c06f4
