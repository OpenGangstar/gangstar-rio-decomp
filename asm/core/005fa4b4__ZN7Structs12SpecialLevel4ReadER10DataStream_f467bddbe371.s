/* _ZN7Structs12SpecialLevel4ReadER10DataStream
 * Structs::SpecialLevel::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20425
 * Address: 0x005fa4b4  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20425
 * Status: analysis listing
 */

005fa4b4 <_ZN7Structs12SpecialLevel4ReadER10DataStream>:
  5fa4b4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5fa4b8:	e1a04000 	mov	r4, r0
  5fa4bc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5fa4c0:	e1a00001 	mov	r0, r1
  5fa4c4:	e1a05001 	mov	r5, r1
  5fa4c8:	ebfcebc6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5fa4cc:	e5840000 	str	r0, [r4]
  5fa4d0:	e1a00005 	mov	r0, r5
  5fa4d4:	ebfcebc3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5fa4d8:	e2841008 	add	r1, r4, #8	; 0x8
  5fa4dc:	e5840004 	str	r0, [r4, #4]
  5fa4e0:	e1a00005 	mov	r0, r5
  5fa4e4:	ebfcec5a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fa4e8:	e284100c 	add	r1, r4, #12	; 0xc
  5fa4ec:	e1a00005 	mov	r0, r5
  5fa4f0:	ebfcec57 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fa4f4:	e1a00005 	mov	r0, r5
  5fa4f8:	ebfcebba 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5fa4fc:	e5941014 	ldr	r1, [r4, #20]
  5fa500:	e5947010 	ldr	r7, [r4, #16]
  5fa504:	e3a03000 	mov	r3, #0	; 0x0
  5fa508:	e58d3004 	str	r3, [sp, #4]
  5fa50c:	e0672001 	rsb	r2, r7, r1
  5fa510:	e1a02142 	asr	r2, r2, #2
  5fa514:	e1500002 	cmp	r0, r2
  5fa518:	2a000012 	bcs	5fa568 <_ZN7Structs12SpecialLevel4ReadER10DataStream+0xb4>
  5fa51c:	e0870100 	add	r0, r7, r0, lsl #2
  5fa520:	e5840014 	str	r0, [r4, #20]
  5fa524:	e0670000 	rsb	r0, r7, r0
  5fa528:	e1b00120 	lsrs	r0, r0, #2
  5fa52c:	13a08000 	movne	r8, #0	; 0x0
  5fa530:	11a06008 	movne	r6, r8
  5fa534:	0a000009 	beq	5fa560 <_ZN7Structs12SpecialLevel4ReadER10DataStream+0xac>
  5fa538:	e1a00005 	mov	r0, r5
  5fa53c:	e2866001 	add	r6, r6, #1	; 0x1
  5fa540:	ebfceba8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5fa544:	e7870108 	str	r0, [r7, r8, lsl #2]
  5fa548:	e1a08006 	mov	r8, r6
  5fa54c:	e5947010 	ldr	r7, [r4, #16]
  5fa550:	e5943014 	ldr	r3, [r4, #20]
  5fa554:	e0673003 	rsb	r3, r7, r3
  5fa558:	e1560143 	cmp	r6, r3, asr #2
  5fa55c:	3afffff5 	bcc	5fa538 <_ZN7Structs12SpecialLevel4ReadER10DataStream+0x84>
  5fa560:	e28dd008 	add	sp, sp, #8	; 0x8
  5fa564:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5fa568:	e0622000 	rsb	r2, r2, r0
  5fa56c:	e28d3004 	add	r3, sp, #4	; 0x4
  5fa570:	e2840010 	add	r0, r4, #16	; 0x10
  5fa574:	ebf965ab 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  5fa578:	e5940014 	ldr	r0, [r4, #20]
  5fa57c:	e5947010 	ldr	r7, [r4, #16]
  5fa580:	eaffffe7 	b	5fa524 <_ZN7Structs12SpecialLevel4ReadER10DataStream+0x70>
