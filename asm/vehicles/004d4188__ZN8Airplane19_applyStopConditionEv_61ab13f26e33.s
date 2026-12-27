/* _ZN8Airplane19_applyStopConditionEv
 * Airplane::_applyStopCondition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10986
 * Address: 0x004d4188  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 10986
 * Status: analysis listing
 */

004d4188 <_ZN8Airplane19_applyStopConditionEv>:
  4d4188:	e92d4010 	push	{r4, lr}
  4d418c:	e1a03000 	mov	r3, r0
  4d4190:	e59002dc 	ldr	r0, [r0, #732]
  4d4194:	e3500000 	cmp	r0, #0	; 0x0
  4d4198:	da00000e 	ble	4d41d8 <_ZN8Airplane19_applyStopConditionEv+0x50>
  4d419c:	e59312e0 	ldr	r1, [r3, #736]
  4d41a0:	edd17a0c 	flds	s15, [r1, #48]
  4d41a4:	eef57a40 	fcmpzs	s15
  4d41a8:	eef1fa10 	fmstat
  4d41ac:	03a02000 	moveq	r2, #0	; 0x0
  4d41b0:	0a000004 	beq	4d41c8 <_ZN8Airplane19_applyStopConditionEv+0x40>
  4d41b4:	ea00001a 	b	4d4224 <_ZN8Airplane19_applyStopConditionEv+0x9c>
  4d41b8:	edd17a0c 	flds	s15, [r1, #48]
  4d41bc:	eef57a40 	fcmpzs	s15
  4d41c0:	eef1fa10 	fmstat
  4d41c4:	1a000016 	bne	4d4224 <_ZN8Airplane19_applyStopConditionEv+0x9c>
  4d41c8:	e2822001 	add	r2, r2, #1	; 0x1
  4d41cc:	e2811050 	add	r1, r1, #80	; 0x50
  4d41d0:	e1520000 	cmp	r2, r0
  4d41d4:	1afffff7 	bne	4d41b8 <_ZN8Airplane19_applyStopConditionEv+0x30>
  4d41d8:	e5d320fc 	ldrb	r2, [r3, #252]
  4d41dc:	e3a01000 	mov	r1, #0	; 0x0
  4d41e0:	e3120001 	tst	r2, #1	; 0x1
  4d41e4:	18bd8010 	popne	{r4, pc}
  4d41e8:	ed937a26 	flds	s14, [r3, #152]
  4d41ec:	eddf7a11 	flds	s15, [pc, #68]
  4d41f0:	eeb47ae7 	fcmpes	s14, s15
  4d41f4:	eef1fa10 	fmstat
  4d41f8:	88bd8010 	pophi	{r4, pc}
  4d41fc:	e5d3254e 	ldrb	r2, [r3, #1358]
  4d4200:	e3520000 	cmp	r2, #0	; 0x0
  4d4204:	08bd8010 	popeq	{r4, pc}
  4d4208:	e3510000 	cmp	r1, #0	; 0x0
  4d420c:	18bd8010 	popne	{r4, pc}
  4d4210:	e1a00003 	mov	r0, r3
  4d4214:	e5933000 	ldr	r3, [r3]
  4d4218:	e1a0e00f 	mov	lr, pc
  4d421c:	e593f0c4 	ldr	pc, [r3, #196]
  4d4220:	e8bd8010 	pop	{r4, pc}
  4d4224:	e5d320fc 	ldrb	r2, [r3, #252]
  4d4228:	e3a01001 	mov	r1, #1	; 0x1
  4d422c:	e3120001 	tst	r2, #1	; 0x1
  4d4230:	0affffec 	beq	4d41e8 <_ZN8Airplane19_applyStopConditionEv+0x60>
  4d4234:	e8bd8010 	pop	{r4, pc}
  4d4238:	3d4ccccd 	.word	0x3d4ccccd
