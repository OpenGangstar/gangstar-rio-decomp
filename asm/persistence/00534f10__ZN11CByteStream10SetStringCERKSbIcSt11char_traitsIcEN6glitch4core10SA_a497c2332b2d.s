/* _ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::SetStringC(std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15557
 * Address: 0x00534f10  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15557
 * Status: analysis listing
 */

00534f10 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  534f10:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  534f14:	e5917000 	ldr	r7, [r1]
  534f18:	e1a04000 	mov	r4, r0
  534f1c:	e517c00c 	ldr	ip, [r7, #-12]
  534f20:	e35c0000 	cmp	ip, #0	; 0x0
  534f24:	1a000001 	bne	534f30 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x20>
  534f28:	e3e00000 	mvn	r0, #0	; 0x0
  534f2c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  534f30:	e5d7a000 	ldrb	sl, [r7]
  534f34:	e35a0000 	cmp	sl, #0	; 0x0
  534f38:	0afffffa 	beq	534f28 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x18>
  534f3c:	e590501c 	ldr	r5, [r0, #28]
  534f40:	e5908020 	ldr	r8, [r0, #32]
  534f44:	e0658008 	rsb	r8, r5, r8
  534f48:	e1b08148 	asrs	r8, r8, #2
  534f4c:	0a000008 	beq	534f74 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x64>
  534f50:	e6afa07a 	sxtb	sl, sl
  534f54:	e3a00000 	mov	r0, #0	; 0x0
  534f58:	e7952100 	ldr	r2, [r5, r0, lsl #2]
  534f5c:	e512300c 	ldr	r3, [r2, #-12]
  534f60:	e15c0003 	cmp	ip, r3
  534f64:	0a00000a 	beq	534f94 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x84>
  534f68:	e2800001 	add	r0, r0, #1	; 0x1
  534f6c:	e1500008 	cmp	r0, r8
  534f70:	1afffff8 	bne	534f58 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x48>
  534f74:	e284001c 	add	r0, r4, #28	; 0x1c
  534f78:	eb004e21 	bl	548804 <_ZNSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEESaIS8_EE9push_backERKS8_>
  534f7c:	e594301c 	ldr	r3, [r4, #28]
  534f80:	e5940020 	ldr	r0, [r4, #32]
  534f84:	e0630000 	rsb	r0, r3, r0
  534f88:	e1a00140 	asr	r0, r0, #2
  534f8c:	e2400001 	sub	r0, r0, #1	; 0x1
  534f90:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  534f94:	e1d230d0 	ldrsb	r3, [r2]
  534f98:	e153000a 	cmp	r3, sl
  534f9c:	1afffff1 	bne	534f68 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x58>
  534fa0:	e35c0001 	cmp	ip, #1	; 0x1
  534fa4:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  534fa8:	e1d730d1 	ldrsb	r3, [r7, #1]
  534fac:	e1d260d1 	ldrsb	r6, [r2, #1]
  534fb0:	e1560003 	cmp	r6, r3
  534fb4:	03a03001 	moveq	r3, #1	; 0x1
  534fb8:	0a000004 	beq	534fd0 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0xc0>
  534fbc:	eaffffe9 	b	534f68 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x58>
  534fc0:	e19290d3 	ldrsb	r9, [r2, r3]
  534fc4:	e19760d3 	ldrsb	r6, [r7, r3]
  534fc8:	e1590006 	cmp	r9, r6
  534fcc:	1affffe5 	bne	534f68 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x58>
  534fd0:	e2833001 	add	r3, r3, #1	; 0x1
  534fd4:	e15c0003 	cmp	ip, r3
  534fd8:	1afffff8 	bne	534fc0 <_ZN11CByteStream10SetStringCERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0xb0>
  534fdc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
