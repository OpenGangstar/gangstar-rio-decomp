/* _ZN11CByteStream9BeginReadEv
 * CByteStream::BeginRead()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32722
 * Address: 0x00534c3c  Size: 0x1f0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32722
 * Status: analysis listing
 */

00534c3c <_ZN11CByteStream9BeginReadEv>:
  534c3c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  534c40:	e3a03001 	mov	r3, #1	; 0x1
  534c44:	e3a06000 	mov	r6, #0	; 0x0
  534c48:	e5c03034 	strb	r3, [r0, #52]
  534c4c:	e24dd008 	sub	sp, sp, #8	; 0x8
  534c50:	e580600c 	str	r6, [r0, #12]
  534c54:	e1a04000 	mov	r4, r0
  534c58:	ebfff99c 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  534c5c:	e3043354 	movw	r3, #17236	; 0x4354
  534c60:	e59f519c 	ldr	r5, [pc, #412]	; 534e04 <_ZN11CByteStream9BeginReadEv+0x1c8>
  534c64:	e3443449 	movt	r3, #17481	; 0x4449
  534c68:	e08f5005 	add	r5, pc, r5
  534c6c:	e1500003 	cmp	r0, r3
  534c70:	15c46034 	strbne	r6, [r4, #52]
  534c74:	1584600c 	strne	r6, [r4, #12]
  534c78:	0a000001 	beq	534c84 <_ZN11CByteStream9BeginReadEv+0x48>
  534c7c:	e28dd008 	add	sp, sp, #8	; 0x8
  534c80:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  534c84:	e1a00004 	mov	r0, r4
  534c88:	ebfff990 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  534c8c:	e2841035 	add	r1, r4, #53	; 0x35
  534c90:	e1a06000 	mov	r6, r0
  534c94:	e1a00004 	mov	r0, r4
  534c98:	ebfff889 	bl	532ec4 <_ZN11CByteStream8ReadBoolERb>
  534c9c:	e5d43035 	ldrb	r3, [r4, #53]
  534ca0:	e584600c 	str	r6, [r4, #12]
  534ca4:	e3530000 	cmp	r3, #0	; 0x0
  534ca8:	0a000019 	beq	534d14 <_ZN11CByteStream9BeginReadEv+0xd8>
  534cac:	e59f6154 	ldr	r6, [pc, #340]	; 534e08 <_ZN11CByteStream9BeginReadEv+0x1cc>
  534cb0:	e08f6006 	add	r6, pc, r6
  534cb4:	e5963000 	ldr	r3, [r6]
  534cb8:	e3130001 	tst	r3, #1	; 0x1
  534cbc:	0a00002c 	beq	534d74 <_ZN11CByteStream9BeginReadEv+0x138>
  534cc0:	e1a00004 	mov	r0, r4
  534cc4:	ebfff981 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  534cc8:	e2506000 	subs	r6, r0, #0	; 0x0
  534ccc:	da00000d 	ble	534d08 <_ZN11CByteStream9BeginReadEv+0xcc>
  534cd0:	e59f7134 	ldr	r7, [pc, #308]	; 534e0c <_ZN11CByteStream9BeginReadEv+0x1d0>
  534cd4:	e2848028 	add	r8, r4, #40	; 0x28
  534cd8:	e3a05000 	mov	r5, #0	; 0x0
  534cdc:	e08f7007 	add	r7, pc, r7
  534ce0:	e1a00008 	mov	r0, r8
  534ce4:	e1a01007 	mov	r1, r7
  534ce8:	eb004e7c 	bl	5486e0 <_ZNSt6vectorISbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEESaIS8_EE9push_backERKS8_>
  534cec:	e5941028 	ldr	r1, [r4, #40]
  534cf0:	e1a00004 	mov	r0, r4
  534cf4:	e0811105 	add	r1, r1, r5, lsl #2
  534cf8:	e2855001 	add	r5, r5, #1	; 0x1
  534cfc:	ebfffc1c 	bl	533d74 <_ZN11CByteStream11ReadStringWERSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEE>
  534d00:	e1550006 	cmp	r5, r6
  534d04:	1afffff5 	bne	534ce0 <_ZN11CByteStream9BeginReadEv+0xa4>
  534d08:	e3a03009 	mov	r3, #9	; 0x9
  534d0c:	e584300c 	str	r3, [r4, #12]
  534d10:	eaffffd9 	b	534c7c <_ZN11CByteStream9BeginReadEv+0x40>
  534d14:	e59f60f4 	ldr	r6, [pc, #244]	; 534e10 <_ZN11CByteStream9BeginReadEv+0x1d4>
  534d18:	e08f6006 	add	r6, pc, r6
  534d1c:	e5963000 	ldr	r3, [r6]
  534d20:	e3130001 	tst	r3, #1	; 0x1
  534d24:	0a000024 	beq	534dbc <_ZN11CByteStream9BeginReadEv+0x180>
  534d28:	e1a00004 	mov	r0, r4
  534d2c:	ebfff967 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  534d30:	e2506000 	subs	r6, r0, #0	; 0x0
  534d34:	dafffff3 	ble	534d08 <_ZN11CByteStream9BeginReadEv+0xcc>
  534d38:	e59f70d4 	ldr	r7, [pc, #212]	; 534e14 <_ZN11CByteStream9BeginReadEv+0x1d8>
  534d3c:	e284801c 	add	r8, r4, #28	; 0x1c
  534d40:	e3a05000 	mov	r5, #0	; 0x0
  534d44:	e08f7007 	add	r7, pc, r7
  534d48:	e1a00008 	mov	r0, r8
  534d4c:	e1a01007 	mov	r1, r7
  534d50:	eb004eab 	bl	548804 <_ZNSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEESaIS8_EE9push_backERKS8_>
  534d54:	e594101c 	ldr	r1, [r4, #28]
  534d58:	e1a00004 	mov	r0, r4
  534d5c:	e0811105 	add	r1, r1, r5, lsl #2
  534d60:	e2855001 	add	r5, r5, #1	; 0x1
  534d64:	ebfffb71 	bl	533b30 <_ZN11CByteStream11ReadStringCERSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>
  534d68:	e1550006 	cmp	r5, r6
  534d6c:	1afffff5 	bne	534d48 <_ZN11CByteStream9BeginReadEv+0x10c>
  534d70:	eaffffe4 	b	534d08 <_ZN11CByteStream9BeginReadEv+0xcc>
  534d74:	e1a00006 	mov	r0, r6
  534d78:	ebf8f04e 	bl	370eb8 <__cxa_guard_acquire@plt>
  534d7c:	e3500000 	cmp	r0, #0	; 0x0
  534d80:	0affffce 	beq	534cc0 <_ZN11CByteStream9BeginReadEv+0x84>
  534d84:	e59f708c 	ldr	r7, [pc, #140]	; 534e18 <_ZN11CByteStream9BeginReadEv+0x1dc>
  534d88:	e28d1004 	add	r1, sp, #4	; 0x4
  534d8c:	e08f7007 	add	r7, pc, r7
  534d90:	e1a00007 	mov	r0, r7
  534d94:	eb00662c 	bl	54e64c <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x2b0>
  534d98:	e1a00006 	mov	r0, r6
  534d9c:	ebf8f0f3 	bl	371170 <__cxa_guard_release@plt>
  534da0:	e59f3074 	ldr	r3, [pc, #116]	; 534e1c <_ZN11CByteStream9BeginReadEv+0x1e0>
  534da4:	e1a00007 	mov	r0, r7
  534da8:	e7951003 	ldr	r1, [r5, r3]
  534dac:	e59f306c 	ldr	r3, [pc, #108]	; 534e20 <_ZN11CByteStream9BeginReadEv+0x1e4>
  534db0:	e7952003 	ldr	r2, [r5, r3]
  534db4:	ebf8ef19 	bl	370a20 <__aeabi_atexit@plt>
  534db8:	eaffffc0 	b	534cc0 <_ZN11CByteStream9BeginReadEv+0x84>
  534dbc:	e1a00006 	mov	r0, r6
  534dc0:	ebf8f03c 	bl	370eb8 <__cxa_guard_acquire@plt>
  534dc4:	e3500000 	cmp	r0, #0	; 0x0
  534dc8:	0affffd6 	beq	534d28 <_ZN11CByteStream9BeginReadEv+0xec>
  534dcc:	e59f7050 	ldr	r7, [pc, #80]	; 534e24 <_ZN11CByteStream9BeginReadEv+0x1e8>
  534dd0:	e1a0100d 	mov	r1, sp
  534dd4:	e08f7007 	add	r7, pc, r7
  534dd8:	e1a00007 	mov	r0, r7
  534ddc:	eb006611 	bl	54e628 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x28c>
  534de0:	e1a00006 	mov	r0, r6
  534de4:	ebf8f0e1 	bl	371170 <__cxa_guard_release@plt>
  534de8:	e59f3038 	ldr	r3, [pc, #56]	; 534e28 <_ZN11CByteStream9BeginReadEv+0x1ec>
  534dec:	e1a00007 	mov	r0, r7
  534df0:	e7951003 	ldr	r1, [r5, r3]
  534df4:	e59f3024 	ldr	r3, [pc, #36]	; 534e20 <_ZN11CByteStream9BeginReadEv+0x1e4>
  534df8:	e7952003 	ldr	r2, [r5, r3]
  534dfc:	ebf8ef07 	bl	370a20 <__aeabi_atexit@plt>
  534e00:	eaffffc8 	b	534d28 <_ZN11CByteStream9BeginReadEv+0xec>
  534e04:	0095083c 	.word	0x0095083c
  534e08:	00afb2b4 	.word	0x00afb2b4
  534e0c:	00afb2a0 	.word	0x00afb2a0
  534e10:	00afb250 	.word	0x00afb250
  534e14:	00afb23c 	.word	0x00afb23c
  534e18:	00afb1f0 	.word	0x00afb1f0
  534e1c:	00000708 	.word	0x00000708
  534e20:	00001838 	.word	0x00001838
  534e24:	00afb1ac 	.word	0x00afb1ac
  534e28:	00000ba8 	.word	0x00000ba8
