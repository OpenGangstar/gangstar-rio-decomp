/* _ZN12SoundManager21initVehicleSoundPacksEv
 * SoundManager::initVehicleSoundPacks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17345
 * Address: 0x005429bc  Size: 0x308
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 17345
 * Status: analysis listing
 */

005429bc <_ZN12SoundManager21initVehicleSoundPacksEv>:
  5429bc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5429c0:	e59f42cc 	ldr	r4, [pc, #716]	; 542c94 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2d8>
  5429c4:	e59f82cc 	ldr	r8, [pc, #716]	; 542c98 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2dc>
  5429c8:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  5429cc:	e08f4004 	add	r4, pc, r4
  5429d0:	e59f92c4 	ldr	r9, [pc, #708]	; 542c9c <_ZN12SoundManager21initVehicleSoundPacksEv+0x2e0>
  5429d4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5429d8:	e794a008 	ldr	sl, [r4, r8]
  5429dc:	e7943009 	ldr	r3, [r4, r9]
  5429e0:	e59a7000 	ldr	r7, [sl]
  5429e4:	e5933000 	ldr	r3, [r3]
  5429e8:	e3570000 	cmp	r7, #0	; 0x0
  5429ec:	e58d3444 	str	r3, [sp, #1092]
  5429f0:	0a00005a 	beq	542b60 <_ZN12SoundManager21initVehicleSoundPacksEv+0x1a4>
  5429f4:	e59f62a4 	ldr	r6, [pc, #676]	; 542ca0 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2e4>
  5429f8:	e794a006 	ldr	sl, [r4, r6]
  5429fc:	e59a8000 	ldr	r8, [sl]
  542a00:	e3580000 	cmp	r8, #0	; 0x0
  542a04:	0a000007 	beq	542a28 <_ZN12SoundManager21initVehicleSoundPacksEv+0x6c>
  542a08:	e7943009 	ldr	r3, [r4, r9]
  542a0c:	e59d2444 	ldr	r2, [sp, #1092]
  542a10:	e5933000 	ldr	r3, [r3]
  542a14:	e1520003 	cmp	r2, r3
  542a18:	1a00009c 	bne	542c90 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2d4>
  542a1c:	e28dd04c 	add	sp, sp, #76	; 0x4c
  542a20:	e28ddb01 	add	sp, sp, #1024	; 0x400
  542a24:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  542a28:	e28d3028 	add	r3, sp, #40	; 0x28
  542a2c:	e59f1270 	ldr	r1, [pc, #624]	; 542ca4 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2e8>
  542a30:	e2433004 	sub	r3, r3, #4	; 0x4
  542a34:	e3a02001 	mov	r2, #1	; 0x1
  542a38:	e08f1001 	add	r1, pc, r1
  542a3c:	e1a00003 	mov	r0, r3
  542a40:	e58d3004 	str	r3, [sp, #4]
  542a44:	e28d5018 	add	r5, sp, #24	; 0x18
  542a48:	ebffcdfa 	bl	536238 <_ZN9ResStreamC1EPKci>
  542a4c:	e59f3254 	ldr	r3, [pc, #596]	; 542ca8 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2ec>
  542a50:	e2455004 	sub	r5, r5, #4	; 0x4
  542a54:	e59d1004 	ldr	r1, [sp, #4]
  542a58:	e1a02008 	mov	r2, r8
  542a5c:	e1a00005 	mov	r0, r5
  542a60:	e58d3008 	str	r3, [sp, #8]
  542a64:	ebffca00 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  542a68:	e1a00005 	mov	r0, r5
  542a6c:	e59fb238 	ldr	fp, [pc, #568]	; 542cac <_ZN12SoundManager21initVehicleSoundPacksEv+0x2f0>
  542a70:	ebffca5c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  542a74:	e59d3008 	ldr	r3, [sp, #8]
  542a78:	e08fb00b 	add	fp, pc, fp
  542a7c:	e3002727 	movw	r2, #1831	; 0x727
  542a80:	e1a0100b 	mov	r1, fp
  542a84:	e7947003 	ldr	r7, [r4, r3]
  542a88:	e3a03002 	mov	r3, #2	; 0x2
  542a8c:	e1a0c000 	mov	ip, r0
  542a90:	e1a00100 	lsl	r0, r0, #2
  542a94:	e587c000 	str	ip, [r7]
  542a98:	ebf92603 	bl	38c2ac <_Z11CustomAllocjPKcii>
  542a9c:	e5973000 	ldr	r3, [r7]
  542aa0:	e3530000 	cmp	r3, #0	; 0x0
  542aa4:	e58a0000 	str	r0, [sl]
  542aa8:	da000021 	ble	542b34 <_ZN12SoundManager21initVehicleSoundPacksEv+0x178>
  542aac:	e59f31fc 	ldr	r3, [pc, #508]	; 542cb0 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2f4>
  542ab0:	e1a0a00b 	mov	sl, fp
  542ab4:	e58d900c 	str	r9, [sp, #12]
  542ab8:	e59d9008 	ldr	r9, [sp, #8]
  542abc:	e7947003 	ldr	r7, [r4, r3]
  542ac0:	e287700c 	add	r7, r7, #12	; 0xc
  542ac4:	e300272c 	movw	r2, #1836	; 0x72c
  542ac8:	e3a03001 	mov	r3, #1	; 0x1
  542acc:	e1a0100a 	mov	r1, sl
  542ad0:	e3a0000c 	mov	r0, #12	; 0xc
  542ad4:	ebf925f4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  542ad8:	e3a03000 	mov	r3, #0	; 0x0
  542adc:	e1a0b000 	mov	fp, r0
  542ae0:	e1a01000 	mov	r1, r0
  542ae4:	e1a00005 	mov	r0, r5
  542ae8:	e58b3004 	str	r3, [fp, #4]
  542aec:	e58b7000 	str	r7, [fp]
  542af0:	e58b7008 	str	r7, [fp, #8]
  542af4:	ebffcad6 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  542af8:	e1a00005 	mov	r0, r5
  542afc:	ebffca39 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  542b00:	e28b1008 	add	r1, fp, #8	; 0x8
  542b04:	e58b0004 	str	r0, [fp, #4]
  542b08:	e1a00005 	mov	r0, r5
  542b0c:	ebffcad0 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  542b10:	e7942006 	ldr	r2, [r4, r6]
  542b14:	e7943009 	ldr	r3, [r4, r9]
  542b18:	e5922000 	ldr	r2, [r2]
  542b1c:	e782b108 	str	fp, [r2, r8, lsl #2]
  542b20:	e2888001 	add	r8, r8, #1	; 0x1
  542b24:	e5933000 	ldr	r3, [r3]
  542b28:	e1530008 	cmp	r3, r8
  542b2c:	caffffe4 	bgt	542ac4 <_ZN12SoundManager21initVehicleSoundPacksEv+0x108>
  542b30:	e59d900c 	ldr	r9, [sp, #12]
  542b34:	e1a00005 	mov	r0, r5
  542b38:	ebffce21 	bl	5363c4 <_ZN6Stream5CloseEv>
  542b3c:	e59d0004 	ldr	r0, [sp, #4]
  542b40:	ebffbefd 	bl	53273c <_ZN12BufferStream5CloseEv>
  542b44:	e59f3168 	ldr	r3, [pc, #360]	; 542cb4 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2f8>
  542b48:	e59d0004 	ldr	r0, [sp, #4]
  542b4c:	e7943003 	ldr	r3, [r4, r3]
  542b50:	e2833008 	add	r3, r3, #8	; 0x8
  542b54:	e58d3014 	str	r3, [sp, #20]
  542b58:	ebffcde9 	bl	536304 <_ZN9ResStreamD1Ev>
  542b5c:	eaffffa9 	b	542a08 <_ZN12SoundManager21initVehicleSoundPacksEv+0x4c>
  542b60:	e28d3028 	add	r3, sp, #40	; 0x28
  542b64:	e59f114c 	ldr	r1, [pc, #332]	; 542cb8 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2fc>
  542b68:	e2433004 	sub	r3, r3, #4	; 0x4
  542b6c:	e3a02001 	mov	r2, #1	; 0x1
  542b70:	e08f1001 	add	r1, pc, r1
  542b74:	e1a00003 	mov	r0, r3
  542b78:	e58d3004 	str	r3, [sp, #4]
  542b7c:	e28d5018 	add	r5, sp, #24	; 0x18
  542b80:	ebffcdac 	bl	536238 <_ZN9ResStreamC1EPKci>
  542b84:	e59f3130 	ldr	r3, [pc, #304]	; 542cbc <_ZN12SoundManager21initVehicleSoundPacksEv+0x300>
  542b88:	e2455004 	sub	r5, r5, #4	; 0x4
  542b8c:	e59d1004 	ldr	r1, [sp, #4]
  542b90:	e1a02007 	mov	r2, r7
  542b94:	e1a00005 	mov	r0, r5
  542b98:	e58d3008 	str	r3, [sp, #8]
  542b9c:	ebffc9b2 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  542ba0:	e1a00005 	mov	r0, r5
  542ba4:	e59fb114 	ldr	fp, [pc, #276]	; 542cc0 <_ZN12SoundManager21initVehicleSoundPacksEv+0x304>
  542ba8:	ebffca0e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  542bac:	e59d3008 	ldr	r3, [sp, #8]
  542bb0:	e08fb00b 	add	fp, pc, fp
  542bb4:	e3002713 	movw	r2, #1811	; 0x713
  542bb8:	e1a0100b 	mov	r1, fp
  542bbc:	e7946003 	ldr	r6, [r4, r3]
  542bc0:	e3a03002 	mov	r3, #2	; 0x2
  542bc4:	e1a0c000 	mov	ip, r0
  542bc8:	e1a00100 	lsl	r0, r0, #2
  542bcc:	e586c000 	str	ip, [r6]
  542bd0:	ebf925b5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  542bd4:	e5963000 	ldr	r3, [r6]
  542bd8:	e3530000 	cmp	r3, #0	; 0x0
  542bdc:	e58a0000 	str	r0, [sl]
  542be0:	da00001f 	ble	542c64 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2a8>
  542be4:	e59f30c4 	ldr	r3, [pc, #196]	; 542cb0 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2f4>
  542be8:	e1a0a008 	mov	sl, r8
  542bec:	e58d900c 	str	r9, [sp, #12]
  542bf0:	e59d9008 	ldr	r9, [sp, #8]
  542bf4:	e7946003 	ldr	r6, [r4, r3]
  542bf8:	e286600c 	add	r6, r6, #12	; 0xc
  542bfc:	e3a03001 	mov	r3, #1	; 0x1
  542c00:	e1a0100b 	mov	r1, fp
  542c04:	e3002718 	movw	r2, #1816	; 0x718
  542c08:	e3a00f46 	mov	r0, #280	; 0x118
  542c0c:	ebf925a6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  542c10:	e3a02f46 	mov	r2, #280	; 0x118
  542c14:	e3a01000 	mov	r1, #0	; 0x0
  542c18:	e1a08000 	mov	r8, r0
  542c1c:	ebf8b7d3 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  542c20:	e1a00008 	mov	r0, r8
  542c24:	e1a01005 	mov	r1, r5
  542c28:	e5886004 	str	r6, [r8, #4]
  542c2c:	e58860bc 	str	r6, [r8, #188]
  542c30:	e58860c4 	str	r6, [r8, #196]
  542c34:	e58860ec 	str	r6, [r8, #236]
  542c38:	e5886100 	str	r6, [r8, #256]
  542c3c:	ebfff22f 	bl	53f500 <_ZN7Structs16VehicleSoundPack4ReadER10DataStream>
  542c40:	e794200a 	ldr	r2, [r4, sl]
  542c44:	e7943009 	ldr	r3, [r4, r9]
  542c48:	e5922000 	ldr	r2, [r2]
  542c4c:	e7828107 	str	r8, [r2, r7, lsl #2]
  542c50:	e2877001 	add	r7, r7, #1	; 0x1
  542c54:	e5933000 	ldr	r3, [r3]
  542c58:	e1530007 	cmp	r3, r7
  542c5c:	caffffe6 	bgt	542bfc <_ZN12SoundManager21initVehicleSoundPacksEv+0x240>
  542c60:	e59d900c 	ldr	r9, [sp, #12]
  542c64:	e1a00005 	mov	r0, r5
  542c68:	ebffcdd5 	bl	5363c4 <_ZN6Stream5CloseEv>
  542c6c:	e59d0004 	ldr	r0, [sp, #4]
  542c70:	ebffbeb1 	bl	53273c <_ZN12BufferStream5CloseEv>
  542c74:	e59f3038 	ldr	r3, [pc, #56]	; 542cb4 <_ZN12SoundManager21initVehicleSoundPacksEv+0x2f8>
  542c78:	e59d0004 	ldr	r0, [sp, #4]
  542c7c:	e7943003 	ldr	r3, [r4, r3]
  542c80:	e2833008 	add	r3, r3, #8	; 0x8
  542c84:	e58d3014 	str	r3, [sp, #20]
  542c88:	ebffcd9d 	bl	536304 <_ZN9ResStreamD1Ev>
  542c8c:	eaffff58 	b	5429f4 <_ZN12SoundManager21initVehicleSoundPacksEv+0x38>
  542c90:	ebf8b765 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  542c94:	00942ad8 	.word	0x00942ad8
  542c98:	0000284c 	.word	0x0000284c
  542c9c:	00004038 	.word	0x00004038
  542ca0:	00000ff4 	.word	0x00000ff4
  542ca4:	00803f48 	.word	0x00803f48
  542ca8:	0000313c 	.word	0x0000313c
  542cac:	00803c48 	.word	0x00803c48
  542cb0:	000041b8 	.word	0x000041b8
  542cb4:	00003058 	.word	0x00003058
  542cb8:	00803df4 	.word	0x00803df4
  542cbc:	000044ec 	.word	0x000044ec
  542cc0:	00803b10 	.word	0x00803b10
