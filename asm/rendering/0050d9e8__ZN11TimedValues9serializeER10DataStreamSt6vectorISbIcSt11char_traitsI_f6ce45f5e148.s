/* _ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE
 * TimedValues::serialize(DataStream&, std::vector<std::basic_string<char, std::char_traits<char>, GameAllocator<char> >, std::allocator<std::basic_string<char, std::char_traits<char>, GameAllocator<char> > > >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1697
 * Address: 0x0050d9e8  Size: 0x2cc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1697
 * Status: analysis listing
 */

0050d9e8 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE>:
  50d9e8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50d9ec:	e1a05000 	mov	r5, r0
  50d9f0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  50d9f4:	e1a06001 	mov	r6, r1
  50d9f8:	e1a00001 	mov	r0, r1
  50d9fc:	e5951000 	ldr	r1, [r5]
  50da00:	e1a0a002 	mov	sl, r2
  50da04:	eb009f69 	bl	5357b0 <_ZN10DataStream8WriteIntEi>
  50da08:	e1a00006 	mov	r0, r6
  50da0c:	e5d5101c 	ldrb	r1, [r5, #28]
  50da10:	eb009f4f 	bl	535754 <_ZN10DataStream12WriteBooleanEb>
  50da14:	e1a00006 	mov	r0, r6
  50da18:	e5d51020 	ldrb	r1, [r5, #32]
  50da1c:	eb009f4f 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50da20:	e1a00006 	mov	r0, r6
  50da24:	e5d51021 	ldrb	r1, [r5, #33]
  50da28:	eb009f4c 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50da2c:	e1a00006 	mov	r0, r6
  50da30:	e5d51022 	ldrb	r1, [r5, #34]
  50da34:	eb009f49 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50da38:	e1a00006 	mov	r0, r6
  50da3c:	e5951024 	ldr	r1, [r5, #36]
  50da40:	eb009f6f 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50da44:	e1a00006 	mov	r0, r6
  50da48:	e5951028 	ldr	r1, [r5, #40]
  50da4c:	eb009f6c 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50da50:	e1a00006 	mov	r0, r6
  50da54:	e595102c 	ldr	r1, [r5, #44]
  50da58:	eb009f69 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50da5c:	e1a00006 	mov	r0, r6
  50da60:	e5951030 	ldr	r1, [r5, #48]
  50da64:	eb009f66 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50da68:	e1a00006 	mov	r0, r6
  50da6c:	e5951038 	ldr	r1, [r5, #56]
  50da70:	eb009f63 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50da74:	e1a00006 	mov	r0, r6
  50da78:	e5951034 	ldr	r1, [r5, #52]
  50da7c:	eb009f60 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50da80:	e1a00006 	mov	r0, r6
  50da84:	e595103c 	ldr	r1, [r5, #60]
  50da88:	eb009f5d 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50da8c:	e1a00006 	mov	r0, r6
  50da90:	e5951040 	ldr	r1, [r5, #64]
  50da94:	eb009f5a 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50da98:	e1a00006 	mov	r0, r6
  50da9c:	e5951044 	ldr	r1, [r5, #68]
  50daa0:	eb009f57 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50daa4:	e1a00006 	mov	r0, r6
  50daa8:	e5951048 	ldr	r1, [r5, #72]
  50daac:	eb009f54 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50dab0:	e1a00006 	mov	r0, r6
  50dab4:	e595104c 	ldr	r1, [r5, #76]
  50dab8:	eb009f51 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50dabc:	e1a00006 	mov	r0, r6
  50dac0:	e5951050 	ldr	r1, [r5, #80]
  50dac4:	eb009f4e 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50dac8:	e1a00006 	mov	r0, r6
  50dacc:	e5951054 	ldr	r1, [r5, #84]
  50dad0:	eb009f4b 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50dad4:	e1a00006 	mov	r0, r6
  50dad8:	e5951058 	ldr	r1, [r5, #88]
  50dadc:	eb009f48 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50dae0:	e1a00006 	mov	r0, r6
  50dae4:	e595105c 	ldr	r1, [r5, #92]
  50dae8:	eb009f45 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50daec:	e1a00006 	mov	r0, r6
  50daf0:	e5951060 	ldr	r1, [r5, #96]
  50daf4:	eb009f42 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50daf8:	e1a00006 	mov	r0, r6
  50dafc:	e5951064 	ldr	r1, [r5, #100]
  50db00:	eb009f3f 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50db04:	e1a00006 	mov	r0, r6
  50db08:	e5951068 	ldr	r1, [r5, #104]
  50db0c:	eb009f3c 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50db10:	e285006c 	add	r0, r5, #108	; 0x6c
  50db14:	e1a01006 	mov	r1, r6
  50db18:	ebfffd44 	bl	50d030 <_ZN12SkyBoxColors9serializeER10DataStream>
  50db1c:	e28500a4 	add	r0, r5, #164	; 0xa4
  50db20:	e1a01006 	mov	r1, r6
  50db24:	ebfffc75 	bl	50cd00 <_ZN13CubeMapValues9serializeER10DataStream>
  50db28:	e28500b8 	add	r0, r5, #184	; 0xb8
  50db2c:	e1a01006 	mov	r1, r6
  50db30:	ebfffbb9 	bl	50ca1c <_ZN10SpecValues9serializeER10DataStream>
  50db34:	e5958014 	ldr	r8, [r5, #20]
  50db38:	e5952010 	ldr	r2, [r5, #16]
  50db3c:	e3063db7 	movw	r3, #28087	; 0x6db7
  50db40:	e34b36db 	movt	r3, #46811	; 0xb6db
  50db44:	e0628008 	rsb	r8, r2, r8
  50db48:	e1a08148 	asr	r8, r8, #2
  50db4c:	e0080893 	mul	r8, r3, r8
  50db50:	e3580000 	cmp	r8, #0	; 0x0
  50db54:	01a09008 	moveq	r9, r8
  50db58:	0a00001a 	beq	50dbc8 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x1e0>
  50db5c:	e59f2148 	ldr	r2, [pc, #328]	; 50dcac <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x2c4>
  50db60:	e3a03000 	mov	r3, #0	; 0x0
  50db64:	e59ab000 	ldr	fp, [sl]
  50db68:	e1a04003 	mov	r4, r3
  50db6c:	e08f2002 	add	r2, pc, r2
  50db70:	e1a09003 	mov	r9, r3
  50db74:	e58d2004 	str	r2, [sp, #4]
  50db78:	ea000003 	b	50db8c <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x1a4>
  50db7c:	e3570007 	cmp	r7, #7	; 0x7
  50db80:	1a00000d 	bne	50dbbc <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x1d4>
  50db84:	e1580004 	cmp	r8, r4
  50db88:	9a00000e 	bls	50dbc8 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x1e0>
  50db8c:	e79b3103 	ldr	r3, [fp, r3, lsl #2]
  50db90:	e2844001 	add	r4, r4, #1	; 0x1
  50db94:	e59d1004 	ldr	r1, [sp, #4]
  50db98:	e1a00003 	mov	r0, r3
  50db9c:	e513700c 	ldr	r7, [r3, #-12]
  50dba0:	e3570007 	cmp	r7, #7	; 0x7
  50dba4:	31a02007 	movcc	r2, r7
  50dba8:	23a02007 	movcs	r2, #7	; 0x7
  50dbac:	ebf98c58 	bl	370d14 <memcmp@plt>
  50dbb0:	e1a03004 	mov	r3, r4
  50dbb4:	e3500000 	cmp	r0, #0	; 0x0
  50dbb8:	0affffef 	beq	50db7c <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x194>
  50dbbc:	e1580004 	cmp	r8, r4
  50dbc0:	e2899001 	add	r9, r9, #1	; 0x1
  50dbc4:	8afffff0 	bhi	50db8c <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x1a4>
  50dbc8:	e1a01009 	mov	r1, r9
  50dbcc:	e1a00006 	mov	r0, r6
  50dbd0:	eb009ee2 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50dbd4:	e595b014 	ldr	fp, [r5, #20]
  50dbd8:	e5959010 	ldr	r9, [r5, #16]
  50dbdc:	e3063db7 	movw	r3, #28087	; 0x6db7
  50dbe0:	e34b36db 	movt	r3, #46811	; 0xb6db
  50dbe4:	e069200b 	rsb	r2, r9, fp
  50dbe8:	e1a02142 	asr	r2, r2, #2
  50dbec:	e0020293 	mul	r2, r3, r2
  50dbf0:	e3520000 	cmp	r2, #0	; 0x0
  50dbf4:	0a00002a 	beq	50dca4 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x2bc>
  50dbf8:	e59f30b0 	ldr	r3, [pc, #176]	; 50dcb0 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x2c8>
  50dbfc:	e3a07000 	mov	r7, #0	; 0x0
  50dc00:	e1a04007 	mov	r4, r7
  50dc04:	e08f3003 	add	r3, pc, r3
  50dc08:	e58d3004 	str	r3, [sp, #4]
  50dc0c:	ea000009 	b	50dc38 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x250>
  50dc10:	e3580007 	cmp	r8, #7	; 0x7
  50dc14:	1a000013 	bne	50dc68 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x280>
  50dc18:	e069300b 	rsb	r3, r9, fp
  50dc1c:	e3062db7 	movw	r2, #28087	; 0x6db7
  50dc20:	e34b26db 	movt	r2, #46811	; 0xb6db
  50dc24:	e1a07004 	mov	r7, r4
  50dc28:	e1a03143 	asr	r3, r3, #2
  50dc2c:	e0030392 	mul	r3, r2, r3
  50dc30:	e1530004 	cmp	r3, r4
  50dc34:	9a00001a 	bls	50dca4 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x2bc>
  50dc38:	e59a3000 	ldr	r3, [sl]
  50dc3c:	e2844001 	add	r4, r4, #1	; 0x1
  50dc40:	e59d1004 	ldr	r1, [sp, #4]
  50dc44:	e7933107 	ldr	r3, [r3, r7, lsl #2]
  50dc48:	e1a00003 	mov	r0, r3
  50dc4c:	e513800c 	ldr	r8, [r3, #-12]
  50dc50:	e3580007 	cmp	r8, #7	; 0x7
  50dc54:	31a02008 	movcc	r2, r8
  50dc58:	23a02007 	movcs	r2, #7	; 0x7
  50dc5c:	ebf98c2c 	bl	370d14 <memcmp@plt>
  50dc60:	e3500000 	cmp	r0, #0	; 0x0
  50dc64:	0affffe9 	beq	50dc10 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x228>
  50dc68:	e1a03287 	lsl	r3, r7, #5
  50dc6c:	e1a01006 	mov	r1, r6
  50dc70:	e0437107 	sub	r7, r3, r7, lsl #2
  50dc74:	e0890007 	add	r0, r9, r7
  50dc78:	e1a07004 	mov	r7, r4
  50dc7c:	ebfffe27 	bl	50d520 <_ZN11LightValues9serializeER10DataStream>
  50dc80:	e595b014 	ldr	fp, [r5, #20]
  50dc84:	e5959010 	ldr	r9, [r5, #16]
  50dc88:	e3062db7 	movw	r2, #28087	; 0x6db7
  50dc8c:	e34b26db 	movt	r2, #46811	; 0xb6db
  50dc90:	e069300b 	rsb	r3, r9, fp
  50dc94:	e1a03143 	asr	r3, r3, #2
  50dc98:	e0030392 	mul	r3, r2, r3
  50dc9c:	e1530004 	cmp	r3, r4
  50dca0:	8affffe4 	bhi	50dc38 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE+0x250>
  50dca4:	e28dd00c 	add	sp, sp, #12	; 0xc
  50dca8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50dcac:	008365e0 	.word	0x008365e0
  50dcb0:	00836548 	.word	0x00836548
