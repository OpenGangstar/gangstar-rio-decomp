/* _ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::ReadStringW(std::basic_string<wchar_t, std::char_traits<wchar_t>, glitch::core::SAllocator<wchar_t, (glitch::memory::E_MEMORY_HINT)0> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19315
 * Address: 0x00533d74  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19315
 * Status: analysis listing
 */

00533d74 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  533d74:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  533d78:	e24dd010 	sub	sp, sp, #16	; 0x10
  533d7c:	e1a05001 	mov	r5, r1
  533d80:	e1a06000 	mov	r6, r0
  533d84:	ebfffd51 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  533d88:	e59f71a0 	ldr	r7, [pc, #416]	; 533f30 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1bc>
  533d8c:	e08f7007 	add	r7, pc, r7
  533d90:	e5973000 	ldr	r3, [r7]
  533d94:	e3130001 	tst	r3, #1	; 0x1
  533d98:	e1a04000 	mov	r4, r0
  533d9c:	0a000043 	beq	533eb0 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x13c>
  533da0:	e59f318c 	ldr	r3, [pc, #396]	; 533f34 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1c0>
  533da4:	e5958000 	ldr	r8, [r5]
  533da8:	e79f0003 	ldr	r0, [pc, r3]
  533dac:	e1580000 	cmp	r8, r0
  533db0:	0a00000a 	beq	533de0 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x6c>
  533db4:	e28d7008 	add	r7, sp, #8	; 0x8
  533db8:	e28d2004 	add	r2, sp, #4	; 0x4
  533dbc:	e1a01007 	mov	r1, r7
  533dc0:	e240000c 	sub	r0, r0, #12	; 0xc
  533dc4:	eb005420 	bl	548e4c <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  533dc8:	e1a01007 	mov	r1, r7
  533dcc:	e1a08000 	mov	r8, r0
  533dd0:	e5950000 	ldr	r0, [r5]
  533dd4:	e240000c 	sub	r0, r0, #12	; 0xc
  533dd8:	eb00540c 	bl	548e10 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533ddc:	e5858000 	str	r8, [r5]
  533de0:	e3540000 	cmp	r4, #0	; 0x0
  533de4:	da00002f 	ble	533ea8 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x134>
  533de8:	e1b0a124 	lsrs	sl, r4, #2
  533dec:	e5961000 	ldr	r1, [r6]
  533df0:	e596900c 	ldr	r9, [r6, #12]
  533df4:	0a000029 	beq	533ea0 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x12c>
  533df8:	e518200c 	ldr	r2, [r8, #-12]
  533dfc:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  533e00:	e3403fff 	movt	r3, #4095	; 0xfff
  533e04:	e248000c 	sub	r0, r8, #12	; 0xc
  533e08:	e0623003 	rsb	r3, r2, r3
  533e0c:	e15a0003 	cmp	sl, r3
  533e10:	8a000043 	bhi	533f24 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1b0>
  533e14:	e5903004 	ldr	r3, [r0, #4]
  533e18:	e08a7002 	add	r7, sl, r2
  533e1c:	e0819009 	add	r9, r1, r9
  533e20:	e1570003 	cmp	r7, r3
  533e24:	8a000002 	bhi	533e34 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0xc0>
  533e28:	e5903008 	ldr	r3, [r0, #8]
  533e2c:	e3530000 	cmp	r3, #0	; 0x0
  533e30:	da00000c 	ble	533e68 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0xf4>
  533e34:	e1590008 	cmp	r9, r8
  533e38:	3a00002e 	bcc	533ef8 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x184>
  533e3c:	e0882102 	add	r2, r8, r2, lsl #2
  533e40:	e1590002 	cmp	r9, r2
  533e44:	8a00002b 	bhi	533ef8 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x184>
  533e48:	e1a00005 	mov	r0, r5
  533e4c:	e1a01007 	mov	r1, r7
  533e50:	e0689009 	rsb	r9, r8, r9
  533e54:	eb00549b 	bl	5490c8 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  533e58:	e5958000 	ldr	r8, [r5]
  533e5c:	e1a09149 	asr	r9, r9, #2
  533e60:	e518200c 	ldr	r2, [r8, #-12]
  533e64:	e0889109 	add	r9, r8, r9, lsl #2
  533e68:	e35a0001 	cmp	sl, #1	; 0x1
  533e6c:	e0880102 	add	r0, r8, r2, lsl #2
  533e70:	0a000028 	beq	533f18 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1a4>
  533e74:	e1a01009 	mov	r1, r9
  533e78:	e1a0200a 	mov	r2, sl
  533e7c:	ebf8f221 	bl	370708 <wmemcpy@plt>
  533e80:	e5952000 	ldr	r2, [r5]
  533e84:	e3a03000 	mov	r3, #0	; 0x0
  533e88:	e242100c 	sub	r1, r2, #12	; 0xc
  533e8c:	e0810107 	add	r0, r1, r7, lsl #2
  533e90:	e5813008 	str	r3, [r1, #8]
  533e94:	e502700c 	str	r7, [r2, #-12]
  533e98:	e580300c 	str	r3, [r0, #12]
  533e9c:	e596900c 	ldr	r9, [r6, #12]
  533ea0:	e0899004 	add	r9, r9, r4
  533ea4:	e586900c 	str	r9, [r6, #12]
  533ea8:	e28dd010 	add	sp, sp, #16	; 0x10
  533eac:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  533eb0:	e1a00007 	mov	r0, r7
  533eb4:	ebf8f3ff 	bl	370eb8 <__cxa_guard_acquire@plt>
  533eb8:	e3500000 	cmp	r0, #0	; 0x0
  533ebc:	0affffb7 	beq	533da0 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x2c>
  533ec0:	e59f8070 	ldr	r8, [pc, #112]	; 533f38 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1c4>
  533ec4:	e28d100c 	add	r1, sp, #12	; 0xc
  533ec8:	e08f8008 	add	r8, pc, r8
  533ecc:	e1a00008 	mov	r0, r8
  533ed0:	eb0069dd 	bl	54e64c <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x2b0>
  533ed4:	e1a00007 	mov	r0, r7
  533ed8:	ebf8f4a4 	bl	371170 <__cxa_guard_release@plt>
  533edc:	e59f3058 	ldr	r3, [pc, #88]	; 533f3c <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1c8>
  533ee0:	e1a00008 	mov	r0, r8
  533ee4:	e79f1003 	ldr	r1, [pc, r3]
  533ee8:	e59f3050 	ldr	r3, [pc, #80]	; 533f40 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1cc>
  533eec:	e79f2003 	ldr	r2, [pc, r3]
  533ef0:	ebf8f2ca 	bl	370a20 <__aeabi_atexit@plt>
  533ef4:	eaffffa9 	b	533da0 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x2c>
  533ef8:	e1a00005 	mov	r0, r5
  533efc:	e1a01007 	mov	r1, r7
  533f00:	eb005470 	bl	5490c8 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  533f04:	e5958000 	ldr	r8, [r5]
  533f08:	e35a0001 	cmp	sl, #1	; 0x1
  533f0c:	e518200c 	ldr	r2, [r8, #-12]
  533f10:	e0880102 	add	r0, r8, r2, lsl #2
  533f14:	1affffd6 	bne	533e74 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x100>
  533f18:	e5993000 	ldr	r3, [r9]
  533f1c:	e7883102 	str	r3, [r8, r2, lsl #2]
  533f20:	eaffffd6 	b	533e80 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x10c>
  533f24:	e59f0018 	ldr	r0, [pc, #24]	; 533f44 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1d0>
  533f28:	e08f0000 	add	r0, pc, r0
  533f2c:	eb1c157f 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  533f30:	00afc1d4 	.word	0x00afc1d4
  533f34:	00afc1dc 	.word	0x00afc1dc
  533f38:	00afc0bc 	.word	0x00afc0bc
  533f3c:	00951cc8 	.word	0x00951cc8
  533f40:	00952df0 	.word	0x00952df0
  533f44:	007f8e88 	.word	0x007f8e88
