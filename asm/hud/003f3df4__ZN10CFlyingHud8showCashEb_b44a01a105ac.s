/* _ZN10CFlyingHud8showCashEb
 * CFlyingHud::showCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30372
 * Address: 0x003f3df4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30372
 * Status: analysis listing
 */

003f3df4 <_ZN10CFlyingHud8showCashEb>:
  3f3df4:	e3510000 	cmp	r1, #0	; 0x0
  3f3df8:	e92d00f0 	push	{r4, r5, r6, r7}
  3f3dfc:	e1c060d8 	ldrd	r6, [r0, #8]
  3f3e00:	13a04a02 	movne	r4, #8192	; 0x2000
  3f3e04:	13a05000 	movne	r5, #0	; 0x0
  3f3e08:	03e04a02 	mvneq	r4, #8192	; 0x2000
  3f3e0c:	03e05000 	mvneq	r5, #0	; 0x0
  3f3e10:	11862004 	orrne	r2, r6, r4
  3f3e14:	11873005 	orrne	r3, r7, r5
  3f3e18:	00062004 	andeq	r2, r6, r4
  3f3e1c:	00073005 	andeq	r3, r7, r5
  3f3e20:	e1c020f8 	strd	r2, [r0, #8]
  3f3e24:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3f3e28:	e12fff1e 	bx	lr
