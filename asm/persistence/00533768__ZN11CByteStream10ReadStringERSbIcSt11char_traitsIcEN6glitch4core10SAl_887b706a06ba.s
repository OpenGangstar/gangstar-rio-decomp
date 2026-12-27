/* _ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::ReadString(std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12396
 * Address: 0x00533768  Size: 0x180
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12396
 * Status: analysis listing
 */

00533768 <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  533768:	e92d4070 	push	{r4, r5, r6, lr}
  53376c:	e5d02034 	ldrb	r2, [r0, #52]
  533770:	e59f3168 	ldr	r3, [pc, #360]	; 5338e0 <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x178>
  533774:	e24dd028 	sub	sp, sp, #40	; 0x28
  533778:	e3520000 	cmp	r2, #0	; 0x0
  53377c:	e1a05000 	mov	r5, r0
  533780:	e08f3003 	add	r3, pc, r3
  533784:	e1a04001 	mov	r4, r1
  533788:	0a00001d 	beq	533804 <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x9c>
  53378c:	e5d03035 	ldrb	r3, [r0, #53]
  533790:	e3530000 	cmp	r3, #0	; 0x0
  533794:	0a00003d 	beq	533890 <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x128>
  533798:	ebfffecc 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  53379c:	e1a01000 	mov	r1, r0
  5337a0:	e1a00005 	mov	r0, r5
  5337a4:	eb00066c 	bl	53515c <_ZN11CByteStream10GetStringWEi>
  5337a8:	e1a01000 	mov	r1, r0
  5337ac:	e28d0008 	add	r0, sp, #8	; 0x8
  5337b0:	ebffb261 	bl	52013c <_ZN6glitch4core15stringw2stringcERKSbIwSt11char_traitsIwENS0_10SAllocatorIwLNS_6memory13E_MEMORY_HINTE0EEEE>
  5337b4:	e5940000 	ldr	r0, [r4]
  5337b8:	e59d3008 	ldr	r3, [sp, #8]
  5337bc:	e1500003 	cmp	r0, r3
  5337c0:	0a00000b 	beq	5337f4 <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x8c>
  5337c4:	e28d5018 	add	r5, sp, #24	; 0x18
  5337c8:	e243000c 	sub	r0, r3, #12	; 0xc
  5337cc:	e1a01005 	mov	r1, r5
  5337d0:	e28d2024 	add	r2, sp, #36	; 0x24
  5337d4:	ebfd76c1 	bl	4912e0 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  5337d8:	e1a01005 	mov	r1, r5
  5337dc:	e1a06000 	mov	r6, r0
  5337e0:	e5940000 	ldr	r0, [r4]
  5337e4:	e240000c 	sub	r0, r0, #12	; 0xc
  5337e8:	ebfb45e8 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  5337ec:	e59d0008 	ldr	r0, [sp, #8]
  5337f0:	e5846000 	str	r6, [r4]
  5337f4:	e240000c 	sub	r0, r0, #12	; 0xc
  5337f8:	e28d1020 	add	r1, sp, #32	; 0x20
  5337fc:	ebfb45e3 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533800:	ea000020 	b	533888 <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x120>
  533804:	e59f20d8 	ldr	r2, [pc, #216]	; 5338e4 <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x17c>
  533808:	e28d5028 	add	r5, sp, #40	; 0x28
  53380c:	e7932002 	ldr	r2, [r3, r2]
  533810:	e282200c 	add	r2, r2, #12	; 0xc
  533814:	e5252024 	str	r2, [r5, #-36]!
  533818:	e1a01005 	mov	r1, r5
  53381c:	eb000154 	bl	533d74 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>
  533820:	e1a0000d 	mov	r0, sp
  533824:	e1a01005 	mov	r1, r5
  533828:	ebffb243 	bl	52013c <_ZN6glitch4core15stringw2stringcERKSbIwSt11char_traitsIwENS0_10SAllocatorIwLNS_6memory13E_MEMORY_HINTE0EEEE>
  53382c:	e5940000 	ldr	r0, [r4]
  533830:	e59d3000 	ldr	r3, [sp]
  533834:	e1500003 	cmp	r0, r3
  533838:	0a00000b 	beq	53386c <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x104>
  53383c:	e28d5018 	add	r5, sp, #24	; 0x18
  533840:	e243000c 	sub	r0, r3, #12	; 0xc
  533844:	e1a01005 	mov	r1, r5
  533848:	e28d2014 	add	r2, sp, #20	; 0x14
  53384c:	ebfd76a3 	bl	4912e0 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  533850:	e1a01005 	mov	r1, r5
  533854:	e1a06000 	mov	r6, r0
  533858:	e5940000 	ldr	r0, [r4]
  53385c:	e240000c 	sub	r0, r0, #12	; 0xc
  533860:	ebfb45ca 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533864:	e59d0000 	ldr	r0, [sp]
  533868:	e5846000 	str	r6, [r4]
  53386c:	e240000c 	sub	r0, r0, #12	; 0xc
  533870:	e28d1010 	add	r1, sp, #16	; 0x10
  533874:	ebfb45c5 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533878:	e59d0004 	ldr	r0, [sp, #4]
  53387c:	e28d100c 	add	r1, sp, #12	; 0xc
  533880:	e240000c 	sub	r0, r0, #12	; 0xc
  533884:	eb005561 	bl	548e10 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533888:	e28dd028 	add	sp, sp, #40	; 0x28
  53388c:	e8bd8070 	pop	{r4, r5, r6, pc}
  533890:	ebfffe8e 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  533894:	e1a01000 	mov	r1, r0
  533898:	e1a00005 	mov	r0, r5
  53389c:	eb0005cf 	bl	534fe0 <_ZN11CByteStream10GetStringCEi>
  5338a0:	e5943000 	ldr	r3, [r4]
  5338a4:	e5900000 	ldr	r0, [r0]
  5338a8:	e1530000 	cmp	r3, r0
  5338ac:	0afffff5 	beq	533888 <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x120>
  5338b0:	e28d5018 	add	r5, sp, #24	; 0x18
  5338b4:	e28d201c 	add	r2, sp, #28	; 0x1c
  5338b8:	e1a01005 	mov	r1, r5
  5338bc:	e240000c 	sub	r0, r0, #12	; 0xc
  5338c0:	ebfd7686 	bl	4912e0 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  5338c4:	e1a01005 	mov	r1, r5
  5338c8:	e1a06000 	mov	r6, r0
  5338cc:	e5940000 	ldr	r0, [r4]
  5338d0:	e240000c 	sub	r0, r0, #12	; 0xc
  5338d4:	ebfb45ad 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  5338d8:	e5846000 	str	r6, [r4]
  5338dc:	eaffffe9 	b	533888 <_ZN11CByteStream10ReadStringERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x120>
  5338e0:	00951d24 	.word	0x00951d24
  5338e4:	00001f3c 	.word	0x00001f3c
