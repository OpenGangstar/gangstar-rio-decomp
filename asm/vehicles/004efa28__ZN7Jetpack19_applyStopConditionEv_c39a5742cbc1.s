/* _ZN7Jetpack19_applyStopConditionEv
 * Jetpack::_applyStopCondition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23712
 * Address: 0x004efa28  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 23712
 * Status: analysis listing
 */

004efa28 <_ZN7Jetpack19_applyStopConditionEv>:
  4efa28:	e92d4010 	push	{r4, lr}
  4efa2c:	e1a03000 	mov	r3, r0
  4efa30:	e59002dc 	ldr	r0, [r0, #732]
  4efa34:	e3500000 	cmp	r0, #0	; 0x0
  4efa38:	da00000e 	ble	4efa78 <_ZN7Jetpack19_applyStopConditionEv+0x50>
  4efa3c:	e59312e0 	ldr	r1, [r3, #736]
  4efa40:	edd17a0c 	flds	s15, [r1, #48]
  4efa44:	eef57a40 	fcmpzs	s15
  4efa48:	eef1fa10 	fmstat
  4efa4c:	03a02000 	moveq	r2, #0	; 0x0
  4efa50:	0a000004 	beq	4efa68 <_ZN7Jetpack19_applyStopConditionEv+0x40>
  4efa54:	ea00001a 	b	4efac4 <_ZN7Jetpack19_applyStopConditionEv+0x9c>
  4efa58:	edd17a0c 	flds	s15, [r1, #48]
  4efa5c:	eef57a40 	fcmpzs	s15
  4efa60:	eef1fa10 	fmstat
  4efa64:	1a000016 	bne	4efac4 <_ZN7Jetpack19_applyStopConditionEv+0x9c>
  4efa68:	e2822001 	add	r2, r2, #1	; 0x1
  4efa6c:	e2811050 	add	r1, r1, #80	; 0x50
  4efa70:	e1520000 	cmp	r2, r0
  4efa74:	1afffff7 	bne	4efa58 <_ZN7Jetpack19_applyStopConditionEv+0x30>
  4efa78:	e5d320fc 	ldrb	r2, [r3, #252]
  4efa7c:	e3a01000 	mov	r1, #0	; 0x0
  4efa80:	e3120001 	tst	r2, #1	; 0x1
  4efa84:	18bd8010 	popne	{r4, pc}
  4efa88:	ed937a26 	flds	s14, [r3, #152]
  4efa8c:	eddf7a11 	flds	s15, [pc, #68]
  4efa90:	eeb47ae7 	fcmpes	s14, s15
  4efa94:	eef1fa10 	fmstat
  4efa98:	88bd8010 	pophi	{r4, pc}
  4efa9c:	e5d3254e 	ldrb	r2, [r3, #1358]
  4efaa0:	e3520000 	cmp	r2, #0	; 0x0
  4efaa4:	08bd8010 	popeq	{r4, pc}
  4efaa8:	e3510000 	cmp	r1, #0	; 0x0
  4efaac:	18bd8010 	popne	{r4, pc}
  4efab0:	e1a00003 	mov	r0, r3
  4efab4:	e5933000 	ldr	r3, [r3]
  4efab8:	e1a0e00f 	mov	lr, pc
  4efabc:	e593f0c4 	ldr	pc, [r3, #196]
  4efac0:	e8bd8010 	pop	{r4, pc}
  4efac4:	e5d320fc 	ldrb	r2, [r3, #252]
  4efac8:	e3a01001 	mov	r1, #1	; 0x1
  4efacc:	e3120001 	tst	r2, #1	; 0x1
  4efad0:	0affffec 	beq	4efa88 <_ZN7Jetpack19_applyStopConditionEv+0x60>
  4efad4:	e8bd8010 	pop	{r4, pc}
  4efad8:	3d4ccccd 	.word	0x3d4ccccd
