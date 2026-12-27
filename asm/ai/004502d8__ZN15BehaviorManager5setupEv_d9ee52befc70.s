/* _ZN15BehaviorManager5setupEv
 * BehaviorManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26755
 * Address: 0x004502d8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 26755
 * Status: analysis listing
 */

004502d8 <_ZN15BehaviorManager5setupEv>:
  4502d8:	e59f3048 	ldr	r3, [pc, #72]	; 450328 <_ZN15BehaviorManager5setupEv+0x50>
  4502dc:	e92d4070 	push	{r4, r5, r6, lr}
  4502e0:	e79f4003 	ldr	r4, [pc, r3]
  4502e4:	e5943000 	ldr	r3, [r4]
  4502e8:	e3530000 	cmp	r3, #0	; 0x0
  4502ec:	18bd8070 	popne	{r4, r5, r6, pc}
  4502f0:	e59f1034 	ldr	r1, [pc, #52]	; 45032c <_ZN15BehaviorManager5setupEv+0x54>
  4502f4:	e3a02029 	mov	r2, #41	; 0x29
  4502f8:	e3a03001 	mov	r3, #1	; 0x1
  4502fc:	e3a00008 	mov	r0, #8	; 0x8
  450300:	e08f1001 	add	r1, pc, r1
  450304:	ebfcefe8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  450308:	e1a05000 	mov	r5, r0
  45030c:	ebffffde 	bl	45028c <_ZN15BehaviorManagerC1Ev>
  450310:	e59f1018 	ldr	r1, [pc, #24]	; 450330 <_ZN15BehaviorManager5setupEv+0x58>
  450314:	e1a00005 	mov	r0, r5
  450318:	e5845000 	str	r5, [r4]
  45031c:	e08f1001 	add	r1, pc, r1
  450320:	e8bd4070 	pop	{r4, r5, r6, lr}
  450324:	ea000022 	b	4503b4 <_ZN15BehaviorManager4loadEPKc>
  450328:	00a38b08 	.word	0x00a38b08
  45032c:	008e6a7c 	.word	0x008e6a7c
  450330:	008e6aac 	.word	0x008e6aac
