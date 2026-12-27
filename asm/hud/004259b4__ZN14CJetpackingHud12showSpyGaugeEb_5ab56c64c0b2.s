/* _ZN14CJetpackingHud12showSpyGaugeEb
 * CJetpackingHud::showSpyGauge(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13472
 * Address: 0x004259b4  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CJetpackingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13472
 * Status: analysis listing
 */

004259b4 <_ZN14CJetpackingHud12showSpyGaugeEb>:
  4259b4:	e3510000 	cmp	r1, #0	; 0x0
  4259b8:	e92d40d0 	push	{r4, r6, r7, lr}
  4259bc:	e1a04000 	mov	r4, r0
  4259c0:	1a00000c 	bne	4259f8 <_ZN14CJetpackingHud12showSpyGaugeEb+0x44>
  4259c4:	e5903010 	ldr	r3, [r0, #16]
  4259c8:	e59330e0 	ldr	r3, [r3, #224]
  4259cc:	e1a00003 	mov	r0, r3
  4259d0:	e5933000 	ldr	r3, [r3]
  4259d4:	e1a0e00f 	mov	lr, pc
  4259d8:	e593f010 	ldr	pc, [r3, #16]
  4259dc:	e1c460d8 	ldrd	r6, [r4, #8]
  4259e0:	e3e00402 	mvn	r0, #33554432	; 0x2000000
  4259e4:	e3e01000 	mvn	r1, #0	; 0x0
  4259e8:	e0062000 	and	r2, r6, r0
  4259ec:	e0073001 	and	r3, r7, r1
  4259f0:	e1c420f8 	strd	r2, [r4, #8]
  4259f4:	e8bd80d0 	pop	{r4, r6, r7, pc}
  4259f8:	e5903010 	ldr	r3, [r0, #16]
  4259fc:	e59330e0 	ldr	r3, [r3, #224]
  425a00:	e1a00003 	mov	r0, r3
  425a04:	e5933000 	ldr	r3, [r3]
  425a08:	e1a0e00f 	mov	lr, pc
  425a0c:	e593f014 	ldr	pc, [r3, #20]
  425a10:	e1c460d8 	ldrd	r6, [r4, #8]
  425a14:	e3a00402 	mov	r0, #33554432	; 0x2000000
  425a18:	e3a01000 	mov	r1, #0	; 0x0
  425a1c:	e1862000 	orr	r2, r6, r0
  425a20:	e1873001 	orr	r3, r7, r1
  425a24:	e1c420f8 	strd	r2, [r4, #8]
  425a28:	e8bd80d0 	pop	{r4, r6, r7, pc}
