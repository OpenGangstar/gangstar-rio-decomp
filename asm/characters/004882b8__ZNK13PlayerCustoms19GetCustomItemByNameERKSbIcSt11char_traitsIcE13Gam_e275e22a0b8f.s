/* _ZNK13PlayerCustoms19GetCustomItemByNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSt6vectorI10CustomItemS2_IS8_EE
 * PlayerCustoms::GetCustomItemByName(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, std::vector<CustomItem, GameAllocator<CustomItem> > const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33072
 * Address: 0x004882b8  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33072
 * Status: analysis listing
 */

004882b8 <_ZNK13PlayerCustoms19GetCustomItemByNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSt6vectorI10CustomItemS2_IS8_EE>:
  4882b8:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4882bc:	e1a08002 	mov	r8, r2
  4882c0:	e5924000 	ldr	r4, [r2]
  4882c4:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  4882c8:	e59f2080 	ldr	r2, [pc, #128]	; 488350 <_ZNK13PlayerCustoms19GetCustomItemByNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSt6vectorI10CustomItemS2_IS8_EE+0x98>
  4882cc:	e3403001 	movt	r3, #1	; 0x1
  4882d0:	e1a0a001 	mov	sl, r1
  4882d4:	e79f2002 	ldr	r2, [pc, r2]
  4882d8:	e5922000 	ldr	r2, [r2]
  4882dc:	e7929003 	ldr	r9, [r2, r3]
  4882e0:	e5983004 	ldr	r3, [r8, #4]
  4882e4:	e1a00009 	mov	r0, r9
  4882e8:	e1a07004 	mov	r7, r4
  4882ec:	e1530004 	cmp	r3, r4
  4882f0:	0a000013 	beq	488344 <_ZNK13PlayerCustoms19GetCustomItemByNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSt6vectorI10CustomItemS2_IS8_EE+0x8c>
  4882f4:	e5941004 	ldr	r1, [r4, #4]
  4882f8:	e2844050 	add	r4, r4, #80	; 0x50
  4882fc:	eb027091 	bl	524548 <_ZNK13StringManager9getStringEi>
  488300:	e59a6000 	ldr	r6, [sl]
  488304:	e1a0b000 	mov	fp, r0
  488308:	ebfba095 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  48830c:	e1a0100b 	mov	r1, fp
  488310:	e1a05000 	mov	r5, r0
  488314:	e1a00006 	mov	r0, r6
  488318:	e516600c 	ldr	r6, [r6, #-12]
  48831c:	e1550006 	cmp	r5, r6
  488320:	31a02005 	movcc	r2, r5
  488324:	21a02006 	movcs	r2, r6
  488328:	ebfba279 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  48832c:	e3500000 	cmp	r0, #0	; 0x0
  488330:	1affffea 	bne	4882e0 <_ZNK13PlayerCustoms19GetCustomItemByNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSt6vectorI10CustomItemS2_IS8_EE+0x28>
  488334:	e1560005 	cmp	r6, r5
  488338:	1affffe8 	bne	4882e0 <_ZNK13PlayerCustoms19GetCustomItemByNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSt6vectorI10CustomItemS2_IS8_EE+0x28>
  48833c:	e1a00007 	mov	r0, r7
  488340:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  488344:	e3a07000 	mov	r7, #0	; 0x0
  488348:	e1a00007 	mov	r0, r7
  48834c:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  488350:	00a019b0 	.word	0x00a019b0
