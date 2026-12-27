/* _ZN13BatchUserDataD1Ev
 * BatchUserData::~BatchUserData()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9080
 * Address: 0x0054e31c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:BatchUserData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9080
 * Status: analysis listing
 */

0054e31c <_ZN13BatchUserDataD1Ev>:
  54e31c:	e59f3054 	ldr	r3, [pc, #84]	; 54e378 <_ZN13BatchUserDataD1Ev+0x5c>
  54e320:	e59f2054 	ldr	r2, [pc, #84]	; 54e37c <_ZN13BatchUserDataD1Ev+0x60>
  54e324:	e08f3003 	add	r3, pc, r3
  54e328:	e92d4070 	push	{r4, r5, r6, lr}
  54e32c:	e7932002 	ldr	r2, [r3, r2]
  54e330:	e1a05000 	mov	r5, r0
  54e334:	e1a06000 	mov	r6, r0
  54e338:	e280408c 	add	r4, r0, #140	; 0x8c
  54e33c:	e2822008 	add	r2, r2, #8	; 0x8
  54e340:	e4852014 	str	r2, [r5], #20
  54e344:	e514300c 	ldr	r3, [r4, #-12]
  54e348:	e2530000 	subs	r0, r3, #0	; 0x0
  54e34c:	0a000000 	beq	54e354 <_ZN13BatchUserDataD1Ev+0x38>
  54e350:	ebf8f8c3 	bl	38c664 <_ZdlPv>
  54e354:	e244400c 	sub	r4, r4, #12	; 0xc
  54e358:	e1540005 	cmp	r4, r5
  54e35c:	1afffff8 	bne	54e344 <_ZN13BatchUserDataD1Ev+0x28>
  54e360:	e5960008 	ldr	r0, [r6, #8]
  54e364:	e3500000 	cmp	r0, #0	; 0x0
  54e368:	0a000000 	beq	54e370 <_ZN13BatchUserDataD1Ev+0x54>
  54e36c:	ebf8f8bc 	bl	38c664 <_ZdlPv>
  54e370:	e1a00006 	mov	r0, r6
  54e374:	e8bd8070 	pop	{r4, r5, r6, pc}
  54e378:	00937180 	.word	0x00937180
  54e37c:	00003d0c 	.word	0x00003d0c
