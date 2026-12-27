/* _ZNK18ConsumableSelector8drawAmmoEv
 * ConsumableSelector::drawAmmo() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17678
 * Address: 0x00429a88  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17678
 * Status: analysis listing
 */

00429a88 <_ZNK18ConsumableSelector8drawAmmoEv>:
  429a88:	e59f305c 	ldr	r3, [pc, #92]	; 429aec <_ZNK18ConsumableSelector8drawAmmoEv+0x64>
  429a8c:	e92d4030 	push	{r4, r5, lr}
  429a90:	e79f3003 	ldr	r3, [pc, r3]
  429a94:	e24dd014 	sub	sp, sp, #20	; 0x14
  429a98:	e1a04000 	mov	r4, r0
  429a9c:	e5933000 	ldr	r3, [r3]
  429aa0:	e5932b64 	ldr	r2, [r3, #2916]
  429aa4:	e0833102 	add	r3, r3, r2, lsl #2
  429aa8:	e5930b54 	ldr	r0, [r3, #2900]
  429aac:	eb0174cd 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  429ab0:	e1a05000 	mov	r5, r0
  429ab4:	ebfd9edd 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  429ab8:	e594c0c0 	ldr	ip, [r4, #192]
  429abc:	e28d2010 	add	r2, sp, #16	; 0x10
  429ac0:	e59430c4 	ldr	r3, [r4, #196]
  429ac4:	e1a01005 	mov	r1, r5
  429ac8:	e522c004 	str	ip, [r2, #-4]!
  429acc:	e3500e32 	cmp	r0, #800	; 0x320
  429ad0:	e1a00004 	mov	r0, r4
  429ad4:	a3e0c001 	mvnge	ip, #1	; 0x1
  429ad8:	b3a0c001 	movlt	ip, #1	; 0x1
  429adc:	e58dc000 	str	ip, [sp]
  429ae0:	eb000002 	bl	429af0 <_ZNK18ConsumableSelector10drawNumberEiRiii>
  429ae4:	e28dd014 	add	sp, sp, #20	; 0x14
  429ae8:	e8bd8030 	pop	{r4, r5, pc}
  429aec:	00a5f15c 	.word	0x00a5f15c
