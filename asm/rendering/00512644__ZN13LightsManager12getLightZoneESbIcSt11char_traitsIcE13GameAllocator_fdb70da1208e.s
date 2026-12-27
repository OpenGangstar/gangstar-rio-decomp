/* _ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE
 * LightsManager::getLightZone(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2329
 * Address: 0x00512644  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 2329
 * Status: analysis listing
 */

00512644 <_ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  512644:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  512648:	e5903004 	ldr	r3, [r0, #4]
  51264c:	e590a000 	ldr	sl, [r0]
  512650:	e06a3003 	rsb	r3, sl, r3
  512654:	e1a031c3 	asr	r3, r3, #3
  512658:	e0839083 	add	r9, r3, r3, lsl #1
  51265c:	e0899209 	add	r9, r9, r9, lsl #4
  512660:	e0899409 	add	r9, r9, r9, lsl #8
  512664:	e0899809 	add	r9, r9, r9, lsl #16
  512668:	e0939109 	adds	r9, r3, r9, lsl #2
  51266c:	0a000018 	beq	5126d4 <_ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  512670:	e3a03000 	mov	r3, #0	; 0x0
  512674:	e5917000 	ldr	r7, [r1]
  512678:	e1a04003 	mov	r4, r3
  51267c:	ea000001 	b	512688 <_ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44>
  512680:	e1590004 	cmp	r9, r4
  512684:	9a000012 	bls	5126d4 <_ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  512688:	e0833103 	add	r3, r3, r3, lsl #2
  51268c:	e517500c 	ldr	r5, [r7, #-12]
  512690:	e1a01007 	mov	r1, r7
  512694:	e2844001 	add	r4, r4, #1	; 0x1
  512698:	e08a8183 	add	r8, sl, r3, lsl #3
  51269c:	e5983004 	ldr	r3, [r8, #4]
  5126a0:	e1a00003 	mov	r0, r3
  5126a4:	e513600c 	ldr	r6, [r3, #-12]
  5126a8:	e1550006 	cmp	r5, r6
  5126ac:	31a02005 	movcc	r2, r5
  5126b0:	21a02006 	movcs	r2, r6
  5126b4:	ebf97996 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5126b8:	e1a03004 	mov	r3, r4
  5126bc:	e3500000 	cmp	r0, #0	; 0x0
  5126c0:	1affffee 	bne	512680 <_ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3c>
  5126c4:	e1560005 	cmp	r6, r5
  5126c8:	1affffec 	bne	512680 <_ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3c>
  5126cc:	e1a00008 	mov	r0, r8
  5126d0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5126d4:	e3a00000 	mov	r0, #0	; 0x0
  5126d8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
