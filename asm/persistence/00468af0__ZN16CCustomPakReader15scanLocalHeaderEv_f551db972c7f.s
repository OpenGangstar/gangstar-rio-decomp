/* _ZN16CCustomPakReader15scanLocalHeaderEv
 * CCustomPakReader::scanLocalHeader()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21357
 * Address: 0x00468af0  Size: 0x4e8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 21357
 * Status: analysis listing
 */

00468af0 <_ZN16CCustomPakReader15scanLocalHeaderEv>:
  468af0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  468af4:	e1a04000 	mov	r4, r0
  468af8:	e24dd094 	sub	sp, sp, #148	; 0x94
  468afc:	e3a00010 	mov	r0, #16	; 0x10
  468b00:	ebfc8ed6 	bl	38c660 <_Znaj>
  468b04:	e5943008 	ldr	r3, [r4, #8]
  468b08:	e3530000 	cmp	r3, #0	; 0x0
  468b0c:	e1a05000 	mov	r5, r0
  468b10:	0a0000f9 	beq	468efc <_ZN16CCustomPakReader15scanLocalHeaderEv+0x40c>
  468b14:	e1a00003 	mov	r0, r3
  468b18:	e28d1058 	add	r1, sp, #88	; 0x58
  468b1c:	e3a02010 	mov	r2, #16	; 0x10
  468b20:	e58d100c 	str	r1, [sp, #12]
  468b24:	e1a01005 	mov	r1, r5
  468b28:	e5933000 	ldr	r3, [r3]
  468b2c:	e1a0e00f 	mov	lr, pc
  468b30:	e593f00c 	ldr	pc, [r3, #12]
  468b34:	e1a01005 	mov	r1, r5
  468b38:	e3a02010 	mov	r2, #16	; 0x10
  468b3c:	e3a03001 	mov	r3, #1	; 0x1
  468b40:	e59d000c 	ldr	r0, [sp, #12]
  468b44:	eb0327f7 	bl	532b28 <_ZN11CByteStreamC1EPKvjb>
  468b48:	e59d000c 	ldr	r0, [sp, #12]
  468b4c:	eb0329df 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  468b50:	e584000c 	str	r0, [r4, #12]
  468b54:	e59d000c 	ldr	r0, [sp, #12]
  468b58:	eb0329dc 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  468b5c:	e5840010 	str	r0, [r4, #16]
  468b60:	e59d000c 	ldr	r0, [sp, #12]
  468b64:	eb0329d9 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  468b68:	e5840014 	str	r0, [r4, #20]
  468b6c:	e59d000c 	ldr	r0, [sp, #12]
  468b70:	eb0329d6 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  468b74:	e3500000 	cmp	r0, #0	; 0x0
  468b78:	e5840018 	str	r0, [r4, #24]
  468b7c:	d3a04000 	movle	r4, #0	; 0x0
  468b80:	da000079 	ble	468d6c <_ZN16CCustomPakReader15scanLocalHeaderEv+0x27c>
  468b84:	e1a05200 	lsl	r5, r0, #4
  468b88:	e1a00005 	mov	r0, r5
  468b8c:	ebfc8eb3 	bl	38c660 <_Znaj>
  468b90:	e5943008 	ldr	r3, [r4, #8]
  468b94:	e3530000 	cmp	r3, #0	; 0x0
  468b98:	e1a07000 	mov	r7, r0
  468b9c:	0a0000e0 	beq	468f24 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x434>
  468ba0:	e1a00003 	mov	r0, r3
  468ba4:	e1a01007 	mov	r1, r7
  468ba8:	e1a02005 	mov	r2, r5
  468bac:	e5933000 	ldr	r3, [r3]
  468bb0:	e28d6020 	add	r6, sp, #32	; 0x20
  468bb4:	e1a0e00f 	mov	lr, pc
  468bb8:	e593f00c 	ldr	pc, [r3, #12]
  468bbc:	e1a02005 	mov	r2, r5
  468bc0:	e3a03001 	mov	r3, #1	; 0x1
  468bc4:	e1a01007 	mov	r1, r7
  468bc8:	e1a00006 	mov	r0, r6
  468bcc:	eb0327d5 	bl	532b28 <_ZN11CByteStreamC1EPKvjb>
  468bd0:	e5942010 	ldr	r2, [r4, #16]
  468bd4:	e5943014 	ldr	r3, [r4, #20]
  468bd8:	e0633002 	rsb	r3, r3, r2
  468bdc:	e58d3010 	str	r3, [sp, #16]
  468be0:	e3530000 	cmp	r3, #0	; 0x0
  468be4:	da000011 	ble	468c30 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x140>
  468be8:	e1a00003 	mov	r0, r3
  468bec:	e59f33b8 	ldr	r3, [pc, #952]	; 468fac <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4bc>
  468bf0:	e3a01000 	mov	r1, #0	; 0x0
  468bf4:	e3a0c04c 	mov	ip, #76	; 0x4c
  468bf8:	e1a02001 	mov	r2, r1
  468bfc:	e08f3003 	add	r3, pc, r3
  468c00:	e58dc000 	str	ip, [sp]
  468c04:	ebfc8e91 	bl	38c650 <_ZnajiiPKci>
  468c08:	e5943008 	ldr	r3, [r4, #8]
  468c0c:	e3530000 	cmp	r3, #0	; 0x0
  468c10:	e1a01000 	mov	r1, r0
  468c14:	e584001c 	str	r0, [r4, #28]
  468c18:	0a0000d5 	beq	468f74 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x484>
  468c1c:	e1a00003 	mov	r0, r3
  468c20:	e59d2010 	ldr	r2, [sp, #16]
  468c24:	e5933000 	ldr	r3, [r3]
  468c28:	e1a0e00f 	mov	lr, pc
  468c2c:	e593f00c 	ldr	pc, [r3, #12]
  468c30:	e5943018 	ldr	r3, [r4, #24]
  468c34:	e3530000 	cmp	r3, #0	; 0x0
  468c38:	da000036 	ble	468d18 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x228>
  468c3c:	e3a07000 	mov	r7, #0	; 0x0
  468c40:	e2842020 	add	r2, r4, #32	; 0x20
  468c44:	e58d2018 	str	r2, [sp, #24]
  468c48:	e1a00006 	mov	r0, r6
  468c4c:	eb03299f 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  468c50:	e1a0a000 	mov	sl, r0
  468c54:	e1a00006 	mov	r0, r6
  468c58:	eb03299c 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  468c5c:	e1a0b000 	mov	fp, r0
  468c60:	e1a00006 	mov	r0, r6
  468c64:	eb032999 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  468c68:	e1a05000 	mov	r5, r0
  468c6c:	e1a00006 	mov	r0, r6
  468c70:	eb032996 	bl	5332d0 <_ZN11CByteStream7ReadIntEv>
  468c74:	e5d4202d 	ldrb	r2, [r4, #45]
  468c78:	e594301c 	ldr	r3, [r4, #28]
  468c7c:	e3520000 	cmp	r2, #0	; 0x0
  468c80:	e0835005 	add	r5, r3, r5
  468c84:	e1a09000 	mov	r9, r0
  468c88:	0a00003c 	beq	468d80 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x290>
  468c8c:	e1a00005 	mov	r0, r5
  468c90:	ebfc1e33 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  468c94:	e3500000 	cmp	r0, #0	; 0x0
  468c98:	e0858000 	add	r8, r5, r0
  468c9c:	0a00000d 	beq	468cd8 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x1e8>
  468ca0:	e19530d0 	ldrsb	r3, [r5, r0]
  468ca4:	e353002f 	cmp	r3, #47	; 0x2f
  468ca8:	1353005c 	cmpne	r3, #92	; 0x5c
  468cac:	0a000008 	beq	468cd4 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x1e4>
  468cb0:	e1550008 	cmp	r5, r8
  468cb4:	1a000002 	bne	468cc4 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x1d4>
  468cb8:	ea000030 	b	468d80 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x290>
  468cbc:	e1580005 	cmp	r8, r5
  468cc0:	0a00002e 	beq	468d80 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x290>
  468cc4:	e17830d1 	ldrsb	r3, [r8, #-1]!
  468cc8:	e353002f 	cmp	r3, #47	; 0x2f
  468ccc:	1353005c 	cmpne	r3, #92	; 0x5c
  468cd0:	1afffff9 	bne	468cbc <_ZN16CCustomPakReader15scanLocalHeaderEv+0x1cc>
  468cd4:	e2888001 	add	r8, r8, #1	; 0x1
  468cd8:	e5945024 	ldr	r5, [r4, #36]
  468cdc:	e5943028 	ldr	r3, [r4, #40]
  468ce0:	e1550003 	cmp	r5, r3
  468ce4:	0a00002a 	beq	468d94 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x2a4>
  468ce8:	e3550000 	cmp	r5, #0	; 0x0
  468cec:	1585a000 	strne	sl, [r5]
  468cf0:	15858008 	strne	r8, [r5, #8]
  468cf4:	1585900c 	strne	r9, [r5, #12]
  468cf8:	1585b004 	strne	fp, [r5, #4]
  468cfc:	15945024 	ldrne	r5, [r4, #36]
  468d00:	e2855010 	add	r5, r5, #16	; 0x10
  468d04:	e5845024 	str	r5, [r4, #36]
  468d08:	e5943018 	ldr	r3, [r4, #24]
  468d0c:	e2877001 	add	r7, r7, #1	; 0x1
  468d10:	e1530007 	cmp	r3, r7
  468d14:	caffffcb 	bgt	468c48 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x158>
  468d18:	e5d4302c 	ldrb	r3, [r4, #44]
  468d1c:	e3530000 	cmp	r3, #0	; 0x0
  468d20:	0a00000e 	beq	468d60 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x270>
  468d24:	e59d3010 	ldr	r3, [sp, #16]
  468d28:	e3530000 	cmp	r3, #0	; 0x0
  468d2c:	da00000b 	ble	468d60 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x270>
  468d30:	e1a0c003 	mov	ip, r3
  468d34:	e3a03000 	mov	r3, #0	; 0x0
  468d38:	e594201c 	ldr	r2, [r4, #28]
  468d3c:	e7d21003 	ldrb	r1, [r2, r3]
  468d40:	e2410041 	sub	r0, r1, #65	; 0x41
  468d44:	e6ef0070 	uxtb	r0, r0
  468d48:	e3500019 	cmp	r0, #25	; 0x19
  468d4c:	92811020 	addls	r1, r1, #32	; 0x20
  468d50:	97c21003 	strbls	r1, [r2, r3]
  468d54:	e2833001 	add	r3, r3, #1	; 0x1
  468d58:	e153000c 	cmp	r3, ip
  468d5c:	1afffff5 	bne	468d38 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x248>
  468d60:	e1a00006 	mov	r0, r6
  468d64:	e3a04001 	mov	r4, #1	; 0x1
  468d68:	eb0327c6 	bl	532c88 <_ZN11CByteStreamD1Ev>
  468d6c:	e59d000c 	ldr	r0, [sp, #12]
  468d70:	eb0327c4 	bl	532c88 <_ZN11CByteStreamD1Ev>
  468d74:	e1a00004 	mov	r0, r4
  468d78:	e28dd094 	add	sp, sp, #148	; 0x94
  468d7c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  468d80:	e1a08005 	mov	r8, r5
  468d84:	e5943028 	ldr	r3, [r4, #40]
  468d88:	e5945024 	ldr	r5, [r4, #36]
  468d8c:	e1550003 	cmp	r5, r3
  468d90:	1affffd4 	bne	468ce8 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x1f8>
  468d94:	e59d0018 	ldr	r0, [sp, #24]
  468d98:	eb009045 	bl	48ceb4 <_ZNKSt6vectorI19SCustomPakFileEntryN6glitch4core10SAllocatorIS0_LNS1_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  468d9c:	e370021f 	cmn	r0, #-268435455	; 0xf0000001
  468da0:	0a00007e 	beq	468fa0 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4b0>
  468da4:	e59d0018 	ldr	r0, [sp, #24]
  468da8:	eb009041 	bl	48ceb4 <_ZNKSt6vectorI19SCustomPakFileEntryN6glitch4core10SAllocatorIS0_LNS1_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  468dac:	e1a03000 	mov	r3, r0
  468db0:	e59d0018 	ldr	r0, [sp, #24]
  468db4:	e58d3008 	str	r3, [sp, #8]
  468db8:	eb00903d 	bl	48ceb4 <_ZNKSt6vectorI19SCustomPakFileEntryN6glitch4core10SAllocatorIS0_LNS1_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  468dbc:	e59d3008 	ldr	r3, [sp, #8]
  468dc0:	e3500001 	cmp	r0, #1	; 0x1
  468dc4:	20833000 	addcs	r3, r3, r0
  468dc8:	32833001 	addcc	r3, r3, #1	; 0x1
  468dcc:	e59d0018 	ldr	r0, [sp, #24]
  468dd0:	e58d3008 	str	r3, [sp, #8]
  468dd4:	eb009036 	bl	48ceb4 <_ZNKSt6vectorI19SCustomPakFileEntryN6glitch4core10SAllocatorIS0_LNS1_6memory13E_MEMORY_HINTE0EEEE4sizeEv>
  468dd8:	e59d3008 	ldr	r3, [sp, #8]
  468ddc:	e1530000 	cmp	r3, r0
  468de0:	33e0220f 	mvncc	r2, #-268435456	; 0xf0000000
  468de4:	3a000002 	bcc	468df4 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x304>
  468de8:	e3e0220f 	mvn	r2, #-268435456	; 0xf0000000
  468dec:	e1530002 	cmp	r3, r2
  468df0:	31a02003 	movcc	r2, r3
  468df4:	e5943020 	ldr	r3, [r4, #32]
  468df8:	e3520000 	cmp	r2, #0	; 0x0
  468dfc:	01a01002 	moveq	r1, r2
  468e00:	058d2014 	streq	r2, [sp, #20]
  468e04:	e0633005 	rsb	r3, r3, r5
  468e08:	058d201c 	streq	r2, [sp, #28]
  468e0c:	e1a03243 	asr	r3, r3, #4
  468e10:	1a00004d 	bne	468f4c <_ZN16CCustomPakReader15scanLocalHeaderEv+0x45c>
  468e14:	e0912203 	adds	r2, r1, r3, lsl #4
  468e18:	1582b004 	strne	fp, [r2, #4]
  468e1c:	15828008 	strne	r8, [r2, #8]
  468e20:	1582900c 	strne	r9, [r2, #12]
  468e24:	1781a203 	strne	sl, [r1, r3, lsl #4]
  468e28:	e5948020 	ldr	r8, [r4, #32]
  468e2c:	e1550008 	cmp	r5, r8
  468e30:	059dc014 	ldreq	ip, [sp, #20]
  468e34:	0a000013 	beq	468e88 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x398>
  468e38:	e2883010 	add	r3, r8, #16	; 0x10
  468e3c:	e1a0a007 	mov	sl, r7
  468e40:	e0635005 	rsb	r5, r3, r5
  468e44:	e1a07004 	mov	r7, r4
  468e48:	e3c5500f 	bic	r5, r5, #15	; 0xf
  468e4c:	e59d4014 	ldr	r4, [sp, #20]
  468e50:	e3a0c000 	mov	ip, #0	; 0x0
  468e54:	e2855010 	add	r5, r5, #16	; 0x10
  468e58:	e094e00c 	adds	lr, r4, ip
  468e5c:	1088300c 	addne	r3, r8, ip
  468e60:	e28cc010 	add	ip, ip, #16	; 0x10
  468e64:	1893000f 	ldmne	r3, {r0, r1, r2, r3}
  468e68:	188e000f 	stmne	lr, {r0, r1, r2, r3}
  468e6c:	e15c0005 	cmp	ip, r5
  468e70:	1afffff8 	bne	468e58 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x368>
  468e74:	e59d2014 	ldr	r2, [sp, #20]
  468e78:	e1a04007 	mov	r4, r7
  468e7c:	e088500c 	add	r5, r8, ip
  468e80:	e1a0700a 	mov	r7, sl
  468e84:	e082c00c 	add	ip, r2, ip
  468e88:	e5948024 	ldr	r8, [r4, #36]
  468e8c:	e28ca010 	add	sl, ip, #16	; 0x10
  468e90:	e1550008 	cmp	r5, r8
  468e94:	0a00000d 	beq	468ed0 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x3e0>
  468e98:	e1a0e005 	mov	lr, r5
  468e9c:	e1a0c00a 	mov	ip, sl
  468ea0:	e35c0000 	cmp	ip, #0	; 0x0
  468ea4:	189e000f 	ldmne	lr, {r0, r1, r2, r3}
  468ea8:	e28ee010 	add	lr, lr, #16	; 0x10
  468eac:	188c000f 	stmne	ip, {r0, r1, r2, r3}
  468eb0:	e158000e 	cmp	r8, lr
  468eb4:	e28cc010 	add	ip, ip, #16	; 0x10
  468eb8:	1afffff8 	bne	468ea0 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x3b0>
  468ebc:	e2853010 	add	r3, r5, #16	; 0x10
  468ec0:	e0633008 	rsb	r3, r3, r8
  468ec4:	e3c3300f 	bic	r3, r3, #15	; 0xf
  468ec8:	e2833010 	add	r3, r3, #16	; 0x10
  468ecc:	e08aa003 	add	sl, sl, r3
  468ed0:	e5940020 	ldr	r0, [r4, #32]
  468ed4:	e3500000 	cmp	r0, #0	; 0x0
  468ed8:	0a000000 	beq	468ee0 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x3f0>
  468edc:	ebfc8d86 	bl	38c4fc <_Z10GlitchFreePv>
  468ee0:	e59d1014 	ldr	r1, [sp, #20]
  468ee4:	e59d201c 	ldr	r2, [sp, #28]
  468ee8:	e584a024 	str	sl, [r4, #36]
  468eec:	e0813002 	add	r3, r1, r2
  468ef0:	e5841020 	str	r1, [r4, #32]
  468ef4:	e5843028 	str	r3, [r4, #40]
  468ef8:	eaffff82 	b	468d08 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x218>
  468efc:	e59f00ac 	ldr	r0, [pc, #172]	; 468fb0 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4c0>
  468f00:	e3a010a6 	mov	r1, #166	; 0xa6
  468f04:	e59f20a8 	ldr	r2, [pc, #168]	; 468fb4 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4c4>
  468f08:	e59f30a8 	ldr	r3, [pc, #168]	; 468fb8 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4c8>
  468f0c:	e08f0000 	add	r0, pc, r0
  468f10:	e08f2002 	add	r2, pc, r2
  468f14:	e08f3003 	add	r3, pc, r3
  468f18:	ebfc2118 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  468f1c:	e5943008 	ldr	r3, [r4, #8]
  468f20:	eafffefb 	b	468b14 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x24>
  468f24:	e59f0090 	ldr	r0, [pc, #144]	; 468fbc <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4cc>
  468f28:	e3a010a6 	mov	r1, #166	; 0xa6
  468f2c:	e59f208c 	ldr	r2, [pc, #140]	; 468fc0 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4d0>
  468f30:	e59f308c 	ldr	r3, [pc, #140]	; 468fc4 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4d4>
  468f34:	e08f0000 	add	r0, pc, r0
  468f38:	e08f2002 	add	r2, pc, r2
  468f3c:	e08f3003 	add	r3, pc, r3
  468f40:	ebfc210e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  468f44:	e5943008 	ldr	r3, [r4, #8]
  468f48:	eaffff14 	b	468ba0 <_ZN16CCustomPakReader15scanLocalHeaderEv+0xb0>
  468f4c:	e1a02202 	lsl	r2, r2, #4
  468f50:	e3a01000 	mov	r1, #0	; 0x0
  468f54:	e1a00002 	mov	r0, r2
  468f58:	e58d3008 	str	r3, [sp, #8]
  468f5c:	e58d201c 	str	r2, [sp, #28]
  468f60:	ebfc8d52 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  468f64:	e59d3008 	ldr	r3, [sp, #8]
  468f68:	e58d0014 	str	r0, [sp, #20]
  468f6c:	e1a01000 	mov	r1, r0
  468f70:	eaffffa7 	b	468e14 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x324>
  468f74:	e59f004c 	ldr	r0, [pc, #76]	; 468fc8 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4d8>
  468f78:	e3a010a6 	mov	r1, #166	; 0xa6
  468f7c:	e59f2048 	ldr	r2, [pc, #72]	; 468fcc <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4dc>
  468f80:	e59f3048 	ldr	r3, [pc, #72]	; 468fd0 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4e0>
  468f84:	e08f0000 	add	r0, pc, r0
  468f88:	e08f2002 	add	r2, pc, r2
  468f8c:	e08f3003 	add	r3, pc, r3
  468f90:	ebfc20fa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  468f94:	e594101c 	ldr	r1, [r4, #28]
  468f98:	e5943008 	ldr	r3, [r4, #8]
  468f9c:	eaffff1e 	b	468c1c <_ZN16CCustomPakReader15scanLocalHeaderEv+0x12c>
  468fa0:	e59f002c 	ldr	r0, [pc, #44]	; 468fd4 <_ZN16CCustomPakReader15scanLocalHeaderEv+0x4e4>
  468fa4:	e08f0000 	add	r0, pc, r0
  468fa8:	eb1f4160 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  468fac:	008cf124 	.word	0x008cf124
  468fb0:	008c0e88 	.word	0x008c0e88
  468fb4:	008d11e4 	.word	0x008d11e4
  468fb8:	008c0ebc 	.word	0x008c0ebc
  468fbc:	008c0e60 	.word	0x008c0e60
  468fc0:	008d11bc 	.word	0x008d11bc
  468fc4:	008c0e94 	.word	0x008c0e94
  468fc8:	008c0e10 	.word	0x008c0e10
  468fcc:	008d116c 	.word	0x008d116c
  468fd0:	008c0e44 	.word	0x008c0e44
  468fd4:	008c0ef8 	.word	0x008c0ef8
