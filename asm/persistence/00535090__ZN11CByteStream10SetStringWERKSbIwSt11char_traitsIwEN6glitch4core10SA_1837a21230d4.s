/* _ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::SetStringW(std::basic_string<wchar_t, std::char_traits<wchar_t>, glitch::core::SAllocator<wchar_t, (glitch::memory::E_MEMORY_HINT)0> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1327
 * Address: 0x00535090  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1327
 * Status: analysis listing
 */

00535090 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  535090:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  535094:	e5917000 	ldr	r7, [r1]
  535098:	e1a04000 	mov	r4, r0
  53509c:	e517c00c 	ldr	ip, [r7, #-12]
  5350a0:	e35c0000 	cmp	ip, #0	; 0x0
  5350a4:	1a000001 	bne	5350b0 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x20>
  5350a8:	e3e00000 	mvn	r0, #0	; 0x0
  5350ac:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5350b0:	e597a000 	ldr	sl, [r7]
  5350b4:	e35a0000 	cmp	sl, #0	; 0x0
  5350b8:	0afffffa 	beq	5350a8 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x18>
  5350bc:	e5905028 	ldr	r5, [r0, #40]
  5350c0:	e590802c 	ldr	r8, [r0, #44]
  5350c4:	e0658008 	rsb	r8, r5, r8
  5350c8:	e1b08148 	asrs	r8, r8, #2
  5350cc:	0a000007 	beq	5350f0 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x60>
  5350d0:	e3a00000 	mov	r0, #0	; 0x0
  5350d4:	e7952100 	ldr	r2, [r5, r0, lsl #2]
  5350d8:	e512300c 	ldr	r3, [r2, #-12]
  5350dc:	e15c0003 	cmp	ip, r3
  5350e0:	0a00000a 	beq	535110 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x80>
  5350e4:	e2800001 	add	r0, r0, #1	; 0x1
  5350e8:	e1500008 	cmp	r0, r8
  5350ec:	1afffff8 	bne	5350d4 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x44>
  5350f0:	e2840028 	add	r0, r4, #40	; 0x28
  5350f4:	eb004d79 	bl	5486e0 <_ZNSt6vectorISbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEESaIS8_EE9push_backERKS8_>
  5350f8:	e5943028 	ldr	r3, [r4, #40]
  5350fc:	e594002c 	ldr	r0, [r4, #44]
  535100:	e0630000 	rsb	r0, r3, r0
  535104:	e1a00140 	asr	r0, r0, #2
  535108:	e2400001 	sub	r0, r0, #1	; 0x1
  53510c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  535110:	e5923000 	ldr	r3, [r2]
  535114:	e15a0003 	cmp	sl, r3
  535118:	1afffff1 	bne	5350e4 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x54>
  53511c:	e35c0001 	cmp	ip, #1	; 0x1
  535120:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  535124:	e5973004 	ldr	r3, [r7, #4]
  535128:	e5926004 	ldr	r6, [r2, #4]
  53512c:	e1560003 	cmp	r6, r3
  535130:	03a03001 	moveq	r3, #1	; 0x1
  535134:	0a000004 	beq	53514c <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0xbc>
  535138:	eaffffe9 	b	5350e4 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x54>
  53513c:	e7929103 	ldr	r9, [r2, r3, lsl #2]
  535140:	e7976103 	ldr	r6, [r7, r3, lsl #2]
  535144:	e1590006 	cmp	r9, r6
  535148:	1affffe5 	bne	5350e4 <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x54>
  53514c:	e2833001 	add	r3, r3, #1	; 0x1
  535150:	e15c0003 	cmp	ip, r3
  535154:	1afffff8 	bne	53513c <_ZN11CByteStream10SetStringWERKSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0xac>
  535158:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
