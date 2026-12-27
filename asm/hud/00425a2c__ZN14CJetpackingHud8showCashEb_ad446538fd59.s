/* _ZN14CJetpackingHud8showCashEb
 * CJetpackingHud::showCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12448
 * Address: 0x00425a2c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CJetpackingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12448
 * Status: analysis listing
 */

00425a2c <_ZN14CJetpackingHud8showCashEb>:
  425a2c:	e3510000 	cmp	r1, #0	; 0x0
  425a30:	e92d00f0 	push	{r4, r5, r6, r7}
  425a34:	e1c060d8 	ldrd	r6, [r0, #8]
  425a38:	13a04a02 	movne	r4, #8192	; 0x2000
  425a3c:	13a05000 	movne	r5, #0	; 0x0
  425a40:	03e04a02 	mvneq	r4, #8192	; 0x2000
  425a44:	03e05000 	mvneq	r5, #0	; 0x0
  425a48:	11862004 	orrne	r2, r6, r4
  425a4c:	11873005 	orrne	r3, r7, r5
  425a50:	00062004 	andeq	r2, r6, r4
  425a54:	00073005 	andeq	r3, r7, r5
  425a58:	e1c020f8 	strd	r2, [r0, #8]
  425a5c:	e8bd00f0 	pop	{r4, r5, r6, r7}
  425a60:	e12fff1e 	bx	lr
