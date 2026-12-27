/* _ZNK18ConsumableSelector6draw2dEv
 * ConsumableSelector::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 823
 * Address: 0x004298ec  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 823
 * Status: analysis listing
 */

004298ec <_ZNK18ConsumableSelector6draw2dEv>:
  4298ec:	e92d4010 	push	{r4, lr}
  4298f0:	e5903024 	ldr	r3, [r0, #36]
  4298f4:	e1a04000 	mov	r4, r0
  4298f8:	e3130001 	tst	r3, #1	; 0x1
  4298fc:	08bd8010 	popeq	{r4, pc}
  429900:	e59f3048 	ldr	r3, [pc, #72]	; 429950 <_ZNK18ConsumableSelector6draw2dEv+0x64>
  429904:	e79f3003 	ldr	r3, [pc, r3]
  429908:	e5930000 	ldr	r0, [r3]
  42990c:	eb02331f 	bl	4b6590 <_ZN6Player22showConsumableSelectorEv>
  429910:	e3500000 	cmp	r0, #0	; 0x0
  429914:	08bd8010 	popeq	{r4, pc}
  429918:	e1a00004 	mov	r0, r4
  42991c:	eb004348 	bl	43a644 <_ZNK13SlideSelector6draw2dEv>
  429920:	e1a00004 	mov	r0, r4
  429924:	eb002369 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  429928:	ed947b1e 	vldr	d7, [r4, #120]
  42992c:	eeb57b40 	fcmpzd	d7
  429930:	eef1fa10 	fmstat
  429934:	0a000002 	beq	429944 <_ZNK18ConsumableSelector6draw2dEv+0x58>
  429938:	e1a00004 	mov	r0, r4
  42993c:	e8bd4010 	pop	{r4, lr}
  429940:	ea002407 	b	432964 <_ZNK10HudElement10resetAlphaEv>
  429944:	e1a00004 	mov	r0, r4
  429948:	eb00004e 	bl	429a88 <_ZNK18ConsumableSelector8drawAmmoEv>
  42994c:	eafffff9 	b	429938 <_ZNK18ConsumableSelector6draw2dEv+0x4c>
  429950:	00a5f2e8 	.word	0x00a5f2e8
