/* _ZNK18ConsumableSelector9isVisibleEv
 * ConsumableSelector::isVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22156
 * Address: 0x00429bf0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22156
 * Status: analysis listing
 */

00429bf0 <_ZNK18ConsumableSelector9isVisibleEv>:
  429bf0:	e59f3034 	ldr	r3, [pc, #52]	; 429c2c <_ZNK18ConsumableSelector9isVisibleEv+0x3c>
  429bf4:	e92d4010 	push	{r4, lr}
  429bf8:	e79f3003 	ldr	r3, [pc, r3]
  429bfc:	e1a04000 	mov	r4, r0
  429c00:	e5930000 	ldr	r0, [r3]
  429c04:	e3500000 	cmp	r0, #0	; 0x0
  429c08:	0a000002 	beq	429c18 <_ZNK18ConsumableSelector9isVisibleEv+0x28>
  429c0c:	eb02325f 	bl	4b6590 <_ZN6Player22showConsumableSelectorEv>
  429c10:	e3500000 	cmp	r0, #0	; 0x0
  429c14:	1a000001 	bne	429c20 <_ZNK18ConsumableSelector9isVisibleEv+0x30>
  429c18:	e3a00000 	mov	r0, #0	; 0x0
  429c1c:	e8bd8010 	pop	{r4, pc}
  429c20:	e1a00004 	mov	r0, r4
  429c24:	e8bd4010 	pop	{r4, lr}
  429c28:	ea00446e 	b	43ade8 <_ZNK13SlideSelector9isVisibleEv>
  429c2c:	00a5eff4 	.word	0x00a5eff4
