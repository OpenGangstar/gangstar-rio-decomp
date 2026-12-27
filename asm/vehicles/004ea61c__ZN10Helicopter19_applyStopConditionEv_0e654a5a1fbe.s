/* _ZN10Helicopter19_applyStopConditionEv
 * Helicopter::_applyStopCondition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13062
 * Address: 0x004ea61c  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 13062
 * Status: analysis listing
 */

004ea61c <_ZN10Helicopter19_applyStopConditionEv>:
  4ea61c:	e92d4010 	push	{r4, lr}
  4ea620:	e1a03000 	mov	r3, r0
  4ea624:	e59002dc 	ldr	r0, [r0, #732]
  4ea628:	e3500000 	cmp	r0, #0	; 0x0
  4ea62c:	da00000e 	ble	4ea66c <_ZN10Helicopter19_applyStopConditionEv+0x50>
  4ea630:	e59312e0 	ldr	r1, [r3, #736]
  4ea634:	edd17a0c 	flds	s15, [r1, #48]
  4ea638:	eef57a40 	fcmpzs	s15
  4ea63c:	eef1fa10 	fmstat
  4ea640:	03a02000 	moveq	r2, #0	; 0x0
  4ea644:	0a000004 	beq	4ea65c <_ZN10Helicopter19_applyStopConditionEv+0x40>
  4ea648:	ea00001a 	b	4ea6b8 <_ZN10Helicopter19_applyStopConditionEv+0x9c>
  4ea64c:	edd17a0c 	flds	s15, [r1, #48]
  4ea650:	eef57a40 	fcmpzs	s15
  4ea654:	eef1fa10 	fmstat
  4ea658:	1a000016 	bne	4ea6b8 <_ZN10Helicopter19_applyStopConditionEv+0x9c>
  4ea65c:	e2822001 	add	r2, r2, #1	; 0x1
  4ea660:	e2811050 	add	r1, r1, #80	; 0x50
  4ea664:	e1520000 	cmp	r2, r0
  4ea668:	1afffff7 	bne	4ea64c <_ZN10Helicopter19_applyStopConditionEv+0x30>
  4ea66c:	e5d320fc 	ldrb	r2, [r3, #252]
  4ea670:	e3a01000 	mov	r1, #0	; 0x0
  4ea674:	e3120001 	tst	r2, #1	; 0x1
  4ea678:	18bd8010 	popne	{r4, pc}
  4ea67c:	ed937a26 	flds	s14, [r3, #152]
  4ea680:	eddf7a11 	flds	s15, [pc, #68]
  4ea684:	eeb47ae7 	fcmpes	s14, s15
  4ea688:	eef1fa10 	fmstat
  4ea68c:	88bd8010 	pophi	{r4, pc}
  4ea690:	e5d3254e 	ldrb	r2, [r3, #1358]
  4ea694:	e3520000 	cmp	r2, #0	; 0x0
  4ea698:	08bd8010 	popeq	{r4, pc}
  4ea69c:	e3510000 	cmp	r1, #0	; 0x0
  4ea6a0:	18bd8010 	popne	{r4, pc}
  4ea6a4:	e1a00003 	mov	r0, r3
  4ea6a8:	e5933000 	ldr	r3, [r3]
  4ea6ac:	e1a0e00f 	mov	lr, pc
  4ea6b0:	e593f0c4 	ldr	pc, [r3, #196]
  4ea6b4:	e8bd8010 	pop	{r4, pc}
  4ea6b8:	e5d320fc 	ldrb	r2, [r3, #252]
  4ea6bc:	e3a01001 	mov	r1, #1	; 0x1
  4ea6c0:	e3120001 	tst	r2, #1	; 0x1
  4ea6c4:	0affffec 	beq	4ea67c <_ZN10Helicopter19_applyStopConditionEv+0x60>
  4ea6c8:	e8bd8010 	pop	{r4, pc}
  4ea6cc:	3d4ccccd 	.word	0x3d4ccccd
