/* _ZN11CDrivingHud8showCashEb
 * CDrivingHud::showCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24954
 * Address: 0x003f2a34  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24954
 * Status: analysis listing
 */

003f2a34 <_ZN11CDrivingHud8showCashEb>:
  3f2a34:	e3510000 	cmp	r1, #0	; 0x0
  3f2a38:	e92d00f0 	push	{r4, r5, r6, r7}
  3f2a3c:	e1c060d8 	ldrd	r6, [r0, #8]
  3f2a40:	13a04a02 	movne	r4, #8192	; 0x2000
  3f2a44:	13a05000 	movne	r5, #0	; 0x0
  3f2a48:	03e04a02 	mvneq	r4, #8192	; 0x2000
  3f2a4c:	03e05000 	mvneq	r5, #0	; 0x0
  3f2a50:	11862004 	orrne	r2, r6, r4
  3f2a54:	11873005 	orrne	r3, r7, r5
  3f2a58:	00062004 	andeq	r2, r6, r4
  3f2a5c:	00073005 	andeq	r3, r7, r5
  3f2a60:	e1c020f8 	strd	r2, [r0, #8]
  3f2a64:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3f2a68:	e12fff1e 	bx	lr
