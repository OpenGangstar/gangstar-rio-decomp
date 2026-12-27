/* _ZN13LightZoneInfo13getIdFromNameESbIcSt11char_traitsIcE13GameAllocatorIcEE
 * LightZoneInfo::getIdFromName(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8587
 * Address: 0x005105b8  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8587
 * Status: analysis listing
 */

005105b8 <_ZN13LightZoneInfo13getIdFromNameESbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  5105b8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5105bc:	e590a010 	ldr	sl, [r0, #16]
  5105c0:	e590800c 	ldr	r8, [r0, #12]
  5105c4:	e068a00a 	rsb	sl, r8, sl
  5105c8:	e1b0a14a 	asrs	sl, sl, #2
  5105cc:	0a000016 	beq	51062c <_ZN13LightZoneInfo13getIdFromNameESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x74>
  5105d0:	e3a03000 	mov	r3, #0	; 0x0
  5105d4:	e5917000 	ldr	r7, [r1]
  5105d8:	e1a04003 	mov	r4, r3
  5105dc:	ea000003 	b	5105f0 <_ZN13LightZoneInfo13getIdFromNameESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x38>
  5105e0:	e2844001 	add	r4, r4, #1	; 0x1
  5105e4:	e15a0004 	cmp	sl, r4
  5105e8:	e1a03004 	mov	r3, r4
  5105ec:	9a00000e 	bls	51062c <_ZN13LightZoneInfo13getIdFromNameESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x74>
  5105f0:	e7983103 	ldr	r3, [r8, r3, lsl #2]
  5105f4:	e1a01007 	mov	r1, r7
  5105f8:	e517500c 	ldr	r5, [r7, #-12]
  5105fc:	e1a00003 	mov	r0, r3
  510600:	e513600c 	ldr	r6, [r3, #-12]
  510604:	e1550006 	cmp	r5, r6
  510608:	31a02005 	movcc	r2, r5
  51060c:	21a02006 	movcs	r2, r6
  510610:	ebf981bf 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  510614:	e3500000 	cmp	r0, #0	; 0x0
  510618:	1afffff0 	bne	5105e0 <_ZN13LightZoneInfo13getIdFromNameESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28>
  51061c:	e1560005 	cmp	r6, r5
  510620:	1affffee 	bne	5105e0 <_ZN13LightZoneInfo13getIdFromNameESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28>
  510624:	e1a00004 	mov	r0, r4
  510628:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  51062c:	e3e04000 	mvn	r4, #0	; 0x0
  510630:	e1a00004 	mov	r0, r4
  510634:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
