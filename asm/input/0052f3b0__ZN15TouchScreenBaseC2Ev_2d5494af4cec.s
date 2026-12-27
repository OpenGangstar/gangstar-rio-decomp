/* _ZN15TouchScreenBaseC2Ev
 * TouchScreenBase::TouchScreenBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15240
 * Address: 0x0052f3b0  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15240
 * Status: analysis listing
 */

0052f3b0 <_ZN15TouchScreenBaseC2Ev>:
  52f3b0:	e59f30a0 	ldr	r3, [pc, #160]	; 52f458 <_ZN15TouchScreenBaseC2Ev+0xa8>
  52f3b4:	e2801e19 	add	r1, r0, #400	; 0x190
  52f3b8:	e92d05f0 	push	{r4, r5, r6, r7, r8, sl}
  52f3bc:	e59fa098 	ldr	sl, [pc, #152]	; 52f45c <_ZN15TouchScreenBaseC2Ev+0xac>
  52f3c0:	e08f3003 	add	r3, pc, r3
  52f3c4:	e28050e8 	add	r5, r0, #232	; 0xe8
  52f3c8:	e2804e12 	add	r4, r0, #288	; 0x120
  52f3cc:	e2808040 	add	r8, r0, #64	; 0x40
  52f3d0:	e2807078 	add	r7, r0, #120	; 0x78
  52f3d4:	e28060b0 	add	r6, r0, #176	; 0xb0
  52f3d8:	e793a00a 	ldr	sl, [r3, sl]
  52f3dc:	e280cf56 	add	ip, r0, #344	; 0x158
  52f3e0:	ed9f7b1a 	vldr	d7, [pc, #104]	; 52f450 <_ZN15TouchScreenBaseC2Ev+0xa0>
  52f3e4:	e3a03000 	mov	r3, #0	; 0x0
  52f3e8:	e28aa008 	add	sl, sl, #8	; 0x8
  52f3ec:	e5c03028 	strb	r3, [r0, #40]
  52f3f0:	e580a000 	str	sl, [r0]
  52f3f4:	e5c03034 	strb	r3, [r0, #52]
  52f3f8:	e5c8302c 	strb	r3, [r8, #44]
  52f3fc:	e5c83020 	strb	r3, [r8, #32]
  52f400:	e5c7302c 	strb	r3, [r7, #44]
  52f404:	e5c73020 	strb	r3, [r7, #32]
  52f408:	e5c6302c 	strb	r3, [r6, #44]
  52f40c:	e5c63020 	strb	r3, [r6, #32]
  52f410:	e5c5302c 	strb	r3, [r5, #44]
  52f414:	e5c53020 	strb	r3, [r5, #32]
  52f418:	e5c4302c 	strb	r3, [r4, #44]
  52f41c:	e5c43020 	strb	r3, [r4, #32]
  52f420:	ec554b17 	vmov	r4, r5, d7
  52f424:	e5cc302c 	strb	r3, [ip, #44]
  52f428:	e5cc3020 	strb	r3, [ip, #32]
  52f42c:	e5c1302c 	strb	r3, [r1, #44]
  52f430:	e5c13020 	strb	r3, [r1, #32]
  52f434:	e3a01f72 	mov	r1, #456	; 0x1c8
  52f438:	e18040f1 	strd	r4, [r0, r1]
  52f43c:	e3a01001 	mov	r1, #1	; 0x1
  52f440:	e58031d4 	str	r3, [r0, #468]
  52f444:	e5c011d0 	strb	r1, [r0, #464]
  52f448:	e8bd05f0 	pop	{r4, r5, r6, r7, r8, sl}
  52f44c:	e12fff1e 	bx	lr
  52f450:	00000000 	.word	0x00000000
  52f454:	00000000 	.word	0x00000000
  52f458:	009560e4 	.word	0x009560e4
  52f45c:	000039f4 	.word	0x000039f4
