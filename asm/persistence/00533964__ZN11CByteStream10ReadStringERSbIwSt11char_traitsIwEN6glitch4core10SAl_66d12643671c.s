/* _ZN11CByteStream10ReadStringERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::ReadString(std::basic_string<wchar_t, std::char_traits<wchar_t>, glitch::core::SAllocator<wchar_t, (glitch::memory::E_MEMORY_HINT)0> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21797
 * Address: 0x00533964  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21797
 * Status: analysis listing
 */

00533964 <_ZN11CByteStream10ReadStringERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  533964:	e92d4070 	push	{r4, r5, r6, lr}
  533968:	e5d03034 	ldrb	r3, [r0, #52]
  53396c:	e24dd018 	sub	sp, sp, #24	; 0x18
  533970:	e1a05000 	mov	r5, r0
  533974:	e3530000 	cmp	r3, #0	; 0x0
  533978:	e1a04001 	mov	r4, r1
  53397c:	0a000032 	beq	533a4c <_ZN11CByteStream10ReadStringERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0xe8>
  533980:	e5d03035 	ldrb	r3, [r0, #53]
  533984:	e3530000 	cmp	r3, #0	; 0x0
  533988:	1a00001b 	bne	5339fc <_ZN11CByteStream10ReadStringERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x98>
  53398c:	ebfffe4f 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  533990:	e1a01000 	mov	r1, r0
  533994:	e1a00005 	mov	r0, r5
  533998:	eb000590 	bl	534fe0 <_ZN11CByteStream10GetStringCEi>
  53399c:	e1a01000 	mov	r1, r0
  5339a0:	e28d0004 	add	r0, sp, #4	; 0x4
  5339a4:	ebffb1c1 	bl	5200b0 <_ZN6glitch4core15stringc2stringwERKSbIcSt11char_traitsIcENS0_10SAllocatorIcLNS_6memory13E_MEMORY_HINTE0EEEE>
  5339a8:	e5940000 	ldr	r0, [r4]
  5339ac:	e59d3004 	ldr	r3, [sp, #4]
  5339b0:	e1500003 	cmp	r0, r3
  5339b4:	0a00000b 	beq	5339e8 <_ZN11CByteStream10ReadStringERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x84>
  5339b8:	e28d5010 	add	r5, sp, #16	; 0x10
  5339bc:	e243000c 	sub	r0, r3, #12	; 0xc
  5339c0:	e1a01005 	mov	r1, r5
  5339c4:	e28d200c 	add	r2, sp, #12	; 0xc
  5339c8:	eb00551f 	bl	548e4c <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  5339cc:	e1a01005 	mov	r1, r5
  5339d0:	e1a06000 	mov	r6, r0
  5339d4:	e5940000 	ldr	r0, [r4]
  5339d8:	e240000c 	sub	r0, r0, #12	; 0xc
  5339dc:	eb00550b 	bl	548e10 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  5339e0:	e59d0004 	ldr	r0, [sp, #4]
  5339e4:	e5846000 	str	r6, [r4]
  5339e8:	e240000c 	sub	r0, r0, #12	; 0xc
  5339ec:	e28d1008 	add	r1, sp, #8	; 0x8
  5339f0:	eb005506 	bl	548e10 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  5339f4:	e28dd018 	add	sp, sp, #24	; 0x18
  5339f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5339fc:	ebfffe33 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  533a00:	e1a01000 	mov	r1, r0
  533a04:	e1a00005 	mov	r0, r5
  533a08:	eb0005d3 	bl	53515c <_ZN11CByteStream10GetStringWEi>
  533a0c:	e5943000 	ldr	r3, [r4]
  533a10:	e5900000 	ldr	r0, [r0]
  533a14:	e1530000 	cmp	r3, r0
  533a18:	0afffff5 	beq	5339f4 <_ZN11CByteStream10ReadStringERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x90>
  533a1c:	e28d5010 	add	r5, sp, #16	; 0x10
  533a20:	e28d2014 	add	r2, sp, #20	; 0x14
  533a24:	e1a01005 	mov	r1, r5
  533a28:	e240000c 	sub	r0, r0, #12	; 0xc
  533a2c:	eb005506 	bl	548e4c <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  533a30:	e1a01005 	mov	r1, r5
  533a34:	e1a06000 	mov	r6, r0
  533a38:	e5940000 	ldr	r0, [r4]
  533a3c:	e240000c 	sub	r0, r0, #12	; 0xc
  533a40:	eb0054f2 	bl	548e10 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533a44:	e5846000 	str	r6, [r4]
  533a48:	eaffffe9 	b	5339f4 <_ZN11CByteStream10ReadStringERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x90>
  533a4c:	eb0000c8 	bl	533d74 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>
  533a50:	eaffffe7 	b	5339f4 <_ZN11CByteStream10ReadStringERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x90>
