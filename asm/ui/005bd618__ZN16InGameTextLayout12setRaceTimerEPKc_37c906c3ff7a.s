/* _ZN16InGameTextLayout12setRaceTimerEPKc
 * InGameTextLayout::setRaceTimer(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11656
 * Address: 0x005bd618  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11656
 * Status: analysis listing
 */

005bd618 <_ZN16InGameTextLayout12setRaceTimerEPKc>:
  5bd618:	e59f30a0 	ldr	r3, [pc, #160]	; 5bd6c0 <_ZN16InGameTextLayout12setRaceTimerEPKc+0xa8>
  5bd61c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bd620:	e79f6003 	ldr	r6, [pc, r3]
  5bd624:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5bd628:	e3a07000 	mov	r7, #0	; 0x0
  5bd62c:	e1a0a000 	mov	sl, r0
  5bd630:	e1a0000d 	mov	r0, sp
  5bd634:	e5cd7000 	strb	r7, [sp]
  5bd638:	e28d5020 	add	r5, sp, #32	; 0x20
  5bd63c:	e5963000 	ldr	r3, [r6]
  5bd640:	e3a08002 	mov	r8, #2	; 0x2
  5bd644:	e5cd7001 	strb	r7, [sp, #1]
  5bd648:	e1a0400d 	mov	r4, sp
  5bd64c:	e58d3044 	str	r3, [sp, #68]
  5bd650:	eb116f15 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd654:	eeb17b0c 	fconstd	d7, #28
  5bd658:	e59a1004 	ldr	r1, [sl, #4]
  5bd65c:	e1a00005 	mov	r0, r5
  5bd660:	e5cd700d 	strb	r7, [sp, #13]
  5bd664:	e5cd800c 	strb	r8, [sp, #12]
  5bd668:	ed8d7b04 	vstr	d7, [sp, #16]
  5bd66c:	ed8d7b06 	vstr	d7, [sp, #24]
  5bd670:	eb118364 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd674:	e59f1048 	ldr	r1, [pc, #72]	; 5bd6c4 <_ZN16InGameTextLayout12setRaceTimerEPKc+0xac>
  5bd678:	e1a03008 	mov	r3, r8
  5bd67c:	e1a0200d 	mov	r2, sp
  5bd680:	e1a00005 	mov	r0, r5
  5bd684:	e08f1001 	add	r1, pc, r1
  5bd688:	eb0f7527 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd68c:	e1a00005 	mov	r0, r5
  5bd690:	eb0f70d4 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd694:	e28d000c 	add	r0, sp, #12	; 0xc
  5bd698:	eb116c8a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd69c:	e1a0000d 	mov	r0, sp
  5bd6a0:	eb116c88 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd6a4:	e59d2044 	ldr	r2, [sp, #68]
  5bd6a8:	e5963000 	ldr	r3, [r6]
  5bd6ac:	e1520003 	cmp	r2, r3
  5bd6b0:	1a000001 	bne	5bd6bc <_ZN16InGameTextLayout12setRaceTimerEPKc+0xa4>
  5bd6b4:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5bd6b8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bd6bc:	ebf6ccda 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bd6c0:	008cbebc 	.word	0x008cbebc
  5bd6c4:	007942c4 	.word	0x007942c4
