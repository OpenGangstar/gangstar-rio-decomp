/* _ZN7Mission15removeConditionEP17IMissionCondition
 * Mission::removeCondition(IMissionCondition*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32495
 * Address: 0x005cc464  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 32495
 * Status: analysis listing
 */

005cc464 <_ZN7Mission15removeConditionEP17IMissionCondition>:
  5cc464:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5cc468:	e59030a4 	ldr	r3, [r0, #164]
  5cc46c:	e1a04000 	mov	r4, r0
  5cc470:	e1a07001 	mov	r7, r1
  5cc474:	e3530000 	cmp	r3, #0	; 0x0
  5cc478:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  5cc47c:	e3510000 	cmp	r1, #0	; 0x0
  5cc480:	0a00001e 	beq	5cc500 <_ZN7Mission15removeConditionEP17IMissionCondition+0x9c>
  5cc484:	e3a05000 	mov	r5, #0	; 0x0
  5cc488:	e2806084 	add	r6, r0, #132	; 0x84
  5cc48c:	e1a01005 	mov	r1, r5
  5cc490:	e1a08005 	mov	r8, r5
  5cc494:	ea000005 	b	5cc4b0 <_ZN7Mission15removeConditionEP17IMissionCondition+0x4c>
  5cc498:	e3510000 	cmp	r1, #0	; 0x0
  5cc49c:	15062008 	strne	r2, [r6, #-8]
  5cc4a0:	e2855001 	add	r5, r5, #1	; 0x1
  5cc4a4:	159430a4 	ldrne	r3, [r4, #164]
  5cc4a8:	e1550003 	cmp	r5, r3
  5cc4ac:	aa00000c 	bge	5cc4e4 <_ZN7Mission15removeConditionEP17IMissionCondition+0x80>
  5cc4b0:	e4962004 	ldr	r2, [r6], #4
  5cc4b4:	e1520007 	cmp	r2, r7
  5cc4b8:	1afffff6 	bne	5cc498 <_ZN7Mission15removeConditionEP17IMissionCondition+0x34>
  5cc4bc:	e5973000 	ldr	r3, [r7]
  5cc4c0:	e1a00007 	mov	r0, r7
  5cc4c4:	e1a0e00f 	mov	lr, pc
  5cc4c8:	e593f004 	ldr	pc, [r3, #4]
  5cc4cc:	e5068004 	str	r8, [r6, #-4]
  5cc4d0:	e59430a4 	ldr	r3, [r4, #164]
  5cc4d4:	e2855001 	add	r5, r5, #1	; 0x1
  5cc4d8:	e3a01001 	mov	r1, #1	; 0x1
  5cc4dc:	e1550003 	cmp	r5, r3
  5cc4e0:	bafffff2 	blt	5cc4b0 <_ZN7Mission15removeConditionEP17IMissionCondition+0x4c>
  5cc4e4:	e283201f 	add	r2, r3, #31	; 0x1f
  5cc4e8:	e2433001 	sub	r3, r3, #1	; 0x1
  5cc4ec:	e58430a4 	str	r3, [r4, #164]
  5cc4f0:	e3a03000 	mov	r3, #0	; 0x0
  5cc4f4:	e0844102 	add	r4, r4, r2, lsl #2
  5cc4f8:	e5843004 	str	r3, [r4, #4]
  5cc4fc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5cc500:	e2802084 	add	r2, r0, #132	; 0x84
  5cc504:	e1a00001 	mov	r0, r1
  5cc508:	ea000005 	b	5cc524 <_ZN7Mission15removeConditionEP17IMissionCondition+0xc0>
  5cc50c:	e3500000 	cmp	r0, #0	; 0x0
  5cc510:	15021008 	strne	r1, [r2, #-8]
  5cc514:	159430a4 	ldrne	r3, [r4, #164]
  5cc518:	e2877001 	add	r7, r7, #1	; 0x1
  5cc51c:	e1530007 	cmp	r3, r7
  5cc520:	daffffef 	ble	5cc4e4 <_ZN7Mission15removeConditionEP17IMissionCondition+0x80>
  5cc524:	e4921004 	ldr	r1, [r2], #4
  5cc528:	e3510000 	cmp	r1, #0	; 0x0
  5cc52c:	1afffff6 	bne	5cc50c <_ZN7Mission15removeConditionEP17IMissionCondition+0xa8>
  5cc530:	e5021004 	str	r1, [r2, #-4]
  5cc534:	e3a00001 	mov	r0, #1	; 0x1
  5cc538:	e59430a4 	ldr	r3, [r4, #164]
  5cc53c:	eafffff5 	b	5cc518 <_ZN7Mission15removeConditionEP17IMissionCondition+0xb4>
