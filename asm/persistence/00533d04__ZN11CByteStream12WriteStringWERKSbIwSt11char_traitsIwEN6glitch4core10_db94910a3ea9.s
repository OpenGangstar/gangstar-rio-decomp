/* _ZN11CByteStream12WriteStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::WriteStringW(std::basic_string<wchar_t, std::char_traits<wchar_t>, glitch::core::SAllocator<wchar_t, (glitch::memory::E_MEMORY_HINT)0> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4586
 * Address: 0x00533d04  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4586
 * Status: analysis listing
 */

00533d04 <_ZN11CByteStream12WriteStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  533d04:	e92d4070 	push	{r4, r5, r6, lr}
  533d08:	e5913000 	ldr	r3, [r1]
  533d0c:	e1a06001 	mov	r6, r1
  533d10:	e1a05000 	mov	r5, r0
  533d14:	e513400c 	ldr	r4, [r3, #-12]
  533d18:	e1a04104 	lsl	r4, r4, #2
  533d1c:	e2841004 	add	r1, r4, #4	; 0x4
  533d20:	ebfffc27 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  533d24:	e3500000 	cmp	r0, #0	; 0x0
  533d28:	08bd8070 	popeq	{r4, r5, r6, pc}
  533d2c:	e1a00005 	mov	r0, r5
  533d30:	e1a01004 	mov	r1, r4
  533d34:	ebfffd49 	bl	533260 <_ZN11CByteStream8WriteIntEi>
  533d38:	e3540000 	cmp	r4, #0	; 0x0
  533d3c:	d8bd8070 	pople	{r4, r5, r6, pc}
  533d40:	e595300c 	ldr	r3, [r5, #12]
  533d44:	e1a02004 	mov	r2, r4
  533d48:	e5950000 	ldr	r0, [r5]
  533d4c:	e5961000 	ldr	r1, [r6]
  533d50:	e0800003 	add	r0, r0, r3
  533d54:	ebf8f496 	bl	370fb4 <memcpy@plt>
  533d58:	e595200c 	ldr	r2, [r5, #12]
  533d5c:	e5953008 	ldr	r3, [r5, #8]
  533d60:	e0844002 	add	r4, r4, r2
  533d64:	e585400c 	str	r4, [r5, #12]
  533d68:	e1540003 	cmp	r4, r3
  533d6c:	c5854008 	strgt	r4, [r5, #8]
  533d70:	e8bd8070 	pop	{r4, r5, r6, pc}
