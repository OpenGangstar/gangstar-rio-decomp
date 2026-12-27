/* _ZN7Structs12SpecialLevelD1Ev
 * Structs::SpecialLevel::~SpecialLevel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25977
 * Address: 0x00413358  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25977
 * Status: analysis listing
 */

00413358 <_ZN7Structs12SpecialLevelD1Ev>:
  413358:	e92d4070 	push	{r4, r5, r6, lr}
  41335c:	e1a04000 	mov	r4, r0
  413360:	e5900010 	ldr	r0, [r0, #16]
  413364:	e3500000 	cmp	r0, #0	; 0x0
  413368:	0a000001 	beq	413374 <_ZN7Structs12SpecialLevelD1Ev+0x1c>
  41336c:	e3a01000 	mov	r1, #0	; 0x0
  413370:	ebfde402 	bl	38c380 <_Z10CustomFreePvi>
  413374:	e594600c 	ldr	r6, [r4, #12]
  413378:	e59f306c 	ldr	r3, [pc, #108]	; 4133ec <_ZN7Structs12SpecialLevelD1Ev+0x94>
  41337c:	e246600c 	sub	r6, r6, #12	; 0xc
  413380:	e79f5003 	ldr	r5, [pc, r3]
  413384:	e1560005 	cmp	r6, r5
  413388:	1a000005 	bne	4133a4 <_ZN7Structs12SpecialLevelD1Ev+0x4c>
  41338c:	e5946008 	ldr	r6, [r4, #8]
  413390:	e246600c 	sub	r6, r6, #12	; 0xc
  413394:	e1550006 	cmp	r5, r6
  413398:	1a00000a 	bne	4133c8 <_ZN7Structs12SpecialLevelD1Ev+0x70>
  41339c:	e1a00004 	mov	r0, r4
  4133a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4133a4:	e2860008 	add	r0, r6, #8	; 0x8
  4133a8:	e3e01000 	mvn	r1, #0	; 0x0
  4133ac:	eb21c2cb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4133b0:	e3500000 	cmp	r0, #0	; 0x0
  4133b4:	cafffff4 	bgt	41338c <_ZN7Structs12SpecialLevelD1Ev+0x34>
  4133b8:	e1a00006 	mov	r0, r6
  4133bc:	e3a01000 	mov	r1, #0	; 0x0
  4133c0:	ebfde3ee 	bl	38c380 <_Z10CustomFreePvi>
  4133c4:	eafffff0 	b	41338c <_ZN7Structs12SpecialLevelD1Ev+0x34>
  4133c8:	e2860008 	add	r0, r6, #8	; 0x8
  4133cc:	e3e01000 	mvn	r1, #0	; 0x0
  4133d0:	eb21c2c2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4133d4:	e3500000 	cmp	r0, #0	; 0x0
  4133d8:	caffffef 	bgt	41339c <_ZN7Structs12SpecialLevelD1Ev+0x44>
  4133dc:	e1a00006 	mov	r0, r6
  4133e0:	e3a01000 	mov	r1, #0	; 0x0
  4133e4:	ebfde3e5 	bl	38c380 <_Z10CustomFreePvi>
  4133e8:	eaffffeb 	b	41339c <_ZN7Structs12SpecialLevelD1Ev+0x44>
  4133ec:	00a762dc 	.word	0x00a762dc
