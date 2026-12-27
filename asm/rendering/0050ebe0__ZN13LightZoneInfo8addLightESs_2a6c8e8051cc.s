/* _ZN13LightZoneInfo8addLightESs
 * LightZoneInfo::addLight(std::basic_string<char, std::char_traits<char>, std::allocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1783
 * Address: 0x0050ebe0  Size: 0x304
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1783
 * Status: analysis listing
 */

0050ebe0 <_ZN13LightZoneInfo8addLightESs>:
  50ebe0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50ebe4:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  50ebe8:	e28db02c 	add	fp, sp, #44	; 0x2c
  50ebec:	e1a04000 	mov	r4, r0
  50ebf0:	e5911000 	ldr	r1, [r1]
  50ebf4:	e1a0000b 	mov	r0, fp
  50ebf8:	e28d2034 	add	r2, sp, #52	; 0x34
  50ebfc:	ebfb9911 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  50ec00:	e59d802c 	ldr	r8, [sp, #44]
  50ec04:	e518700c 	ldr	r7, [r8, #-12]
  50ec08:	e3570000 	cmp	r7, #0	; 0x0
  50ec0c:	0a0000a3 	beq	50eea0 <_ZN13LightZoneInfo8addLightESs+0x2c0>
  50ec10:	e594a00c 	ldr	sl, [r4, #12]
  50ec14:	e5949010 	ldr	r9, [r4, #16]
  50ec18:	e06a9009 	rsb	r9, sl, r9
  50ec1c:	e1b09149 	asrs	r9, r9, #2
  50ec20:	13a03000 	movne	r3, #0	; 0x0
  50ec24:	11a06004 	movne	r6, r4
  50ec28:	11a05003 	movne	r5, r3
  50ec2c:	1a000002 	bne	50ec3c <_ZN13LightZoneInfo8addLightESs+0x5c>
  50ec30:	ea00001b 	b	50eca4 <_ZN13LightZoneInfo8addLightESs+0xc4>
  50ec34:	e1590005 	cmp	r9, r5
  50ec38:	9a000018 	bls	50eca0 <_ZN13LightZoneInfo8addLightESs+0xc0>
  50ec3c:	e79a3103 	ldr	r3, [sl, r3, lsl #2]
  50ec40:	e1a01008 	mov	r1, r8
  50ec44:	e2855001 	add	r5, r5, #1	; 0x1
  50ec48:	e1a00003 	mov	r0, r3
  50ec4c:	e513400c 	ldr	r4, [r3, #-12]
  50ec50:	e1570004 	cmp	r7, r4
  50ec54:	31a02007 	movcc	r2, r7
  50ec58:	21a02004 	movcs	r2, r4
  50ec5c:	ebf9882c 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  50ec60:	e1a03005 	mov	r3, r5
  50ec64:	e3500000 	cmp	r0, #0	; 0x0
  50ec68:	1afffff1 	bne	50ec34 <_ZN13LightZoneInfo8addLightESs+0x54>
  50ec6c:	e1570004 	cmp	r7, r4
  50ec70:	1affffef 	bne	50ec34 <_ZN13LightZoneInfo8addLightESs+0x54>
  50ec74:	e59f0258 	ldr	r0, [pc, #600]	; 50eed4 <_ZN13LightZoneInfo8addLightESs+0x2f4>
  50ec78:	e08f0000 	add	r0, pc, r0
  50ec7c:	eb0fd8a1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  50ec80:	e59d402c 	ldr	r4, [sp, #44]
  50ec84:	e59f324c 	ldr	r3, [pc, #588]	; 50eed8 <_ZN13LightZoneInfo8addLightESs+0x2f8>
  50ec88:	e244400c 	sub	r4, r4, #12	; 0xc
  50ec8c:	e79f3003 	ldr	r3, [pc, r3]
  50ec90:	e1540003 	cmp	r4, r3
  50ec94:	1a000085 	bne	50eeb0 <_ZN13LightZoneInfo8addLightESs+0x2d0>
  50ec98:	e28dd03c 	add	sp, sp, #60	; 0x3c
  50ec9c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50eca0:	e1a04006 	mov	r4, r6
  50eca4:	e1a0100b 	mov	r1, fp
  50eca8:	e284000c 	add	r0, r4, #12	; 0xc
  50ecac:	eb001992 	bl	5152fc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS4_EE9push_backERKS4_>
  50ecb0:	e5942018 	ldr	r2, [r4, #24]
  50ecb4:	e594301c 	ldr	r3, [r4, #28]
  50ecb8:	e0623003 	rsb	r3, r2, r3
  50ecbc:	e1a031c3 	asr	r3, r3, #3
  50ecc0:	e0831183 	add	r1, r3, r3, lsl #3
  50ecc4:	e0833081 	add	r3, r3, r1, lsl #1
  50ecc8:	e0633483 	rsb	r3, r3, r3, lsl #9
  50eccc:	e0833903 	add	r3, r3, r3, lsl #18
  50ecd0:	e3530000 	cmp	r3, #0	; 0x0
  50ecd4:	0a00006c 	beq	50ee8c <_ZN13LightZoneInfo8addLightESs+0x2ac>
  50ecd8:	e59f31fc 	ldr	r3, [pc, #508]	; 50eedc <_ZN13LightZoneInfo8addLightESs+0x2fc>
  50ecdc:	e3a06000 	mov	r6, #0	; 0x0
  50ece0:	e306bdb7 	movw	fp, #28087	; 0x6db7
  50ece4:	e1a07006 	mov	r7, r6
  50ece8:	e08f3003 	add	r3, pc, r3
  50ecec:	e34bb6db 	movt	fp, #46811	; 0xb6db
  50ecf0:	e58d3008 	str	r3, [sp, #8]
  50ecf4:	e28d8010 	add	r8, sp, #16	; 0x10
  50ecf8:	e3a0a0d8 	mov	sl, #216	; 0xd8
  50ecfc:	e1a05004 	mov	r5, r4
  50ed00:	e58db00c 	str	fp, [sp, #12]
  50ed04:	ea00001f 	b	50ed88 <_ZN13LightZoneInfo8addLightESs+0x1a8>
  50ed08:	e3540000 	cmp	r4, #0	; 0x0
  50ed0c:	0a00000e 	beq	50ed4c <_ZN13LightZoneInfo8addLightESs+0x16c>
  50ed10:	e5dd3010 	ldrb	r3, [sp, #16]
  50ed14:	e5c43000 	strb	r3, [r4]
  50ed18:	e59d3014 	ldr	r3, [sp, #20]
  50ed1c:	e5843004 	str	r3, [r4, #4]
  50ed20:	e59d3018 	ldr	r3, [sp, #24]
  50ed24:	e5843008 	str	r3, [r4, #8]
  50ed28:	e59d301c 	ldr	r3, [sp, #28]
  50ed2c:	e584300c 	str	r3, [r4, #12]
  50ed30:	eddd7a08 	flds	s15, [sp, #32]
  50ed34:	edc47a04 	fsts	s15, [r4, #16]
  50ed38:	eddd7a09 	flds	s15, [sp, #36]
  50ed3c:	edc47a05 	fsts	s15, [r4, #20]
  50ed40:	eddd7a0a 	flds	s15, [sp, #40]
  50ed44:	edc47a06 	fsts	s15, [r4, #24]
  50ed48:	e5964014 	ldr	r4, [r6, #20]
  50ed4c:	e284401c 	add	r4, r4, #28	; 0x1c
  50ed50:	e5864014 	str	r4, [r6, #20]
  50ed54:	e5952018 	ldr	r2, [r5, #24]
  50ed58:	e2877001 	add	r7, r7, #1	; 0x1
  50ed5c:	e595301c 	ldr	r3, [r5, #28]
  50ed60:	e1a06007 	mov	r6, r7
  50ed64:	e0623003 	rsb	r3, r2, r3
  50ed68:	e1a031c3 	asr	r3, r3, #3
  50ed6c:	e0831183 	add	r1, r3, r3, lsl #3
  50ed70:	e0833081 	add	r3, r3, r1, lsl #1
  50ed74:	e0633483 	rsb	r3, r3, r3, lsl #9
  50ed78:	e0833903 	add	r3, r3, r3, lsl #18
  50ed7c:	e2633000 	rsb	r3, r3, #0	; 0x0
  50ed80:	e1530007 	cmp	r3, r7
  50ed84:	9a000040 	bls	50ee8c <_ZN13LightZoneInfo8addLightESs+0x2ac>
  50ed88:	e026269a 	mla	r6, sl, r6, r2
  50ed8c:	e1a00008 	mov	r0, r8
  50ed90:	ebfff9cc 	bl	50d4c8 <_ZN11LightValuesC1Ev>
  50ed94:	e5964014 	ldr	r4, [r6, #20]
  50ed98:	e5963018 	ldr	r3, [r6, #24]
  50ed9c:	e1540003 	cmp	r4, r3
  50eda0:	1affffd8 	bne	50ed08 <_ZN13LightZoneInfo8addLightESs+0x128>
  50eda4:	e2869010 	add	r9, r6, #16	; 0x10
  50eda8:	e59d2008 	ldr	r2, [sp, #8]
  50edac:	e3a01001 	mov	r1, #1	; 0x1
  50edb0:	e1a00009 	mov	r0, r9
  50edb4:	eb002c1e 	bl	519e34 <_ZNKSt6vectorI11LightValuesSaIS0_EE12_M_check_lenEjPKc>
  50edb8:	e58d0004 	str	r0, [sp, #4]
  50edbc:	e1a00009 	mov	r0, r9
  50edc0:	e5963010 	ldr	r3, [r6, #16]
  50edc4:	e59d1004 	ldr	r1, [sp, #4]
  50edc8:	e58d3000 	str	r3, [sp]
  50edcc:	eb002bcc 	bl	519d04 <_ZNSt12_Vector_baseI11LightValuesSaIS0_EE11_M_allocateEj>
  50edd0:	e59d3000 	ldr	r3, [sp]
  50edd4:	e59d200c 	ldr	r2, [sp, #12]
  50edd8:	e0633004 	rsb	r3, r3, r4
  50eddc:	e1a03143 	asr	r3, r3, #2
  50ede0:	e0030392 	mul	r3, r2, r3
  50ede4:	e1a02283 	lsl	r2, r3, #5
  50ede8:	e0423103 	sub	r3, r2, r3, lsl #2
  50edec:	e0902003 	adds	r2, r0, r3
  50edf0:	e1a0b000 	mov	fp, r0
  50edf4:	0a00000d 	beq	50ee30 <_ZN13LightZoneInfo8addLightESs+0x250>
  50edf8:	e5dd1010 	ldrb	r1, [sp, #16]
  50edfc:	e7c01003 	strb	r1, [r0, r3]
  50ee00:	e59d3014 	ldr	r3, [sp, #20]
  50ee04:	e5823004 	str	r3, [r2, #4]
  50ee08:	e59d3018 	ldr	r3, [sp, #24]
  50ee0c:	e5823008 	str	r3, [r2, #8]
  50ee10:	e59d301c 	ldr	r3, [sp, #28]
  50ee14:	e582300c 	str	r3, [r2, #12]
  50ee18:	eddd7a08 	flds	s15, [sp, #32]
  50ee1c:	edc27a04 	fsts	s15, [r2, #16]
  50ee20:	eddd7a09 	flds	s15, [sp, #36]
  50ee24:	edc27a05 	fsts	s15, [r2, #20]
  50ee28:	eddd7a0a 	flds	s15, [sp, #40]
  50ee2c:	edc27a06 	fsts	s15, [r2, #24]
  50ee30:	e1a01004 	mov	r1, r4
  50ee34:	e1a0200b 	mov	r2, fp
  50ee38:	e1a03009 	mov	r3, r9
  50ee3c:	e5960010 	ldr	r0, [r6, #16]
  50ee40:	eb002c12 	bl	519e90 <_ZSt22__uninitialized_move_aIP11LightValuesS1_SaIS0_EET0_T_S4_S3_RT1_>
  50ee44:	e1a03009 	mov	r3, r9
  50ee48:	e5961014 	ldr	r1, [r6, #20]
  50ee4c:	e280201c 	add	r2, r0, #28	; 0x1c
  50ee50:	e1a00004 	mov	r0, r4
  50ee54:	eb002c0d 	bl	519e90 <_ZSt22__uninitialized_move_aIP11LightValuesS1_SaIS0_EET0_T_S4_S3_RT1_>
  50ee58:	e1a04000 	mov	r4, r0
  50ee5c:	e5960010 	ldr	r0, [r6, #16]
  50ee60:	e3500000 	cmp	r0, #0	; 0x0
  50ee64:	0a000000 	beq	50ee6c <_ZN13LightZoneInfo8addLightESs+0x28c>
  50ee68:	ebf9f5fd 	bl	38c664 <_ZdlPv>
  50ee6c:	e59d2004 	ldr	r2, [sp, #4]
  50ee70:	e586b010 	str	fp, [r6, #16]
  50ee74:	e5864014 	str	r4, [r6, #20]
  50ee78:	e1a03282 	lsl	r3, r2, #5
  50ee7c:	e0433102 	sub	r3, r3, r2, lsl #2
  50ee80:	e08bb003 	add	fp, fp, r3
  50ee84:	e586b018 	str	fp, [r6, #24]
  50ee88:	eaffffb1 	b	50ed54 <_ZN13LightZoneInfo8addLightESs+0x174>
  50ee8c:	e59d002c 	ldr	r0, [sp, #44]
  50ee90:	e28d1030 	add	r1, sp, #48	; 0x30
  50ee94:	e240000c 	sub	r0, r0, #12	; 0xc
  50ee98:	ebfbd870 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  50ee9c:	eaffff7d 	b	50ec98 <_ZN13LightZoneInfo8addLightESs+0xb8>
  50eea0:	e59f0038 	ldr	r0, [pc, #56]	; 50eee0 <_ZN13LightZoneInfo8addLightESs+0x300>
  50eea4:	e08f0000 	add	r0, pc, r0
  50eea8:	eb0fd816 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  50eeac:	eaffff73 	b	50ec80 <_ZN13LightZoneInfo8addLightESs+0xa0>
  50eeb0:	e2840008 	add	r0, r4, #8	; 0x8
  50eeb4:	e3e01000 	mvn	r1, #0	; 0x0
  50eeb8:	eb1dd408 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  50eebc:	e3500000 	cmp	r0, #0	; 0x0
  50eec0:	caffff74 	bgt	50ec98 <_ZN13LightZoneInfo8addLightESs+0xb8>
  50eec4:	e1a00004 	mov	r0, r4
  50eec8:	e3a01000 	mov	r1, #0	; 0x0
  50eecc:	ebf9f52b 	bl	38c380 <_Z10CustomFreePvi>
  50eed0:	eaffff70 	b	50ec98 <_ZN13LightZoneInfo8addLightESs+0xb8>
  50eed4:	0083554c 	.word	0x0083554c
  50eed8:	0097a9d0 	.word	0x0097a9d0
  50eedc:	0081b1b4 	.word	0x0081b1b4
  50eee0:	008352b8 	.word	0x008352b8
