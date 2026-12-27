/* _ZN11CDrivingHud12showSpyGaugeEb
 * CDrivingHud::showSpyGauge(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26639
 * Address: 0x003f292c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26639
 * Status: analysis listing
 */

003f292c <_ZN11CDrivingHud12showSpyGaugeEb>:
  3f292c:	e3510000 	cmp	r1, #0	; 0x0
  3f2930:	e92d40d0 	push	{r4, r6, r7, lr}
  3f2934:	e1a04000 	mov	r4, r0
  3f2938:	1a00000c 	bne	3f2970 <_ZN11CDrivingHud12showSpyGaugeEb+0x44>
  3f293c:	e5903010 	ldr	r3, [r0, #16]
  3f2940:	e59330e0 	ldr	r3, [r3, #224]
  3f2944:	e1a00003 	mov	r0, r3
  3f2948:	e5933000 	ldr	r3, [r3]
  3f294c:	e1a0e00f 	mov	lr, pc
  3f2950:	e593f010 	ldr	pc, [r3, #16]
  3f2954:	e1c460d8 	ldrd	r6, [r4, #8]
  3f2958:	e3e00402 	mvn	r0, #33554432	; 0x2000000
  3f295c:	e3e01000 	mvn	r1, #0	; 0x0
  3f2960:	e0062000 	and	r2, r6, r0
  3f2964:	e0073001 	and	r3, r7, r1
  3f2968:	e1c420f8 	strd	r2, [r4, #8]
  3f296c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  3f2970:	e5903010 	ldr	r3, [r0, #16]
  3f2974:	e59330e0 	ldr	r3, [r3, #224]
  3f2978:	e1a00003 	mov	r0, r3
  3f297c:	e5933000 	ldr	r3, [r3]
  3f2980:	e1a0e00f 	mov	lr, pc
  3f2984:	e593f014 	ldr	pc, [r3, #20]
  3f2988:	e1c460d8 	ldrd	r6, [r4, #8]
  3f298c:	e3a00402 	mov	r0, #33554432	; 0x2000000
  3f2990:	e3a01000 	mov	r1, #0	; 0x0
  3f2994:	e1862000 	orr	r2, r6, r0
  3f2998:	e1873001 	orr	r3, r7, r1
  3f299c:	e1c420f8 	strd	r2, [r4, #8]
  3f29a0:	e8bd80d0 	pop	{r4, r6, r7, pc}
