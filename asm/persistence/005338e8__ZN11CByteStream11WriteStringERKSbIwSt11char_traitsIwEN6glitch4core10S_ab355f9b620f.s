/* _ZN11CByteStream11WriteStringERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::WriteString(std::basic_string<wchar_t, std::char_traits<wchar_t>, glitch::core::SAllocator<wchar_t, (glitch::memory::E_MEMORY_HINT)0> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23115
 * Address: 0x005338e8  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23115
 * Status: analysis listing
 */

005338e8 <_ZN11CByteStream11WriteStringERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  5338e8:	e92d4030 	push	{r4, r5, lr}
  5338ec:	e5d03034 	ldrb	r3, [r0, #52]
  5338f0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5338f4:	e1a04000 	mov	r4, r0
  5338f8:	e3530000 	cmp	r3, #0	; 0x0
  5338fc:	0a000016 	beq	53395c <_ZN11CByteStream11WriteStringERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x74>
  533900:	e5d03035 	ldrb	r3, [r0, #53]
  533904:	e3530000 	cmp	r3, #0	; 0x0
  533908:	1a00000e 	bne	533948 <_ZN11CByteStream11WriteStringERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x60>
  53390c:	e1a0000d 	mov	r0, sp
  533910:	e1a0500d 	mov	r5, sp
  533914:	ebffb208 	bl	52013c <_ZN6glitch4core15stringw2stringcERKSbIwSt11char_traitsIwENS0_10SAllocatorIwLNS_6memory13E_MEMORY_HINTE0EEEE>
  533918:	e1a0100d 	mov	r1, sp
  53391c:	e1a00004 	mov	r0, r4
  533920:	eb00057a 	bl	534f10 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>
  533924:	e1a01000 	mov	r1, r0
  533928:	e1a00004 	mov	r0, r4
  53392c:	ebfffe4b 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  533930:	e59d0000 	ldr	r0, [sp]
  533934:	e28d1004 	add	r1, sp, #4	; 0x4
  533938:	e240000c 	sub	r0, r0, #12	; 0xc
  53393c:	ebfb4593 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533940:	e28dd00c 	add	sp, sp, #12	; 0xc
  533944:	e8bd8030 	pop	{r4, r5, pc}
  533948:	eb0005d0 	bl	535090 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>
  53394c:	e1a01000 	mov	r1, r0
  533950:	e1a00004 	mov	r0, r4
  533954:	ebfffe41 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  533958:	eafffff8 	b	533940 <_ZN11CByteStream11WriteStringERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x58>
  53395c:	eb0000e8 	bl	533d04 <_ZN11CByteStream12WriteStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>
  533960:	eafffff6 	b	533940 <_ZN11CByteStream11WriteStringERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x58>
