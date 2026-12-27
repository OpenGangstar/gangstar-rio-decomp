/* _ZN13LightZoneInfo10removeTimeEi
 * LightZoneInfo::removeTime(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12628
 * Address: 0x0050f604  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12628
 * Status: analysis listing
 */

0050f604 <_ZN13LightZoneInfo10removeTimeEi>:
  50f604:	e3a030d8 	mov	r3, #216	; 0xd8
  50f608:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  50f60c:	e5902018 	ldr	r2, [r0, #24]
  50f610:	e0030193 	mul	r3, r3, r1
  50f614:	e1a04000 	mov	r4, r0
  50f618:	e1a05001 	mov	r5, r1
  50f61c:	e3a01018 	mov	r1, #24	; 0x18
  50f620:	e24dd0d8 	sub	sp, sp, #216	; 0xd8
  50f624:	e7821003 	str	r1, [r2, r3]
  50f628:	e5900018 	ldr	r0, [r0, #24]
  50f62c:	e594301c 	ldr	r3, [r4, #28]
  50f630:	e0603003 	rsb	r3, r0, r3
  50f634:	e1a031c3 	asr	r3, r3, #3
  50f638:	e0832183 	add	r2, r3, r3, lsl #3
  50f63c:	e0833082 	add	r3, r3, r2, lsl #1
  50f640:	e0633483 	rsb	r3, r3, r3, lsl #9
  50f644:	e0833903 	add	r3, r3, r3, lsl #18
  50f648:	e2631000 	rsb	r1, r3, #0	; 0x0
  50f64c:	e3510001 	cmp	r1, #1	; 0x1
  50f650:	9a000009 	bls	50f67c <_ZN13LightZoneInfo10removeTimeEi+0x78>
  50f654:	eb00185b 	bl	5157c8 <_ZN6glitch4core8heapsortI11TimedValuesEEvPT_i>
  50f658:	e594201c 	ldr	r2, [r4, #28]
  50f65c:	e5943018 	ldr	r3, [r4, #24]
  50f660:	e0633002 	rsb	r3, r3, r2
  50f664:	e1a031c3 	asr	r3, r3, #3
  50f668:	e0832183 	add	r2, r3, r3, lsl #3
  50f66c:	e0833082 	add	r3, r3, r2, lsl #1
  50f670:	e0633483 	rsb	r3, r3, r3, lsl #9
  50f674:	e0833903 	add	r3, r3, r3, lsl #18
  50f678:	e2631000 	rsb	r1, r3, #0	; 0x0
  50f67c:	e1a0000d 	mov	r0, sp
  50f680:	e2418001 	sub	r8, r1, #1	; 0x1
  50f684:	ebfff844 	bl	50d79c <_ZN11TimedValuesC1Ev>
  50f688:	e594701c 	ldr	r7, [r4, #28]
  50f68c:	e5941018 	ldr	r1, [r4, #24]
  50f690:	e1a0600d 	mov	r6, sp
  50f694:	e0613007 	rsb	r3, r1, r7
  50f698:	e1a031c3 	asr	r3, r3, #3
  50f69c:	e0832183 	add	r2, r3, r3, lsl #3
  50f6a0:	e0833082 	add	r3, r3, r2, lsl #1
  50f6a4:	e0633483 	rsb	r3, r3, r3, lsl #9
  50f6a8:	e0833903 	add	r3, r3, r3, lsl #18
  50f6ac:	e2632000 	rsb	r2, r3, #0	; 0x0
  50f6b0:	e1580002 	cmp	r8, r2
  50f6b4:	2a00001e 	bcs	50f734 <_ZN13LightZoneInfo10removeTimeEi+0x130>
  50f6b8:	e3a030d8 	mov	r3, #216	; 0xd8
  50f6bc:	e0281893 	mla	r8, r3, r8, r1
  50f6c0:	e1580007 	cmp	r8, r7
  50f6c4:	0a000007 	beq	50f6e8 <_ZN13LightZoneInfo10removeTimeEi+0xe4>
  50f6c8:	e1a06008 	mov	r6, r8
  50f6cc:	e5963010 	ldr	r3, [r6, #16]
  50f6d0:	e28660d8 	add	r6, r6, #216	; 0xd8
  50f6d4:	e2530000 	subs	r0, r3, #0	; 0x0
  50f6d8:	0a000000 	beq	50f6e0 <_ZN13LightZoneInfo10removeTimeEi+0xdc>
  50f6dc:	ebf9f3e0 	bl	38c664 <_ZdlPv>
  50f6e0:	e1560007 	cmp	r6, r7
  50f6e4:	1afffff8 	bne	50f6cc <_ZN13LightZoneInfo10removeTimeEi+0xc8>
  50f6e8:	e584801c 	str	r8, [r4, #28]
  50f6ec:	e59d0010 	ldr	r0, [sp, #16]
  50f6f0:	e3500000 	cmp	r0, #0	; 0x0
  50f6f4:	0a000000 	beq	50f6fc <_ZN13LightZoneInfo10removeTimeEi+0xf8>
  50f6f8:	ebf9f3d9 	bl	38c664 <_ZdlPv>
  50f6fc:	e594201c 	ldr	r2, [r4, #28]
  50f700:	e5943018 	ldr	r3, [r4, #24]
  50f704:	e0633002 	rsb	r3, r3, r2
  50f708:	e1a031c3 	asr	r3, r3, #3
  50f70c:	e0832183 	add	r2, r3, r3, lsl #3
  50f710:	e0833082 	add	r3, r3, r2, lsl #1
  50f714:	e0633483 	rsb	r3, r3, r3, lsl #9
  50f718:	e0833903 	add	r3, r3, r3, lsl #18
  50f71c:	e2633000 	rsb	r3, r3, #0	; 0x0
  50f720:	e1550003 	cmp	r5, r3
  50f724:	22435001 	subcs	r5, r3, #1	; 0x1
  50f728:	e1a00005 	mov	r0, r5
  50f72c:	e28dd0d8 	add	sp, sp, #216	; 0xd8
  50f730:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  50f734:	e0622008 	rsb	r2, r2, r8
  50f738:	e1a01007 	mov	r1, r7
  50f73c:	e1a0300d 	mov	r3, sp
  50f740:	e2840018 	add	r0, r4, #24	; 0x18
  50f744:	eb001fd1 	bl	517690 <_ZNSt6vectorI11TimedValuesSaIS0_EE6insertEN9__gnu_cxx17__normal_iteratorIPS0_S2_EEjRKS0_>
  50f748:	eaffffe7 	b	50f6ec <_ZN13LightZoneInfo10removeTimeEi+0xe8>
