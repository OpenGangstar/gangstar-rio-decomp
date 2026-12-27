/* _ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CByteStream::ReadStringC(std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33064
 * Address: 0x00533b30  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33064
 * Status: analysis listing
 */

00533b30 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  533b30:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  533b34:	e24dd014 	sub	sp, sp, #20	; 0x14
  533b38:	e1a04001 	mov	r4, r1
  533b3c:	e1a06000 	mov	r6, r0
  533b40:	ebfffde2 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  533b44:	e59f71a0 	ldr	r7, [pc, #416]	; 533cec <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1bc>
  533b48:	e08f7007 	add	r7, pc, r7
  533b4c:	e5973000 	ldr	r3, [r7]
  533b50:	e3130001 	tst	r3, #1	; 0x1
  533b54:	e1a05000 	mov	r5, r0
  533b58:	0a000043 	beq	533c6c <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x13c>
  533b5c:	e59f318c 	ldr	r3, [pc, #396]	; 533cf0 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1c0>
  533b60:	e5948000 	ldr	r8, [r4]
  533b64:	e79f0003 	ldr	r0, [pc, r3]
  533b68:	e1580000 	cmp	r8, r0
  533b6c:	0a00000a 	beq	533b9c <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x6c>
  533b70:	e28d7008 	add	r7, sp, #8	; 0x8
  533b74:	e28d2004 	add	r2, sp, #4	; 0x4
  533b78:	e1a01007 	mov	r1, r7
  533b7c:	e240000c 	sub	r0, r0, #12	; 0xc
  533b80:	ebfd75d6 	bl	4912e0 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  533b84:	e1a01007 	mov	r1, r7
  533b88:	e1a08000 	mov	r8, r0
  533b8c:	e5940000 	ldr	r0, [r4]
  533b90:	e240000c 	sub	r0, r0, #12	; 0xc
  533b94:	ebfb44fd 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  533b98:	e5848000 	str	r8, [r4]
  533b9c:	e3550000 	cmp	r5, #0	; 0x0
  533ba0:	da000029 	ble	533c4c <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x11c>
  533ba4:	e518200c 	ldr	r2, [r8, #-12]
  533ba8:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  533bac:	e3433fff 	movt	r3, #16383	; 0x3fff
  533bb0:	e596a000 	ldr	sl, [r6]
  533bb4:	e0623003 	rsb	r3, r2, r3
  533bb8:	e596100c 	ldr	r1, [r6, #12]
  533bbc:	e1550003 	cmp	r5, r3
  533bc0:	e248300c 	sub	r3, r8, #12	; 0xc
  533bc4:	8a000045 	bhi	533ce0 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1b0>
  533bc8:	e5930004 	ldr	r0, [r3, #4]
  533bcc:	e0857002 	add	r7, r5, r2
  533bd0:	e08aa001 	add	sl, sl, r1
  533bd4:	e1570000 	cmp	r7, r0
  533bd8:	9a00001d 	bls	533c54 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x124>
  533bdc:	e15a0008 	cmp	sl, r8
  533be0:	3a000033 	bcc	533cb4 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x184>
  533be4:	e0882002 	add	r2, r8, r2
  533be8:	e15a0002 	cmp	sl, r2
  533bec:	8a000030 	bhi	533cb4 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x184>
  533bf0:	e1a00004 	mov	r0, r4
  533bf4:	e1a01007 	mov	r1, r7
  533bf8:	e068a00a 	rsb	sl, r8, sl
  533bfc:	ebfb7b87 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  533c00:	e5948000 	ldr	r8, [r4]
  533c04:	e088a00a 	add	sl, r8, sl
  533c08:	e518200c 	ldr	r2, [r8, #-12]
  533c0c:	e3550001 	cmp	r5, #1	; 0x1
  533c10:	e0880002 	add	r0, r8, r2
  533c14:	0a00002e 	beq	533cd4 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1a4>
  533c18:	e1a0100a 	mov	r1, sl
  533c1c:	e1a02005 	mov	r2, r5
  533c20:	ebf8f4e3 	bl	370fb4 <memcpy@plt>
  533c24:	e5942000 	ldr	r2, [r4]
  533c28:	e3a03000 	mov	r3, #0	; 0x0
  533c2c:	e242100c 	sub	r1, r2, #12	; 0xc
  533c30:	e0810007 	add	r0, r1, r7
  533c34:	e5813008 	str	r3, [r1, #8]
  533c38:	e502700c 	str	r7, [r2, #-12]
  533c3c:	e5c0300c 	strb	r3, [r0, #12]
  533c40:	e596300c 	ldr	r3, [r6, #12]
  533c44:	e0835005 	add	r5, r3, r5
  533c48:	e586500c 	str	r5, [r6, #12]
  533c4c:	e28dd014 	add	sp, sp, #20	; 0x14
  533c50:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  533c54:	e5933008 	ldr	r3, [r3, #8]
  533c58:	e3530000 	cmp	r3, #0	; 0x0
  533c5c:	daffffea 	ble	533c0c <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0xdc>
  533c60:	e15a0008 	cmp	sl, r8
  533c64:	3a000012 	bcc	533cb4 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x184>
  533c68:	eaffffdd 	b	533be4 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0xb4>
  533c6c:	e1a00007 	mov	r0, r7
  533c70:	ebf8f490 	bl	370eb8 <__cxa_guard_acquire@plt>
  533c74:	e3500000 	cmp	r0, #0	; 0x0
  533c78:	0affffb7 	beq	533b5c <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x2c>
  533c7c:	e59f8070 	ldr	r8, [pc, #112]	; 533cf4 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1c4>
  533c80:	e28d100c 	add	r1, sp, #12	; 0xc
  533c84:	e08f8008 	add	r8, pc, r8
  533c88:	e1a00008 	mov	r0, r8
  533c8c:	eb006a65 	bl	54e628 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x28c>
  533c90:	e1a00007 	mov	r0, r7
  533c94:	ebf8f535 	bl	371170 <__cxa_guard_release@plt>
  533c98:	e59f3058 	ldr	r3, [pc, #88]	; 533cf8 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1c8>
  533c9c:	e1a00008 	mov	r0, r8
  533ca0:	e79f1003 	ldr	r1, [pc, r3]
  533ca4:	e59f3050 	ldr	r3, [pc, #80]	; 533cfc <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1cc>
  533ca8:	e79f2003 	ldr	r2, [pc, r3]
  533cac:	ebf8f35b 	bl	370a20 <__aeabi_atexit@plt>
  533cb0:	eaffffa9 	b	533b5c <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x2c>
  533cb4:	e1a00004 	mov	r0, r4
  533cb8:	e1a01007 	mov	r1, r7
  533cbc:	ebfb7b57 	bl	412a20 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE7reserveEj>
  533cc0:	e5948000 	ldr	r8, [r4]
  533cc4:	e3550001 	cmp	r5, #1	; 0x1
  533cc8:	e518200c 	ldr	r2, [r8, #-12]
  533ccc:	e0880002 	add	r0, r8, r2
  533cd0:	1affffd0 	bne	533c18 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0xe8>
  533cd4:	e5da3000 	ldrb	r3, [sl]
  533cd8:	e7c83002 	strb	r3, [r8, r2]
  533cdc:	eaffffd0 	b	533c24 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0xf4>
  533ce0:	e59f0018 	ldr	r0, [pc, #24]	; 533d00 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x1d0>
  533ce4:	e08f0000 	add	r0, pc, r0
  533ce8:	eb1c1610 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  533cec:	00afc414 	.word	0x00afc414
  533cf0:	00afc424 	.word	0x00afc424
  533cf4:	00afc304 	.word	0x00afc304
  533cf8:	009523ac 	.word	0x009523ac
  533cfc:	00953034 	.word	0x00953034
  533d00:	007f90cc 	.word	0x007f90cc
