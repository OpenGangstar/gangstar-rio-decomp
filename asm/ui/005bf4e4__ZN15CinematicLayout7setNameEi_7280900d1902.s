/* _ZN15CinematicLayout7setNameEi
 * CinematicLayout::setName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14864
 * Address: 0x005bf4e4  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14864
 * Status: analysis listing
 */

005bf4e4 <_ZN15CinematicLayout7setNameEi>:
  5bf4e4:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bf4e8:	e59f4114 	ldr	r4, [pc, #276]	; 5bf604 <_ZN15CinematicLayout7setNameEi+0x120>
  5bf4ec:	e59f7114 	ldr	r7, [pc, #276]	; 5bf608 <_ZN15CinematicLayout7setNameEi+0x124>
  5bf4f0:	e1a0a000 	mov	sl, r0
  5bf4f4:	e08f4004 	add	r4, pc, r4
  5bf4f8:	e24dd044 	sub	sp, sp, #68	; 0x44
  5bf4fc:	e59a2004 	ldr	r2, [sl, #4]
  5bf500:	e7943007 	ldr	r3, [r4, r7]
  5bf504:	e3520000 	cmp	r2, #0	; 0x0
  5bf508:	e5933000 	ldr	r3, [r3]
  5bf50c:	e58d303c 	str	r3, [sp, #60]
  5bf510:	0a000027 	beq	5bf5b4 <_ZN15CinematicLayout7setNameEi+0xd0>
  5bf514:	e3710001 	cmn	r1, #1	; 0x1
  5bf518:	0a00002c 	beq	5bf5d0 <_ZN15CinematicLayout7setNameEi+0xec>
  5bf51c:	e59f20e8 	ldr	r2, [pc, #232]	; 5bf60c <_ZN15CinematicLayout7setNameEi+0x128>
  5bf520:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bf524:	e3403001 	movt	r3, #1	; 0x1
  5bf528:	e7942002 	ldr	r2, [r4, r2]
  5bf52c:	e5922000 	ldr	r2, [r2]
  5bf530:	e7920003 	ldr	r0, [r2, r3]
  5bf534:	ebfd9403 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bf538:	e1a01000 	mov	r1, r0
  5bf53c:	e28d2014 	add	r2, sp, #20	; 0x14
  5bf540:	e28d5004 	add	r5, sp, #4	; 0x4
  5bf544:	e28d0010 	add	r0, sp, #16	; 0x10
  5bf548:	e28d6018 	add	r6, sp, #24	; 0x18
  5bf54c:	ebf8d6bd 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bf550:	e1a00005 	mov	r0, r5
  5bf554:	e59d1010 	ldr	r1, [sp, #16]
  5bf558:	e3a08000 	mov	r8, #0	; 0x0
  5bf55c:	e5cd8004 	strb	r8, [sp, #4]
  5bf560:	e5cd8005 	strb	r8, [sp, #5]
  5bf564:	eb116750 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bf568:	e59a1004 	ldr	r1, [sl, #4]
  5bf56c:	e1a00006 	mov	r0, r6
  5bf570:	eb117ba4 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bf574:	e59f1094 	ldr	r1, [pc, #148]	; 5bf610 <_ZN15CinematicLayout7setNameEi+0x12c>
  5bf578:	e1a02005 	mov	r2, r5
  5bf57c:	e3a03001 	mov	r3, #1	; 0x1
  5bf580:	e08f1001 	add	r1, pc, r1
  5bf584:	e1a00006 	mov	r0, r6
  5bf588:	eb0f6d67 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bf58c:	e1a00006 	mov	r0, r6
  5bf590:	eb0f6914 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bf594:	e1a00005 	mov	r0, r5
  5bf598:	eb1164ca 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bf59c:	e59f3070 	ldr	r3, [pc, #112]	; 5bf614 <_ZN15CinematicLayout7setNameEi+0x130>
  5bf5a0:	e59d5010 	ldr	r5, [sp, #16]
  5bf5a4:	e7943003 	ldr	r3, [r4, r3]
  5bf5a8:	e245500c 	sub	r5, r5, #12	; 0xc
  5bf5ac:	e1550003 	cmp	r5, r3
  5bf5b0:	1a000009 	bne	5bf5dc <_ZN15CinematicLayout7setNameEi+0xf8>
  5bf5b4:	e7943007 	ldr	r3, [r4, r7]
  5bf5b8:	e59d203c 	ldr	r2, [sp, #60]
  5bf5bc:	e5933000 	ldr	r3, [r3]
  5bf5c0:	e1520003 	cmp	r2, r3
  5bf5c4:	1a00000d 	bne	5bf600 <_ZN15CinematicLayout7setNameEi+0x11c>
  5bf5c8:	e28dd044 	add	sp, sp, #68	; 0x44
  5bf5cc:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bf5d0:	e59f1040 	ldr	r1, [pc, #64]	; 5bf618 <_ZN15CinematicLayout7setNameEi+0x134>
  5bf5d4:	e08f1001 	add	r1, pc, r1
  5bf5d8:	eaffffd7 	b	5bf53c <_ZN15CinematicLayout7setNameEi+0x58>
  5bf5dc:	e2850008 	add	r0, r5, #8	; 0x8
  5bf5e0:	e3e01000 	mvn	r1, #0	; 0x0
  5bf5e4:	eb1b123d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bf5e8:	e1500008 	cmp	r0, r8
  5bf5ec:	cafffff0 	bgt	5bf5b4 <_ZN15CinematicLayout7setNameEi+0xd0>
  5bf5f0:	e1a00005 	mov	r0, r5
  5bf5f4:	e1a01008 	mov	r1, r8
  5bf5f8:	ebf73360 	bl	38c380 <_Z10CustomFreePvi>
  5bf5fc:	eaffffec 	b	5bf5b4 <_ZN15CinematicLayout7setNameEi+0xd0>
  5bf600:	ebf6c509 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bf604:	008c5fb0 	.word	0x008c5fb0
  5bf608:	00004038 	.word	0x00004038
  5bf60c:	000047e0 	.word	0x000047e0
  5bf610:	00792564 	.word	0x00792564
  5bf614:	000041b8 	.word	0x000041b8
  5bf618:	007b4f10 	.word	0x007b4f10
