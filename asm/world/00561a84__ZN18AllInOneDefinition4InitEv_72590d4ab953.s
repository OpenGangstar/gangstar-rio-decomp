/* _ZN18AllInOneDefinition4InitEv
 * AllInOneDefinition::Init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16067
 * Address: 0x00561a84  Size: 0xa9c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AllInOneDefinition
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16067
 * Status: analysis listing
 */

00561a84 <_ZN18AllInOneDefinition4InitEv>:
  561a84:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  561a88:	e1a04000 	mov	r4, r0
  561a8c:	e24dd0bc 	sub	sp, sp, #188	; 0xbc
  561a90:	e59f0a34 	ldr	r0, [pc, #2612]	; 5624cc <_ZN18AllInOneDefinition4InitEv+0xa48>
  561a94:	e5943010 	ldr	r3, [r4, #16]
  561a98:	e08f0000 	add	r0, pc, r0
  561a9c:	e58d0024 	str	r0, [sp, #36]
  561aa0:	e3530000 	cmp	r3, #0	; 0x0
  561aa4:	0a000219 	beq	562310 <_ZN18AllInOneDefinition4InitEv+0x88c>
  561aa8:	e59f3a20 	ldr	r3, [pc, #2592]	; 5624d0 <_ZN18AllInOneDefinition4InitEv+0xa4c>
  561aac:	e59d1024 	ldr	r1, [sp, #36]
  561ab0:	e5947000 	ldr	r7, [r4]
  561ab4:	e7916003 	ldr	r6, [r1, r3]
  561ab8:	e5968000 	ldr	r8, [r6]
  561abc:	e2188001 	ands	r8, r8, #1	; 0x1
  561ac0:	0a0001af 	beq	562184 <_ZN18AllInOneDefinition4InitEv+0x700>
  561ac4:	e59f5a08 	ldr	r5, [pc, #2568]	; 5624d4 <_ZN18AllInOneDefinition4InitEv+0xa50>
  561ac8:	e59de024 	ldr	lr, [sp, #36]
  561acc:	e28d6094 	add	r6, sp, #148	; 0x94
  561ad0:	e1a01007 	mov	r1, r7
  561ad4:	e1a00006 	mov	r0, r6
  561ad8:	e79e2005 	ldr	r2, [lr, r5]
  561adc:	eb093d58 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  561ae0:	e59d0094 	ldr	r0, [sp, #148]
  561ae4:	e3500000 	cmp	r0, #0	; 0x0
  561ae8:	e58d006c 	str	r0, [sp, #108]
  561aec:	0a000002 	beq	561afc <_ZN18AllInOneDefinition4InitEv+0x78>
  561af0:	e2800004 	add	r0, r0, #4	; 0x4
  561af4:	e3a01001 	mov	r1, #1	; 0x1
  561af8:	ebf89450 	bl	386c40 <__aeabi_uwrite8+0x610>
  561afc:	e59dc06c 	ldr	ip, [sp, #108]
  561b00:	e28d006c 	add	r0, sp, #108	; 0x6c
  561b04:	e59d1098 	ldr	r1, [sp, #152]
  561b08:	e3a05000 	mov	r5, #0	; 0x0
  561b0c:	e5943018 	ldr	r3, [r4, #24]
  561b10:	e5942014 	ldr	r2, [r4, #20]
  561b14:	e5841018 	str	r1, [r4, #24]
  561b18:	e584c014 	str	ip, [r4, #20]
  561b1c:	e58d3070 	str	r3, [sp, #112]
  561b20:	e58d206c 	str	r2, [sp, #108]
  561b24:	e58d5074 	str	r5, [sp, #116]
  561b28:	e58d5078 	str	r5, [sp, #120]
  561b2c:	e58d507c 	str	r5, [sp, #124]
  561b30:	eb093e89 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  561b34:	e1a00006 	mov	r0, r6
  561b38:	eb093e87 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  561b3c:	e5943014 	ldr	r3, [r4, #20]
  561b40:	e1530005 	cmp	r3, r5
  561b44:	0a00017d 	beq	562140 <_ZN18AllInOneDefinition4InitEv+0x6bc>
  561b48:	e59f2988 	ldr	r2, [pc, #2440]	; 5624d8 <_ZN18AllInOneDefinition4InitEv+0xa54>
  561b4c:	e2840014 	add	r0, r4, #20	; 0x14
  561b50:	e2841028 	add	r1, r4, #40	; 0x28
  561b54:	e58d5028 	str	r5, [sp, #40]
  561b58:	e08f2002 	add	r2, pc, r2
  561b5c:	e58d2034 	str	r2, [sp, #52]
  561b60:	e59f2974 	ldr	r2, [pc, #2420]	; 5624dc <_ZN18AllInOneDefinition4InitEv+0xa58>
  561b64:	e58d0030 	str	r0, [sp, #48]
  561b68:	e08f2002 	add	r2, pc, r2
  561b6c:	e58d2038 	str	r2, [sp, #56]
  561b70:	e59f2968 	ldr	r2, [pc, #2408]	; 5624e0 <_ZN18AllInOneDefinition4InitEv+0xa5c>
  561b74:	e58d103c 	str	r1, [sp, #60]
  561b78:	e08f2002 	add	r2, pc, r2
  561b7c:	e58d2020 	str	r2, [sp, #32]
  561b80:	e5932010 	ldr	r2, [r3, #16]
  561b84:	e59d1028 	ldr	r1, [sp, #40]
  561b88:	e5922020 	ldr	r2, [r2, #32]
  561b8c:	e59220a4 	ldr	r2, [r2, #164]
  561b90:	e1510002 	cmp	r1, r2
  561b94:	2a000152 	bcs	5620e4 <_ZN18AllInOneDefinition4InitEv+0x660>
  561b98:	e59d0030 	ldr	r0, [sp, #48]
  561b9c:	eb0945e2 	bl	7b332c <_ZNK6glitch7collada16CColladaDatabase14getVisualSceneEi>
  561ba0:	e58d0018 	str	r0, [sp, #24]
  561ba4:	e5905008 	ldr	r5, [r0, #8]
  561ba8:	e3550000 	cmp	r5, #0	; 0x0
  561bac:	0a00001b 	beq	561c20 <_ZN18AllInOneDefinition4InitEv+0x19c>
  561bb0:	e3a06000 	mov	r6, #0	; 0x0
  561bb4:	e59fb928 	ldr	fp, [pc, #2344]	; 5624e4 <_ZN18AllInOneDefinition4InitEv+0xa60>
  561bb8:	e59da034 	ldr	sl, [sp, #52]
  561bbc:	e1a07006 	mov	r7, r6
  561bc0:	e59d9038 	ldr	r9, [sp, #56]
  561bc4:	e1a08000 	mov	r8, r0
  561bc8:	e28d2040 	add	r2, sp, #64	; 0x40
  561bcc:	e28d30b4 	add	r3, sp, #180	; 0xb4
  561bd0:	e58d2014 	str	r2, [sp, #20]
  561bd4:	e58d301c 	str	r3, [sp, #28]
  561bd8:	e58db010 	str	fp, [sp, #16]
  561bdc:	e598300c 	ldr	r3, [r8, #12]
  561be0:	e1a0100a 	mov	r1, sl
  561be4:	e0833006 	add	r3, r3, r6
  561be8:	e593b004 	ldr	fp, [r3, #4]
  561bec:	e1a0000b 	mov	r0, fp
  561bf0:	ebf83dc1 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  561bf4:	e3500000 	cmp	r0, #0	; 0x0
  561bf8:	0a000004 	beq	561c10 <_ZN18AllInOneDefinition4InitEv+0x18c>
  561bfc:	e1a0000b 	mov	r0, fp
  561c00:	e1a01009 	mov	r1, r9
  561c04:	ebf83dbc 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  561c08:	e3500000 	cmp	r0, #0	; 0x0
  561c0c:	0a0000ca 	beq	561f3c <_ZN18AllInOneDefinition4InitEv+0x4b8>
  561c10:	e2877001 	add	r7, r7, #1	; 0x1
  561c14:	e2866050 	add	r6, r6, #80	; 0x50
  561c18:	e1550007 	cmp	r5, r7
  561c1c:	8affffee 	bhi	561bdc <_ZN18AllInOneDefinition4InitEv+0x158>
  561c20:	e59f38c0 	ldr	r3, [pc, #2240]	; 5624e8 <_ZN18AllInOneDefinition4InitEv+0xa64>
  561c24:	e28d20a8 	add	r2, sp, #168	; 0xa8
  561c28:	e58d201c 	str	r2, [sp, #28]
  561c2c:	e08f3003 	add	r3, pc, r3
  561c30:	e8930003 	ldm	r3, {r0, r1}
  561c34:	e59d3018 	ldr	r3, [sp, #24]
  561c38:	e58d00a8 	str	r0, [sp, #168]
  561c3c:	e5cd10ac 	strb	r1, [sp, #172]
  561c40:	e5935008 	ldr	r5, [r3, #8]
  561c44:	e3550000 	cmp	r5, #0	; 0x0
  561c48:	0a000083 	beq	561e5c <_ZN18AllInOneDefinition4InitEv+0x3d8>
  561c4c:	e59fe890 	ldr	lr, [pc, #2192]	; 5624e4 <_ZN18AllInOneDefinition4InitEv+0xa60>
  561c50:	e3a0c000 	mov	ip, #0	; 0x0
  561c54:	e58dc010 	str	ip, [sp, #16]
  561c58:	e58dc014 	str	ip, [sp, #20]
  561c5c:	e58de02c 	str	lr, [sp, #44]
  561c60:	e59d0018 	ldr	r0, [sp, #24]
  561c64:	e59d2010 	ldr	r2, [sp, #16]
  561c68:	e59d1020 	ldr	r1, [sp, #32]
  561c6c:	e590300c 	ldr	r3, [r0, #12]
  561c70:	e0833002 	add	r3, r3, r2
  561c74:	e5937004 	ldr	r7, [r3, #4]
  561c78:	e1a00007 	mov	r0, r7
  561c7c:	ebf83d9e 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  561c80:	e3500000 	cmp	r0, #0	; 0x0
  561c84:	0a00006c 	beq	561e3c <_ZN18AllInOneDefinition4InitEv+0x3b8>
  561c88:	e1a00007 	mov	r0, r7
  561c8c:	e59d101c 	ldr	r1, [sp, #28]
  561c90:	ebf83d99 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  561c94:	e3500000 	cmp	r0, #0	; 0x0
  561c98:	e58d000c 	str	r0, [sp, #12]
  561c9c:	0a000066 	beq	561e3c <_ZN18AllInOneDefinition4InitEv+0x3b8>
  561ca0:	e5949028 	ldr	r9, [r4, #40]
  561ca4:	e594302c 	ldr	r3, [r4, #44]
  561ca8:	e0693003 	rsb	r3, r9, r3
  561cac:	e1a031c3 	asr	r3, r3, #3
  561cb0:	e0832103 	add	r2, r3, r3, lsl #2
  561cb4:	e0822202 	add	r2, r2, r2, lsl #4
  561cb8:	e0822402 	add	r2, r2, r2, lsl #8
  561cbc:	e0822802 	add	r2, r2, r2, lsl #16
  561cc0:	e0832082 	add	r2, r3, r2, lsl #1
  561cc4:	e3520000 	cmp	r2, #0	; 0x0
  561cc8:	0a00005b 	beq	561e3c <_ZN18AllInOneDefinition4InitEv+0x3b8>
  561ccc:	e3a05000 	mov	r5, #0	; 0x0
  561cd0:	e1a06005 	mov	r6, r5
  561cd4:	ea00000c 	b	561d0c <_ZN18AllInOneDefinition4InitEv+0x288>
  561cd8:	e5949028 	ldr	r9, [r4, #40]
  561cdc:	e2866001 	add	r6, r6, #1	; 0x1
  561ce0:	e594302c 	ldr	r3, [r4, #44]
  561ce4:	e2855018 	add	r5, r5, #24	; 0x18
  561ce8:	e0693003 	rsb	r3, r9, r3
  561cec:	e1a031c3 	asr	r3, r3, #3
  561cf0:	e0832103 	add	r2, r3, r3, lsl #2
  561cf4:	e0822202 	add	r2, r2, r2, lsl #4
  561cf8:	e0822402 	add	r2, r2, r2, lsl #8
  561cfc:	e0822802 	add	r2, r2, r2, lsl #16
  561d00:	e0832082 	add	r2, r3, r2, lsl #1
  561d04:	e1560002 	cmp	r6, r2
  561d08:	2a000049 	bcs	561e34 <_ZN18AllInOneDefinition4InitEv+0x3b0>
  561d0c:	e7991005 	ldr	r1, [r9, r5]
  561d10:	e1a00007 	mov	r0, r7
  561d14:	ebff1e31 	bl	5295e0 <_Z7stristrPKcS0_>
  561d18:	e0899005 	add	r9, r9, r5
  561d1c:	e3500000 	cmp	r0, #0	; 0x0
  561d20:	0affffec 	beq	561cd8 <_ZN18AllInOneDefinition4InitEv+0x254>
  561d24:	e59d300c 	ldr	r3, [sp, #12]
  561d28:	e1d380d4 	ldrsb	r8, [r3, #4]
  561d2c:	e2488030 	sub	r8, r8, #48	; 0x30
  561d30:	e3580005 	cmp	r8, #5	; 0x5
  561d34:	8affffe7 	bhi	561cd8 <_ZN18AllInOneDefinition4InitEv+0x254>
  561d38:	e1a00007 	mov	r0, r7
  561d3c:	ebf83a08 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  561d40:	e1a0a000 	mov	sl, r0
  561d44:	e7990108 	ldr	r0, [r9, r8, lsl #2]
  561d48:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  561d4c:	e240200c 	sub	r2, r0, #12	; 0xc
  561d50:	e510300c 	ldr	r3, [r0, #-12]
  561d54:	8a000178 	bhi	56233c <_ZN18AllInOneDefinition4InitEv+0x8b8>
  561d58:	e1570000 	cmp	r7, r0
  561d5c:	3a000005 	bcc	561d78 <_ZN18AllInOneDefinition4InitEv+0x2f4>
  561d60:	e0803003 	add	r3, r0, r3
  561d64:	e1570003 	cmp	r7, r3
  561d68:	8a000002 	bhi	561d78 <_ZN18AllInOneDefinition4InitEv+0x2f4>
  561d6c:	e5923008 	ldr	r3, [r2, #8]
  561d70:	e3530000 	cmp	r3, #0	; 0x0
  561d74:	da00004e 	ble	561eb4 <_ZN18AllInOneDefinition4InitEv+0x430>
  561d78:	e5923004 	ldr	r3, [r2, #4]
  561d7c:	e153000a 	cmp	r3, sl
  561d80:	2a000045 	bcs	561e9c <_ZN18AllInOneDefinition4InitEv+0x418>
  561d84:	e1a0b083 	lsl	fp, r3, #1
  561d88:	e15a000b 	cmp	sl, fp
  561d8c:	21a0b00a 	movcs	fp, sl
  561d90:	e28b201d 	add	r2, fp, #29	; 0x1d
  561d94:	e28b000d 	add	r0, fp, #13	; 0xd
  561d98:	e3520a01 	cmp	r2, #4096	; 0x1000
  561d9c:	815b0003 	cmphi	fp, r3
  561da0:	9a000007 	bls	561dc4 <_ZN18AllInOneDefinition4InitEv+0x340>
  561da4:	e1a02a02 	lsl	r2, r2, #20
  561da8:	e28bba01 	add	fp, fp, #4096	; 0x1000
  561dac:	e3e0c10f 	mvn	ip, #-1073741821	; 0xc0000003
  561db0:	e1a02a22 	lsr	r2, r2, #20
  561db4:	e062b00b 	rsb	fp, r2, fp
  561db8:	e15b000c 	cmp	fp, ip
  561dbc:	21a0b00c 	movcs	fp, ip
  561dc0:	e28b000d 	add	r0, fp, #13	; 0xd
  561dc4:	ebf8a967 	bl	38c368 <_Z11CustomAllocj>
  561dc8:	e59d1024 	ldr	r1, [sp, #36]
  561dcc:	e3a0c000 	mov	ip, #0	; 0x0
  561dd0:	e1a03000 	mov	r3, r0
  561dd4:	e59d002c 	ldr	r0, [sp, #44]
  561dd8:	e9831800 	stmib	r3, {fp, ip}
  561ddc:	e799b108 	ldr	fp, [r9, r8, lsl #2]
  561de0:	e7912000 	ldr	r2, [r1, r0]
  561de4:	e24bb00c 	sub	fp, fp, #12	; 0xc
  561de8:	e15b0002 	cmp	fp, r2
  561dec:	1a000155 	bne	562348 <_ZN18AllInOneDefinition4InitEv+0x8c4>
  561df0:	e1a02003 	mov	r2, r3
  561df4:	e283300c 	add	r3, r3, #12	; 0xc
  561df8:	e7893108 	str	r3, [r9, r8, lsl #2]
  561dfc:	e1a03002 	mov	r3, r2
  561e00:	e35a0000 	cmp	sl, #0	; 0x0
  561e04:	e3a00000 	mov	r0, #0	; 0x0
  561e08:	e5820008 	str	r0, [r2, #8]
  561e0c:	e683a00a 	str	sl, [r3], sl
  561e10:	e5c3000c 	strb	r0, [r3, #12]
  561e14:	0affffaf 	beq	561cd8 <_ZN18AllInOneDefinition4InitEv+0x254>
  561e18:	e35a0001 	cmp	sl, #1	; 0x1
  561e1c:	e7990108 	ldr	r0, [r9, r8, lsl #2]
  561e20:	0a000042 	beq	561f30 <_ZN18AllInOneDefinition4InitEv+0x4ac>
  561e24:	e1a0200a 	mov	r2, sl
  561e28:	e1a01007 	mov	r1, r7
  561e2c:	ebf83c60 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  561e30:	eaffffa8 	b	561cd8 <_ZN18AllInOneDefinition4InitEv+0x254>
  561e34:	e59d2018 	ldr	r2, [sp, #24]
  561e38:	e5925008 	ldr	r5, [r2, #8]
  561e3c:	e59d3014 	ldr	r3, [sp, #20]
  561e40:	e59dc010 	ldr	ip, [sp, #16]
  561e44:	e2833001 	add	r3, r3, #1	; 0x1
  561e48:	e58d3014 	str	r3, [sp, #20]
  561e4c:	e1550003 	cmp	r5, r3
  561e50:	e28cc050 	add	ip, ip, #80	; 0x50
  561e54:	e58dc010 	str	ip, [sp, #16]
  561e58:	8affff80 	bhi	561c60 <_ZN18AllInOneDefinition4InitEv+0x1dc>
  561e5c:	e5943014 	ldr	r3, [r4, #20]
  561e60:	e59d0028 	ldr	r0, [sp, #40]
  561e64:	e3530000 	cmp	r3, #0	; 0x0
  561e68:	e2800001 	add	r0, r0, #1	; 0x1
  561e6c:	e58d0028 	str	r0, [sp, #40]
  561e70:	1affff42 	bne	561b80 <_ZN18AllInOneDefinition4InitEv+0xfc>
  561e74:	e59f0670 	ldr	r0, [pc, #1648]	; 5624ec <_ZN18AllInOneDefinition4InitEv+0xa68>
  561e78:	e3a010a6 	mov	r1, #166	; 0xa6
  561e7c:	e59f266c 	ldr	r2, [pc, #1644]	; 5624f0 <_ZN18AllInOneDefinition4InitEv+0xa6c>
  561e80:	e59f366c 	ldr	r3, [pc, #1644]	; 5624f4 <_ZN18AllInOneDefinition4InitEv+0xa70>
  561e84:	e08f0000 	add	r0, pc, r0
  561e88:	e08f2002 	add	r2, pc, r2
  561e8c:	e08f3003 	add	r3, pc, r3
  561e90:	ebf83d3a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  561e94:	e5943014 	ldr	r3, [r4, #20]
  561e98:	eaffff38 	b	561b80 <_ZN18AllInOneDefinition4InitEv+0xfc>
  561e9c:	e5923008 	ldr	r3, [r2, #8]
  561ea0:	e3530000 	cmp	r3, #0	; 0x0
  561ea4:	c28a000d 	addgt	r0, sl, #13	; 0xd
  561ea8:	c1a0b00a 	movgt	fp, sl
  561eac:	caffffc4 	bgt	561dc4 <_ZN18AllInOneDefinition4InitEv+0x340>
  561eb0:	eaffffd1 	b	561dfc <_ZN18AllInOneDefinition4InitEv+0x378>
  561eb4:	e0603007 	rsb	r3, r0, r7
  561eb8:	e153000a 	cmp	r3, sl
  561ebc:	2a00000e 	bcs	561efc <_ZN18AllInOneDefinition4InitEv+0x478>
  561ec0:	e3530000 	cmp	r3, #0	; 0x0
  561ec4:	0a000006 	beq	561ee4 <_ZN18AllInOneDefinition4InitEv+0x460>
  561ec8:	e35a0001 	cmp	sl, #1	; 0x1
  561ecc:	0a000012 	beq	561f1c <_ZN18AllInOneDefinition4InitEv+0x498>
  561ed0:	e1a0200a 	mov	r2, sl
  561ed4:	e1a01007 	mov	r1, r7
  561ed8:	ebf839d4 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  561edc:	e7992108 	ldr	r2, [r9, r8, lsl #2]
  561ee0:	e242200c 	sub	r2, r2, #12	; 0xc
  561ee4:	e1a03002 	mov	r3, r2
  561ee8:	e3a01000 	mov	r1, #0	; 0x0
  561eec:	e5821008 	str	r1, [r2, #8]
  561ef0:	e683a00a 	str	sl, [r3], sl
  561ef4:	e5c3100c 	strb	r1, [r3, #12]
  561ef8:	eaffff76 	b	561cd8 <_ZN18AllInOneDefinition4InitEv+0x254>
  561efc:	e35a0001 	cmp	sl, #1	; 0x1
  561f00:	0a000005 	beq	561f1c <_ZN18AllInOneDefinition4InitEv+0x498>
  561f04:	e1a0200a 	mov	r2, sl
  561f08:	e1a01007 	mov	r1, r7
  561f0c:	ebf83c28 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  561f10:	e7992108 	ldr	r2, [r9, r8, lsl #2]
  561f14:	e242200c 	sub	r2, r2, #12	; 0xc
  561f18:	eafffff1 	b	561ee4 <_ZN18AllInOneDefinition4InitEv+0x460>
  561f1c:	e5d73000 	ldrb	r3, [r7]
  561f20:	e5c03000 	strb	r3, [r0]
  561f24:	e7992108 	ldr	r2, [r9, r8, lsl #2]
  561f28:	e242200c 	sub	r2, r2, #12	; 0xc
  561f2c:	eaffffec 	b	561ee4 <_ZN18AllInOneDefinition4InitEv+0x460>
  561f30:	e5d73000 	ldrb	r3, [r7]
  561f34:	e5c03000 	strb	r3, [r0]
  561f38:	eaffff66 	b	561cd8 <_ZN18AllInOneDefinition4InitEv+0x254>
  561f3c:	e35b0000 	cmp	fp, #0	; 0x0
  561f40:	0a0000e9 	beq	5622ec <_ZN18AllInOneDefinition4InitEv+0x868>
  561f44:	e1a0000b 	mov	r0, fp
  561f48:	ebf83985 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  561f4c:	e08b0000 	add	r0, fp, r0
  561f50:	e15b0000 	cmp	fp, r0
  561f54:	0a000084 	beq	56216c <_ZN18AllInOneDefinition4InitEv+0x6e8>
  561f58:	e06b5000 	rsb	r5, fp, r0
  561f5c:	e3750113 	cmn	r5, #-1073741820	; 0xc0000004
  561f60:	8a000104 	bhi	562378 <_ZN18AllInOneDefinition4InitEv+0x8f4>
  561f64:	e285301d 	add	r3, r5, #29	; 0x1d
  561f68:	e285000d 	add	r0, r5, #13	; 0xd
  561f6c:	e3550000 	cmp	r5, #0	; 0x0
  561f70:	13530a01 	cmpne	r3, #4096	; 0x1000
  561f74:	91a02005 	movls	r2, r5
  561f78:	9a000007 	bls	561f9c <_ZN18AllInOneDefinition4InitEv+0x518>
  561f7c:	e1a03a03 	lsl	r3, r3, #20
  561f80:	e2852a01 	add	r2, r5, #4096	; 0x1000
  561f84:	e3e0010f 	mvn	r0, #-1073741821	; 0xc0000003
  561f88:	e1a03a23 	lsr	r3, r3, #20
  561f8c:	e0632002 	rsb	r2, r3, r2
  561f90:	e1520000 	cmp	r2, r0
  561f94:	21a02000 	movcs	r2, r0
  561f98:	e282000d 	add	r0, r2, #13	; 0xd
  561f9c:	e58d2008 	str	r2, [sp, #8]
  561fa0:	ebf8a8f0 	bl	38c368 <_Z11CustomAllocj>
  561fa4:	e59d2008 	ldr	r2, [sp, #8]
  561fa8:	e3550001 	cmp	r5, #1	; 0x1
  561fac:	e3a01000 	mov	r1, #0	; 0x0
  561fb0:	e1a0c000 	mov	ip, r0
  561fb4:	e280300c 	add	r3, r0, #12	; 0xc
  561fb8:	e5802004 	str	r2, [r0, #4]
  561fbc:	e5801008 	str	r1, [r0, #8]
  561fc0:	0a000066 	beq	562160 <_ZN18AllInOneDefinition4InitEv+0x6dc>
  561fc4:	e1a00003 	mov	r0, r3
  561fc8:	e1a0100b 	mov	r1, fp
  561fcc:	e1a02005 	mov	r2, r5
  561fd0:	e98d1008 	stmib	sp, {r3, ip}
  561fd4:	ebf83bf6 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  561fd8:	e99d1008 	ldmib	sp, {r3, ip}
  561fdc:	e59d0024 	ldr	r0, [sp, #36]
  561fe0:	e3a01000 	mov	r1, #0	; 0x0
  561fe4:	e59de010 	ldr	lr, [sp, #16]
  561fe8:	e58c5000 	str	r5, [ip]
  561fec:	e58c1008 	str	r1, [ip, #8]
  561ff0:	e790200e 	ldr	r2, [r0, lr]
  561ff4:	e7c31005 	strb	r1, [r3, r5]
  561ff8:	e282200c 	add	r2, r2, #12	; 0xc
  561ffc:	e1520003 	cmp	r2, r3
  562000:	e58d2040 	str	r2, [sp, #64]
  562004:	e58d2044 	str	r2, [sp, #68]
  562008:	e1a0b002 	mov	fp, r2
  56200c:	e58d2048 	str	r2, [sp, #72]
  562010:	e58d204c 	str	r2, [sp, #76]
  562014:	e58d2050 	str	r2, [sp, #80]
  562018:	e58d2054 	str	r2, [sp, #84]
  56201c:	0a000049 	beq	562148 <_ZN18AllInOneDefinition4InitEv+0x6c4>
  562020:	e243300c 	sub	r3, r3, #12	; 0xc
  562024:	e58d300c 	str	r3, [sp, #12]
  562028:	e5933008 	ldr	r3, [r3, #8]
  56202c:	e3530000 	cmp	r3, #0	; 0x0
  562030:	ba0000a3 	blt	5622c4 <_ZN18AllInOneDefinition4InitEv+0x840>
  562034:	e59de024 	ldr	lr, [sp, #36]
  562038:	e59dc010 	ldr	ip, [sp, #16]
  56203c:	e59d000c 	ldr	r0, [sp, #12]
  562040:	e79e500c 	ldr	r5, [lr, ip]
  562044:	e1500005 	cmp	r0, r5
  562048:	1a0000cd 	bne	562384 <_ZN18AllInOneDefinition4InitEv+0x900>
  56204c:	e59d100c 	ldr	r1, [sp, #12]
  562050:	e281300c 	add	r3, r1, #12	; 0xc
  562054:	e24bb00c 	sub	fp, fp, #12	; 0xc
  562058:	e15b0005 	cmp	fp, r5
  56205c:	1a0000cd 	bne	562398 <_ZN18AllInOneDefinition4InitEv+0x914>
  562060:	e58d3040 	str	r3, [sp, #64]
  562064:	e59d003c 	ldr	r0, [sp, #60]
  562068:	e59d1014 	ldr	r1, [sp, #20]
  56206c:	eb00c7f9 	bl	594058 <_ZNSt6vectorI8MeshInfo13GameAllocatorIS0_EE9push_backERKS0_>
  562070:	e59db054 	ldr	fp, [sp, #84]
  562074:	e24bb00c 	sub	fp, fp, #12	; 0xc
  562078:	e15b0005 	cmp	fp, r5
  56207c:	1a0000d1 	bne	5623c8 <_ZN18AllInOneDefinition4InitEv+0x944>
  562080:	e59db050 	ldr	fp, [sp, #80]
  562084:	e24bb00c 	sub	fp, fp, #12	; 0xc
  562088:	e15b0005 	cmp	fp, r5
  56208c:	1a0000ea 	bne	56243c <_ZN18AllInOneDefinition4InitEv+0x9b8>
  562090:	e59db04c 	ldr	fp, [sp, #76]
  562094:	e24bb00c 	sub	fp, fp, #12	; 0xc
  562098:	e15b0005 	cmp	fp, r5
  56209c:	1a0000ef 	bne	562460 <_ZN18AllInOneDefinition4InitEv+0x9dc>
  5620a0:	e59db048 	ldr	fp, [sp, #72]
  5620a4:	e24bb00c 	sub	fp, fp, #12	; 0xc
  5620a8:	e15b0005 	cmp	fp, r5
  5620ac:	1a0000f4 	bne	562484 <_ZN18AllInOneDefinition4InitEv+0xa00>
  5620b0:	e59db044 	ldr	fp, [sp, #68]
  5620b4:	e24bb00c 	sub	fp, fp, #12	; 0xc
  5620b8:	e15b0005 	cmp	fp, r5
  5620bc:	1a0000f9 	bne	5624a8 <_ZN18AllInOneDefinition4InitEv+0xa24>
  5620c0:	e59db040 	ldr	fp, [sp, #64]
  5620c4:	e24bb00c 	sub	fp, fp, #12	; 0xc
  5620c8:	e15b0005 	cmp	fp, r5
  5620cc:	1a0000c6 	bne	5623ec <_ZN18AllInOneDefinition4InitEv+0x968>
  5620d0:	e59d000c 	ldr	r0, [sp, #12]
  5620d4:	e1500005 	cmp	r0, r5
  5620d8:	1a0000cc 	bne	562410 <_ZN18AllInOneDefinition4InitEv+0x98c>
  5620dc:	e5985008 	ldr	r5, [r8, #8]
  5620e0:	eafffeca 	b	561c10 <_ZN18AllInOneDefinition4InitEv+0x18c>
  5620e4:	e5942008 	ldr	r2, [r4, #8]
  5620e8:	e3520000 	cmp	r2, #0	; 0x0
  5620ec:	1a000038 	bne	5621d4 <_ZN18AllInOneDefinition4InitEv+0x750>
  5620f0:	e5842014 	str	r2, [r4, #20]
  5620f4:	e28d0058 	add	r0, sp, #88	; 0x58
  5620f8:	e59de024 	ldr	lr, [sp, #36]
  5620fc:	e59f13f4 	ldr	r1, [pc, #1012]	; 5624f8 <_ZN18AllInOneDefinition4InitEv+0xa74>
  562100:	e594c018 	ldr	ip, [r4, #24]
  562104:	e58d3058 	str	r3, [sp, #88]
  562108:	e79e1001 	ldr	r1, [lr, r1]
  56210c:	e58dc05c 	str	ip, [sp, #92]
  562110:	e5841018 	str	r1, [r4, #24]
  562114:	e58d2080 	str	r2, [sp, #128]
  562118:	e58d1084 	str	r1, [sp, #132]
  56211c:	e58d2088 	str	r2, [sp, #136]
  562120:	e58d208c 	str	r2, [sp, #140]
  562124:	e58d2090 	str	r2, [sp, #144]
  562128:	e58d2060 	str	r2, [sp, #96]
  56212c:	e58d2064 	str	r2, [sp, #100]
  562130:	e58d2068 	str	r2, [sp, #104]
  562134:	eb093d08 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  562138:	e28d0080 	add	r0, sp, #128	; 0x80
  56213c:	eb093d06 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  562140:	e28dd0bc 	add	sp, sp, #188	; 0xbc
  562144:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  562148:	e242200c 	sub	r2, r2, #12	; 0xc
  56214c:	e59d3024 	ldr	r3, [sp, #36]
  562150:	e58d200c 	str	r2, [sp, #12]
  562154:	e59d2010 	ldr	r2, [sp, #16]
  562158:	e7935002 	ldr	r5, [r3, r2]
  56215c:	eaffffc0 	b	562064 <_ZN18AllInOneDefinition4InitEv+0x5e0>
  562160:	e5db2000 	ldrb	r2, [fp]
  562164:	e5c0200c 	strb	r2, [r0, #12]
  562168:	eaffff9b 	b	561fdc <_ZN18AllInOneDefinition4InitEv+0x558>
  56216c:	e59de024 	ldr	lr, [sp, #36]
  562170:	e59dc010 	ldr	ip, [sp, #16]
  562174:	e79e300c 	ldr	r3, [lr, ip]
  562178:	e283300c 	add	r3, r3, #12	; 0xc
  56217c:	e1a02003 	mov	r2, r3
  562180:	eaffff9d 	b	561ffc <_ZN18AllInOneDefinition4InitEv+0x578>
  562184:	e1a00006 	mov	r0, r6
  562188:	ebf83b4a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  56218c:	e3500000 	cmp	r0, #0	; 0x0
  562190:	0afffe4b 	beq	561ac4 <_ZN18AllInOneDefinition4InitEv+0x40>
  562194:	e59d2024 	ldr	r2, [sp, #36]
  562198:	e1a01008 	mov	r1, r8
  56219c:	e59f5330 	ldr	r5, [pc, #816]	; 5624d4 <_ZN18AllInOneDefinition4InitEv+0xa50>
  5621a0:	e7928005 	ldr	r8, [r2, r5]
  5621a4:	e1a00008 	mov	r0, r8
  5621a8:	ebfc2991 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  5621ac:	e1a00006 	mov	r0, r6
  5621b0:	ebf83bee 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5621b4:	e59dc024 	ldr	ip, [sp, #36]
  5621b8:	e59f333c 	ldr	r3, [pc, #828]	; 5624fc <_ZN18AllInOneDefinition4InitEv+0xa78>
  5621bc:	e1a00008 	mov	r0, r8
  5621c0:	e79c1003 	ldr	r1, [ip, r3]
  5621c4:	e59f3334 	ldr	r3, [pc, #820]	; 562500 <_ZN18AllInOneDefinition4InitEv+0xa7c>
  5621c8:	e79c2003 	ldr	r2, [ip, r3]
  5621cc:	ebf83a13 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5621d0:	eafffe3c 	b	561ac8 <_ZN18AllInOneDefinition4InitEv+0x44>
  5621d4:	e5941038 	ldr	r1, [r4, #56]
  5621d8:	e3a03000 	mov	r3, #0	; 0x0
  5621dc:	e5940034 	ldr	r0, [r4, #52]
  5621e0:	e58d30b0 	str	r3, [sp, #176]
  5621e4:	e0603001 	rsb	r3, r0, r1
  5621e8:	e1a03143 	asr	r3, r3, #2
  5621ec:	e1520003 	cmp	r2, r3
  5621f0:	2a000040 	bcs	5622f8 <_ZN18AllInOneDefinition4InitEv+0x874>
  5621f4:	e0800102 	add	r0, r0, r2, lsl #2
  5621f8:	e5840038 	str	r0, [r4, #56]
  5621fc:	e3520000 	cmp	r2, #0	; 0x0
  562200:	0affffce 	beq	562140 <_ZN18AllInOneDefinition4InitEv+0x6bc>
  562204:	e59fb2f8 	ldr	fp, [pc, #760]	; 562504 <_ZN18AllInOneDefinition4InitEv+0xa80>
  562208:	e3a07000 	mov	r7, #0	; 0x0
  56220c:	e59f82f4 	ldr	r8, [pc, #756]	; 562508 <_ZN18AllInOneDefinition4InitEv+0xa84>
  562210:	e1a06007 	mov	r6, r7
  562214:	e59fa2f0 	ldr	sl, [pc, #752]	; 56250c <_ZN18AllInOneDefinition4InitEv+0xa88>
  562218:	e08fb00b 	add	fp, pc, fp
  56221c:	e1a05007 	mov	r5, r7
  562220:	e1a0100b 	mov	r1, fp
  562224:	e300222e 	movw	r2, #558	; 0x22e
  562228:	e3a03001 	mov	r3, #1	; 0x1
  56222c:	e3a00098 	mov	r0, #152	; 0x98
  562230:	ebf8a81d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  562234:	e59d2024 	ldr	r2, [sp, #36]
  562238:	e2866001 	add	r6, r6, #1	; 0x1
  56223c:	e7923008 	ldr	r3, [r2, r8]
  562240:	e2833008 	add	r3, r3, #8	; 0x8
  562244:	e1a09000 	mov	r9, r0
  562248:	e2800010 	add	r0, r0, #16	; 0x10
  56224c:	e5893000 	str	r3, [r9]
  562250:	e589500c 	str	r5, [r9, #12]
  562254:	ebfdb35e 	bl	4cefd4 <_ZN17SceneAnimationSetC1Ev>
  562258:	e2890054 	add	r0, r9, #84	; 0x54
  56225c:	ebfda026 	bl	4ca2fc <_ZN12AnimatorTreeC1Ev>
  562260:	e59dc024 	ldr	ip, [sp, #36]
  562264:	e3e0e000 	mvn	lr, #0	; 0x0
  562268:	e5895064 	str	r5, [r9, #100]
  56226c:	e5895068 	str	r5, [r9, #104]
  562270:	e1a00009 	mov	r0, r9
  562274:	e79c300a 	ldr	r3, [ip, sl]
  562278:	e1a01004 	mov	r1, r4
  56227c:	e589506c 	str	r5, [r9, #108]
  562280:	e5895074 	str	r5, [r9, #116]
  562284:	e2833008 	add	r3, r3, #8	; 0x8
  562288:	e589507c 	str	r5, [r9, #124]
  56228c:	e5893070 	str	r3, [r9, #112]
  562290:	e589508c 	str	r5, [r9, #140]
  562294:	e5895090 	str	r5, [r9, #144]
  562298:	e589e094 	str	lr, [r9, #148]
  56229c:	e5c95004 	strb	r5, [r9, #4]
  5622a0:	e5895008 	str	r5, [r9, #8]
  5622a4:	e5943034 	ldr	r3, [r4, #52]
  5622a8:	e7839107 	str	r9, [r3, r7, lsl #2]
  5622ac:	e1a07006 	mov	r7, r6
  5622b0:	ebfff9e0 	bl	560a38 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition>
  5622b4:	e5943008 	ldr	r3, [r4, #8]
  5622b8:	e1530006 	cmp	r3, r6
  5622bc:	8affffd7 	bhi	562220 <_ZN18AllInOneDefinition4InitEv+0x79c>
  5622c0:	eaffff9e 	b	562140 <_ZN18AllInOneDefinition4InitEv+0x6bc>
  5622c4:	e3a02000 	mov	r2, #0	; 0x0
  5622c8:	e59d000c 	ldr	r0, [sp, #12]
  5622cc:	e59d101c 	ldr	r1, [sp, #28]
  5622d0:	ebfaa0ba 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5622d4:	e59dc024 	ldr	ip, [sp, #36]
  5622d8:	e59d2010 	ldr	r2, [sp, #16]
  5622dc:	e59db040 	ldr	fp, [sp, #64]
  5622e0:	e79c5002 	ldr	r5, [ip, r2]
  5622e4:	e1a03000 	mov	r3, r0
  5622e8:	eaffff59 	b	562054 <_ZN18AllInOneDefinition4InitEv+0x5d0>
  5622ec:	e59f021c 	ldr	r0, [pc, #540]	; 562510 <_ZN18AllInOneDefinition4InitEv+0xa8c>
  5622f0:	e08f0000 	add	r0, pc, r0
  5622f4:	eb1b5d26 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  5622f8:	e0632002 	rsb	r2, r3, r2
  5622fc:	e2840034 	add	r0, r4, #52	; 0x34
  562300:	e28d30b0 	add	r3, sp, #176	; 0xb0
  562304:	eb00d4c6 	bl	597624 <_ZNSt6vectorIP12AllInOneInfo13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  562308:	e5942008 	ldr	r2, [r4, #8]
  56230c:	eaffffba 	b	5621fc <_ZN18AllInOneDefinition4InitEv+0x778>
  562310:	e59f11fc 	ldr	r1, [pc, #508]	; 562514 <_ZN18AllInOneDefinition4InitEv+0xa90>
  562314:	e30021f2 	movw	r2, #498	; 0x1f2
  562318:	e2833001 	add	r3, r3, #1	; 0x1
  56231c:	e3a00030 	mov	r0, #48	; 0x30
  562320:	e08f1001 	add	r1, pc, r1
  562324:	ebf8a7e0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  562328:	e3a01001 	mov	r1, #1	; 0x1
  56232c:	e1a05000 	mov	r5, r0
  562330:	eb0e639e 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  562334:	e5845010 	str	r5, [r4, #16]
  562338:	eafffdda 	b	561aa8 <_ZN18AllInOneDefinition4InitEv+0x24>
  56233c:	e59f01d4 	ldr	r0, [pc, #468]	; 562518 <_ZN18AllInOneDefinition4InitEv+0xa94>
  562340:	e08f0000 	add	r0, pc, r0
  562344:	eb1b5c79 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  562348:	e28b0008 	add	r0, fp, #8	; 0x8
  56234c:	e3e01000 	mvn	r1, #0	; 0x0
  562350:	e58d3004 	str	r3, [sp, #4]
  562354:	eb1c86e1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  562358:	e59d3004 	ldr	r3, [sp, #4]
  56235c:	e3500000 	cmp	r0, #0	; 0x0
  562360:	cafffea2 	bgt	561df0 <_ZN18AllInOneDefinition4InitEv+0x36c>
  562364:	e1a0000b 	mov	r0, fp
  562368:	e3a01000 	mov	r1, #0	; 0x0
  56236c:	ebf8a803 	bl	38c380 <_Z10CustomFreePvi>
  562370:	e59d3004 	ldr	r3, [sp, #4]
  562374:	eafffe9d 	b	561df0 <_ZN18AllInOneDefinition4InitEv+0x36c>
  562378:	e59f019c 	ldr	r0, [pc, #412]	; 56251c <_ZN18AllInOneDefinition4InitEv+0xa98>
  56237c:	e08f0000 	add	r0, pc, r0
  562380:	eb1b5c6a 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  562384:	e2800008 	add	r0, r0, #8	; 0x8
  562388:	e3a01001 	mov	r1, #1	; 0x1
  56238c:	eb1c871c 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  562390:	e59db040 	ldr	fp, [sp, #64]
  562394:	eaffff2c 	b	56204c <_ZN18AllInOneDefinition4InitEv+0x5c8>
  562398:	e28b0008 	add	r0, fp, #8	; 0x8
  56239c:	e3e01000 	mvn	r1, #0	; 0x0
  5623a0:	e58d3004 	str	r3, [sp, #4]
  5623a4:	eb1c86cd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5623a8:	e59d3004 	ldr	r3, [sp, #4]
  5623ac:	e3500000 	cmp	r0, #0	; 0x0
  5623b0:	caffff2a 	bgt	562060 <_ZN18AllInOneDefinition4InitEv+0x5dc>
  5623b4:	e1a0000b 	mov	r0, fp
  5623b8:	e3a01000 	mov	r1, #0	; 0x0
  5623bc:	ebf8a7ef 	bl	38c380 <_Z10CustomFreePvi>
  5623c0:	e59d3004 	ldr	r3, [sp, #4]
  5623c4:	eaffff25 	b	562060 <_ZN18AllInOneDefinition4InitEv+0x5dc>
  5623c8:	e28b0008 	add	r0, fp, #8	; 0x8
  5623cc:	e3e01000 	mvn	r1, #0	; 0x0
  5623d0:	eb1c86c2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5623d4:	e3500000 	cmp	r0, #0	; 0x0
  5623d8:	caffff28 	bgt	562080 <_ZN18AllInOneDefinition4InitEv+0x5fc>
  5623dc:	e1a0000b 	mov	r0, fp
  5623e0:	e3a01000 	mov	r1, #0	; 0x0
  5623e4:	ebf8a7e5 	bl	38c380 <_Z10CustomFreePvi>
  5623e8:	eaffff24 	b	562080 <_ZN18AllInOneDefinition4InitEv+0x5fc>
  5623ec:	e28b0008 	add	r0, fp, #8	; 0x8
  5623f0:	e3e01000 	mvn	r1, #0	; 0x0
  5623f4:	eb1c86b9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5623f8:	e3500000 	cmp	r0, #0	; 0x0
  5623fc:	caffff33 	bgt	5620d0 <_ZN18AllInOneDefinition4InitEv+0x64c>
  562400:	e1a0000b 	mov	r0, fp
  562404:	e3a01000 	mov	r1, #0	; 0x0
  562408:	ebf8a7dc 	bl	38c380 <_Z10CustomFreePvi>
  56240c:	eaffff2f 	b	5620d0 <_ZN18AllInOneDefinition4InitEv+0x64c>
  562410:	e59d100c 	ldr	r1, [sp, #12]
  562414:	e2810008 	add	r0, r1, #8	; 0x8
  562418:	e3e01000 	mvn	r1, #0	; 0x0
  56241c:	eb1c86af 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  562420:	e3500000 	cmp	r0, #0	; 0x0
  562424:	caffff2c 	bgt	5620dc <_ZN18AllInOneDefinition4InitEv+0x658>
  562428:	e59d000c 	ldr	r0, [sp, #12]
  56242c:	e3a01000 	mov	r1, #0	; 0x0
  562430:	ebf8a7d2 	bl	38c380 <_Z10CustomFreePvi>
  562434:	e5985008 	ldr	r5, [r8, #8]
  562438:	eafffdf4 	b	561c10 <_ZN18AllInOneDefinition4InitEv+0x18c>
  56243c:	e28b0008 	add	r0, fp, #8	; 0x8
  562440:	e3e01000 	mvn	r1, #0	; 0x0
  562444:	eb1c86a5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  562448:	e3500000 	cmp	r0, #0	; 0x0
  56244c:	caffff0f 	bgt	562090 <_ZN18AllInOneDefinition4InitEv+0x60c>
  562450:	e1a0000b 	mov	r0, fp
  562454:	e3a01000 	mov	r1, #0	; 0x0
  562458:	ebf8a7c8 	bl	38c380 <_Z10CustomFreePvi>
  56245c:	eaffff0b 	b	562090 <_ZN18AllInOneDefinition4InitEv+0x60c>
  562460:	e28b0008 	add	r0, fp, #8	; 0x8
  562464:	e3e01000 	mvn	r1, #0	; 0x0
  562468:	eb1c869c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  56246c:	e3500000 	cmp	r0, #0	; 0x0
  562470:	caffff0a 	bgt	5620a0 <_ZN18AllInOneDefinition4InitEv+0x61c>
  562474:	e1a0000b 	mov	r0, fp
  562478:	e3a01000 	mov	r1, #0	; 0x0
  56247c:	ebf8a7bf 	bl	38c380 <_Z10CustomFreePvi>
  562480:	eaffff06 	b	5620a0 <_ZN18AllInOneDefinition4InitEv+0x61c>
  562484:	e28b0008 	add	r0, fp, #8	; 0x8
  562488:	e3e01000 	mvn	r1, #0	; 0x0
  56248c:	eb1c8693 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  562490:	e3500000 	cmp	r0, #0	; 0x0
  562494:	caffff05 	bgt	5620b0 <_ZN18AllInOneDefinition4InitEv+0x62c>
  562498:	e1a0000b 	mov	r0, fp
  56249c:	e3a01000 	mov	r1, #0	; 0x0
  5624a0:	ebf8a7b6 	bl	38c380 <_Z10CustomFreePvi>
  5624a4:	eaffff01 	b	5620b0 <_ZN18AllInOneDefinition4InitEv+0x62c>
  5624a8:	e28b0008 	add	r0, fp, #8	; 0x8
  5624ac:	e3e01000 	mvn	r1, #0	; 0x0
  5624b0:	eb1c868a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5624b4:	e3500000 	cmp	r0, #0	; 0x0
  5624b8:	caffff00 	bgt	5620c0 <_ZN18AllInOneDefinition4InitEv+0x63c>
  5624bc:	e1a0000b 	mov	r0, fp
  5624c0:	e3a01000 	mov	r1, #0	; 0x0
  5624c4:	ebf8a7ad 	bl	38c380 <_Z10CustomFreePvi>
  5624c8:	eafffefc 	b	5620c0 <_ZN18AllInOneDefinition4InitEv+0x63c>
  5624cc:	00923a0c 	.word	0x00923a0c
  5624d0:	00000f54 	.word	0x00000f54
  5624d4:	00004470 	.word	0x00004470
  5624d8:	007d76ac 	.word	0x007d76ac
  5624dc:	007f3960 	.word	0x007f3960
  5624e0:	007d768c 	.word	0x007d768c
  5624e4:	000041b8 	.word	0x000041b8
  5624e8:	007f389c 	.word	0x007f389c
  5624ec:	007c7f10 	.word	0x007c7f10
  5624f0:	007edc00 	.word	0x007edc00
  5624f4:	007c7f44 	.word	0x007c7f44
  5624f8:	00004664 	.word	0x00004664
  5624fc:	000045e4 	.word	0x000045e4
  562500:	00001838 	.word	0x00001838
  562504:	007ec3d8 	.word	0x007ec3d8
  562508:	00004488 	.word	0x00004488
  56250c:	00000d8c 	.word	0x00000d8c
  562510:	007cc010 	.word	0x007cc010
  562514:	007ec2d0 	.word	0x007ec2d0
  562518:	007cc17c 	.word	0x007cc17c
  56251c:	007cbf60 	.word	0x007cbf60
