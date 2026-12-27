/* _ZNK7DayTime8TestTimeEii
 * DayTime::TestTime(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7702
 * Address: 0x005d2614  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 7702
 * Status: analysis listing
 */

005d2614 <_ZNK7DayTime8TestTimeEii>:
  5d2614:	e3083889 	movw	r3, #34953	; 0x8889
  5d2618:	e30ece80 	movw	ip, #61056	; 0xee80
  5d261c:	e3483888 	movt	r3, #34952	; 0x8888
  5d2620:	e340c036 	movt	ip, #54	; 0x36
  5d2624:	e92d00f0 	push	{r4, r5, r6, r7}
  5d2628:	e1a05fc2 	asr	r5, r2, #31
  5d262c:	e0c37293 	smull	r7, r3, r3, r2
  5d2630:	e30a4aab 	movw	r4, #43691	; 0xaaab
  5d2634:	e3424aaa 	movt	r4, #10922	; 0x2aaa
  5d2638:	e590601c 	ldr	r6, [r0, #28]
  5d263c:	e0833002 	add	r3, r3, r2
  5d2640:	e06532c3 	rsb	r3, r5, r3, asr #5
  5d2644:	e0831001 	add	r1, r3, r1
  5d2648:	e1a05303 	lsl	r5, r3, #6
  5d264c:	e0c47194 	smull	r7, r4, r4, r1
  5d2650:	e1a07fc1 	asr	r7, r1, #31
  5d2654:	e0453103 	sub	r3, r5, r3, lsl #2
  5d2658:	e0632002 	rsb	r2, r3, r2
  5d265c:	e30e3a60 	movw	r3, #60000	; 0xea60
  5d2660:	e0030293 	mul	r3, r3, r2
  5d2664:	e0674144 	rsb	r4, r7, r4, asr #2
  5d2668:	e0844084 	add	r4, r4, r4, lsl #1
  5d266c:	e0412184 	sub	r2, r1, r4, lsl #3
  5d2670:	e022329c 	mla	r2, ip, r2, r3
  5d2674:	e1a03fc2 	asr	r3, r2, #31
  5d2678:	e1560003 	cmp	r6, r3
  5d267c:	ca00000a 	bgt	5d26ac <_ZNK7DayTime8TestTimeEii+0x98>
  5d2680:	0a000006 	beq	5d26a0 <_ZNK7DayTime8TestTimeEii+0x8c>
  5d2684:	e590c014 	ldr	ip, [r0, #20]
  5d2688:	e3a01000 	mov	r1, #0	; 0x0
  5d268c:	e15c0003 	cmp	ip, r3
  5d2690:	aa000007 	bge	5d26b4 <_ZNK7DayTime8TestTimeEii+0xa0>
  5d2694:	e6ef0071 	uxtb	r0, r1
  5d2698:	e8bd00f0 	pop	{r4, r5, r6, r7}
  5d269c:	e12fff1e 	bx	lr
  5d26a0:	e5901018 	ldr	r1, [r0, #24]
  5d26a4:	e1510002 	cmp	r1, r2
  5d26a8:	9afffff5 	bls	5d2684 <_ZNK7DayTime8TestTimeEii+0x70>
  5d26ac:	e3a00000 	mov	r0, #0	; 0x0
  5d26b0:	eafffff8 	b	5d2698 <_ZNK7DayTime8TestTimeEii+0x84>
  5d26b4:	13a01001 	movne	r1, #1	; 0x1
  5d26b8:	1afffff5 	bne	5d2694 <_ZNK7DayTime8TestTimeEii+0x80>
  5d26bc:	e5900010 	ldr	r0, [r0, #16]
  5d26c0:	e1500002 	cmp	r0, r2
  5d26c4:	23a01001 	movcs	r1, #1	; 0x1
  5d26c8:	eafffff1 	b	5d2694 <_ZNK7DayTime8TestTimeEii+0x80>
