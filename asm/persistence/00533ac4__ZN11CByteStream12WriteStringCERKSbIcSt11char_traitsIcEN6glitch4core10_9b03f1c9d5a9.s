/* _ZN11CByteStream12WriteStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::WriteStringC(std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10134
 * Address: 0x00533ac4  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10134
 * Status: analysis listing
 */

00533ac4 <_ZN11CByteStream12WriteStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  533ac4:	e92d4070 	push	{r4, r5, r6, lr}
  533ac8:	e5913000 	ldr	r3, [r1]
  533acc:	e1a06001 	mov	r6, r1
  533ad0:	e1a05000 	mov	r5, r0
  533ad4:	e513400c 	ldr	r4, [r3, #-12]
  533ad8:	e2841004 	add	r1, r4, #4	; 0x4
  533adc:	ebfffcb8 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  533ae0:	e3500000 	cmp	r0, #0	; 0x0
  533ae4:	08bd8070 	popeq	{r4, r5, r6, pc}
  533ae8:	e1a00005 	mov	r0, r5
  533aec:	e1a01004 	mov	r1, r4
  533af0:	ebfffdda 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  533af4:	e3540000 	cmp	r4, #0	; 0x0
  533af8:	d8bd8070 	pople	{r4, r5, r6, pc}
  533afc:	e595300c 	ldr	r3, [r5, #12]
  533b00:	e1a02004 	mov	r2, r4
  533b04:	e5950000 	ldr	r0, [r5]
  533b08:	e5961000 	ldr	r1, [r6]
  533b0c:	e0800003 	add	r0, r0, r3
  533b10:	ebf8f527 	bl	370fb4 <memcpy@plt>
  533b14:	e595200c 	ldr	r2, [r5, #12]
  533b18:	e5953008 	ldr	r3, [r5, #8]
  533b1c:	e0844002 	add	r4, r4, r2
  533b20:	e585400c 	str	r4, [r5, #12]
  533b24:	e1540003 	cmp	r4, r3
  533b28:	c5854008 	strgt	r4, [r5, #8]
  533b2c:	e8bd8070 	pop	{r4, r5, r6, pc}
