/* _ZN11CWalkingHud8showCashEb
 * CWalkingHud::showCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15085
 * Address: 0x00426980  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15085
 * Status: analysis listing
 */

00426980 <_ZN11CWalkingHud8showCashEb>:
  426980:	e3510000 	cmp	r1, #0	; 0x0
  426984:	e92d00f0 	push	{r4, r5, r6, r7}
  426988:	e1c060d8 	ldrd	r6, [r0, #8]
  42698c:	13a04a02 	movne	r4, #8192	; 0x2000
  426990:	13a05000 	movne	r5, #0	; 0x0
  426994:	03e04a02 	mvneq	r4, #8192	; 0x2000
  426998:	03e05000 	mvneq	r5, #0	; 0x0
  42699c:	11862004 	orrne	r2, r6, r4
  4269a0:	11873005 	orrne	r3, r7, r5
  4269a4:	00062004 	andeq	r2, r6, r4
  4269a8:	00073005 	andeq	r3, r7, r5
  4269ac:	e1c020f8 	strd	r2, [r0, #8]
  4269b0:	e8bd00f0 	pop	{r4, r5, r6, r7}
  4269b4:	e12fff1e 	bx	lr
