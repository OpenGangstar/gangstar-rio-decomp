/* _ZN7DayTime7setTimeEii
 * DayTime::setTime(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18209
 * Address: 0x005d2478  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 18209
 * Status: analysis listing
 */

005d2478 <_ZN7DayTime7setTimeEii>:
  5d2478:	e30a3aab 	movw	r3, #43691	; 0xaaab
  5d247c:	e308c889 	movw	ip, #34953	; 0x8889
  5d2480:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  5d2484:	e348c888 	movt	ip, #34952	; 0x8888
  5d2488:	e92d0070 	push	{r4, r5, r6}
  5d248c:	e1a06fc1 	asr	r6, r1, #31
  5d2490:	e0c34193 	smull	r4, r3, r3, r1
  5d2494:	e1a05fc2 	asr	r5, r2, #31
  5d2498:	e0cc429c 	smull	r4, ip, ip, r2
  5d249c:	e30e4e80 	movw	r4, #61056	; 0xee80
  5d24a0:	e3404036 	movt	r4, #54	; 0x36
  5d24a4:	e08cc002 	add	ip, ip, r2
  5d24a8:	e0663143 	rsb	r3, r6, r3, asr #2
  5d24ac:	e065c2cc 	rsb	ip, r5, ip, asr #5
  5d24b0:	e0833083 	add	r3, r3, r3, lsl #1
  5d24b4:	e1a0530c 	lsl	r5, ip, #6
  5d24b8:	e0411183 	sub	r1, r1, r3, lsl #3
  5d24bc:	e045c10c 	sub	ip, r5, ip, lsl #2
  5d24c0:	e0040194 	mul	r4, r4, r1
  5d24c4:	e06c2002 	rsb	r2, ip, r2
  5d24c8:	e30e1a60 	movw	r1, #60000	; 0xea60
  5d24cc:	e0224291 	mla	r2, r1, r2, r4
  5d24d0:	e1a03fc2 	asr	r3, r2, #31
  5d24d4:	e1c021f0 	strd	r2, [r0, #16]
  5d24d8:	e8bd0070 	pop	{r4, r5, r6}
  5d24dc:	e12fff1e 	bx	lr
