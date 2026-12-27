/* _ZN15TouchScreenBaseC1Ev
 * TouchScreenBase::TouchScreenBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22003
 * Address: 0x0052f460  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22003
 * Status: analysis listing
 */

0052f460 <_ZN15TouchScreenBaseC1Ev>:
  52f460:	e59f30a0 	ldr	r3, [pc, #160]	; 52f508 <_ZN15TouchScreenBaseC1Ev+0xa8>
  52f464:	e2801e19 	add	r1, r0, #400	; 0x190
  52f468:	e92d05f0 	push	{r4, r5, r6, r7, r8, sl}
  52f46c:	e59fa098 	ldr	sl, [pc, #152]	; 52f50c <_ZN15TouchScreenBaseC1Ev+0xac>
  52f470:	e08f3003 	add	r3, pc, r3
  52f474:	e28050e8 	add	r5, r0, #232	; 0xe8
  52f478:	e2804e12 	add	r4, r0, #288	; 0x120
  52f47c:	e2808040 	add	r8, r0, #64	; 0x40
  52f480:	e2807078 	add	r7, r0, #120	; 0x78
  52f484:	e28060b0 	add	r6, r0, #176	; 0xb0
  52f488:	e793a00a 	ldr	sl, [r3, sl]
  52f48c:	e280cf56 	add	ip, r0, #344	; 0x158
  52f490:	ed9f7b1a 	vldr	d7, [pc, #104]	; 52f500 <_ZN15TouchScreenBaseC1Ev+0xa0>
  52f494:	e3a03000 	mov	r3, #0	; 0x0
  52f498:	e28aa008 	add	sl, sl, #8	; 0x8
  52f49c:	e5c03028 	strb	r3, [r0, #40]
  52f4a0:	e580a000 	str	sl, [r0]
  52f4a4:	e5c03034 	strb	r3, [r0, #52]
  52f4a8:	e5c8302c 	strb	r3, [r8, #44]
  52f4ac:	e5c83020 	strb	r3, [r8, #32]
  52f4b0:	e5c7302c 	strb	r3, [r7, #44]
  52f4b4:	e5c73020 	strb	r3, [r7, #32]
  52f4b8:	e5c6302c 	strb	r3, [r6, #44]
  52f4bc:	e5c63020 	strb	r3, [r6, #32]
  52f4c0:	e5c5302c 	strb	r3, [r5, #44]
  52f4c4:	e5c53020 	strb	r3, [r5, #32]
  52f4c8:	e5c4302c 	strb	r3, [r4, #44]
  52f4cc:	e5c43020 	strb	r3, [r4, #32]
  52f4d0:	ec554b17 	vmov	r4, r5, d7
  52f4d4:	e5cc302c 	strb	r3, [ip, #44]
  52f4d8:	e5cc3020 	strb	r3, [ip, #32]
  52f4dc:	e5c1302c 	strb	r3, [r1, #44]
  52f4e0:	e5c13020 	strb	r3, [r1, #32]
  52f4e4:	e3a01f72 	mov	r1, #456	; 0x1c8
  52f4e8:	e18040f1 	strd	r4, [r0, r1]
  52f4ec:	e3a01001 	mov	r1, #1	; 0x1
  52f4f0:	e58031d4 	str	r3, [r0, #468]
  52f4f4:	e5c011d0 	strb	r1, [r0, #464]
  52f4f8:	e8bd05f0 	pop	{r4, r5, r6, r7, r8, sl}
  52f4fc:	e12fff1e 	bx	lr
  52f500:	00000000 	.word	0x00000000
  52f504:	00000000 	.word	0x00000000
  52f508:	00956034 	.word	0x00956034
  52f50c:	000039f4 	.word	0x000039f4
