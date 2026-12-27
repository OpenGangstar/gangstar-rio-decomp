/* _Z8ToStringIiESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_
 * std::basic_string<char, std::char_traits<char>, GameAllocator<char> > ToString<int>(int const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33698
 * Address: 0x005b2984  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:ToString
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33698
 * Status: analysis listing
 */

005b2984 <_Z8ToStringIiESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_>:
  5b2984:	e92d4070 	push	{r4, r5, r6, lr}
  5b2988:	e1a06001 	mov	r6, r1
  5b298c:	e24dd0c8 	sub	sp, sp, #200	; 0xc8
  5b2990:	e1a05000 	mov	r5, r0
  5b2994:	e1a0000d 	mov	r0, sp
  5b2998:	e1a0400d 	mov	r4, sp
  5b299c:	eb00134c 	bl	5b76d4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x47b0>
  5b29a0:	e5961000 	ldr	r1, [r6]
  5b29a4:	e28d0008 	add	r0, sp, #8	; 0x8
  5b29a8:	eb1acc4d 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5b29ac:	e28d100c 	add	r1, sp, #12	; 0xc
  5b29b0:	e28d00bc 	add	r0, sp, #188	; 0xbc
  5b29b4:	eb1ae1d7 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  5b29b8:	e59d60bc 	ldr	r6, [sp, #188]
  5b29bc:	e3560000 	cmp	r6, #0	; 0x0
  5b29c0:	03e01000 	mvneq	r1, #0	; 0x0
  5b29c4:	0a000002 	beq	5b29d4 <_Z8ToStringIiESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_+0x50>
  5b29c8:	e1a00006 	mov	r0, r6
  5b29cc:	ebf6f6e4 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5b29d0:	e0861000 	add	r1, r6, r0
  5b29d4:	e28d20c4 	add	r2, sp, #196	; 0xc4
  5b29d8:	e1a00006 	mov	r0, r6
  5b29dc:	ebfb7bbe 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  5b29e0:	e59d30bc 	ldr	r3, [sp, #188]
  5b29e4:	e28d10c0 	add	r1, sp, #192	; 0xc0
  5b29e8:	e5850000 	str	r0, [r5]
  5b29ec:	e243000c 	sub	r0, r3, #12	; 0xc
  5b29f0:	eb1aed60 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5b29f4:	e1a0000d 	mov	r0, sp
  5b29f8:	eb1adb98 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5b29fc:	e1a00005 	mov	r0, r5
  5b2a00:	e28dd0c8 	add	sp, sp, #200	; 0xc8
  5b2a04:	e8bd8070 	pop	{r4, r5, r6, pc}
