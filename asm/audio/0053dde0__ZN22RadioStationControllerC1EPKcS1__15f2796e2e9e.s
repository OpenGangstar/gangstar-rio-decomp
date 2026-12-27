/* _ZN22RadioStationControllerC1EPKcS1_
 * RadioStationController::RadioStationController(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29520
 * Address: 0x0053dde0  Size: 0x814
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 29520
 * Status: analysis listing
 */

0053dde0 <_ZN22RadioStationControllerC1EPKcS1_>:
  53dde0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  53dde4:	e24dde8d 	sub	sp, sp, #2256	; 0x8d0
  53dde8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  53ddec:	e59f37e4 	ldr	r3, [pc, #2020]	; 53e5d8 <_ZN22RadioStationControllerC1EPKcS1_+0x7f8>
  53ddf0:	e1a0a001 	mov	sl, r1
  53ddf4:	e59f17e0 	ldr	r1, [pc, #2016]	; 53e5dc <_ZN22RadioStationControllerC1EPKcS1_+0x7fc>
  53ddf8:	e08f3003 	add	r3, pc, r3
  53ddfc:	e58d3014 	str	r3, [sp, #20]
  53de00:	e58d202c 	str	r2, [sp, #44]
  53de04:	e1a05000 	mov	r5, r0
  53de08:	e59d2014 	ldr	r2, [sp, #20]
  53de0c:	e3a04000 	mov	r4, #0	; 0x0
  53de10:	e59f37c8 	ldr	r3, [pc, #1992]	; 53e5e0 <_ZN22RadioStationControllerC1EPKcS1_+0x800>
  53de14:	e28d7078 	add	r7, sp, #120	; 0x78
  53de18:	e58d1028 	str	r1, [sp, #40]
  53de1c:	e28d6038 	add	r6, sp, #56	; 0x38
  53de20:	e7920001 	ldr	r0, [r2, r1]
  53de24:	e2468008 	sub	r8, r6, #8	; 0x8
  53de28:	e792c003 	ldr	ip, [r2, r3]
  53de2c:	e3a03002 	mov	r3, #2	; 0x2
  53de30:	e59f17ac 	ldr	r1, [pc, #1964]	; 53e5e4 <_ZN22RadioStationControllerC1EPKcS1_+0x804>
  53de34:	e3a02014 	mov	r2, #20	; 0x14
  53de38:	e59ce004 	ldr	lr, [ip, #4]
  53de3c:	e08f1001 	add	r1, pc, r1
  53de40:	e59c9000 	ldr	r9, [ip]
  53de44:	e59cb008 	ldr	fp, [ip, #8]
  53de48:	e08ec009 	add	ip, lr, r9
  53de4c:	e590e000 	ldr	lr, [r0]
  53de50:	e08cc00b 	add	ip, ip, fp
  53de54:	e5854000 	str	r4, [r5]
  53de58:	e5854004 	str	r4, [r5, #4]
  53de5c:	e1a0031c 	lsl	r0, ip, r3
  53de60:	e585c03c 	str	ip, [r5, #60]
  53de64:	e5854008 	str	r4, [r5, #8]
  53de68:	e585400c 	str	r4, [r5, #12]
  53de6c:	e5854010 	str	r4, [r5, #16]
  53de70:	e5854014 	str	r4, [r5, #20]
  53de74:	e5854018 	str	r4, [r5, #24]
  53de78:	e5854020 	str	r4, [r5, #32]
  53de7c:	e5854024 	str	r4, [r5, #36]
  53de80:	e5854028 	str	r4, [r5, #40]
  53de84:	e585402c 	str	r4, [r5, #44]
  53de88:	e5854030 	str	r4, [r5, #48]
  53de8c:	e5854034 	str	r4, [r5, #52]
  53de90:	e58de8d4 	str	lr, [sp, #2260]
  53de94:	ebf93904 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53de98:	e595303c 	ldr	r3, [r5, #60]
  53de9c:	e28d2e4b 	add	r2, sp, #1200	; 0x4b0
  53dea0:	e2822008 	add	r2, r2, #8	; 0x8
  53dea4:	e1a0100a 	mov	r1, sl
  53dea8:	e2422004 	sub	r2, r2, #4	; 0x4
  53deac:	e58d2020 	str	r2, [sp, #32]
  53deb0:	e5853044 	str	r3, [r5, #68]
  53deb4:	e3a02001 	mov	r2, #1	; 0x1
  53deb8:	e5854048 	str	r4, [r5, #72]
  53debc:	e5c5404c 	strb	r4, [r5, #76]
  53dec0:	e59fa720 	ldr	sl, [pc, #1824]	; 53e5e8 <_ZN22RadioStationControllerC1EPKcS1_+0x808>
  53dec4:	e5850040 	str	r0, [r5, #64]
  53dec8:	e59d0020 	ldr	r0, [sp, #32]
  53decc:	ebffe0d9 	bl	536238 <_ZN9ResStreamC1EPKci>
  53ded0:	e59d1020 	ldr	r1, [sp, #32]
  53ded4:	e1a02004 	mov	r2, r4
  53ded8:	e1a00007 	mov	r0, r7
  53dedc:	ebffdce2 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  53dee0:	e1a00007 	mov	r0, r7
  53dee4:	ebffdd3f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53dee8:	e59d3014 	ldr	r3, [sp, #20]
  53deec:	e1a02008 	mov	r2, r8
  53def0:	e793a00a 	ldr	sl, [r3, sl]
  53def4:	e28a300c 	add	r3, sl, #12	; 0xc
  53def8:	e5850038 	str	r0, [r5, #56]
  53defc:	e1a01000 	mov	r1, r0
  53df00:	e285002c 	add	r0, r5, #44	; 0x2c
  53df04:	e58d4030 	str	r4, [sp, #48]
  53df08:	e58d4034 	str	r4, [sp, #52]
  53df0c:	e58d3010 	str	r3, [sp, #16]
  53df10:	e58d4038 	str	r4, [sp, #56]
  53df14:	e58d403c 	str	r4, [sp, #60]
  53df18:	e58d4040 	str	r4, [sp, #64]
  53df1c:	e58d4044 	str	r4, [sp, #68]
  53df20:	e58d3048 	str	r3, [sp, #72]
  53df24:	eb002b13 	bl	548b78 <_ZNSt6vectorIN7Structs12RadioStationE13GameAllocatorIS1_EE6resizeEjS1_>
  53df28:	e59d9048 	ldr	r9, [sp, #72]
  53df2c:	e249900c 	sub	r9, r9, #12	; 0xc
  53df30:	e159000a 	cmp	r9, sl
  53df34:	1a000194 	bne	53e58c <_ZN22RadioStationControllerC1EPKcS1_+0x7ac>
  53df38:	e2860004 	add	r0, r6, #4	; 0x4
  53df3c:	e3a04000 	mov	r4, #0	; 0x0
  53df40:	ebfadf84 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  53df44:	e1a00008 	mov	r0, r8
  53df48:	ebfadf82 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  53df4c:	e28d2058 	add	r2, sp, #88	; 0x58
  53df50:	e5951038 	ldr	r1, [r5, #56]
  53df54:	e2850020 	add	r0, r5, #32	; 0x20
  53df58:	e2422008 	sub	r2, r2, #8	; 0x8
  53df5c:	e58d4050 	str	r4, [sp, #80]
  53df60:	e58d4054 	str	r4, [sp, #84]
  53df64:	e58d4058 	str	r4, [sp, #88]
  53df68:	e58d405c 	str	r4, [sp, #92]
  53df6c:	e58d4060 	str	r4, [sp, #96]
  53df70:	e58d4064 	str	r4, [sp, #100]
  53df74:	eb002b5a 	bl	548ce4 <_ZNSt6vectorIN22RadioStationController8RadioUseE13GameAllocatorIS1_EE6resizeEjS1_>
  53df78:	e59d005c 	ldr	r0, [sp, #92]
  53df7c:	e1500004 	cmp	r0, r4
  53df80:	0a000001 	beq	53df8c <_ZN22RadioStationControllerC1EPKcS1_+0x1ac>
  53df84:	e1a01004 	mov	r1, r4
  53df88:	ebf938fc 	bl	38c380 <_Z10CustomFreePvi>
  53df8c:	e59d0050 	ldr	r0, [sp, #80]
  53df90:	e3500000 	cmp	r0, #0	; 0x0
  53df94:	0a000001 	beq	53dfa0 <_ZN22RadioStationControllerC1EPKcS1_+0x1c0>
  53df98:	e3a01000 	mov	r1, #0	; 0x0
  53df9c:	ebf938f7 	bl	38c380 <_Z10CustomFreePvi>
  53dfa0:	e5953038 	ldr	r3, [r5, #56]
  53dfa4:	e3530000 	cmp	r3, #0	; 0x0
  53dfa8:	d28d1098 	addle	r1, sp, #152	; 0x98
  53dfac:	d58d1024 	strle	r1, [sp, #36]
  53dfb0:	da0000ac 	ble	53e268 <_ZN22RadioStationControllerC1EPKcS1_+0x488>
  53dfb4:	e28d2098 	add	r2, sp, #152	; 0x98
  53dfb8:	e3a08000 	mov	r8, #0	; 0x0
  53dfbc:	e58d2024 	str	r2, [sp, #36]
  53dfc0:	e28d3088 	add	r3, sp, #136	; 0x88
  53dfc4:	e595902c 	ldr	r9, [r5, #44]
  53dfc8:	e242100c 	sub	r1, r2, #12	; 0xc
  53dfcc:	e58d301c 	str	r3, [sp, #28]
  53dfd0:	e58d1018 	str	r1, [sp, #24]
  53dfd4:	e58d800c 	str	r8, [sp, #12]
  53dfd8:	e59d200c 	ldr	r2, [sp, #12]
  53dfdc:	e1a00007 	mov	r0, r7
  53dfe0:	e1a06282 	lsl	r6, r2, #5
  53dfe4:	ebffdcff 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53dfe8:	e59d3010 	ldr	r3, [sp, #16]
  53dfec:	e0894006 	add	r4, r9, r6
  53dff0:	e59d200c 	ldr	r2, [sp, #12]
  53dff4:	e58d3088 	str	r3, [sp, #136]
  53dff8:	e7991282 	ldr	r1, [r9, r2, lsl #5]
  53dffc:	e5943004 	ldr	r3, [r4, #4]
  53e000:	e0612003 	rsb	r2, r1, r3
  53e004:	e1a02142 	asr	r2, r2, #2
  53e008:	e1500002 	cmp	r0, r2
  53e00c:	2a0000e7 	bcs	53e3b0 <_ZN22RadioStationControllerC1EPKcS1_+0x5d0>
  53e010:	e0812100 	add	r2, r1, r0, lsl #2
  53e014:	e1520003 	cmp	r2, r3
  53e018:	0a000008 	beq	53e040 <_ZN22RadioStationControllerC1EPKcS1_+0x260>
  53e01c:	e1a09002 	mov	r9, r2
  53e020:	e1a0b008 	mov	fp, r8
  53e024:	e4998004 	ldr	r8, [r9], #4
  53e028:	e248800c 	sub	r8, r8, #12	; 0xc
  53e02c:	e15a0008 	cmp	sl, r8
  53e030:	1a000134 	bne	53e508 <_ZN22RadioStationControllerC1EPKcS1_+0x728>
  53e034:	e1530009 	cmp	r3, r9
  53e038:	1afffff9 	bne	53e024 <_ZN22RadioStationControllerC1EPKcS1_+0x244>
  53e03c:	e1a0800b 	mov	r8, fp
  53e040:	e5842004 	str	r2, [r4, #4]
  53e044:	e59d9088 	ldr	r9, [sp, #136]
  53e048:	e249900c 	sub	r9, r9, #12	; 0xc
  53e04c:	e15a0009 	cmp	sl, r9
  53e050:	1a000157 	bne	53e5b4 <_ZN22RadioStationControllerC1EPKcS1_+0x7d4>
  53e054:	e5943000 	ldr	r3, [r4]
  53e058:	e5942004 	ldr	r2, [r4, #4]
  53e05c:	e0632002 	rsb	r2, r3, r2
  53e060:	e1b02122 	lsrs	r2, r2, #2
  53e064:	0a00000b 	beq	53e098 <_ZN22RadioStationControllerC1EPKcS1_+0x2b8>
  53e068:	e3a01000 	mov	r1, #0	; 0x0
  53e06c:	e1a09001 	mov	r9, r1
  53e070:	e0831101 	add	r1, r3, r1, lsl #2
  53e074:	e1a00007 	mov	r0, r7
  53e078:	ebffdd75 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53e07c:	e5943000 	ldr	r3, [r4]
  53e080:	e5942004 	ldr	r2, [r4, #4]
  53e084:	e2899001 	add	r9, r9, #1	; 0x1
  53e088:	e1a01009 	mov	r1, r9
  53e08c:	e0632002 	rsb	r2, r3, r2
  53e090:	e1590142 	cmp	r9, r2, asr #2
  53e094:	3afffff5 	bcc	53e070 <_ZN22RadioStationControllerC1EPKcS1_+0x290>
  53e098:	e1a00007 	mov	r0, r7
  53e09c:	ebffdcd1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53e0a0:	e59d3010 	ldr	r3, [sp, #16]
  53e0a4:	e58d308c 	str	r3, [sp, #140]
  53e0a8:	e5943010 	ldr	r3, [r4, #16]
  53e0ac:	e594100c 	ldr	r1, [r4, #12]
  53e0b0:	e0612003 	rsb	r2, r1, r3
  53e0b4:	e1a02142 	asr	r2, r2, #2
  53e0b8:	e1500002 	cmp	r0, r2
  53e0bc:	2a0000c1 	bcs	53e3c8 <_ZN22RadioStationControllerC1EPKcS1_+0x5e8>
  53e0c0:	e0812100 	add	r2, r1, r0, lsl #2
  53e0c4:	e1520003 	cmp	r2, r3
  53e0c8:	0a000008 	beq	53e0f0 <_ZN22RadioStationControllerC1EPKcS1_+0x310>
  53e0cc:	e1a09002 	mov	r9, r2
  53e0d0:	e1a0b008 	mov	fp, r8
  53e0d4:	e4998004 	ldr	r8, [r9], #4
  53e0d8:	e248800c 	sub	r8, r8, #12	; 0xc
  53e0dc:	e15a0008 	cmp	sl, r8
  53e0e0:	1a0000fc 	bne	53e4d8 <_ZN22RadioStationControllerC1EPKcS1_+0x6f8>
  53e0e4:	e1530009 	cmp	r3, r9
  53e0e8:	1afffff9 	bne	53e0d4 <_ZN22RadioStationControllerC1EPKcS1_+0x2f4>
  53e0ec:	e1a0800b 	mov	r8, fp
  53e0f0:	e5842010 	str	r2, [r4, #16]
  53e0f4:	e59d908c 	ldr	r9, [sp, #140]
  53e0f8:	e249900c 	sub	r9, r9, #12	; 0xc
  53e0fc:	e15a0009 	cmp	sl, r9
  53e100:	1a00010c 	bne	53e538 <_ZN22RadioStationControllerC1EPKcS1_+0x758>
  53e104:	e594300c 	ldr	r3, [r4, #12]
  53e108:	e5942010 	ldr	r2, [r4, #16]
  53e10c:	e0632002 	rsb	r2, r3, r2
  53e110:	e1b02122 	lsrs	r2, r2, #2
  53e114:	0a00000b 	beq	53e148 <_ZN22RadioStationControllerC1EPKcS1_+0x368>
  53e118:	e3a01000 	mov	r1, #0	; 0x0
  53e11c:	e1a09001 	mov	r9, r1
  53e120:	e0831101 	add	r1, r3, r1, lsl #2
  53e124:	e1a00007 	mov	r0, r7
  53e128:	ebffdd49 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53e12c:	e594300c 	ldr	r3, [r4, #12]
  53e130:	e5942010 	ldr	r2, [r4, #16]
  53e134:	e2899001 	add	r9, r9, #1	; 0x1
  53e138:	e1a01009 	mov	r1, r9
  53e13c:	e0632002 	rsb	r2, r3, r2
  53e140:	e1590142 	cmp	r9, r2, asr #2
  53e144:	3afffff5 	bcc	53e120 <_ZN22RadioStationControllerC1EPKcS1_+0x340>
  53e148:	e2841018 	add	r1, r4, #24	; 0x18
  53e14c:	e1a00007 	mov	r0, r7
  53e150:	ebffdd3f 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53e154:	e1a00007 	mov	r0, r7
  53e158:	ebffdca2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53e15c:	e584001c 	str	r0, [r4, #28]
  53e160:	e595302c 	ldr	r3, [r5, #44]
  53e164:	e5950020 	ldr	r0, [r5, #32]
  53e168:	e0833006 	add	r3, r3, r6
  53e16c:	e0800008 	add	r0, r0, r8
  53e170:	e593200c 	ldr	r2, [r3, #12]
  53e174:	e5933010 	ldr	r3, [r3, #16]
  53e178:	e0622003 	rsb	r2, r2, r3
  53e17c:	e1a01142 	asr	r1, r2, #2
  53e180:	eb00415e 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53e184:	e595202c 	ldr	r2, [r5, #44]
  53e188:	e0822006 	add	r2, r2, r6
  53e18c:	e5921010 	ldr	r1, [r2, #16]
  53e190:	e592300c 	ldr	r3, [r2, #12]
  53e194:	e0633001 	rsb	r3, r3, r1
  53e198:	e1b03123 	lsrs	r3, r3, #2
  53e19c:	0a00000d 	beq	53e1d8 <_ZN22RadioStationControllerC1EPKcS1_+0x3f8>
  53e1a0:	e3a01000 	mov	r1, #0	; 0x0
  53e1a4:	e1a03001 	mov	r3, r1
  53e1a8:	e5952020 	ldr	r2, [r5, #32]
  53e1ac:	e7922008 	ldr	r2, [r2, r8]
  53e1b0:	e7823101 	str	r3, [r2, r1, lsl #2]
  53e1b4:	e2833001 	add	r3, r3, #1	; 0x1
  53e1b8:	e595202c 	ldr	r2, [r5, #44]
  53e1bc:	e1a01003 	mov	r1, r3
  53e1c0:	e0822006 	add	r2, r2, r6
  53e1c4:	e592c010 	ldr	ip, [r2, #16]
  53e1c8:	e592000c 	ldr	r0, [r2, #12]
  53e1cc:	e060000c 	rsb	r0, r0, ip
  53e1d0:	e1530140 	cmp	r3, r0, asr #2
  53e1d4:	3afffff3 	bcc	53e1a8 <_ZN22RadioStationControllerC1EPKcS1_+0x3c8>
  53e1d8:	e8920006 	ldm	r2, {r1, r2}
  53e1dc:	e5953020 	ldr	r3, [r5, #32]
  53e1e0:	e0611002 	rsb	r1, r1, r2
  53e1e4:	e0833008 	add	r3, r3, r8
  53e1e8:	e283000c 	add	r0, r3, #12	; 0xc
  53e1ec:	e1a01141 	asr	r1, r1, #2
  53e1f0:	eb004142 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53e1f4:	e595902c 	ldr	r9, [r5, #44]
  53e1f8:	e0892006 	add	r2, r9, r6
  53e1fc:	e7993006 	ldr	r3, [r9, r6]
  53e200:	e5922004 	ldr	r2, [r2, #4]
  53e204:	e0633002 	rsb	r3, r3, r2
  53e208:	e1b03123 	lsrs	r3, r3, #2
  53e20c:	0a00000e 	beq	53e24c <_ZN22RadioStationControllerC1EPKcS1_+0x46c>
  53e210:	e3a02000 	mov	r2, #0	; 0x0
  53e214:	e1a03002 	mov	r3, r2
  53e218:	e5951020 	ldr	r1, [r5, #32]
  53e21c:	e0811008 	add	r1, r1, r8
  53e220:	e591100c 	ldr	r1, [r1, #12]
  53e224:	e7813102 	str	r3, [r1, r2, lsl #2]
  53e228:	e2833001 	add	r3, r3, #1	; 0x1
  53e22c:	e595902c 	ldr	r9, [r5, #44]
  53e230:	e1a02003 	mov	r2, r3
  53e234:	e0890006 	add	r0, r9, r6
  53e238:	e7991006 	ldr	r1, [r9, r6]
  53e23c:	e5900004 	ldr	r0, [r0, #4]
  53e240:	e0611000 	rsb	r1, r1, r0
  53e244:	e1530141 	cmp	r3, r1, asr #2
  53e248:	3afffff2 	bcc	53e218 <_ZN22RadioStationControllerC1EPKcS1_+0x438>
  53e24c:	e59d100c 	ldr	r1, [sp, #12]
  53e250:	e2888018 	add	r8, r8, #24	; 0x18
  53e254:	e5953038 	ldr	r3, [r5, #56]
  53e258:	e2811001 	add	r1, r1, #1	; 0x1
  53e25c:	e58d100c 	str	r1, [sp, #12]
  53e260:	e1530001 	cmp	r3, r1
  53e264:	caffff5b 	bgt	53dfd8 <_ZN22RadioStationControllerC1EPKcS1_+0x1f8>
  53e268:	e59d2024 	ldr	r2, [sp, #36]
  53e26c:	e1a00007 	mov	r0, r7
  53e270:	e28db068 	add	fp, sp, #104	; 0x68
  53e274:	e2422004 	sub	r2, r2, #4	; 0x4
  53e278:	e58d200c 	str	r2, [sp, #12]
  53e27c:	ebffe050 	bl	5363c4 <_ZN6Stream5CloseEv>
  53e280:	e59d0020 	ldr	r0, [sp, #32]
  53e284:	ebffd12c 	bl	53273c <_ZN12BufferStream5CloseEv>
  53e288:	e59d102c 	ldr	r1, [sp, #44]
  53e28c:	e3a02001 	mov	r2, #1	; 0x1
  53e290:	e59d000c 	ldr	r0, [sp, #12]
  53e294:	ebffdfe7 	bl	536238 <_ZN9ResStreamC1EPKci>
  53e298:	e59d100c 	ldr	r1, [sp, #12]
  53e29c:	e3a02000 	mov	r2, #0	; 0x0
  53e2a0:	e1a0000b 	mov	r0, fp
  53e2a4:	ebffdbf0 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  53e2a8:	e1a0000b 	mov	r0, fp
  53e2ac:	ebffdc4d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53e2b0:	e585001c 	str	r0, [r5, #28]
  53e2b4:	e1a01000 	mov	r1, r0
  53e2b8:	e59d3024 	ldr	r3, [sp, #36]
  53e2bc:	e2850010 	add	r0, r5, #16	; 0x10
  53e2c0:	e2432008 	sub	r2, r3, #8	; 0x8
  53e2c4:	e59d3010 	ldr	r3, [sp, #16]
  53e2c8:	e58d3090 	str	r3, [sp, #144]
  53e2cc:	ebfadd34 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  53e2d0:	e59d4090 	ldr	r4, [sp, #144]
  53e2d4:	e244400c 	sub	r4, r4, #12	; 0xc
  53e2d8:	e154000a 	cmp	r4, sl
  53e2dc:	1a0000a1 	bne	53e568 <_ZN22RadioStationControllerC1EPKcS1_+0x788>
  53e2e0:	e2850004 	add	r0, r5, #4	; 0x4
  53e2e4:	e595101c 	ldr	r1, [r5, #28]
  53e2e8:	eb004104 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53e2ec:	e595301c 	ldr	r3, [r5, #28]
  53e2f0:	e3530000 	cmp	r3, #0	; 0x0
  53e2f4:	da000059 	ble	53e460 <_ZN22RadioStationControllerC1EPKcS1_+0x680>
  53e2f8:	e3a04000 	mov	r4, #0	; 0x0
  53e2fc:	e1a09004 	mov	r9, r4
  53e300:	ea000009 	b	53e32c <_ZN22RadioStationControllerC1EPKcS1_+0x54c>
  53e304:	e5953004 	ldr	r3, [r5, #4]
  53e308:	e3570000 	cmp	r7, #0	; 0x0
  53e30c:	e783400a 	str	r4, [r3, sl]
  53e310:	0a000001 	beq	53e31c <_ZN22RadioStationControllerC1EPKcS1_+0x53c>
  53e314:	e1a00007 	mov	r0, r7
  53e318:	ebf938d3 	bl	38c66c <_ZdaPv>
  53e31c:	e595301c 	ldr	r3, [r5, #28]
  53e320:	e2844001 	add	r4, r4, #1	; 0x1
  53e324:	e1530004 	cmp	r3, r4
  53e328:	da00004c 	ble	53e460 <_ZN22RadioStationControllerC1EPKcS1_+0x680>
  53e32c:	e1a0000b 	mov	r0, fp
  53e330:	e1a0a104 	lsl	sl, r4, #2
  53e334:	ebffdceb 	bl	5356e8 <_ZN10DataStream21ReadAndAllocateStringEv>
  53e338:	e5958010 	ldr	r8, [r5, #16]
  53e33c:	e1a07000 	mov	r7, r0
  53e340:	ebf8c887 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  53e344:	e7983104 	ldr	r3, [r8, r4, lsl #2]
  53e348:	e243100c 	sub	r1, r3, #12	; 0xc
  53e34c:	e513200c 	ldr	r2, [r3, #-12]
  53e350:	e3700113 	cmn	r0, #-1073741820	; 0xc0000004
  53e354:	e1a06000 	mov	r6, r0
  53e358:	e088000a 	add	r0, r8, sl
  53e35c:	8a00007e 	bhi	53e55c <_ZN22RadioStationControllerC1EPKcS1_+0x77c>
  53e360:	e1570003 	cmp	r7, r3
  53e364:	3a000005 	bcc	53e380 <_ZN22RadioStationControllerC1EPKcS1_+0x5a0>
  53e368:	e083c002 	add	ip, r3, r2
  53e36c:	e157000c 	cmp	r7, ip
  53e370:	8a000002 	bhi	53e380 <_ZN22RadioStationControllerC1EPKcS1_+0x5a0>
  53e374:	e591c008 	ldr	ip, [r1, #8]
  53e378:	e35c0000 	cmp	ip, #0	; 0x0
  53e37c:	da000017 	ble	53e3e0 <_ZN22RadioStationControllerC1EPKcS1_+0x600>
  53e380:	e3a01000 	mov	r1, #0	; 0x0
  53e384:	e1a03006 	mov	r3, r6
  53e388:	ebfc56fc 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  53e38c:	e3560000 	cmp	r6, #0	; 0x0
  53e390:	0affffdb 	beq	53e304 <_ZN22RadioStationControllerC1EPKcS1_+0x524>
  53e394:	e3560001 	cmp	r6, #1	; 0x1
  53e398:	e798000a 	ldr	r0, [r8, sl]
  53e39c:	0a00004a 	beq	53e4cc <_ZN22RadioStationControllerC1EPKcS1_+0x6ec>
  53e3a0:	e1a02006 	mov	r2, r6
  53e3a4:	e1a01007 	mov	r1, r7
  53e3a8:	ebf8cb01 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  53e3ac:	eaffffd4 	b	53e304 <_ZN22RadioStationControllerC1EPKcS1_+0x524>
  53e3b0:	e0622000 	rsb	r2, r2, r0
  53e3b4:	e1a01003 	mov	r1, r3
  53e3b8:	e1a00004 	mov	r0, r4
  53e3bc:	e59d301c 	ldr	r3, [sp, #28]
  53e3c0:	ebfd5068 	bl	492568 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS4_S6_EEjRKS4_>
  53e3c4:	eaffff1e 	b	53e044 <_ZN22RadioStationControllerC1EPKcS1_+0x264>
  53e3c8:	e0622000 	rsb	r2, r2, r0
  53e3cc:	e1a01003 	mov	r1, r3
  53e3d0:	e284000c 	add	r0, r4, #12	; 0xc
  53e3d4:	e59d3018 	ldr	r3, [sp, #24]
  53e3d8:	ebfd5062 	bl	492568 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS4_S6_EEjRKS4_>
  53e3dc:	eaffff44 	b	53e0f4 <_ZN22RadioStationControllerC1EPKcS1_+0x314>
  53e3e0:	e0632007 	rsb	r2, r3, r7
  53e3e4:	e1520006 	cmp	r2, r6
  53e3e8:	2a00000e 	bcs	53e428 <_ZN22RadioStationControllerC1EPKcS1_+0x648>
  53e3ec:	e3520000 	cmp	r2, #0	; 0x0
  53e3f0:	0a000007 	beq	53e414 <_ZN22RadioStationControllerC1EPKcS1_+0x634>
  53e3f4:	e3560001 	cmp	r6, #1	; 0x1
  53e3f8:	0a000013 	beq	53e44c <_ZN22RadioStationControllerC1EPKcS1_+0x66c>
  53e3fc:	e1a01007 	mov	r1, r7
  53e400:	e1a00003 	mov	r0, r3
  53e404:	e1a02006 	mov	r2, r6
  53e408:	ebf8c888 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  53e40c:	e798100a 	ldr	r1, [r8, sl]
  53e410:	e241100c 	sub	r1, r1, #12	; 0xc
  53e414:	e1a03001 	mov	r3, r1
  53e418:	e5819008 	str	r9, [r1, #8]
  53e41c:	e6836006 	str	r6, [r3], r6
  53e420:	e5c3900c 	strb	r9, [r3, #12]
  53e424:	eaffffb6 	b	53e304 <_ZN22RadioStationControllerC1EPKcS1_+0x524>
  53e428:	e3560001 	cmp	r6, #1	; 0x1
  53e42c:	0a000006 	beq	53e44c <_ZN22RadioStationControllerC1EPKcS1_+0x66c>
  53e430:	e1a01007 	mov	r1, r7
  53e434:	e1a00003 	mov	r0, r3
  53e438:	e1a02006 	mov	r2, r6
  53e43c:	ebf8cadc 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  53e440:	e798100a 	ldr	r1, [r8, sl]
  53e444:	e241100c 	sub	r1, r1, #12	; 0xc
  53e448:	eafffff1 	b	53e414 <_ZN22RadioStationControllerC1EPKcS1_+0x634>
  53e44c:	e5d72000 	ldrb	r2, [r7]
  53e450:	e5c32000 	strb	r2, [r3]
  53e454:	e798100a 	ldr	r1, [r8, sl]
  53e458:	e241100c 	sub	r1, r1, #12	; 0xc
  53e45c:	eaffffec 	b	53e414 <_ZN22RadioStationControllerC1EPKcS1_+0x634>
  53e460:	e1a0000b 	mov	r0, fp
  53e464:	e59f4180 	ldr	r4, [pc, #384]	; 53e5ec <_ZN22RadioStationControllerC1EPKcS1_+0x80c>
  53e468:	ebffdfd5 	bl	5363c4 <_ZN6Stream5CloseEv>
  53e46c:	e59d000c 	ldr	r0, [sp, #12]
  53e470:	ebffd0b1 	bl	53273c <_ZN12BufferStream5CloseEv>
  53e474:	e1a00005 	mov	r0, r5
  53e478:	eb0003d3 	bl	53f3cc <_ZN22RadioStationController17_resetFrequenciesEv>
  53e47c:	e59d1014 	ldr	r1, [sp, #20]
  53e480:	e59d000c 	ldr	r0, [sp, #12]
  53e484:	e7914004 	ldr	r4, [r1, r4]
  53e488:	e2844008 	add	r4, r4, #8	; 0x8
  53e48c:	e58d4068 	str	r4, [sp, #104]
  53e490:	ebffdf9b 	bl	536304 <_ZN9ResStreamD1Ev>
  53e494:	e59d0020 	ldr	r0, [sp, #32]
  53e498:	e58d4078 	str	r4, [sp, #120]
  53e49c:	ebffdf98 	bl	536304 <_ZN9ResStreamD1Ev>
  53e4a0:	e59d2028 	ldr	r2, [sp, #40]
  53e4a4:	e1a00005 	mov	r0, r5
  53e4a8:	e59d1014 	ldr	r1, [sp, #20]
  53e4ac:	e7913002 	ldr	r3, [r1, r2]
  53e4b0:	e59d28d4 	ldr	r2, [sp, #2260]
  53e4b4:	e5933000 	ldr	r3, [r3]
  53e4b8:	e1520003 	cmp	r2, r3
  53e4bc:	1a00003b 	bne	53e5b0 <_ZN22RadioStationControllerC1EPKcS1_+0x7d0>
  53e4c0:	e28dd0dc 	add	sp, sp, #220	; 0xdc
  53e4c4:	e28ddb02 	add	sp, sp, #2048	; 0x800
  53e4c8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  53e4cc:	e5d73000 	ldrb	r3, [r7]
  53e4d0:	e5c03000 	strb	r3, [r0]
  53e4d4:	eaffff8a 	b	53e304 <_ZN22RadioStationControllerC1EPKcS1_+0x524>
  53e4d8:	e2880008 	add	r0, r8, #8	; 0x8
  53e4dc:	e3e01000 	mvn	r1, #0	; 0x0
  53e4e0:	e98d000c 	stmib	sp, {r2, r3}
  53e4e4:	eb1d167d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53e4e8:	e99d000c 	ldmib	sp, {r2, r3}
  53e4ec:	e3500000 	cmp	r0, #0	; 0x0
  53e4f0:	cafffefb 	bgt	53e0e4 <_ZN22RadioStationControllerC1EPKcS1_+0x304>
  53e4f4:	e1a00008 	mov	r0, r8
  53e4f8:	e3a01000 	mov	r1, #0	; 0x0
  53e4fc:	ebf9379f 	bl	38c380 <_Z10CustomFreePvi>
  53e500:	e99d000c 	ldmib	sp, {r2, r3}
  53e504:	eafffef6 	b	53e0e4 <_ZN22RadioStationControllerC1EPKcS1_+0x304>
  53e508:	e2880008 	add	r0, r8, #8	; 0x8
  53e50c:	e3e01000 	mvn	r1, #0	; 0x0
  53e510:	e98d000c 	stmib	sp, {r2, r3}
  53e514:	eb1d1671 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53e518:	e99d000c 	ldmib	sp, {r2, r3}
  53e51c:	e3500000 	cmp	r0, #0	; 0x0
  53e520:	cafffec3 	bgt	53e034 <_ZN22RadioStationControllerC1EPKcS1_+0x254>
  53e524:	e1a00008 	mov	r0, r8
  53e528:	e3a01000 	mov	r1, #0	; 0x0
  53e52c:	ebf93793 	bl	38c380 <_Z10CustomFreePvi>
  53e530:	e99d000c 	ldmib	sp, {r2, r3}
  53e534:	eafffebe 	b	53e034 <_ZN22RadioStationControllerC1EPKcS1_+0x254>
  53e538:	e2890008 	add	r0, r9, #8	; 0x8
  53e53c:	e3e01000 	mvn	r1, #0	; 0x0
  53e540:	eb1d1666 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53e544:	e3500000 	cmp	r0, #0	; 0x0
  53e548:	cafffeed 	bgt	53e104 <_ZN22RadioStationControllerC1EPKcS1_+0x324>
  53e54c:	e1a00009 	mov	r0, r9
  53e550:	e3a01000 	mov	r1, #0	; 0x0
  53e554:	ebf93789 	bl	38c380 <_Z10CustomFreePvi>
  53e558:	eafffee9 	b	53e104 <_ZN22RadioStationControllerC1EPKcS1_+0x324>
  53e55c:	e59f008c 	ldr	r0, [pc, #140]	; 53e5f0 <_ZN22RadioStationControllerC1EPKcS1_+0x810>
  53e560:	e08f0000 	add	r0, pc, r0
  53e564:	eb1bebf1 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  53e568:	e2840008 	add	r0, r4, #8	; 0x8
  53e56c:	e3e01000 	mvn	r1, #0	; 0x0
  53e570:	eb1d165a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53e574:	e3500000 	cmp	r0, #0	; 0x0
  53e578:	caffff58 	bgt	53e2e0 <_ZN22RadioStationControllerC1EPKcS1_+0x500>
  53e57c:	e1a00004 	mov	r0, r4
  53e580:	e3a01000 	mov	r1, #0	; 0x0
  53e584:	ebf9377d 	bl	38c380 <_Z10CustomFreePvi>
  53e588:	eaffff54 	b	53e2e0 <_ZN22RadioStationControllerC1EPKcS1_+0x500>
  53e58c:	e2890008 	add	r0, r9, #8	; 0x8
  53e590:	e3e01000 	mvn	r1, #0	; 0x0
  53e594:	eb1d1651 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53e598:	e1500004 	cmp	r0, r4
  53e59c:	cafffe65 	bgt	53df38 <_ZN22RadioStationControllerC1EPKcS1_+0x158>
  53e5a0:	e1a00009 	mov	r0, r9
  53e5a4:	e1a01004 	mov	r1, r4
  53e5a8:	ebf93774 	bl	38c380 <_Z10CustomFreePvi>
  53e5ac:	eafffe61 	b	53df38 <_ZN22RadioStationControllerC1EPKcS1_+0x158>
  53e5b0:	ebf8c91d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  53e5b4:	e2890008 	add	r0, r9, #8	; 0x8
  53e5b8:	e3e01000 	mvn	r1, #0	; 0x0
  53e5bc:	eb1d1647 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53e5c0:	e3500000 	cmp	r0, #0	; 0x0
  53e5c4:	cafffea2 	bgt	53e054 <_ZN22RadioStationControllerC1EPKcS1_+0x274>
  53e5c8:	e1a00009 	mov	r0, r9
  53e5cc:	e3a01000 	mov	r1, #0	; 0x0
  53e5d0:	ebf9376a 	bl	38c380 <_Z10CustomFreePvi>
  53e5d4:	eafffe9e 	b	53e054 <_ZN22RadioStationControllerC1EPKcS1_+0x274>
  53e5d8:	009476ac 	.word	0x009476ac
  53e5dc:	00004038 	.word	0x00004038
  53e5e0:	00000af4 	.word	0x00000af4
  53e5e4:	00808804 	.word	0x00808804
  53e5e8:	000041b8 	.word	0x000041b8
  53e5ec:	00003058 	.word	0x00003058
  53e5f0:	007eff5c 	.word	0x007eff5c
