/* _ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * WeaponShop::LoadStock(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1874
 * Address: 0x00631904  Size: 0xd60
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1874
 * Status: analysis listing
 */

00631904 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  631904:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  631908:	e59f8d1c 	ldr	r8, [pc, #3356]	; 63262c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd28>
  63190c:	e59f2d1c 	ldr	r2, [pc, #3356]	; 632630 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd2c>
  631910:	e24ddd13 	sub	sp, sp, #1216	; 0x4c0
  631914:	e24dd00c 	sub	sp, sp, #12	; 0xc
  631918:	e08f8008 	add	r8, pc, r8
  63191c:	e28d30a8 	add	r3, sp, #168	; 0xa8
  631920:	e1a07000 	mov	r7, r0
  631924:	e2433004 	sub	r3, r3, #4	; 0x4
  631928:	e58d3030 	str	r3, [sp, #48]
  63192c:	e7983002 	ldr	r3, [r8, r2]
  631930:	e28de088 	add	lr, sp, #136	; 0x88
  631934:	e58d1024 	str	r1, [sp, #36]
  631938:	e59f1cf4 	ldr	r1, [pc, #3316]	; 632634 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd30>
  63193c:	e5933000 	ldr	r3, [r3]
  631940:	e58d203c 	str	r2, [sp, #60]
  631944:	e08f1001 	add	r1, pc, r1
  631948:	e3a02001 	mov	r2, #1	; 0x1
  63194c:	e59d0030 	ldr	r0, [sp, #48]
  631950:	e58d34c4 	str	r3, [sp, #1220]
  631954:	e58de014 	str	lr, [sp, #20]
  631958:	ebfc1236 	bl	536238 <_ZN9ResStreamC1EPKci>
  63195c:	e3a02000 	mov	r2, #0	; 0x0
  631960:	e59d1030 	ldr	r1, [sp, #48]
  631964:	e59d0014 	ldr	r0, [sp, #20]
  631968:	ebfc0e3f 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  63196c:	e59d0014 	ldr	r0, [sp, #20]
  631970:	ebfc0e9c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  631974:	e59f2cbc 	ldr	r2, [pc, #3260]	; 632638 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd34>
  631978:	e3073aec 	movw	r3, #31468	; 0x7aec
  63197c:	e3403001 	movt	r3, #1	; 0x1
  631980:	e7982002 	ldr	r2, [r8, r2]
  631984:	e5922000 	ldr	r2, [r2]
  631988:	e7925003 	ldr	r5, [r2, r3]
  63198c:	e3500000 	cmp	r0, #0	; 0x0
  631990:	e58d0020 	str	r0, [sp, #32]
  631994:	da000197 	ble	631ff8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6f4>
  631998:	e59f0c9c 	ldr	r0, [pc, #3228]	; 63263c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd38>
  63199c:	e3a03000 	mov	r3, #0	; 0x0
  6319a0:	e58d3010 	str	r3, [sp, #16]
  6319a4:	e28d1048 	add	r1, sp, #72	; 0x48
  6319a8:	e2411008 	sub	r1, r1, #8	; 0x8
  6319ac:	e287200c 	add	r2, r7, #12	; 0xc
  6319b0:	e7983000 	ldr	r3, [r8, r0]
  6319b4:	e58d001c 	str	r0, [sp, #28]
  6319b8:	e283300c 	add	r3, r3, #12	; 0xc
  6319bc:	e59fac7c 	ldr	sl, [pc, #3196]	; 632640 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd3c>
  6319c0:	e58d1018 	str	r1, [sp, #24]
  6319c4:	e58d2038 	str	r2, [sp, #56]
  6319c8:	e58d3028 	str	r3, [sp, #40]
  6319cc:	ea000024 	b	631a64 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x160>
  6319d0:	e59d007c 	ldr	r0, [sp, #124]
  6319d4:	e3500000 	cmp	r0, #0	; 0x0
  6319d8:	0a000001 	beq	6319e4 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe0>
  6319dc:	e3a01000 	mov	r1, #0	; 0x0
  6319e0:	ebf56a66 	bl	38c380 <_Z10CustomFreePvi>
  6319e4:	e59d0070 	ldr	r0, [sp, #112]
  6319e8:	e3500000 	cmp	r0, #0	; 0x0
  6319ec:	0a000001 	beq	6319f8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf4>
  6319f0:	e3a01000 	mov	r1, #0	; 0x0
  6319f4:	ebf56a61 	bl	38c380 <_Z10CustomFreePvi>
  6319f8:	e59d101c 	ldr	r1, [sp, #28]
  6319fc:	e59d4068 	ldr	r4, [sp, #104]
  631a00:	e7983001 	ldr	r3, [r8, r1]
  631a04:	e244400c 	sub	r4, r4, #12	; 0xc
  631a08:	e1540003 	cmp	r4, r3
  631a0c:	1a00028c 	bne	632444 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb40>
  631a10:	e59d005c 	ldr	r0, [sp, #92]
  631a14:	e3500000 	cmp	r0, #0	; 0x0
  631a18:	0a000001 	beq	631a24 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x120>
  631a1c:	e3a01000 	mov	r1, #0	; 0x0
  631a20:	ebf56a56 	bl	38c380 <_Z10CustomFreePvi>
  631a24:	e59d0050 	ldr	r0, [sp, #80]
  631a28:	e3500000 	cmp	r0, #0	; 0x0
  631a2c:	0a000001 	beq	631a38 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x134>
  631a30:	e3a01000 	mov	r1, #0	; 0x0
  631a34:	ebf56a51 	bl	38c380 <_Z10CustomFreePvi>
  631a38:	e59d0044 	ldr	r0, [sp, #68]
  631a3c:	e3500000 	cmp	r0, #0	; 0x0
  631a40:	0a000001 	beq	631a4c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x148>
  631a44:	e3a01000 	mov	r1, #0	; 0x0
  631a48:	ebf56a4c 	bl	38c380 <_Z10CustomFreePvi>
  631a4c:	e59d2010 	ldr	r2, [sp, #16]
  631a50:	e59d3020 	ldr	r3, [sp, #32]
  631a54:	e2822001 	add	r2, r2, #1	; 0x1
  631a58:	e58d2010 	str	r2, [sp, #16]
  631a5c:	e1520003 	cmp	r2, r3
  631a60:	0a000164 	beq	631ff8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6f4>
  631a64:	e59d0014 	ldr	r0, [sp, #20]
  631a68:	e3a01004 	mov	r1, #4	; 0x4
  631a6c:	ebfc0e32 	bl	53533c <_ZN10DataStream4SkipEi>
  631a70:	e59de028 	ldr	lr, [sp, #40]
  631a74:	e59d0018 	ldr	r0, [sp, #24]
  631a78:	e3a03000 	mov	r3, #0	; 0x0
  631a7c:	e59d1014 	ldr	r1, [sp, #20]
  631a80:	e58de068 	str	lr, [sp, #104]
  631a84:	e58d3084 	str	r3, [sp, #132]
  631a88:	e58d3044 	str	r3, [sp, #68]
  631a8c:	e58d3048 	str	r3, [sp, #72]
  631a90:	e58d304c 	str	r3, [sp, #76]
  631a94:	e58d3050 	str	r3, [sp, #80]
  631a98:	e58d3054 	str	r3, [sp, #84]
  631a9c:	e58d3058 	str	r3, [sp, #88]
  631aa0:	e58d305c 	str	r3, [sp, #92]
  631aa4:	e58d3060 	str	r3, [sp, #96]
  631aa8:	e58d3064 	str	r3, [sp, #100]
  631aac:	e58d3070 	str	r3, [sp, #112]
  631ab0:	e58d3074 	str	r3, [sp, #116]
  631ab4:	e58d3078 	str	r3, [sp, #120]
  631ab8:	e58d307c 	str	r3, [sp, #124]
  631abc:	e58d3080 	str	r3, [sp, #128]
  631ac0:	ebfff6aa 	bl	62f570 <_ZN7Structs9ShopStock4ReadER10DataStream>
  631ac4:	e59d0024 	ldr	r0, [sp, #36]
  631ac8:	e59d2068 	ldr	r2, [sp, #104]
  631acc:	e5903000 	ldr	r3, [r0]
  631ad0:	e1a00002 	mov	r0, r2
  631ad4:	e512600c 	ldr	r6, [r2, #-12]
  631ad8:	e1a01003 	mov	r1, r3
  631adc:	e513400c 	ldr	r4, [r3, #-12]
  631ae0:	e1540006 	cmp	r4, r6
  631ae4:	31a02004 	movcc	r2, r4
  631ae8:	21a02006 	movcs	r2, r6
  631aec:	ebf4fc88 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  631af0:	e3500000 	cmp	r0, #0	; 0x0
  631af4:	1affffb5 	bne	6319d0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcc>
  631af8:	e1560004 	cmp	r6, r4
  631afc:	1affffb3 	bne	6319d0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcc>
  631b00:	e59f3b3c 	ldr	r3, [pc, #2876]	; 632644 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd40>
  631b04:	e7984003 	ldr	r4, [r8, r3]
  631b08:	e59f3b38 	ldr	r3, [pc, #2872]	; 632648 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd44>
  631b0c:	e7982003 	ldr	r2, [r8, r3]
  631b10:	e5943000 	ldr	r3, [r4]
  631b14:	e5922000 	ldr	r2, [r2]
  631b18:	e3130001 	tst	r3, #1	; 0x1
  631b1c:	e58d202c 	str	r2, [sp, #44]
  631b20:	0a000124 	beq	631fb8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6b4>
  631b24:	e5dd3040 	ldrb	r3, [sp, #64]
  631b28:	e59d102c 	ldr	r1, [sp, #44]
  631b2c:	e5dd206c 	ldrb	r2, [sp, #108]
  631b30:	e5919700 	ldr	r9, [r1, #1792]
  631b34:	e5c72030 	strb	r2, [r7, #48]
  631b38:	e5c73031 	strb	r3, [r7, #49]
  631b3c:	e59d607c 	ldr	r6, [sp, #124]
  631b40:	e59d3080 	ldr	r3, [sp, #128]
  631b44:	e1530006 	cmp	r3, r6
  631b48:	0a00000e 	beq	631b88 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x284>
  631b4c:	e5951004 	ldr	r1, [r5, #4]
  631b50:	e5954000 	ldr	r4, [r5]
  631b54:	e1510004 	cmp	r1, r4
  631b58:	0a000006 	beq	631b78 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x274>
  631b5c:	e5962000 	ldr	r2, [r6]
  631b60:	e5943004 	ldr	r3, [r4, #4]
  631b64:	e1520003 	cmp	r2, r3
  631b68:	0a00006f 	beq	631d2c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x428>
  631b6c:	e2844050 	add	r4, r4, #80	; 0x50
  631b70:	e1510004 	cmp	r1, r4
  631b74:	1afffff8 	bne	631b5c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x258>
  631b78:	e59d3080 	ldr	r3, [sp, #128]
  631b7c:	e2866004 	add	r6, r6, #4	; 0x4
  631b80:	e1530006 	cmp	r3, r6
  631b84:	1afffff0 	bne	631b4c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x248>
  631b88:	e5d73030 	ldrb	r3, [r7, #48]
  631b8c:	e3530000 	cmp	r3, #0	; 0x0
  631b90:	0a000042 	beq	631ca0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x39c>
  631b94:	e3a03000 	mov	r3, #0	; 0x0
  631b98:	e28d1098 	add	r1, sp, #152	; 0x98
  631b9c:	e58d30a0 	str	r3, [sp, #160]
  631ba0:	e58d3098 	str	r3, [sp, #152]
  631ba4:	e58d1034 	str	r1, [sp, #52]
  631ba8:	e58d309c 	str	r3, [sp, #156]
  631bac:	e5954000 	ldr	r4, [r5]
  631bb0:	e5953004 	ldr	r3, [r5, #4]
  631bb4:	e59d602c 	ldr	r6, [sp, #44]
  631bb8:	e1530004 	cmp	r3, r4
  631bbc:	0a00000f 	beq	631c00 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2fc>
  631bc0:	e798000a 	ldr	r0, [r8, sl]
  631bc4:	e5941048 	ldr	r1, [r4, #72]
  631bc8:	ebf86da6 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  631bcc:	e3700001 	cmn	r0, #1	; 0x1
  631bd0:	0a000006 	beq	631bf0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2ec>
  631bd4:	e5943000 	ldr	r3, [r4]
  631bd8:	e1a00004 	mov	r0, r4
  631bdc:	e1a01006 	mov	r1, r6
  631be0:	e1a0e00f 	mov	lr, pc
  631be4:	e593f00c 	ldr	pc, [r3, #12]
  631be8:	e3500000 	cmp	r0, #0	; 0x0
  631bec:	0a00005a 	beq	631d5c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x458>
  631bf0:	e2844050 	add	r4, r4, #80	; 0x50
  631bf4:	e5953004 	ldr	r3, [r5, #4]
  631bf8:	e1530004 	cmp	r3, r4
  631bfc:	1affffef 	bne	631bc0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2bc>
  631c00:	e59db098 	ldr	fp, [sp, #152]
  631c04:	e59d309c 	ldr	r3, [sp, #156]
  631c08:	e15b0003 	cmp	fp, r3
  631c0c:	0a00001e 	beq	631c8c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x388>
  631c10:	e28b4004 	add	r4, fp, #4	; 0x4
  631c14:	e1530004 	cmp	r3, r4
  631c18:	0a00000f 	beq	631c5c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x358>
  631c1c:	e58d902c 	str	r9, [sp, #44]
  631c20:	e3a06004 	mov	r6, #4	; 0x4
  631c24:	e1a09003 	mov	r9, r3
  631c28:	ebf4fe2e 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  631c2c:	e1a01146 	asr	r1, r6, #2
  631c30:	e2811001 	add	r1, r1, #1	; 0x1
  631c34:	e2866004 	add	r6, r6, #4	; 0x4
  631c38:	ebf53e73 	bl	38160c <__aeabi_idivmod>
  631c3c:	e5943000 	ldr	r3, [r4]
  631c40:	e79b2101 	ldr	r2, [fp, r1, lsl #2]
  631c44:	e4842004 	str	r2, [r4], #4
  631c48:	e1590004 	cmp	r9, r4
  631c4c:	e78b3101 	str	r3, [fp, r1, lsl #2]
  631c50:	1afffff4 	bne	631c28 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x324>
  631c54:	e59d902c 	ldr	r9, [sp, #44]
  631c58:	e59db098 	ldr	fp, [sp, #152]
  631c5c:	e5974010 	ldr	r4, [r7, #16]
  631c60:	e5972014 	ldr	r2, [r7, #20]
  631c64:	e1a03004 	mov	r3, r4
  631c68:	e1540002 	cmp	r4, r2
  631c6c:	0a0001fe 	beq	63246c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb68>
  631c70:	e3540000 	cmp	r4, #0	; 0x0
  631c74:	159b3000 	ldrne	r3, [fp]
  631c78:	15843000 	strne	r3, [r4]
  631c7c:	15974010 	ldrne	r4, [r7, #16]
  631c80:	159db098 	ldrne	fp, [sp, #152]
  631c84:	e2844004 	add	r4, r4, #4	; 0x4
  631c88:	e5874010 	str	r4, [r7, #16]
  631c8c:	e35b0000 	cmp	fp, #0	; 0x0
  631c90:	0a000002 	beq	631ca0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x39c>
  631c94:	e1a0000b 	mov	r0, fp
  631c98:	e3a01000 	mov	r1, #0	; 0x0
  631c9c:	ebf569b7 	bl	38c380 <_Z10CustomFreePvi>
  631ca0:	e5d73031 	ldrb	r3, [r7, #49]
  631ca4:	e3530000 	cmp	r3, #0	; 0x0
  631ca8:	15954000 	ldrne	r4, [r5]
  631cac:	1a00009b 	bne	631f20 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x61c>
  631cb0:	e597600c 	ldr	r6, [r7, #12]
  631cb4:	e5973010 	ldr	r3, [r7, #16]
  631cb8:	e1530006 	cmp	r3, r6
  631cbc:	0affff43 	beq	6319d0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcc>
  631cc0:	e595400c 	ldr	r4, [r5, #12]
  631cc4:	e5953010 	ldr	r3, [r5, #16]
  631cc8:	e1530004 	cmp	r3, r4
  631ccc:	0a000014 	beq	631d24 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x420>
  631cd0:	e5963000 	ldr	r3, [r6]
  631cd4:	e798b00a 	ldr	fp, [r8, sl]
  631cd8:	e5931048 	ldr	r1, [r3, #72]
  631cdc:	e1a0000b 	mov	r0, fp
  631ce0:	ebf86d60 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  631ce4:	e3700001 	cmn	r0, #1	; 0x1
  631ce8:	e1a01000 	mov	r1, r0
  631cec:	0a000008 	beq	631d14 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x410>
  631cf0:	e1a0000b 	mov	r0, fp
  631cf4:	e1a02009 	mov	r2, r9
  631cf8:	ebf868da 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  631cfc:	e3500000 	cmp	r0, #0	; 0x0
  631d00:	0a000003 	beq	631d14 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x410>
  631d04:	ebf86008 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  631d08:	e5943038 	ldr	r3, [r4, #56]
  631d0c:	e1500003 	cmp	r0, r3
  631d10:	0a00009d 	beq	631f8c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x688>
  631d14:	e2844050 	add	r4, r4, #80	; 0x50
  631d18:	e5953010 	ldr	r3, [r5, #16]
  631d1c:	e1530004 	cmp	r3, r4
  631d20:	1affffea 	bne	631cd0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3cc>
  631d24:	e2866004 	add	r6, r6, #4	; 0x4
  631d28:	eaffffe1 	b	631cb4 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3b0>
  631d2c:	e5972010 	ldr	r2, [r7, #16]
  631d30:	e5973014 	ldr	r3, [r7, #20]
  631d34:	e1520003 	cmp	r2, r3
  631d38:	0a000106 	beq	632158 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x854>
  631d3c:	e3520000 	cmp	r2, #0	; 0x0
  631d40:	15824000 	strne	r4, [r2]
  631d44:	e2844050 	add	r4, r4, #80	; 0x50
  631d48:	15972010 	ldrne	r2, [r7, #16]
  631d4c:	e2822004 	add	r2, r2, #4	; 0x4
  631d50:	e5872010 	str	r2, [r7, #16]
  631d54:	e5951004 	ldr	r1, [r5, #4]
  631d58:	eaffff84 	b	631b70 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x26c>
  631d5c:	e5943000 	ldr	r3, [r4]
  631d60:	e1a00004 	mov	r0, r4
  631d64:	e1a01006 	mov	r1, r6
  631d68:	e1a0e00f 	mov	lr, pc
  631d6c:	e593f000 	ldr	pc, [r3]
  631d70:	e2502000 	subs	r2, r0, #0	; 0x0
  631d74:	1affff9d 	bne	631bf0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2ec>
  631d78:	e594104c 	ldr	r1, [r4, #76]
  631d7c:	e3710001 	cmn	r1, #1	; 0x1
  631d80:	1a0000ab 	bne	632034 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x730>
  631d84:	e5970010 	ldr	r0, [r7, #16]
  631d88:	e3a02000 	mov	r2, #0	; 0x0
  631d8c:	e597300c 	ldr	r3, [r7, #12]
  631d90:	ea000002 	b	631da0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x49c>
  631d94:	e4931004 	ldr	r1, [r3], #4
  631d98:	e1510004 	cmp	r1, r4
  631d9c:	03a02001 	moveq	r2, #1	; 0x1
  631da0:	e1500003 	cmp	r0, r3
  631da4:	1afffffa 	bne	631d94 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x490>
  631da8:	e3520000 	cmp	r2, #0	; 0x0
  631dac:	1affff8f 	bne	631bf0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2ec>
  631db0:	e59d309c 	ldr	r3, [sp, #156]
  631db4:	e59d10a0 	ldr	r1, [sp, #160]
  631db8:	e1530001 	cmp	r3, r1
  631dbc:	0a000149 	beq	6322e8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x9e4>
  631dc0:	e3530000 	cmp	r3, #0	; 0x0
  631dc4:	15834000 	strne	r4, [r3]
  631dc8:	e2844050 	add	r4, r4, #80	; 0x50
  631dcc:	159d309c 	ldrne	r3, [sp, #156]
  631dd0:	e2833004 	add	r3, r3, #4	; 0x4
  631dd4:	e58d309c 	str	r3, [sp, #156]
  631dd8:	eaffff85 	b	631bf4 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2f0>
  631ddc:	e59d0038 	ldr	r0, [sp, #56]
  631de0:	e58d2004 	str	r2, [sp, #4]
  631de4:	eb000c0f 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  631de8:	e59d2004 	ldr	r2, [sp, #4]
  631dec:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  631df0:	0a0001fd 	beq	6325ec <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xce8>
  631df4:	e59d0038 	ldr	r0, [sp, #56]
  631df8:	e58d2004 	str	r2, [sp, #4]
  631dfc:	eb000c09 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  631e00:	e1a06000 	mov	r6, r0
  631e04:	e59d0038 	ldr	r0, [sp, #56]
  631e08:	eb000c06 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  631e0c:	e3500001 	cmp	r0, #1	; 0x1
  631e10:	20866000 	addcs	r6, r6, r0
  631e14:	32866001 	addcc	r6, r6, #1	; 0x1
  631e18:	e59d0038 	ldr	r0, [sp, #56]
  631e1c:	eb000c01 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  631e20:	e59d2004 	ldr	r2, [sp, #4]
  631e24:	e1560000 	cmp	r6, r0
  631e28:	33e06103 	mvncc	r6, #-1073741824	; 0xc0000000
  631e2c:	3a000002 	bcc	631e3c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x538>
  631e30:	e3e00103 	mvn	r0, #-1073741824	; 0xc0000000
  631e34:	e1560000 	cmp	r6, r0
  631e38:	21a06000 	movcs	r6, r0
  631e3c:	e597b00c 	ldr	fp, [r7, #12]
  631e40:	e3560000 	cmp	r6, #0	; 0x0
  631e44:	01a03006 	moveq	r3, r6
  631e48:	e06bb002 	rsb	fp, fp, r2
  631e4c:	e1a0b14b 	asr	fp, fp, #2
  631e50:	1a0001dc 	bne	6325c8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcc4>
  631e54:	e086110b 	add	r1, r6, fp, lsl #2
  631e58:	e3510000 	cmp	r1, #0	; 0x0
  631e5c:	1786410b 	strne	r4, [r6, fp, lsl #2]
  631e60:	e597000c 	ldr	r0, [r7, #12]
  631e64:	e1520000 	cmp	r2, r0
  631e68:	01a01006 	moveq	r1, r6
  631e6c:	0a00000d 	beq	631ea8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5a4>
  631e70:	e280c004 	add	ip, r0, #4	; 0x4
  631e74:	e3a01000 	mov	r1, #0	; 0x0
  631e78:	e06c2002 	rsb	r2, ip, r2
  631e7c:	e3c22003 	bic	r2, r2, #3	; 0x3
  631e80:	e2822004 	add	r2, r2, #4	; 0x4
  631e84:	e086c001 	add	ip, r6, r1
  631e88:	e35c0000 	cmp	ip, #0	; 0x0
  631e8c:	1790c001 	ldrne	ip, [r0, r1]
  631e90:	1786c001 	strne	ip, [r6, r1]
  631e94:	e2811004 	add	r1, r1, #4	; 0x4
  631e98:	e1510002 	cmp	r1, r2
  631e9c:	1afffff8 	bne	631e84 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x580>
  631ea0:	e0802001 	add	r2, r0, r1
  631ea4:	e0861001 	add	r1, r6, r1
  631ea8:	e597c010 	ldr	ip, [r7, #16]
  631eac:	e281b004 	add	fp, r1, #4	; 0x4
  631eb0:	e15c0002 	cmp	ip, r2
  631eb4:	0a00000d 	beq	631ef0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5ec>
  631eb8:	e1a00002 	mov	r0, r2
  631ebc:	e1a0100b 	mov	r1, fp
  631ec0:	e3510000 	cmp	r1, #0	; 0x0
  631ec4:	1590e000 	ldrne	lr, [r0]
  631ec8:	e2800004 	add	r0, r0, #4	; 0x4
  631ecc:	1581e000 	strne	lr, [r1]
  631ed0:	e15c0000 	cmp	ip, r0
  631ed4:	e2811004 	add	r1, r1, #4	; 0x4
  631ed8:	1afffff8 	bne	631ec0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5bc>
  631edc:	e2822004 	add	r2, r2, #4	; 0x4
  631ee0:	e062200c 	rsb	r2, r2, ip
  631ee4:	e3c22003 	bic	r2, r2, #3	; 0x3
  631ee8:	e2822004 	add	r2, r2, #4	; 0x4
  631eec:	e08bb002 	add	fp, fp, r2
  631ef0:	e597000c 	ldr	r0, [r7, #12]
  631ef4:	e3500000 	cmp	r0, #0	; 0x0
  631ef8:	0a000003 	beq	631f0c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x608>
  631efc:	e3a01000 	mov	r1, #0	; 0x0
  631f00:	e58d3000 	str	r3, [sp]
  631f04:	ebf5691d 	bl	38c380 <_Z10CustomFreePvi>
  631f08:	e59d3000 	ldr	r3, [sp]
  631f0c:	e0863003 	add	r3, r6, r3
  631f10:	e587b010 	str	fp, [r7, #16]
  631f14:	e5873014 	str	r3, [r7, #20]
  631f18:	e587600c 	str	r6, [r7, #12]
  631f1c:	e2844050 	add	r4, r4, #80	; 0x50
  631f20:	e5953004 	ldr	r3, [r5, #4]
  631f24:	e1530004 	cmp	r3, r4
  631f28:	0affff60 	beq	631cb0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3ac>
  631f2c:	e798600a 	ldr	r6, [r8, sl]
  631f30:	e5941048 	ldr	r1, [r4, #72]
  631f34:	e1a00006 	mov	r0, r6
  631f38:	ebf86cca 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  631f3c:	e3700001 	cmn	r0, #1	; 0x1
  631f40:	e1a01000 	mov	r1, r0
  631f44:	0afffff4 	beq	631f1c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x618>
  631f48:	e1a00006 	mov	r0, r6
  631f4c:	e1a02009 	mov	r2, r9
  631f50:	ebf86e2e 	bl	44d810 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos>
  631f54:	e3500000 	cmp	r0, #0	; 0x0
  631f58:	0affffef 	beq	631f1c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x618>
  631f5c:	e5972010 	ldr	r2, [r7, #16]
  631f60:	e5973014 	ldr	r3, [r7, #20]
  631f64:	e1520003 	cmp	r2, r3
  631f68:	0affff9b 	beq	631ddc <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4d8>
  631f6c:	e3520000 	cmp	r2, #0	; 0x0
  631f70:	15824000 	strne	r4, [r2]
  631f74:	01a03002 	moveq	r3, r2
  631f78:	e2844050 	add	r4, r4, #80	; 0x50
  631f7c:	15973010 	ldrne	r3, [r7, #16]
  631f80:	e2833004 	add	r3, r3, #4	; 0x4
  631f84:	e5873010 	str	r3, [r7, #16]
  631f88:	eaffffe4 	b	631f20 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x61c>
  631f8c:	e597201c 	ldr	r2, [r7, #28]
  631f90:	e5973020 	ldr	r3, [r7, #32]
  631f94:	e1520003 	cmp	r2, r3
  631f98:	0a00002b 	beq	63204c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x748>
  631f9c:	e3520000 	cmp	r2, #0	; 0x0
  631fa0:	15824000 	strne	r4, [r2]
  631fa4:	e2844050 	add	r4, r4, #80	; 0x50
  631fa8:	1597201c 	ldrne	r2, [r7, #28]
  631fac:	e2822004 	add	r2, r2, #4	; 0x4
  631fb0:	e587201c 	str	r2, [r7, #28]
  631fb4:	eaffff57 	b	631d18 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x414>
  631fb8:	e1a00004 	mov	r0, r4
  631fbc:	ebf4fbbd 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  631fc0:	e3500000 	cmp	r0, #0	; 0x0
  631fc4:	0afffed6 	beq	631b24 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x220>
  631fc8:	e798600a 	ldr	r6, [r8, sl]
  631fcc:	e1a00006 	mov	r0, r6
  631fd0:	ebf8640b 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  631fd4:	e1a00004 	mov	r0, r4
  631fd8:	ebf4fc64 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  631fdc:	e59f3668 	ldr	r3, [pc, #1640]	; 63264c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd48>
  631fe0:	e1a00006 	mov	r0, r6
  631fe4:	e7981003 	ldr	r1, [r8, r3]
  631fe8:	e59f3660 	ldr	r3, [pc, #1632]	; 632650 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd4c>
  631fec:	e7982003 	ldr	r2, [r8, r3]
  631ff0:	ebf4fa8a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  631ff4:	eafffeca 	b	631b24 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x220>
  631ff8:	e59f3654 	ldr	r3, [pc, #1620]	; 632654 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd50>
  631ffc:	e59d0030 	ldr	r0, [sp, #48]
  632000:	e7983003 	ldr	r3, [r8, r3]
  632004:	e2833008 	add	r3, r3, #8	; 0x8
  632008:	e58d3088 	str	r3, [sp, #136]
  63200c:	ebfc10bc 	bl	536304 <_ZN9ResStreamD1Ev>
  632010:	e59d003c 	ldr	r0, [sp, #60]
  632014:	e59d24c4 	ldr	r2, [sp, #1220]
  632018:	e7983000 	ldr	r3, [r8, r0]
  63201c:	e5933000 	ldr	r3, [r3]
  632020:	e1520003 	cmp	r2, r3
  632024:	1a00010f 	bne	632468 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb64>
  632028:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  63202c:	e28ddb01 	add	sp, sp, #1024	; 0x400
  632030:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  632034:	e1a00005 	mov	r0, r5
  632038:	ebf6da48 	bl	3e8960 <_ZN15ShopItemManager14IsBoughtByNameEiP6Player>
  63203c:	e3500000 	cmp	r0, #0	; 0x0
  632040:	1affff4f 	bne	631d84 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x480>
  632044:	e2844050 	add	r4, r4, #80	; 0x50
  632048:	eafffee9 	b	631bf4 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2f0>
  63204c:	e5971018 	ldr	r1, [r7, #24]
  632050:	e0610002 	rsb	r0, r1, r2
  632054:	e1b00140 	asrs	r0, r0, #2
  632058:	03a0b001 	moveq	fp, #1	; 0x1
  63205c:	0a000081 	beq	632268 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x964>
  632060:	e1a0b080 	lsl	fp, r0, #1
  632064:	e15b0000 	cmp	fp, r0
  632068:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  63206c:	2a00007d 	bcs	632268 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x964>
  632070:	e0611003 	rsb	r1, r1, r3
  632074:	e35b0000 	cmp	fp, #0	; 0x0
  632078:	058db02c 	streq	fp, [sp, #44]
  63207c:	e1a01141 	asr	r1, r1, #2
  632080:	1a000080 	bne	632288 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x984>
  632084:	e08b0101 	add	r0, fp, r1, lsl #2
  632088:	e3500000 	cmp	r0, #0	; 0x0
  63208c:	178b4101 	strne	r4, [fp, r1, lsl #2]
  632090:	e5971018 	ldr	r1, [r7, #24]
  632094:	e1530001 	cmp	r3, r1
  632098:	01a0300b 	moveq	r3, fp
  63209c:	0a00000d 	beq	6320d8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7d4>
  6320a0:	e2810004 	add	r0, r1, #4	; 0x4
  6320a4:	e3a03000 	mov	r3, #0	; 0x0
  6320a8:	e0600002 	rsb	r0, r0, r2
  6320ac:	e3c00003 	bic	r0, r0, #3	; 0x3
  6320b0:	e2800004 	add	r0, r0, #4	; 0x4
  6320b4:	e08b2003 	add	r2, fp, r3
  6320b8:	e3520000 	cmp	r2, #0	; 0x0
  6320bc:	17912003 	ldrne	r2, [r1, r3]
  6320c0:	178b2003 	strne	r2, [fp, r3]
  6320c4:	e2833004 	add	r3, r3, #4	; 0x4
  6320c8:	e1530000 	cmp	r3, r0
  6320cc:	1afffff8 	bne	6320b4 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7b0>
  6320d0:	e0812003 	add	r2, r1, r3
  6320d4:	e08b3003 	add	r3, fp, r3
  6320d8:	e597e01c 	ldr	lr, [r7, #28]
  6320dc:	e2833004 	add	r3, r3, #4	; 0x4
  6320e0:	e152000e 	cmp	r2, lr
  6320e4:	0a00000d 	beq	632120 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x81c>
  6320e8:	e1a00002 	mov	r0, r2
  6320ec:	e1a01003 	mov	r1, r3
  6320f0:	e3510000 	cmp	r1, #0	; 0x0
  6320f4:	1590c000 	ldrne	ip, [r0]
  6320f8:	e2800004 	add	r0, r0, #4	; 0x4
  6320fc:	1581c000 	strne	ip, [r1]
  632100:	e15e0000 	cmp	lr, r0
  632104:	e2811004 	add	r1, r1, #4	; 0x4
  632108:	1afffff8 	bne	6320f0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7ec>
  63210c:	e2822004 	add	r2, r2, #4	; 0x4
  632110:	e062200e 	rsb	r2, r2, lr
  632114:	e3c22003 	bic	r2, r2, #3	; 0x3
  632118:	e2822004 	add	r2, r2, #4	; 0x4
  63211c:	e0833002 	add	r3, r3, r2
  632120:	e5970018 	ldr	r0, [r7, #24]
  632124:	e3500000 	cmp	r0, #0	; 0x0
  632128:	0a000003 	beq	63213c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x838>
  63212c:	e3a01000 	mov	r1, #0	; 0x0
  632130:	e58d3000 	str	r3, [sp]
  632134:	ebf56891 	bl	38c380 <_Z10CustomFreePvi>
  632138:	e59d3000 	ldr	r3, [sp]
  63213c:	e59d002c 	ldr	r0, [sp, #44]
  632140:	e2844050 	add	r4, r4, #80	; 0x50
  632144:	e587301c 	str	r3, [r7, #28]
  632148:	e08b2000 	add	r2, fp, r0
  63214c:	e587b018 	str	fp, [r7, #24]
  632150:	e5872020 	str	r2, [r7, #32]
  632154:	eafffeef 	b	631d18 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x414>
  632158:	e597100c 	ldr	r1, [r7, #12]
  63215c:	e0610002 	rsb	r0, r1, r2
  632160:	e1b00140 	asrs	r0, r0, #2
  632164:	03a0b001 	moveq	fp, #1	; 0x1
  632168:	0a000042 	beq	632278 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x974>
  63216c:	e1a0b080 	lsl	fp, r0, #1
  632170:	e15b0000 	cmp	fp, r0
  632174:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  632178:	2a00003e 	bcs	632278 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x974>
  63217c:	e0611003 	rsb	r1, r1, r3
  632180:	e35b0000 	cmp	fp, #0	; 0x0
  632184:	058db034 	streq	fp, [sp, #52]
  632188:	e1a01141 	asr	r1, r1, #2
  63218c:	1a000049 	bne	6322b8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x9b4>
  632190:	e08b0101 	add	r0, fp, r1, lsl #2
  632194:	e3500000 	cmp	r0, #0	; 0x0
  632198:	178b4101 	strne	r4, [fp, r1, lsl #2]
  63219c:	e597100c 	ldr	r1, [r7, #12]
  6321a0:	e1530001 	cmp	r3, r1
  6321a4:	01a0300b 	moveq	r3, fp
  6321a8:	0a00000d 	beq	6321e4 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8e0>
  6321ac:	e2810004 	add	r0, r1, #4	; 0x4
  6321b0:	e3a03000 	mov	r3, #0	; 0x0
  6321b4:	e0600002 	rsb	r0, r0, r2
  6321b8:	e3c00003 	bic	r0, r0, #3	; 0x3
  6321bc:	e2800004 	add	r0, r0, #4	; 0x4
  6321c0:	e08b2003 	add	r2, fp, r3
  6321c4:	e3520000 	cmp	r2, #0	; 0x0
  6321c8:	17912003 	ldrne	r2, [r1, r3]
  6321cc:	178b2003 	strne	r2, [fp, r3]
  6321d0:	e2833004 	add	r3, r3, #4	; 0x4
  6321d4:	e1530000 	cmp	r3, r0
  6321d8:	1afffff8 	bne	6321c0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8bc>
  6321dc:	e0812003 	add	r2, r1, r3
  6321e0:	e08b3003 	add	r3, fp, r3
  6321e4:	e597e010 	ldr	lr, [r7, #16]
  6321e8:	e2833004 	add	r3, r3, #4	; 0x4
  6321ec:	e15e0002 	cmp	lr, r2
  6321f0:	0a00000d 	beq	63222c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x928>
  6321f4:	e1a00002 	mov	r0, r2
  6321f8:	e1a01003 	mov	r1, r3
  6321fc:	e3510000 	cmp	r1, #0	; 0x0
  632200:	1590c000 	ldrne	ip, [r0]
  632204:	e2800004 	add	r0, r0, #4	; 0x4
  632208:	1581c000 	strne	ip, [r1]
  63220c:	e15e0000 	cmp	lr, r0
  632210:	e2811004 	add	r1, r1, #4	; 0x4
  632214:	1afffff8 	bne	6321fc <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8f8>
  632218:	e2822004 	add	r2, r2, #4	; 0x4
  63221c:	e062200e 	rsb	r2, r2, lr
  632220:	e3c22003 	bic	r2, r2, #3	; 0x3
  632224:	e2822004 	add	r2, r2, #4	; 0x4
  632228:	e0833002 	add	r3, r3, r2
  63222c:	e597000c 	ldr	r0, [r7, #12]
  632230:	e3500000 	cmp	r0, #0	; 0x0
  632234:	0a000003 	beq	632248 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x944>
  632238:	e3a01000 	mov	r1, #0	; 0x0
  63223c:	e58d3000 	str	r3, [sp]
  632240:	ebf5684e 	bl	38c380 <_Z10CustomFreePvi>
  632244:	e59d3000 	ldr	r3, [sp]
  632248:	e5873010 	str	r3, [r7, #16]
  63224c:	e2844050 	add	r4, r4, #80	; 0x50
  632250:	e59d0034 	ldr	r0, [sp, #52]
  632254:	e587b00c 	str	fp, [r7, #12]
  632258:	e08b3000 	add	r3, fp, r0
  63225c:	e5873014 	str	r3, [r7, #20]
  632260:	e5951004 	ldr	r1, [r5, #4]
  632264:	eafffe41 	b	631b70 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x26c>
  632268:	e3e0e103 	mvn	lr, #-1073741824	; 0xc0000000
  63226c:	e15b000e 	cmp	fp, lr
  632270:	21a0b00e 	movcs	fp, lr
  632274:	eaffff7d 	b	632070 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x76c>
  632278:	e3e0e103 	mvn	lr, #-1073741824	; 0xc0000000
  63227c:	e15b000e 	cmp	fp, lr
  632280:	21a0b00e 	movcs	fp, lr
  632284:	eaffffbc 	b	63217c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x878>
  632288:	e1a0b10b 	lsl	fp, fp, #2
  63228c:	e58d100c 	str	r1, [sp, #12]
  632290:	e1a0000b 	mov	r0, fp
  632294:	e58db02c 	str	fp, [sp, #44]
  632298:	e58d2004 	str	r2, [sp, #4]
  63229c:	e58d3000 	str	r3, [sp]
  6322a0:	ebf56830 	bl	38c368 <_Z11CustomAllocj>
  6322a4:	e59d3000 	ldr	r3, [sp]
  6322a8:	e59d2004 	ldr	r2, [sp, #4]
  6322ac:	e59d100c 	ldr	r1, [sp, #12]
  6322b0:	e1a0b000 	mov	fp, r0
  6322b4:	eaffff72 	b	632084 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x780>
  6322b8:	e1a0b10b 	lsl	fp, fp, #2
  6322bc:	e58d100c 	str	r1, [sp, #12]
  6322c0:	e1a0000b 	mov	r0, fp
  6322c4:	e58db034 	str	fp, [sp, #52]
  6322c8:	e58d2004 	str	r2, [sp, #4]
  6322cc:	e58d3000 	str	r3, [sp]
  6322d0:	ebf56824 	bl	38c368 <_Z11CustomAllocj>
  6322d4:	e59d3000 	ldr	r3, [sp]
  6322d8:	e59d2004 	ldr	r2, [sp, #4]
  6322dc:	e59d100c 	ldr	r1, [sp, #12]
  6322e0:	e1a0b000 	mov	fp, r0
  6322e4:	eaffffa9 	b	632190 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x88c>
  6322e8:	e59d0034 	ldr	r0, [sp, #52]
  6322ec:	e58d3004 	str	r3, [sp, #4]
  6322f0:	e58d3000 	str	r3, [sp]
  6322f4:	eb000acb 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  6322f8:	e59d2004 	ldr	r2, [sp, #4]
  6322fc:	e59d3000 	ldr	r3, [sp]
  632300:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  632304:	0a00004b 	beq	632438 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb34>
  632308:	e59d0034 	ldr	r0, [sp, #52]
  63230c:	e58d2004 	str	r2, [sp, #4]
  632310:	e58d3000 	str	r3, [sp]
  632314:	eb000ac3 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  632318:	e1a0b000 	mov	fp, r0
  63231c:	e59d0034 	ldr	r0, [sp, #52]
  632320:	eb000ac0 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  632324:	e3500001 	cmp	r0, #1	; 0x1
  632328:	208bb000 	addcs	fp, fp, r0
  63232c:	328bb001 	addcc	fp, fp, #1	; 0x1
  632330:	e59d0034 	ldr	r0, [sp, #52]
  632334:	eb000abb 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  632338:	e59d2004 	ldr	r2, [sp, #4]
  63233c:	e59d3000 	ldr	r3, [sp]
  632340:	e15b0000 	cmp	fp, r0
  632344:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  632348:	3a000002 	bcc	632358 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa54>
  63234c:	e3e0e103 	mvn	lr, #-1073741824	; 0xc0000000
  632350:	e15b000e 	cmp	fp, lr
  632354:	21a0b00e 	movcs	fp, lr
  632358:	e59d1098 	ldr	r1, [sp, #152]
  63235c:	e35b0000 	cmp	fp, #0	; 0x0
  632360:	01a0c00b 	moveq	ip, fp
  632364:	e0611003 	rsb	r1, r1, r3
  632368:	e1a01141 	asr	r1, r1, #2
  63236c:	1a0000a1 	bne	6325f8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcf4>
  632370:	e08b0101 	add	r0, fp, r1, lsl #2
  632374:	e3500000 	cmp	r0, #0	; 0x0
  632378:	178b4101 	strne	r4, [fp, r1, lsl #2]
  63237c:	e59d0098 	ldr	r0, [sp, #152]
  632380:	e3a01000 	mov	r1, #0	; 0x0
  632384:	e060e003 	rsb	lr, r0, r3
  632388:	e3cee003 	bic	lr, lr, #3	; 0x3
  63238c:	e58de02c 	str	lr, [sp, #44]
  632390:	ea000004 	b	6323a8 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xaa4>
  632394:	e08be001 	add	lr, fp, r1
  632398:	e35e0000 	cmp	lr, #0	; 0x0
  63239c:	1790e001 	ldrne	lr, [r0, r1]
  6323a0:	178be001 	strne	lr, [fp, r1]
  6323a4:	e2811004 	add	r1, r1, #4	; 0x4
  6323a8:	e59de02c 	ldr	lr, [sp, #44]
  6323ac:	e151000e 	cmp	r1, lr
  6323b0:	1afffff7 	bne	632394 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa90>
  6323b4:	e08b1001 	add	r1, fp, r1
  6323b8:	e59d009c 	ldr	r0, [sp, #156]
  6323bc:	e281e004 	add	lr, r1, #4	; 0x4
  6323c0:	e58d302c 	str	r3, [sp, #44]
  6323c4:	e1a0100e 	mov	r1, lr
  6323c8:	ea000004 	b	6323e0 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xadc>
  6323cc:	e3510000 	cmp	r1, #0	; 0x0
  6323d0:	15923000 	ldrne	r3, [r2]
  6323d4:	e2822004 	add	r2, r2, #4	; 0x4
  6323d8:	15813000 	strne	r3, [r1]
  6323dc:	e2811004 	add	r1, r1, #4	; 0x4
  6323e0:	e1500002 	cmp	r0, r2
  6323e4:	1afffff8 	bne	6323cc <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xac8>
  6323e8:	e59d302c 	ldr	r3, [sp, #44]
  6323ec:	e59d2098 	ldr	r2, [sp, #152]
  6323f0:	e0633000 	rsb	r3, r3, r0
  6323f4:	e3520000 	cmp	r2, #0	; 0x0
  6323f8:	e3c33003 	bic	r3, r3, #3	; 0x3
  6323fc:	e08e3003 	add	r3, lr, r3
  632400:	0a000006 	beq	632420 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb1c>
  632404:	e1a00002 	mov	r0, r2
  632408:	e3a01000 	mov	r1, #0	; 0x0
  63240c:	e58d3000 	str	r3, [sp]
  632410:	e58dc008 	str	ip, [sp, #8]
  632414:	ebf567d9 	bl	38c380 <_Z10CustomFreePvi>
  632418:	e59dc008 	ldr	ip, [sp, #8]
  63241c:	e59d3000 	ldr	r3, [sp]
  632420:	e08bc00c 	add	ip, fp, ip
  632424:	e58d309c 	str	r3, [sp, #156]
  632428:	e58dc0a0 	str	ip, [sp, #160]
  63242c:	e2844050 	add	r4, r4, #80	; 0x50
  632430:	e58db098 	str	fp, [sp, #152]
  632434:	eafffdee 	b	631bf4 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2f0>
  632438:	e59f0218 	ldr	r0, [pc, #536]	; 632658 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd54>
  63243c:	e08f0000 	add	r0, pc, r0
  632440:	eb181c3a 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  632444:	e2840008 	add	r0, r4, #8	; 0x8
  632448:	e3e01000 	mvn	r1, #0	; 0x0
  63244c:	eb1946a3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  632450:	e3500000 	cmp	r0, #0	; 0x0
  632454:	cafffd6d 	bgt	631a10 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x10c>
  632458:	e1a00004 	mov	r0, r4
  63245c:	e3a01000 	mov	r1, #0	; 0x0
  632460:	ebf567c6 	bl	38c380 <_Z10CustomFreePvi>
  632464:	eafffd69 	b	631a10 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x10c>
  632468:	ebf4f96f 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  63246c:	e59d0038 	ldr	r0, [sp, #56]
  632470:	e58d4000 	str	r4, [sp]
  632474:	eb000a6b 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  632478:	e59d3000 	ldr	r3, [sp]
  63247c:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  632480:	0a00004d 	beq	6325bc <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcb8>
  632484:	e59d0038 	ldr	r0, [sp, #56]
  632488:	e58d3000 	str	r3, [sp]
  63248c:	eb000a65 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  632490:	e1a06000 	mov	r6, r0
  632494:	e59d0038 	ldr	r0, [sp, #56]
  632498:	eb000a62 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  63249c:	e3500001 	cmp	r0, #1	; 0x1
  6324a0:	20866000 	addcs	r6, r6, r0
  6324a4:	32866001 	addcc	r6, r6, #1	; 0x1
  6324a8:	e59d0038 	ldr	r0, [sp, #56]
  6324ac:	eb000a5d 	bl	634e28 <_ZNKSt6vectorIP10WeaponItem13GameAllocatorIS1_EE4sizeEv>
  6324b0:	e59d3000 	ldr	r3, [sp]
  6324b4:	e1560000 	cmp	r6, r0
  6324b8:	33e06103 	mvncc	r6, #-1073741824	; 0xc0000000
  6324bc:	3a000002 	bcc	6324cc <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xbc8>
  6324c0:	e3e0e103 	mvn	lr, #-1073741824	; 0xc0000000
  6324c4:	e156000e 	cmp	r6, lr
  6324c8:	21a0600e 	movcs	r6, lr
  6324cc:	e597200c 	ldr	r2, [r7, #12]
  6324d0:	e3560000 	cmp	r6, #0	; 0x0
  6324d4:	01a0c006 	moveq	ip, r6
  6324d8:	e0622004 	rsb	r2, r2, r4
  6324dc:	e1a01142 	asr	r1, r2, #2
  6324e0:	0a000009 	beq	63250c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc08>
  6324e4:	e1a0c106 	lsl	ip, r6, #2
  6324e8:	e58d100c 	str	r1, [sp, #12]
  6324ec:	e1a0000c 	mov	r0, ip
  6324f0:	e58d3000 	str	r3, [sp]
  6324f4:	e58dc008 	str	ip, [sp, #8]
  6324f8:	ebf5679a 	bl	38c368 <_Z11CustomAllocj>
  6324fc:	e59dc008 	ldr	ip, [sp, #8]
  632500:	e59d3000 	ldr	r3, [sp]
  632504:	e59d100c 	ldr	r1, [sp, #12]
  632508:	e1a06000 	mov	r6, r0
  63250c:	e0862101 	add	r2, r6, r1, lsl #2
  632510:	e3520000 	cmp	r2, #0	; 0x0
  632514:	159b2000 	ldrne	r2, [fp]
  632518:	17862101 	strne	r2, [r6, r1, lsl #2]
  63251c:	e3a02000 	mov	r2, #0	; 0x0
  632520:	e597000c 	ldr	r0, [r7, #12]
  632524:	e0601004 	rsb	r1, r0, r4
  632528:	e3c1e003 	bic	lr, r1, #3	; 0x3
  63252c:	ea000004 	b	632544 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc40>
  632530:	e0861002 	add	r1, r6, r2
  632534:	e3510000 	cmp	r1, #0	; 0x0
  632538:	17901002 	ldrne	r1, [r0, r2]
  63253c:	17861002 	strne	r1, [r6, r2]
  632540:	e2822004 	add	r2, r2, #4	; 0x4
  632544:	e152000e 	cmp	r2, lr
  632548:	1afffff8 	bne	632530 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc2c>
  63254c:	e0862002 	add	r2, r6, r2
  632550:	e5971010 	ldr	r1, [r7, #16]
  632554:	e282e004 	add	lr, r2, #4	; 0x4
  632558:	e1a0200e 	mov	r2, lr
  63255c:	ea000004 	b	632574 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc70>
  632560:	e3520000 	cmp	r2, #0	; 0x0
  632564:	15930000 	ldrne	r0, [r3]
  632568:	e2833004 	add	r3, r3, #4	; 0x4
  63256c:	15820000 	strne	r0, [r2]
  632570:	e2822004 	add	r2, r2, #4	; 0x4
  632574:	e1510003 	cmp	r1, r3
  632578:	1afffff8 	bne	632560 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc5c>
  63257c:	e597000c 	ldr	r0, [r7, #12]
  632580:	e0643001 	rsb	r3, r4, r1
  632584:	e3c33003 	bic	r3, r3, #3	; 0x3
  632588:	e3500000 	cmp	r0, #0	; 0x0
  63258c:	e08e4003 	add	r4, lr, r3
  632590:	0a000003 	beq	6325a4 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xca0>
  632594:	e3a01000 	mov	r1, #0	; 0x0
  632598:	e58dc008 	str	ip, [sp, #8]
  63259c:	ebf56777 	bl	38c380 <_Z10CustomFreePvi>
  6325a0:	e59dc008 	ldr	ip, [sp, #8]
  6325a4:	e59db098 	ldr	fp, [sp, #152]
  6325a8:	e086300c 	add	r3, r6, ip
  6325ac:	e5874010 	str	r4, [r7, #16]
  6325b0:	e5873014 	str	r3, [r7, #20]
  6325b4:	e587600c 	str	r6, [r7, #12]
  6325b8:	eafffdb3 	b	631c8c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x388>
  6325bc:	e59f0098 	ldr	r0, [pc, #152]	; 63265c <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd58>
  6325c0:	e08f0000 	add	r0, pc, r0
  6325c4:	eb181bd9 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  6325c8:	e1a03106 	lsl	r3, r6, #2
  6325cc:	e58d2004 	str	r2, [sp, #4]
  6325d0:	e1a00003 	mov	r0, r3
  6325d4:	e58d3000 	str	r3, [sp]
  6325d8:	ebf56762 	bl	38c368 <_Z11CustomAllocj>
  6325dc:	e59d3000 	ldr	r3, [sp]
  6325e0:	e59d2004 	ldr	r2, [sp, #4]
  6325e4:	e1a06000 	mov	r6, r0
  6325e8:	eafffe19 	b	631e54 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x550>
  6325ec:	e59f006c 	ldr	r0, [pc, #108]	; 632660 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd5c>
  6325f0:	e08f0000 	add	r0, pc, r0
  6325f4:	eb181bcd 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  6325f8:	e1a0c10b 	lsl	ip, fp, #2
  6325fc:	e58d100c 	str	r1, [sp, #12]
  632600:	e1a0000c 	mov	r0, ip
  632604:	e58d2004 	str	r2, [sp, #4]
  632608:	e58d3000 	str	r3, [sp]
  63260c:	e58dc008 	str	ip, [sp, #8]
  632610:	ebf56754 	bl	38c368 <_Z11CustomAllocj>
  632614:	e59dc008 	ldr	ip, [sp, #8]
  632618:	e59d3000 	ldr	r3, [sp]
  63261c:	e59d2004 	ldr	r2, [sp, #4]
  632620:	e59d100c 	ldr	r1, [sp, #12]
  632624:	e1a0b000 	mov	fp, r0
  632628:	eaffff50 	b	632370 <_ZN10WeaponShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa6c>
  63262c:	00853b8c 	.word	0x00853b8c
  632630:	00004038 	.word	0x00004038
  632634:	00724824 	.word	0x00724824
  632638:	000047e0 	.word	0x000047e0
  63263c:	000041b8 	.word	0x000041b8
  632640:	000020f0 	.word	0x000020f0
  632644:	000021d8 	.word	0x000021d8
  632648:	00003748 	.word	0x00003748
  63264c:	00001e00 	.word	0x00001e00
  632650:	00001838 	.word	0x00001838
  632654:	00003058 	.word	0x00003058
  632658:	006f7a60 	.word	0x006f7a60
  63265c:	006f78dc 	.word	0x006f78dc
  632660:	006f78ac 	.word	0x006f78ac
