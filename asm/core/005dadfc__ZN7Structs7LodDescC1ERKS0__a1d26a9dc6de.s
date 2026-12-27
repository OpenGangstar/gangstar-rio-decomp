/* _ZN7Structs7LodDescC1ERKS0_
 * Structs::LodDesc::LodDesc(Structs::LodDesc const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28992
 * Address: 0x005dadfc  Size: 0x234
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28992
 * Status: analysis listing
 */

005dadfc <_ZN7Structs7LodDescC1ERKS0_>:
  5dadfc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5dae00:	e1a05001 	mov	r5, r1
  5dae04:	e4d13004 	ldrb	r3, [r1], #4
  5dae08:	e24dd040 	sub	sp, sp, #64	; 0x40
  5dae0c:	e1a04000 	mov	r4, r0
  5dae10:	e3a06000 	mov	r6, #0	; 0x0
  5dae14:	e284702c 	add	r7, r4, #44	; 0x2c
  5dae18:	e28da008 	add	sl, sp, #8	; 0x8
  5dae1c:	e4c03004 	strb	r3, [r0], #4
  5dae20:	e28d9010 	add	r9, sp, #16	; 0x10
  5dae24:	ebf86d4d 	bl	3f6360 <_ZNSt6vectorIf13GameAllocatorIfEEC1ERKS2_>
  5dae28:	e5950010 	ldr	r0, [r5, #16]
  5dae2c:	e28d203c 	add	r2, sp, #60	; 0x3c
  5dae30:	e28d1038 	add	r1, sp, #56	; 0x38
  5dae34:	e240000c 	sub	r0, r0, #12	; 0xc
  5dae38:	e2848040 	add	r8, r4, #64	; 0x40
  5dae3c:	ebf8a897 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  5dae40:	e2851014 	add	r1, r5, #20	; 0x14
  5dae44:	e5840010 	str	r0, [r4, #16]
  5dae48:	e2840014 	add	r0, r4, #20	; 0x14
  5dae4c:	ebf86d43 	bl	3f6360 <_ZNSt6vectorIf13GameAllocatorIfEEC1ERKS2_>
  5dae50:	e2851020 	add	r1, r5, #32	; 0x20
  5dae54:	e2840020 	add	r0, r4, #32	; 0x20
  5dae58:	ebf86d40 	bl	3f6360 <_ZNSt6vectorIf13GameAllocatorIfEEC1ERKS2_>
  5dae5c:	e584602c 	str	r6, [r4, #44]
  5dae60:	e5846030 	str	r6, [r4, #48]
  5dae64:	e1a00007 	mov	r0, r7
  5dae68:	e5846034 	str	r6, [r4, #52]
  5dae6c:	e5846038 	str	r6, [r4, #56]
  5dae70:	e584603c 	str	r6, [r4, #60]
  5dae74:	e595c034 	ldr	ip, [r5, #52]
  5dae78:	e595102c 	ldr	r1, [r5, #44]
  5dae7c:	e5952038 	ldr	r2, [r5, #56]
  5dae80:	e5953030 	ldr	r3, [r5, #48]
  5dae84:	e061100c 	rsb	r1, r1, ip
  5dae88:	e0633002 	rsb	r3, r3, r2
  5dae8c:	e0831181 	add	r1, r3, r1, lsl #3
  5dae90:	eb0016c9 	bl	5e09bc <_ZNSt6vectorIb13GameAllocatorIbEE13_M_initializeEj>
  5dae94:	e5950034 	ldr	r0, [r5, #52]
  5dae98:	e5951038 	ldr	r1, [r5, #56]
  5dae9c:	e28d2030 	add	r2, sp, #48	; 0x30
  5daea0:	e595c02c 	ldr	ip, [r5, #44]
  5daea4:	e28d3028 	add	r3, sp, #40	; 0x28
  5daea8:	e58d0030 	str	r0, [sp, #48]
  5daeac:	e58d1034 	str	r1, [sp, #52]
  5daeb0:	e8920003 	ldm	r2, {r0, r1}
  5daeb4:	e5952030 	ldr	r2, [r5, #48]
  5daeb8:	e58dc028 	str	ip, [sp, #40]
  5daebc:	e1a0c00d 	mov	ip, sp
  5daec0:	e88c0003 	stm	ip, {r0, r1}
  5daec4:	e8970003 	ldm	r7, {r0, r1}
  5daec8:	e58d202c 	str	r2, [sp, #44]
  5daecc:	e893000c 	ldm	r3, {r2, r3}
  5daed0:	e88a0003 	stm	sl, {r0, r1}
  5daed4:	e1a01007 	mov	r1, r7
  5daed8:	e1a00009 	mov	r0, r9
  5daedc:	eb0016d1 	bl	5e0a28 <_ZNSt6vectorIb13GameAllocatorIbEE15_M_copy_alignedESt19_Bit_const_iteratorS3_St13_Bit_iterator>
  5daee0:	e5846040 	str	r6, [r4, #64]
  5daee4:	e5846044 	str	r6, [r4, #68]
  5daee8:	e1a00008 	mov	r0, r8
  5daeec:	e5846048 	str	r6, [r4, #72]
  5daef0:	e584604c 	str	r6, [r4, #76]
  5daef4:	e5846050 	str	r6, [r4, #80]
  5daef8:	e595c048 	ldr	ip, [r5, #72]
  5daefc:	e5951040 	ldr	r1, [r5, #64]
  5daf00:	e595204c 	ldr	r2, [r5, #76]
  5daf04:	e5953044 	ldr	r3, [r5, #68]
  5daf08:	e061100c 	rsb	r1, r1, ip
  5daf0c:	e0633002 	rsb	r3, r3, r2
  5daf10:	e0831181 	add	r1, r3, r1, lsl #3
  5daf14:	eb0016a8 	bl	5e09bc <_ZNSt6vectorIb13GameAllocatorIbEE13_M_initializeEj>
  5daf18:	e5950048 	ldr	r0, [r5, #72]
  5daf1c:	e595104c 	ldr	r1, [r5, #76]
  5daf20:	e28d2020 	add	r2, sp, #32	; 0x20
  5daf24:	e595c040 	ldr	ip, [r5, #64]
  5daf28:	e28d3018 	add	r3, sp, #24	; 0x18
  5daf2c:	e58d0020 	str	r0, [sp, #32]
  5daf30:	e58d1024 	str	r1, [sp, #36]
  5daf34:	e8920003 	ldm	r2, {r0, r1}
  5daf38:	e5952044 	ldr	r2, [r5, #68]
  5daf3c:	e58dc018 	str	ip, [sp, #24]
  5daf40:	e1a0c00d 	mov	ip, sp
  5daf44:	e88c0003 	stm	ip, {r0, r1}
  5daf48:	e8980003 	ldm	r8, {r0, r1}
  5daf4c:	e58d201c 	str	r2, [sp, #28]
  5daf50:	e893000c 	ldm	r3, {r2, r3}
  5daf54:	e88a0003 	stm	sl, {r0, r1}
  5daf58:	e1a00009 	mov	r0, r9
  5daf5c:	e1a01008 	mov	r1, r8
  5daf60:	eb0016b0 	bl	5e0a28 <_ZNSt6vectorIb13GameAllocatorIbEE15_M_copy_alignedESt19_Bit_const_iteratorS3_St13_Bit_iterator>
  5daf64:	e5952058 	ldr	r2, [r5, #88]
  5daf68:	e5953054 	ldr	r3, [r5, #84]
  5daf6c:	e584605c 	str	r6, [r4, #92]
  5daf70:	e0633002 	rsb	r3, r3, r2
  5daf74:	e5846054 	str	r6, [r4, #84]
  5daf78:	e5846058 	str	r6, [r4, #88]
  5daf7c:	e1a03143 	asr	r3, r3, #2
  5daf80:	e0837103 	add	r7, r3, r3, lsl #2
  5daf84:	e0877207 	add	r7, r7, r7, lsl #4
  5daf88:	e0877407 	add	r7, r7, r7, lsl #8
  5daf8c:	e0877807 	add	r7, r7, r7, lsl #16
  5daf90:	e0937087 	adds	r7, r3, r7, lsl #1
  5daf94:	01a06007 	moveq	r6, r7
  5daf98:	1a00001e 	bne	5db018 <_ZN7Structs7LodDescC1ERKS0_+0x21c>
  5daf9c:	e5846054 	str	r6, [r4, #84]
  5dafa0:	e0867007 	add	r7, r6, r7
  5dafa4:	e5846058 	str	r6, [r4, #88]
  5dafa8:	e584705c 	str	r7, [r4, #92]
  5dafac:	e5953058 	ldr	r3, [r5, #88]
  5dafb0:	e5955054 	ldr	r5, [r5, #84]
  5dafb4:	e1550003 	cmp	r5, r3
  5dafb8:	0a000012 	beq	5db008 <_ZN7Structs7LodDescC1ERKS0_+0x20c>
  5dafbc:	e285700c 	add	r7, r5, #12	; 0xc
  5dafc0:	e30a2aab 	movw	r2, #43691	; 0xaaab
  5dafc4:	e0677003 	rsb	r7, r7, r3
  5dafc8:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  5dafcc:	e3a03000 	mov	r3, #0	; 0x0
  5dafd0:	e1a07127 	lsr	r7, r7, #2
  5dafd4:	e0070792 	mul	r7, r2, r7
  5dafd8:	e3c77103 	bic	r7, r7, #-1073741824	; 0xc0000000
  5dafdc:	e2877001 	add	r7, r7, #1	; 0x1
  5dafe0:	e0877087 	add	r7, r7, r7, lsl #1
  5dafe4:	e1a07107 	lsl	r7, r7, #2
  5dafe8:	e096c003 	adds	ip, r6, r3
  5dafec:	e0852003 	add	r2, r5, r3
  5daff0:	e283300c 	add	r3, r3, #12	; 0xc
  5daff4:	18920007 	ldmne	r2, {r0, r1, r2}
  5daff8:	188c0007 	stmne	ip, {r0, r1, r2}
  5daffc:	e1530007 	cmp	r3, r7
  5db000:	1afffff8 	bne	5dafe8 <_ZN7Structs7LodDescC1ERKS0_+0x1ec>
  5db004:	e0866003 	add	r6, r6, r3
  5db008:	e5846058 	str	r6, [r4, #88]
  5db00c:	e1a00004 	mov	r0, r4
  5db010:	e28dd040 	add	sp, sp, #64	; 0x40
  5db014:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5db018:	e0877087 	add	r7, r7, r7, lsl #1
  5db01c:	e1a07107 	lsl	r7, r7, #2
  5db020:	e1a00007 	mov	r0, r7
  5db024:	ebf6c4cf 	bl	38c368 <_Z11CustomAllocj>
  5db028:	e1a06000 	mov	r6, r0
  5db02c:	eaffffda 	b	5daf9c <_ZN7Structs7LodDescC1ERKS0_+0x1a0>
