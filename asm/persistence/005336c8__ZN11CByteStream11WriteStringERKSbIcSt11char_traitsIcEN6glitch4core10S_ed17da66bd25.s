/* _ZN11CByteStream11WriteStringERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::WriteString(std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11278
 * Address: 0x005336c8  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11278
 * Status: analysis listing
 */

005336c8 <_ZN11CByteStream11WriteStringERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  5336c8:	e92d4030 	push	{r4, r5, lr}
  5336cc:	e5d03034 	ldrb	r3, [r0, #52]
  5336d0:	e24dd014 	sub	sp, sp, #20	; 0x14
  5336d4:	e1a04000 	mov	r4, r0
  5336d8:	e3530000 	cmp	r3, #0	; 0x0
  5336dc:	0a000016 	beq	53373c <_ZN11CByteStream11WriteStringERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x74>
  5336e0:	e5d03035 	ldrb	r3, [r0, #53]
  5336e4:	e3530000 	cmp	r3, #0	; 0x0
  5336e8:	1a000005 	bne	533704 <_ZN11CByteStream11WriteStringERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x3c>
  5336ec:	eb000607 	bl	534f10 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>
  5336f0:	e1a01000 	mov	r1, r0
  5336f4:	e1a00004 	mov	r0, r4
  5336f8:	ebfffed8 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  5336fc:	e28dd014 	add	sp, sp, #20	; 0x14
  533700:	e8bd8030 	pop	{r4, r5, pc}
  533704:	e28d5004 	add	r5, sp, #4	; 0x4
  533708:	e1a00005 	mov	r0, r5
  53370c:	ebffb267 	bl	5200b0 <_ZN6glitch4core15stringc2stringwERKSbIcSt11char_traitsIcENS0_10SAllocatorIcLNS_6memory13E_MEMORY_HINTE0EEEE>
  533710:	e1a01005 	mov	r1, r5
  533714:	e1a00004 	mov	r0, r4
  533718:	eb00065c 	bl	535090 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>
  53371c:	e1a01000 	mov	r1, r0
  533720:	e1a00004 	mov	r0, r4
  533724:	ebfffecd 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  533728:	e59d0004 	ldr	r0, [sp, #4]
  53372c:	e28d100c 	add	r1, sp, #12	; 0xc
  533730:	e240000c 	sub	r0, r0, #12	; 0xc
  533734:	eb0055b5 	bl	548e10 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533738:	eaffffef 	b	5336fc <_ZN11CByteStream11WriteStringERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x34>
  53373c:	e1a0000d 	mov	r0, sp
  533740:	e1a0500d 	mov	r5, sp
  533744:	ebffb259 	bl	5200b0 <_ZN6glitch4core15stringc2stringwERKSbIcSt11char_traitsIcENS0_10SAllocatorIcLNS_6memory13E_MEMORY_HINTE0EEEE>
  533748:	e1a00004 	mov	r0, r4
  53374c:	e1a0100d 	mov	r1, sp
  533750:	eb00016b 	bl	533d04 <_ZN11CByteStream12WriteStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>
  533754:	e59d0000 	ldr	r0, [sp]
  533758:	e28d1008 	add	r1, sp, #8	; 0x8
  53375c:	e240000c 	sub	r0, r0, #12	; 0xc
  533760:	eb0055aa 	bl	548e10 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533764:	eaffffe4 	b	5336fc <_ZN11CByteStream11WriteStringERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x34>
