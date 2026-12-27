/* _ZN11CWalkingHud12showSpyGaugeEb
 * CWalkingHud::showSpyGauge(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18525
 * Address: 0x00426908  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18525
 * Status: analysis listing
 */

00426908 <_ZN11CWalkingHud12showSpyGaugeEb>:
  426908:	e3510000 	cmp	r1, #0	; 0x0
  42690c:	e92d40d0 	push	{r4, r6, r7, lr}
  426910:	e1a04000 	mov	r4, r0
  426914:	1a00000c 	bne	42694c <_ZN11CWalkingHud12showSpyGaugeEb+0x44>
  426918:	e5903010 	ldr	r3, [r0, #16]
  42691c:	e59330e0 	ldr	r3, [r3, #224]
  426920:	e1a00003 	mov	r0, r3
  426924:	e5933000 	ldr	r3, [r3]
  426928:	e1a0e00f 	mov	lr, pc
  42692c:	e593f010 	ldr	pc, [r3, #16]
  426930:	e1c460d8 	ldrd	r6, [r4, #8]
  426934:	e3e00402 	mvn	r0, #33554432	; 0x2000000
  426938:	e3e01000 	mvn	r1, #0	; 0x0
  42693c:	e0062000 	and	r2, r6, r0
  426940:	e0073001 	and	r3, r7, r1
  426944:	e1c420f8 	strd	r2, [r4, #8]
  426948:	e8bd80d0 	pop	{r4, r6, r7, pc}
  42694c:	e5903010 	ldr	r3, [r0, #16]
  426950:	e59330e0 	ldr	r3, [r3, #224]
  426954:	e1a00003 	mov	r0, r3
  426958:	e5933000 	ldr	r3, [r3]
  42695c:	e1a0e00f 	mov	lr, pc
  426960:	e593f014 	ldr	pc, [r3, #20]
  426964:	e1c460d8 	ldrd	r6, [r4, #8]
  426968:	e3a00402 	mov	r0, #33554432	; 0x2000000
  42696c:	e3a01000 	mov	r1, #0	; 0x0
  426970:	e1862000 	orr	r2, r6, r0
  426974:	e1873001 	orr	r3, r7, r1
  426978:	e1c420f8 	strd	r2, [r4, #8]
  42697c:	e8bd80d0 	pop	{r4, r6, r7, pc}
