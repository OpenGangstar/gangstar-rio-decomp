/* _ZNK14WeaponSelector6draw2dEv
 * WeaponSelector::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35489
 * Address: 0x0043cd3c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35489
 * Status: analysis listing
 */

0043cd3c <_ZNK14WeaponSelector6draw2dEv>:
  43cd3c:	e92d4010 	push	{r4, lr}
  43cd40:	e5903024 	ldr	r3, [r0, #36]
  43cd44:	e1a04000 	mov	r4, r0
  43cd48:	e3130001 	tst	r3, #1	; 0x1
  43cd4c:	08bd8010 	popeq	{r4, pc}
  43cd50:	e59f3048 	ldr	r3, [pc, #72]	; 43cda0 <_ZNK14WeaponSelector6draw2dEv+0x64>
  43cd54:	e79f3003 	ldr	r3, [pc, r3]
  43cd58:	e5930000 	ldr	r0, [r3]
  43cd5c:	eb01e5c3 	bl	4b6470 <_ZN6Player18showWeaponSelectorEv>
  43cd60:	e3500000 	cmp	r0, #0	; 0x0
  43cd64:	08bd8010 	popeq	{r4, pc}
  43cd68:	e1a00004 	mov	r0, r4
  43cd6c:	ebfff634 	bl	43a644 <_ZNK13SlideSelector6draw2dEv>
  43cd70:	e1a00004 	mov	r0, r4
  43cd74:	ebffd655 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  43cd78:	ed947b1e 	vldr	d7, [r4, #120]
  43cd7c:	eeb57b40 	fcmpzd	d7
  43cd80:	eef1fa10 	fmstat
  43cd84:	0a000002 	beq	43cd94 <_ZNK14WeaponSelector6draw2dEv+0x58>
  43cd88:	e1a00004 	mov	r0, r4
  43cd8c:	e8bd4010 	pop	{r4, lr}
  43cd90:	eaffd6f3 	b	432964 <_ZNK10HudElement10resetAlphaEv>
  43cd94:	e1a00004 	mov	r0, r4
  43cd98:	eb000067 	bl	43cf3c <_ZNK14WeaponSelector8drawAmmoEv>
  43cd9c:	eafffff9 	b	43cd88 <_ZNK14WeaponSelector6draw2dEv+0x4c>
  43cda0:	00a4be98 	.word	0x00a4be98
