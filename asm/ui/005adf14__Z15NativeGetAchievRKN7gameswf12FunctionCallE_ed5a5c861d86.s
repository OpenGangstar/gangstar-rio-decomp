/* _Z15NativeGetAchievRKN7gameswf12FunctionCallE
 * NativeGetAchiev(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5928
 * Address: 0x005adf14  Size: 0x154c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5928
 * Status: analysis listing
 */

005adf14 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE>:
  5adf14:	e59f2fd4 	ldr	r2, [pc, #4052]	; 5aeef0 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xfdc>
  5adf18:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5adf1c:	e24ddfff 	sub	sp, sp, #1020	; 0x3fc
  5adf20:	e59f1fcc 	ldr	r1, [pc, #4044]	; 5aeef4 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xfe0>
  5adf24:	e1a0b000 	mov	fp, r0
  5adf28:	e58d2050 	str	r2, [sp, #80]
  5adf2c:	e59dc050 	ldr	ip, [sp, #80]
  5adf30:	e08f1001 	add	r1, pc, r1
  5adf34:	e58d1008 	str	r1, [sp, #8]
  5adf38:	e5903014 	ldr	r3, [r0, #20]
  5adf3c:	e791100c 	ldr	r1, [r1, ip]
  5adf40:	e590200c 	ldr	r2, [r0, #12]
  5adf44:	e0833083 	add	r3, r3, r3, lsl #1
  5adf48:	e5911000 	ldr	r1, [r1]
  5adf4c:	e1a03103 	lsl	r3, r3, #2
  5adf50:	e58d13f4 	str	r1, [sp, #1012]
  5adf54:	e5922000 	ldr	r2, [r2]
  5adf58:	e0821003 	add	r1, r2, r3
  5adf5c:	e19230d3 	ldrsb	r3, [r2, r3]
  5adf60:	e59d2008 	ldr	r2, [sp, #8]
  5adf64:	e3530005 	cmp	r3, #5	; 0x5
  5adf68:	e59f3f88 	ldr	r3, [pc, #3976]	; 5aeef8 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xfe4>
  5adf6c:	13a00000 	movne	r0, #0	; 0x0
  5adf70:	158d0034 	strne	r0, [sp, #52]
  5adf74:	05911004 	ldreq	r1, [r1, #4]
  5adf78:	e1a0000b 	mov	r0, fp
  5adf7c:	e7923003 	ldr	r3, [r2, r3]
  5adf80:	058d1034 	streq	r1, [sp, #52]
  5adf84:	e3a01001 	mov	r1, #1	; 0x1
  5adf88:	e5934000 	ldr	r4, [r3]
  5adf8c:	e58d1010 	str	r1, [sp, #16]
  5adf90:	ebffac82 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5adf94:	e3a01000 	mov	r1, #0	; 0x0
  5adf98:	e1a05000 	mov	r5, r0
  5adf9c:	e3a00060 	mov	r0, #96	; 0x60
  5adfa0:	eb0f632e 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5adfa4:	e1a01005 	mov	r1, r5
  5adfa8:	eb0f42b4 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5adfac:	e59dc008 	ldr	ip, [sp, #8]
  5adfb0:	e59f2f44 	ldr	r2, [pc, #3908]	; 5aeefc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xfe8>
  5adfb4:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5adfb8:	e3403001 	movt	r3, #1	; 0x1
  5adfbc:	e79c2002 	ldr	r2, [ip, r2]
  5adfc0:	e5922000 	ldr	r2, [r2]
  5adfc4:	e7923003 	ldr	r3, [r2, r3]
  5adfc8:	e58d300c 	str	r3, [sp, #12]
  5adfcc:	eb1a0b13 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5adfd0:	e59d2008 	ldr	r2, [sp, #8]
  5adfd4:	e30213c9 	movw	r1, #9161	; 0x23c9
  5adfd8:	e59f3f20 	ldr	r3, [pc, #3872]	; 5aef00 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xfec>
  5adfdc:	e7923003 	ldr	r3, [r2, r3]
  5adfe0:	e5933000 	ldr	r3, [r3]
  5adfe4:	e593267c 	ldr	r2, [r3, #1660]
  5adfe8:	e2822001 	add	r2, r2, #1	; 0x1
  5adfec:	eb001b72 	bl	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5adff0:	e1a0000b 	mov	r0, fp
  5adff4:	ebffac69 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5adff8:	e3a01000 	mov	r1, #0	; 0x0
  5adffc:	e1a05000 	mov	r5, r0
  5ae000:	e3a00060 	mov	r0, #96	; 0x60
  5ae004:	eb0f6315 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ae008:	e1a01005 	mov	r1, r5
  5ae00c:	e58d003c 	str	r0, [sp, #60]
  5ae010:	eb0f429a 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5ae014:	e1a0000b 	mov	r0, fp
  5ae018:	ebffac60 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5ae01c:	e3a01000 	mov	r1, #0	; 0x0
  5ae020:	e1a05000 	mov	r5, r0
  5ae024:	e3a00060 	mov	r0, #96	; 0x60
  5ae028:	eb0f630c 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ae02c:	e1a01005 	mov	r1, r5
  5ae030:	e58d002c 	str	r0, [sp, #44]
  5ae034:	eb0f4291 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5ae038:	e1a0000b 	mov	r0, fp
  5ae03c:	ebffac57 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5ae040:	e3a01000 	mov	r1, #0	; 0x0
  5ae044:	e1a05000 	mov	r5, r0
  5ae048:	e3a00060 	mov	r0, #96	; 0x60
  5ae04c:	eb0f6303 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ae050:	e1a01005 	mov	r1, r5
  5ae054:	e58d0038 	str	r0, [sp, #56]
  5ae058:	eb0f4288 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5ae05c:	e1a0000b 	mov	r0, fp
  5ae060:	ebffac4e 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5ae064:	e3a01000 	mov	r1, #0	; 0x0
  5ae068:	e1a05000 	mov	r5, r0
  5ae06c:	e3a00060 	mov	r0, #96	; 0x60
  5ae070:	eb0f62fa 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ae074:	e1a01005 	mov	r1, r5
  5ae078:	e58d0028 	str	r0, [sp, #40]
  5ae07c:	eb0f427f 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5ae080:	e1a0000b 	mov	r0, fp
  5ae084:	ebffac45 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5ae088:	e3a01000 	mov	r1, #0	; 0x0
  5ae08c:	e1a05000 	mov	r5, r0
  5ae090:	e3a00060 	mov	r0, #96	; 0x60
  5ae094:	eb0f62f1 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ae098:	e1a01005 	mov	r1, r5
  5ae09c:	e58d0020 	str	r0, [sp, #32]
  5ae0a0:	eb0f4276 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5ae0a4:	e59f3e58 	ldr	r3, [pc, #3672]	; 5aef04 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xff0>
  5ae0a8:	e1a0c00b 	mov	ip, fp
  5ae0ac:	e59d0010 	ldr	r0, [sp, #16]
  5ae0b0:	e08f3003 	add	r3, pc, r3
  5ae0b4:	e58d3044 	str	r3, [sp, #68]
  5ae0b8:	e59f3e48 	ldr	r3, [pc, #3656]	; 5aef08 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xff4>
  5ae0bc:	e58db014 	str	fp, [sp, #20]
  5ae0c0:	e08f3003 	add	r3, pc, r3
  5ae0c4:	e58d3048 	str	r3, [sp, #72]
  5ae0c8:	e59f3e3c 	ldr	r3, [pc, #3644]	; 5aef0c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xff8>
  5ae0cc:	e08f3003 	add	r3, pc, r3
  5ae0d0:	e58d304c 	str	r3, [sp, #76]
  5ae0d4:	e59f3e34 	ldr	r3, [pc, #3636]	; 5aef10 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xffc>
  5ae0d8:	e08f3003 	add	r3, pc, r3
  5ae0dc:	e58d3054 	str	r3, [sp, #84]
  5ae0e0:	e59c600c 	ldr	r6, [ip, #12]
  5ae0e4:	e2407001 	sub	r7, r0, #1	; 0x1
  5ae0e8:	e5965068 	ldr	r5, [r6, #104]
  5ae0ec:	e3550000 	cmp	r5, #0	; 0x0
  5ae0f0:	0a00000d 	beq	5ae12c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x218>
  5ae0f4:	e5960064 	ldr	r0, [r6, #100]
  5ae0f8:	e5d03004 	ldrb	r3, [r0, #4]
  5ae0fc:	e3530000 	cmp	r3, #0	; 0x0
  5ae100:	1a000009 	bne	5ae12c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x218>
  5ae104:	e5901000 	ldr	r1, [r0]
  5ae108:	e2411001 	sub	r1, r1, #1	; 0x1
  5ae10c:	e5801000 	str	r1, [r0]
  5ae110:	e3510000 	cmp	r1, #0	; 0x0
  5ae114:	1a000000 	bne	5ae11c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x208>
  5ae118:	eb0f62a9 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ae11c:	e3a03000 	mov	r3, #0	; 0x0
  5ae120:	e5863068 	str	r3, [r6, #104]
  5ae124:	e1a05003 	mov	r5, r3
  5ae128:	e5863064 	str	r3, [r6, #100]
  5ae12c:	e3a01000 	mov	r1, #0	; 0x0
  5ae130:	e3a0003c 	mov	r0, #60	; 0x3c
  5ae134:	eb0f62c9 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ae138:	e2477001 	sub	r7, r7, #1	; 0x1
  5ae13c:	e1a01005 	mov	r1, r5
  5ae140:	e1a06000 	mov	r6, r0
  5ae144:	eb107257 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5ae148:	e3570003 	cmp	r7, #3	; 0x3
  5ae14c:	908ff107 	addls	pc, pc, r7, lsl #2
  5ae150:	ea00025f 	b	5aead4 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xbc0>
  5ae154:	ea000199 	b	5ae7c0 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x8ac>
  5ae158:	ea0000d5 	b	5ae4b4 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x5a0>
  5ae15c:	ea000000 	b	5ae164 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x250>
  5ae160:	ea000381 	b	5aef6c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1058>
  5ae164:	e3540000 	cmp	r4, #0	; 0x0
  5ae168:	da000087 	ble	5ae38c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x478>
  5ae16c:	e59f3de0 	ldr	r3, [pc, #3552]	; 5aef54 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1040>
  5ae170:	e28dcfdf 	add	ip, sp, #892	; 0x37c
  5ae174:	e59d2008 	ldr	r2, [sp, #8]
  5ae178:	e28d0e1a 	add	r0, sp, #416	; 0x1a0
  5ae17c:	e3a05000 	mov	r5, #0	; 0x0
  5ae180:	e58dc01c 	str	ip, [sp, #28]
  5ae184:	e58d3018 	str	r3, [sp, #24]
  5ae188:	e1a09006 	mov	r9, r6
  5ae18c:	e59f3d80 	ldr	r3, [pc, #3456]	; 5aef14 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1000>
  5ae190:	e59d1018 	ldr	r1, [sp, #24]
  5ae194:	e08f3003 	add	r3, pc, r3
  5ae198:	e58d3024 	str	r3, [sp, #36]
  5ae19c:	e59f3d74 	ldr	r3, [pc, #3444]	; 5aef18 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1004>
  5ae1a0:	e58d0004 	str	r0, [sp, #4]
  5ae1a4:	e08f3003 	add	r3, pc, r3
  5ae1a8:	e58d3030 	str	r3, [sp, #48]
  5ae1ac:	e59f3d68 	ldr	r3, [pc, #3432]	; 5aef1c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1008>
  5ae1b0:	e792a001 	ldr	sl, [r2, r1]
  5ae1b4:	e08f3003 	add	r3, pc, r3
  5ae1b8:	e58d3040 	str	r3, [sp, #64]
  5ae1bc:	ea000002 	b	5ae1cc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x2b8>
  5ae1c0:	e2855001 	add	r5, r5, #1	; 0x1
  5ae1c4:	e1550004 	cmp	r5, r4
  5ae1c8:	0a00006e 	beq	5ae388 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x474>
  5ae1cc:	e1a0000a 	mov	r0, sl
  5ae1d0:	e1a01005 	mov	r1, r5
  5ae1d4:	ebfac077 	bl	45e3b8 <_ZNK18AchievementManager20getAchievementFromIDEi>
  5ae1d8:	e5903000 	ldr	r3, [r0]
  5ae1dc:	e1a06000 	mov	r6, r0
  5ae1e0:	e3530003 	cmp	r3, #3	; 0x3
  5ae1e4:	1afffff5 	bne	5ae1c0 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x2ac>
  5ae1e8:	e59d0014 	ldr	r0, [sp, #20]
  5ae1ec:	ebffabeb 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5ae1f0:	e3a01000 	mov	r1, #0	; 0x0
  5ae1f4:	e1a08000 	mov	r8, r0
  5ae1f8:	e3a0003c 	mov	r0, #60	; 0x3c
  5ae1fc:	eb0f6297 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ae200:	e1a01008 	mov	r1, r8
  5ae204:	e1a07000 	mov	r7, r0
  5ae208:	eb107226 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5ae20c:	e59d1024 	ldr	r1, [sp, #36]
  5ae210:	e5973000 	ldr	r3, [r7]
  5ae214:	e59d001c 	ldr	r0, [sp, #28]
  5ae218:	e593801c 	ldr	r8, [r3, #28]
  5ae21c:	ebffabc1 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae220:	e5961018 	ldr	r1, [r6, #24]
  5ae224:	e59d000c 	ldr	r0, [sp, #12]
  5ae228:	ebfdd8c6 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ae22c:	e3a03000 	mov	r3, #0	; 0x0
  5ae230:	e5cd31a1 	strb	r3, [sp, #417]
  5ae234:	e5cd31a0 	strb	r3, [sp, #416]
  5ae238:	e1a01000 	mov	r1, r0
  5ae23c:	e59d0004 	ldr	r0, [sp, #4]
  5ae240:	eb11ac19 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ae244:	e59d101c 	ldr	r1, [sp, #28]
  5ae248:	e59d2004 	ldr	r2, [sp, #4]
  5ae24c:	e1a00007 	mov	r0, r7
  5ae250:	e12fff38 	blx	r8
  5ae254:	e59d0004 	ldr	r0, [sp, #4]
  5ae258:	eb11a99a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae25c:	e5ddc37c 	ldrb	ip, [sp, #892]
  5ae260:	e6af307c 	sxtb	r3, ip
  5ae264:	e3730001 	cmn	r3, #1	; 0x1
  5ae268:	0a00044f 	beq	5af3ac <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1498>
  5ae26c:	e5973000 	ldr	r3, [r7]
  5ae270:	e28dbfda 	add	fp, sp, #872	; 0x368
  5ae274:	e59d1030 	ldr	r1, [sp, #48]
  5ae278:	e1a0000b 	mov	r0, fp
  5ae27c:	e28d8f65 	add	r8, sp, #404	; 0x194
  5ae280:	e593301c 	ldr	r3, [r3, #28]
  5ae284:	e58d3000 	str	r3, [sp]
  5ae288:	ebffaba6 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae28c:	e5961014 	ldr	r1, [r6, #20]
  5ae290:	e59d000c 	ldr	r0, [sp, #12]
  5ae294:	ebfdd8ab 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ae298:	e3a02000 	mov	r2, #0	; 0x0
  5ae29c:	e5cd2195 	strb	r2, [sp, #405]
  5ae2a0:	e5cd2194 	strb	r2, [sp, #404]
  5ae2a4:	e1a01000 	mov	r1, r0
  5ae2a8:	e1a00008 	mov	r0, r8
  5ae2ac:	eb11abfe 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ae2b0:	e59d3000 	ldr	r3, [sp]
  5ae2b4:	e1a0100b 	mov	r1, fp
  5ae2b8:	e1a02008 	mov	r2, r8
  5ae2bc:	e1a00007 	mov	r0, r7
  5ae2c0:	e12fff33 	blx	r3
  5ae2c4:	e1a00008 	mov	r0, r8
  5ae2c8:	eb11a97e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae2cc:	e5dd0368 	ldrb	r0, [sp, #872]
  5ae2d0:	e6af3070 	sxtb	r3, r0
  5ae2d4:	e3730001 	cmn	r3, #1	; 0x1
  5ae2d8:	0a00042f 	beq	5af39c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1488>
  5ae2dc:	e5973000 	ldr	r3, [r7]
  5ae2e0:	e28dbfd5 	add	fp, sp, #852	; 0x354
  5ae2e4:	e59d1040 	ldr	r1, [sp, #64]
  5ae2e8:	e1a0000b 	mov	r0, fp
  5ae2ec:	e28d6f62 	add	r6, sp, #392	; 0x188
  5ae2f0:	e593801c 	ldr	r8, [r3, #28]
  5ae2f4:	ebffab8b 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae2f8:	e59d3008 	ldr	r3, [sp, #8]
  5ae2fc:	e1a01005 	mov	r1, r5
  5ae300:	e59d2018 	ldr	r2, [sp, #24]
  5ae304:	e7930002 	ldr	r0, [r3, r2]
  5ae308:	ebfac14a 	bl	45e838 <_ZN18AchievementManager22IsAchievementCompletedEi>
  5ae30c:	e1a0100b 	mov	r1, fp
  5ae310:	e1a02006 	mov	r2, r6
  5ae314:	e3a03001 	mov	r3, #1	; 0x1
  5ae318:	e5cd3188 	strb	r3, [sp, #392]
  5ae31c:	e3a03000 	mov	r3, #0	; 0x0
  5ae320:	e5cd3189 	strb	r3, [sp, #393]
  5ae324:	e5cd018c 	strb	r0, [sp, #396]
  5ae328:	e1a00007 	mov	r0, r7
  5ae32c:	e12fff38 	blx	r8
  5ae330:	e1a00006 	mov	r0, r6
  5ae334:	eb11a963 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae338:	e5ddc354 	ldrb	ip, [sp, #852]
  5ae33c:	e6af307c 	sxtb	r3, ip
  5ae340:	e3730001 	cmn	r3, #1	; 0x1
  5ae344:	0a000410 	beq	5af38c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1478>
  5ae348:	e1a00007 	mov	r0, r7
  5ae34c:	e28d6f5f 	add	r6, sp, #380	; 0x17c
  5ae350:	e3a03005 	mov	r3, #5	; 0x5
  5ae354:	e58d7180 	str	r7, [sp, #384]
  5ae358:	e5cd317c 	strb	r3, [sp, #380]
  5ae35c:	e3a03000 	mov	r3, #0	; 0x0
  5ae360:	e5cd317d 	strb	r3, [sp, #381]
  5ae364:	eb0f6e4b 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5ae368:	e59d002c 	ldr	r0, [sp, #44]
  5ae36c:	e1a01006 	mov	r1, r6
  5ae370:	eb0f437e 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5ae374:	e2855001 	add	r5, r5, #1	; 0x1
  5ae378:	e1a00006 	mov	r0, r6
  5ae37c:	eb11a951 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae380:	e1550004 	cmp	r5, r4
  5ae384:	1affff90 	bne	5ae1cc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x2b8>
  5ae388:	e1a06009 	mov	r6, r9
  5ae38c:	e5963000 	ldr	r3, [r6]
  5ae390:	e28d8d0d 	add	r8, sp, #832	; 0x340
  5ae394:	e59f1b84 	ldr	r1, [pc, #2948]	; 5aef20 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x100c>
  5ae398:	e1a00008 	mov	r0, r8
  5ae39c:	e28d5e17 	add	r5, sp, #368	; 0x170
  5ae3a0:	e08f1001 	add	r1, pc, r1
  5ae3a4:	e593701c 	ldr	r7, [r3, #28]
  5ae3a8:	ebffab5e 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae3ac:	e303116e 	movw	r1, #12654	; 0x316e
  5ae3b0:	e59d000c 	ldr	r0, [sp, #12]
  5ae3b4:	ebfdd863 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ae3b8:	e3a03000 	mov	r3, #0	; 0x0
  5ae3bc:	e5cd3171 	strb	r3, [sp, #369]
  5ae3c0:	e5cd3170 	strb	r3, [sp, #368]
  5ae3c4:	e1a01000 	mov	r1, r0
  5ae3c8:	e1a00005 	mov	r0, r5
  5ae3cc:	eb11abb6 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ae3d0:	e1a01008 	mov	r1, r8
  5ae3d4:	e1a02005 	mov	r2, r5
  5ae3d8:	e1a00006 	mov	r0, r6
  5ae3dc:	e12fff37 	blx	r7
  5ae3e0:	e1a00005 	mov	r0, r5
  5ae3e4:	eb11a937 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae3e8:	e5dd0340 	ldrb	r0, [sp, #832]
  5ae3ec:	e6af3070 	sxtb	r3, r0
  5ae3f0:	e3730001 	cmn	r3, #1	; 0x1
  5ae3f4:	0a000410 	beq	5af43c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1528>
  5ae3f8:	e5963000 	ldr	r3, [r6]
  5ae3fc:	e28d8fcb 	add	r8, sp, #812	; 0x32c
  5ae400:	e59f1b1c 	ldr	r1, [pc, #2844]	; 5aef24 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1010>
  5ae404:	e1a00008 	mov	r0, r8
  5ae408:	e08f1001 	add	r1, pc, r1
  5ae40c:	e593701c 	ldr	r7, [r3, #28]
  5ae410:	ebffab44 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae414:	e59d102c 	ldr	r1, [sp, #44]
  5ae418:	e3a03005 	mov	r3, #5	; 0x5
  5ae41c:	e5cd3164 	strb	r3, [sp, #356]
  5ae420:	e3510000 	cmp	r1, #0	; 0x0
  5ae424:	e3a03000 	mov	r3, #0	; 0x0
  5ae428:	e58d1168 	str	r1, [sp, #360]
  5ae42c:	e5cd3165 	strb	r3, [sp, #357]
  5ae430:	0a000001 	beq	5ae43c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x528>
  5ae434:	e1a00001 	mov	r0, r1
  5ae438:	eb0f6e16 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5ae43c:	e28d5f59 	add	r5, sp, #356	; 0x164
  5ae440:	e1a01008 	mov	r1, r8
  5ae444:	e1a02005 	mov	r2, r5
  5ae448:	e1a00006 	mov	r0, r6
  5ae44c:	e12fff37 	blx	r7
  5ae450:	e1a00005 	mov	r0, r5
  5ae454:	eb11a91b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae458:	e5dd232c 	ldrb	r2, [sp, #812]
  5ae45c:	e6af3072 	sxtb	r3, r2
  5ae460:	e3730001 	cmn	r3, #1	; 0x1
  5ae464:	0a0003f8 	beq	5af44c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1538>
  5ae468:	e1a00006 	mov	r0, r6
  5ae46c:	e28d5f56 	add	r5, sp, #344	; 0x158
  5ae470:	e3a03005 	mov	r3, #5	; 0x5
  5ae474:	e58d615c 	str	r6, [sp, #348]
  5ae478:	e5cd3158 	strb	r3, [sp, #344]
  5ae47c:	e3a03000 	mov	r3, #0	; 0x0
  5ae480:	e5cd3159 	strb	r3, [sp, #345]
  5ae484:	eb0f6e03 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5ae488:	e59d0034 	ldr	r0, [sp, #52]
  5ae48c:	e1a01005 	mov	r1, r5
  5ae490:	eb0f4336 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5ae494:	e1a00005 	mov	r0, r5
  5ae498:	eb11a90a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae49c:	e59d3010 	ldr	r3, [sp, #16]
  5ae4a0:	e59dc014 	ldr	ip, [sp, #20]
  5ae4a4:	e2833001 	add	r3, r3, #1	; 0x1
  5ae4a8:	e58d3010 	str	r3, [sp, #16]
  5ae4ac:	e1a00003 	mov	r0, r3
  5ae4b0:	eaffff0a 	b	5ae0e0 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1cc>
  5ae4b4:	e3540000 	cmp	r4, #0	; 0x0
  5ae4b8:	da000083 	ble	5ae6cc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x7b8>
  5ae4bc:	e59f3a64 	ldr	r3, [pc, #2660]	; 5aef28 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1014>
  5ae4c0:	e28d1fad 	add	r1, sp, #692	; 0x2b4
  5ae4c4:	e59f0a88 	ldr	r0, [pc, #2696]	; 5aef54 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1040>
  5ae4c8:	e28d20f8 	add	r2, sp, #248	; 0xf8
  5ae4cc:	e08f3003 	add	r3, pc, r3
  5ae4d0:	e58d3024 	str	r3, [sp, #36]
  5ae4d4:	e59d3008 	ldr	r3, [sp, #8]
  5ae4d8:	e3a05000 	mov	r5, #0	; 0x0
  5ae4dc:	e58d0018 	str	r0, [sp, #24]
  5ae4e0:	e1a09006 	mov	r9, r6
  5ae4e4:	e58d101c 	str	r1, [sp, #28]
  5ae4e8:	e793a000 	ldr	sl, [r3, r0]
  5ae4ec:	e59f3a38 	ldr	r3, [pc, #2616]	; 5aef2c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1018>
  5ae4f0:	e58d2004 	str	r2, [sp, #4]
  5ae4f4:	e08f3003 	add	r3, pc, r3
  5ae4f8:	e58d3030 	str	r3, [sp, #48]
  5ae4fc:	e59f3a2c 	ldr	r3, [pc, #2604]	; 5aef30 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x101c>
  5ae500:	e08f3003 	add	r3, pc, r3
  5ae504:	e58d3040 	str	r3, [sp, #64]
  5ae508:	ea000002 	b	5ae518 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x604>
  5ae50c:	e2855001 	add	r5, r5, #1	; 0x1
  5ae510:	e1550004 	cmp	r5, r4
  5ae514:	0a00006b 	beq	5ae6c8 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x7b4>
  5ae518:	e1a0000a 	mov	r0, sl
  5ae51c:	e1a01005 	mov	r1, r5
  5ae520:	ebfabfa4 	bl	45e3b8 <_ZNK18AchievementManager20getAchievementFromIDEi>
  5ae524:	e5903000 	ldr	r3, [r0]
  5ae528:	e1a06000 	mov	r6, r0
  5ae52c:	e3530002 	cmp	r3, #2	; 0x2
  5ae530:	1afffff5 	bne	5ae50c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x5f8>
  5ae534:	e59d0014 	ldr	r0, [sp, #20]
  5ae538:	ebffab18 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5ae53c:	e3a01000 	mov	r1, #0	; 0x0
  5ae540:	e1a08000 	mov	r8, r0
  5ae544:	e3a0003c 	mov	r0, #60	; 0x3c
  5ae548:	eb0f61c4 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ae54c:	e1a01008 	mov	r1, r8
  5ae550:	e1a07000 	mov	r7, r0
  5ae554:	eb107153 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5ae558:	e59d1024 	ldr	r1, [sp, #36]
  5ae55c:	e5973000 	ldr	r3, [r7]
  5ae560:	e59d001c 	ldr	r0, [sp, #28]
  5ae564:	e593801c 	ldr	r8, [r3, #28]
  5ae568:	ebffaaee 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae56c:	e5961018 	ldr	r1, [r6, #24]
  5ae570:	e59d000c 	ldr	r0, [sp, #12]
  5ae574:	ebfdd7f3 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ae578:	e3a03000 	mov	r3, #0	; 0x0
  5ae57c:	e5cd30f9 	strb	r3, [sp, #249]
  5ae580:	e5cd30f8 	strb	r3, [sp, #248]
  5ae584:	e1a01000 	mov	r1, r0
  5ae588:	e59d0004 	ldr	r0, [sp, #4]
  5ae58c:	eb11ab46 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ae590:	e59d101c 	ldr	r1, [sp, #28]
  5ae594:	e59d2004 	ldr	r2, [sp, #4]
  5ae598:	e1a00007 	mov	r0, r7
  5ae59c:	e12fff38 	blx	r8
  5ae5a0:	e59d0004 	ldr	r0, [sp, #4]
  5ae5a4:	eb11a8c7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae5a8:	e5dd32b4 	ldrb	r3, [sp, #692]
  5ae5ac:	e35300ff 	cmp	r3, #255	; 0xff
  5ae5b0:	0a000371 	beq	5af37c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1468>
  5ae5b4:	e5973000 	ldr	r3, [r7]
  5ae5b8:	e28dbe2a 	add	fp, sp, #672	; 0x2a0
  5ae5bc:	e59d1030 	ldr	r1, [sp, #48]
  5ae5c0:	e1a0000b 	mov	r0, fp
  5ae5c4:	e28d80ec 	add	r8, sp, #236	; 0xec
  5ae5c8:	e593301c 	ldr	r3, [r3, #28]
  5ae5cc:	e58d3000 	str	r3, [sp]
  5ae5d0:	ebffaad4 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae5d4:	e5961014 	ldr	r1, [r6, #20]
  5ae5d8:	e59d000c 	ldr	r0, [sp, #12]
  5ae5dc:	ebfdd7d9 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ae5e0:	e3a02000 	mov	r2, #0	; 0x0
  5ae5e4:	e5cd20ed 	strb	r2, [sp, #237]
  5ae5e8:	e5cd20ec 	strb	r2, [sp, #236]
  5ae5ec:	e1a01000 	mov	r1, r0
  5ae5f0:	e1a00008 	mov	r0, r8
  5ae5f4:	eb11ab2c 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ae5f8:	e59d3000 	ldr	r3, [sp]
  5ae5fc:	e1a0100b 	mov	r1, fp
  5ae600:	e1a02008 	mov	r2, r8
  5ae604:	e1a00007 	mov	r0, r7
  5ae608:	e12fff33 	blx	r3
  5ae60c:	e1a00008 	mov	r0, r8
  5ae610:	eb11a8ac 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae614:	e5dd32a0 	ldrb	r3, [sp, #672]
  5ae618:	e35300ff 	cmp	r3, #255	; 0xff
  5ae61c:	0a000352 	beq	5af36c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1458>
  5ae620:	e5973000 	ldr	r3, [r7]
  5ae624:	e28dbfa3 	add	fp, sp, #652	; 0x28c
  5ae628:	e59d1040 	ldr	r1, [sp, #64]
  5ae62c:	e1a0000b 	mov	r0, fp
  5ae630:	e28d60e0 	add	r6, sp, #224	; 0xe0
  5ae634:	e593801c 	ldr	r8, [r3, #28]
  5ae638:	ebffaaba 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae63c:	e59dc018 	ldr	ip, [sp, #24]
  5ae640:	e1a01005 	mov	r1, r5
  5ae644:	e59d2008 	ldr	r2, [sp, #8]
  5ae648:	e792000c 	ldr	r0, [r2, ip]
  5ae64c:	ebfac079 	bl	45e838 <_ZN18AchievementManager22IsAchievementCompletedEi>
  5ae650:	e1a0100b 	mov	r1, fp
  5ae654:	e1a02006 	mov	r2, r6
  5ae658:	e3a03001 	mov	r3, #1	; 0x1
  5ae65c:	e5cd30e0 	strb	r3, [sp, #224]
  5ae660:	e3a03000 	mov	r3, #0	; 0x0
  5ae664:	e5cd30e1 	strb	r3, [sp, #225]
  5ae668:	e5cd00e4 	strb	r0, [sp, #228]
  5ae66c:	e1a00007 	mov	r0, r7
  5ae670:	e12fff38 	blx	r8
  5ae674:	e1a00006 	mov	r0, r6
  5ae678:	eb11a892 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae67c:	e5dd328c 	ldrb	r3, [sp, #652]
  5ae680:	e35300ff 	cmp	r3, #255	; 0xff
  5ae684:	0a000334 	beq	5af35c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1448>
  5ae688:	e1a00007 	mov	r0, r7
  5ae68c:	e28d60d4 	add	r6, sp, #212	; 0xd4
  5ae690:	e3a03005 	mov	r3, #5	; 0x5
  5ae694:	e58d70d8 	str	r7, [sp, #216]
  5ae698:	e5cd30d4 	strb	r3, [sp, #212]
  5ae69c:	e3a03000 	mov	r3, #0	; 0x0
  5ae6a0:	e5cd30d5 	strb	r3, [sp, #213]
  5ae6a4:	eb0f6d7b 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5ae6a8:	e59d0028 	ldr	r0, [sp, #40]
  5ae6ac:	e1a01006 	mov	r1, r6
  5ae6b0:	eb0f42ae 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5ae6b4:	e2855001 	add	r5, r5, #1	; 0x1
  5ae6b8:	e1a00006 	mov	r0, r6
  5ae6bc:	eb11a881 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae6c0:	e1550004 	cmp	r5, r4
  5ae6c4:	1affff93 	bne	5ae518 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x604>
  5ae6c8:	e1a06009 	mov	r6, r9
  5ae6cc:	e5963000 	ldr	r3, [r6]
  5ae6d0:	e28d8f9e 	add	r8, sp, #632	; 0x278
  5ae6d4:	e59f1858 	ldr	r1, [pc, #2136]	; 5aef34 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1020>
  5ae6d8:	e1a00008 	mov	r0, r8
  5ae6dc:	e28d50c8 	add	r5, sp, #200	; 0xc8
  5ae6e0:	e08f1001 	add	r1, pc, r1
  5ae6e4:	e593701c 	ldr	r7, [r3, #28]
  5ae6e8:	ebffaa8e 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae6ec:	e3031167 	movw	r1, #12647	; 0x3167
  5ae6f0:	e59d000c 	ldr	r0, [sp, #12]
  5ae6f4:	ebfdd793 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ae6f8:	e3a03000 	mov	r3, #0	; 0x0
  5ae6fc:	e5cd30c9 	strb	r3, [sp, #201]
  5ae700:	e5cd30c8 	strb	r3, [sp, #200]
  5ae704:	e1a01000 	mov	r1, r0
  5ae708:	e1a00005 	mov	r0, r5
  5ae70c:	eb11aae6 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ae710:	e1a01008 	mov	r1, r8
  5ae714:	e1a02005 	mov	r2, r5
  5ae718:	e1a00006 	mov	r0, r6
  5ae71c:	e12fff37 	blx	r7
  5ae720:	e1a00005 	mov	r0, r5
  5ae724:	eb11a867 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae728:	e5dd3278 	ldrb	r3, [sp, #632]
  5ae72c:	e35300ff 	cmp	r3, #255	; 0xff
  5ae730:	0a00033d 	beq	5af42c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1518>
  5ae734:	e5963000 	ldr	r3, [r6]
  5ae738:	e28d8f99 	add	r8, sp, #612	; 0x264
  5ae73c:	e59f17f4 	ldr	r1, [pc, #2036]	; 5aef38 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1024>
  5ae740:	e1a00008 	mov	r0, r8
  5ae744:	e08f1001 	add	r1, pc, r1
  5ae748:	e593701c 	ldr	r7, [r3, #28]
  5ae74c:	ebffaa75 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae750:	e59d3028 	ldr	r3, [sp, #40]
  5ae754:	e3530000 	cmp	r3, #0	; 0x0
  5ae758:	e58d30c0 	str	r3, [sp, #192]
  5ae75c:	e3a03005 	mov	r3, #5	; 0x5
  5ae760:	e5cd30bc 	strb	r3, [sp, #188]
  5ae764:	e3a03000 	mov	r3, #0	; 0x0
  5ae768:	e5cd30bd 	strb	r3, [sp, #189]
  5ae76c:	0a000001 	beq	5ae778 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x864>
  5ae770:	e59d0028 	ldr	r0, [sp, #40]
  5ae774:	eb0f6d47 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5ae778:	e28d50bc 	add	r5, sp, #188	; 0xbc
  5ae77c:	e1a01008 	mov	r1, r8
  5ae780:	e1a02005 	mov	r2, r5
  5ae784:	e1a00006 	mov	r0, r6
  5ae788:	e12fff37 	blx	r7
  5ae78c:	e1a00005 	mov	r0, r5
  5ae790:	eb11a84c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae794:	e5dd3264 	ldrb	r3, [sp, #612]
  5ae798:	e35300ff 	cmp	r3, #255	; 0xff
  5ae79c:	0a000306 	beq	5af3bc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x14a8>
  5ae7a0:	e3a03005 	mov	r3, #5	; 0x5
  5ae7a4:	e1a00006 	mov	r0, r6
  5ae7a8:	e5cd30b0 	strb	r3, [sp, #176]
  5ae7ac:	e28d50b0 	add	r5, sp, #176	; 0xb0
  5ae7b0:	e3a03000 	mov	r3, #0	; 0x0
  5ae7b4:	e58d60b4 	str	r6, [sp, #180]
  5ae7b8:	e5cd30b1 	strb	r3, [sp, #177]
  5ae7bc:	eaffff30 	b	5ae484 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x570>
  5ae7c0:	e3540000 	cmp	r4, #0	; 0x0
  5ae7c4:	da000083 	ble	5ae9d8 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xac4>
  5ae7c8:	e28d3f7d 	add	r3, sp, #500	; 0x1f4
  5ae7cc:	e58d3004 	str	r3, [sp, #4]
  5ae7d0:	e59f3764 	ldr	r3, [pc, #1892]	; 5aef3c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1028>
  5ae7d4:	e28d2e3e 	add	r2, sp, #992	; 0x3e0
  5ae7d8:	e59f1774 	ldr	r1, [pc, #1908]	; 5aef54 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1040>
  5ae7dc:	e3a05000 	mov	r5, #0	; 0x0
  5ae7e0:	e59dc008 	ldr	ip, [sp, #8]
  5ae7e4:	e08f3003 	add	r3, pc, r3
  5ae7e8:	e58d3024 	str	r3, [sp, #36]
  5ae7ec:	e1a09006 	mov	r9, r6
  5ae7f0:	e59f3748 	ldr	r3, [pc, #1864]	; 5aef40 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x102c>
  5ae7f4:	e58d1018 	str	r1, [sp, #24]
  5ae7f8:	e08f3003 	add	r3, pc, r3
  5ae7fc:	e58d201c 	str	r2, [sp, #28]
  5ae800:	e79ca001 	ldr	sl, [ip, r1]
  5ae804:	e58d3030 	str	r3, [sp, #48]
  5ae808:	ea000002 	b	5ae818 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x904>
  5ae80c:	e2855001 	add	r5, r5, #1	; 0x1
  5ae810:	e1550004 	cmp	r5, r4
  5ae814:	0a00006e 	beq	5ae9d4 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xac0>
  5ae818:	e1a0000a 	mov	r0, sl
  5ae81c:	e1a01005 	mov	r1, r5
  5ae820:	ebfabee4 	bl	45e3b8 <_ZNK18AchievementManager20getAchievementFromIDEi>
  5ae824:	e5903000 	ldr	r3, [r0]
  5ae828:	e1a06000 	mov	r6, r0
  5ae82c:	e3530001 	cmp	r3, #1	; 0x1
  5ae830:	1afffff5 	bne	5ae80c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x8f8>
  5ae834:	e59d0014 	ldr	r0, [sp, #20]
  5ae838:	ebffaa58 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5ae83c:	e3a01000 	mov	r1, #0	; 0x0
  5ae840:	e1a08000 	mov	r8, r0
  5ae844:	e3a0003c 	mov	r0, #60	; 0x3c
  5ae848:	eb0f6104 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ae84c:	e1a01008 	mov	r1, r8
  5ae850:	e1a07000 	mov	r7, r0
  5ae854:	eb107093 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5ae858:	e59d1054 	ldr	r1, [sp, #84]
  5ae85c:	e5973000 	ldr	r3, [r7]
  5ae860:	e59d001c 	ldr	r0, [sp, #28]
  5ae864:	e593801c 	ldr	r8, [r3, #28]
  5ae868:	ebffaa2e 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae86c:	e5961018 	ldr	r1, [r6, #24]
  5ae870:	e59d000c 	ldr	r0, [sp, #12]
  5ae874:	ebfdd733 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ae878:	e3a03000 	mov	r3, #0	; 0x0
  5ae87c:	e5cd31f5 	strb	r3, [sp, #501]
  5ae880:	e5cd31f4 	strb	r3, [sp, #500]
  5ae884:	e1a01000 	mov	r1, r0
  5ae888:	e59d0004 	ldr	r0, [sp, #4]
  5ae88c:	eb11aa86 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ae890:	e59d101c 	ldr	r1, [sp, #28]
  5ae894:	e59d2004 	ldr	r2, [sp, #4]
  5ae898:	e1a00007 	mov	r0, r7
  5ae89c:	e12fff38 	blx	r8
  5ae8a0:	e59d0004 	ldr	r0, [sp, #4]
  5ae8a4:	eb11a807 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae8a8:	e5dd03e0 	ldrb	r0, [sp, #992]
  5ae8ac:	e6af3070 	sxtb	r3, r0
  5ae8b0:	e3730001 	cmn	r3, #1	; 0x1
  5ae8b4:	0a0002a4 	beq	5af34c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1438>
  5ae8b8:	e5973000 	ldr	r3, [r7]
  5ae8bc:	e28dbff3 	add	fp, sp, #972	; 0x3cc
  5ae8c0:	e59d1024 	ldr	r1, [sp, #36]
  5ae8c4:	e1a0000b 	mov	r0, fp
  5ae8c8:	e28d8f7a 	add	r8, sp, #488	; 0x1e8
  5ae8cc:	e593301c 	ldr	r3, [r3, #28]
  5ae8d0:	e58d3000 	str	r3, [sp]
  5ae8d4:	ebffaa13 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae8d8:	e5961014 	ldr	r1, [r6, #20]
  5ae8dc:	e59d000c 	ldr	r0, [sp, #12]
  5ae8e0:	ebfdd718 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ae8e4:	e3a02000 	mov	r2, #0	; 0x0
  5ae8e8:	e5cd21e9 	strb	r2, [sp, #489]
  5ae8ec:	e5cd21e8 	strb	r2, [sp, #488]
  5ae8f0:	e1a01000 	mov	r1, r0
  5ae8f4:	e1a00008 	mov	r0, r8
  5ae8f8:	eb11aa6b 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ae8fc:	e1a0100b 	mov	r1, fp
  5ae900:	e59d3000 	ldr	r3, [sp]
  5ae904:	e1a02008 	mov	r2, r8
  5ae908:	e1a00007 	mov	r0, r7
  5ae90c:	e12fff33 	blx	r3
  5ae910:	e1a00008 	mov	r0, r8
  5ae914:	eb11a7eb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae918:	e5dd13cc 	ldrb	r1, [sp, #972]
  5ae91c:	e6af3071 	sxtb	r3, r1
  5ae920:	e3730001 	cmn	r3, #1	; 0x1
  5ae924:	0a000284 	beq	5af33c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1428>
  5ae928:	e5973000 	ldr	r3, [r7]
  5ae92c:	e28dbfee 	add	fp, sp, #952	; 0x3b8
  5ae930:	e59d1030 	ldr	r1, [sp, #48]
  5ae934:	e1a0000b 	mov	r0, fp
  5ae938:	e28d6f77 	add	r6, sp, #476	; 0x1dc
  5ae93c:	e593801c 	ldr	r8, [r3, #28]
  5ae940:	ebffa9f8 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae944:	e59d3008 	ldr	r3, [sp, #8]
  5ae948:	e1a01005 	mov	r1, r5
  5ae94c:	e59d2018 	ldr	r2, [sp, #24]
  5ae950:	e7930002 	ldr	r0, [r3, r2]
  5ae954:	ebfabfb7 	bl	45e838 <_ZN18AchievementManager22IsAchievementCompletedEi>
  5ae958:	e1a0100b 	mov	r1, fp
  5ae95c:	e1a02006 	mov	r2, r6
  5ae960:	e3a03001 	mov	r3, #1	; 0x1
  5ae964:	e5cd31dc 	strb	r3, [sp, #476]
  5ae968:	e3a03000 	mov	r3, #0	; 0x0
  5ae96c:	e5cd31dd 	strb	r3, [sp, #477]
  5ae970:	e5cd01e0 	strb	r0, [sp, #480]
  5ae974:	e1a00007 	mov	r0, r7
  5ae978:	e12fff38 	blx	r8
  5ae97c:	e1a00006 	mov	r0, r6
  5ae980:	eb11a7d0 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae984:	e5ddc3b8 	ldrb	ip, [sp, #952]
  5ae988:	e6af307c 	sxtb	r3, ip
  5ae98c:	e3730001 	cmn	r3, #1	; 0x1
  5ae990:	0a000265 	beq	5af32c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1418>
  5ae994:	e1a00007 	mov	r0, r7
  5ae998:	e28d6e1d 	add	r6, sp, #464	; 0x1d0
  5ae99c:	e3a03005 	mov	r3, #5	; 0x5
  5ae9a0:	e58d71d4 	str	r7, [sp, #468]
  5ae9a4:	e5cd31d0 	strb	r3, [sp, #464]
  5ae9a8:	e3a03000 	mov	r3, #0	; 0x0
  5ae9ac:	e5cd31d1 	strb	r3, [sp, #465]
  5ae9b0:	eb0f6cb8 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5ae9b4:	e59d003c 	ldr	r0, [sp, #60]
  5ae9b8:	e1a01006 	mov	r1, r6
  5ae9bc:	eb0f41eb 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5ae9c0:	e2855001 	add	r5, r5, #1	; 0x1
  5ae9c4:	e1a00006 	mov	r0, r6
  5ae9c8:	eb11a7be 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ae9cc:	e1550004 	cmp	r5, r4
  5ae9d0:	1affff90 	bne	5ae818 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x904>
  5ae9d4:	e1a06009 	mov	r6, r9
  5ae9d8:	e5963000 	ldr	r3, [r6]
  5ae9dc:	e28d8fe9 	add	r8, sp, #932	; 0x3a4
  5ae9e0:	e59f155c 	ldr	r1, [pc, #1372]	; 5aef44 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1030>
  5ae9e4:	e1a00008 	mov	r0, r8
  5ae9e8:	e28d5f71 	add	r5, sp, #452	; 0x1c4
  5ae9ec:	e08f1001 	add	r1, pc, r1
  5ae9f0:	e593701c 	ldr	r7, [r3, #28]
  5ae9f4:	ebffa9cb 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ae9f8:	e3031160 	movw	r1, #12640	; 0x3160
  5ae9fc:	e59d000c 	ldr	r0, [sp, #12]
  5aea00:	ebfdd6d0 	bl	524548 <_ZNK13StringManager9getStringEi>
  5aea04:	e3a03000 	mov	r3, #0	; 0x0
  5aea08:	e5cd31c5 	strb	r3, [sp, #453]
  5aea0c:	e5cd31c4 	strb	r3, [sp, #452]
  5aea10:	e1a01000 	mov	r1, r0
  5aea14:	e1a00005 	mov	r0, r5
  5aea18:	eb11aa23 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5aea1c:	e1a01008 	mov	r1, r8
  5aea20:	e1a02005 	mov	r2, r5
  5aea24:	e1a00006 	mov	r0, r6
  5aea28:	e12fff37 	blx	r7
  5aea2c:	e1a00005 	mov	r0, r5
  5aea30:	eb11a7a4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aea34:	e5dd03a4 	ldrb	r0, [sp, #932]
  5aea38:	e6af3070 	sxtb	r3, r0
  5aea3c:	e3730001 	cmn	r3, #1	; 0x1
  5aea40:	0a000271 	beq	5af40c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x14f8>
  5aea44:	e5963000 	ldr	r3, [r6]
  5aea48:	e28d8e39 	add	r8, sp, #912	; 0x390
  5aea4c:	e59f14f4 	ldr	r1, [pc, #1268]	; 5aef48 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1034>
  5aea50:	e1a00008 	mov	r0, r8
  5aea54:	e08f1001 	add	r1, pc, r1
  5aea58:	e593701c 	ldr	r7, [r3, #28]
  5aea5c:	ebffa9b1 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5aea60:	e59d103c 	ldr	r1, [sp, #60]
  5aea64:	e3a03005 	mov	r3, #5	; 0x5
  5aea68:	e5cd31b8 	strb	r3, [sp, #440]
  5aea6c:	e3510000 	cmp	r1, #0	; 0x0
  5aea70:	e3a03000 	mov	r3, #0	; 0x0
  5aea74:	e58d11bc 	str	r1, [sp, #444]
  5aea78:	e5cd31b9 	strb	r3, [sp, #441]
  5aea7c:	0a000001 	beq	5aea88 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xb74>
  5aea80:	e1a00001 	mov	r0, r1
  5aea84:	eb0f6c83 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5aea88:	e28d5f6e 	add	r5, sp, #440	; 0x1b8
  5aea8c:	e1a01008 	mov	r1, r8
  5aea90:	e1a02005 	mov	r2, r5
  5aea94:	e1a00006 	mov	r0, r6
  5aea98:	e12fff37 	blx	r7
  5aea9c:	e1a00005 	mov	r0, r5
  5aeaa0:	eb11a788 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aeaa4:	e5dd2390 	ldrb	r2, [sp, #912]
  5aeaa8:	e6af3072 	sxtb	r3, r2
  5aeaac:	e3730001 	cmn	r3, #1	; 0x1
  5aeab0:	0a000259 	beq	5af41c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1508>
  5aeab4:	e3a03005 	mov	r3, #5	; 0x5
  5aeab8:	e1a00006 	mov	r0, r6
  5aeabc:	e5cd31ac 	strb	r3, [sp, #428]
  5aeac0:	e28d5f6b 	add	r5, sp, #428	; 0x1ac
  5aeac4:	e3a03000 	mov	r3, #0	; 0x0
  5aeac8:	e58d61b0 	str	r6, [sp, #432]
  5aeacc:	e5cd31ad 	strb	r3, [sp, #429]
  5aead0:	eafffe6b 	b	5ae484 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x570>
  5aead4:	e3540000 	cmp	r4, #0	; 0x0
  5aead8:	da0000be 	ble	5aedd8 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xec4>
  5aeadc:	e59fc470 	ldr	ip, [pc, #1136]	; 5aef54 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1040>
  5aeae0:	e28d0f8a 	add	r0, sp, #552	; 0x228
  5aeae4:	e59d2008 	ldr	r2, [sp, #8]
  5aeae8:	e2801001 	add	r1, r0, #1	; 0x1
  5aeaec:	e58d0004 	str	r0, [sp, #4]
  5aeaf0:	e3a05000 	mov	r5, #0	; 0x0
  5aeaf4:	e58dc018 	str	ip, [sp, #24]
  5aeaf8:	e58d101c 	str	r1, [sp, #28]
  5aeafc:	e792b00c 	ldr	fp, [r2, ip]
  5aeb00:	e58d6024 	str	r6, [sp, #36]
  5aeb04:	ea000002 	b	5aeb14 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xc00>
  5aeb08:	e2855001 	add	r5, r5, #1	; 0x1
  5aeb0c:	e1550004 	cmp	r5, r4
  5aeb10:	0a0000af 	beq	5aedd4 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xec0>
  5aeb14:	e1a0000b 	mov	r0, fp
  5aeb18:	e1a01005 	mov	r1, r5
  5aeb1c:	ebfabe25 	bl	45e3b8 <_ZNK18AchievementManager20getAchievementFromIDEi>
  5aeb20:	e5903000 	ldr	r3, [r0]
  5aeb24:	e1a07000 	mov	r7, r0
  5aeb28:	e3530000 	cmp	r3, #0	; 0x0
  5aeb2c:	1afffff5 	bne	5aeb08 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xbf4>
  5aeb30:	e59d3014 	ldr	r3, [sp, #20]
  5aeb34:	e593600c 	ldr	r6, [r3, #12]
  5aeb38:	e5968068 	ldr	r8, [r6, #104]
  5aeb3c:	e3580000 	cmp	r8, #0	; 0x0
  5aeb40:	0a00000c 	beq	5aeb78 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xc64>
  5aeb44:	e5960064 	ldr	r0, [r6, #100]
  5aeb48:	e5d03004 	ldrb	r3, [r0, #4]
  5aeb4c:	e3530000 	cmp	r3, #0	; 0x0
  5aeb50:	1a000008 	bne	5aeb78 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xc64>
  5aeb54:	e5901000 	ldr	r1, [r0]
  5aeb58:	e2411001 	sub	r1, r1, #1	; 0x1
  5aeb5c:	e5801000 	str	r1, [r0]
  5aeb60:	e3510000 	cmp	r1, #0	; 0x0
  5aeb64:	0a0001d6 	beq	5af2c4 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x13b0>
  5aeb68:	e3a03000 	mov	r3, #0	; 0x0
  5aeb6c:	e5863068 	str	r3, [r6, #104]
  5aeb70:	e1a08003 	mov	r8, r3
  5aeb74:	e5863064 	str	r3, [r6, #100]
  5aeb78:	e3a01000 	mov	r1, #0	; 0x0
  5aeb7c:	e3a0003c 	mov	r0, #60	; 0x3c
  5aeb80:	eb0f6036 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5aeb84:	e1a01008 	mov	r1, r8
  5aeb88:	e28dae25 	add	sl, sp, #592	; 0x250
  5aeb8c:	e28d80a4 	add	r8, sp, #164	; 0xa4
  5aeb90:	e1a06000 	mov	r6, r0
  5aeb94:	eb106fc3 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5aeb98:	e1a0000a 	mov	r0, sl
  5aeb9c:	e3a01009 	mov	r1, #9	; 0x9
  5aeba0:	e5963000 	ldr	r3, [r6]
  5aeba4:	e593901c 	ldr	r9, [r3, #28]
  5aeba8:	e3a03001 	mov	r3, #1	; 0x1
  5aebac:	e5cd3250 	strb	r3, [sp, #592]
  5aebb0:	e3a03000 	mov	r3, #0	; 0x0
  5aebb4:	e5cd3251 	strb	r3, [sp, #593]
  5aebb8:	eb0f609a 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5aebbc:	e5dd3250 	ldrb	r3, [sp, #592]
  5aebc0:	e3a0100a 	mov	r1, #10	; 0xa
  5aebc4:	e59d2044 	ldr	r2, [sp, #68]
  5aebc8:	e35300ff 	cmp	r3, #255	; 0xff
  5aebcc:	128a0001 	addne	r0, sl, #1	; 0x1
  5aebd0:	059d025c 	ldreq	r0, [sp, #604]
  5aebd4:	eb0f6df5 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5aebd8:	e59d3260 	ldr	r3, [sp, #608]
  5aebdc:	e3e02000 	mvn	r2, #0	; 0x0
  5aebe0:	e59d000c 	ldr	r0, [sp, #12]
  5aebe4:	e7d73012 	bfi	r3, r2, #0, #24
  5aebe8:	e58d3260 	str	r3, [sp, #608]
  5aebec:	e1a03c23 	lsr	r3, r3, #24
  5aebf0:	e7c0301f 	bfc	r3, #0, #1
  5aebf4:	e5cd3263 	strb	r3, [sp, #611]
  5aebf8:	e5971018 	ldr	r1, [r7, #24]
  5aebfc:	ebfdd651 	bl	524548 <_ZNK13StringManager9getStringEi>
  5aec00:	e3a03000 	mov	r3, #0	; 0x0
  5aec04:	e5cd30a5 	strb	r3, [sp, #165]
  5aec08:	e5cd30a4 	strb	r3, [sp, #164]
  5aec0c:	e1a01000 	mov	r1, r0
  5aec10:	e1a00008 	mov	r0, r8
  5aec14:	eb11a9a4 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5aec18:	e1a0100a 	mov	r1, sl
  5aec1c:	e1a02008 	mov	r2, r8
  5aec20:	e1a00006 	mov	r0, r6
  5aec24:	e12fff39 	blx	r9
  5aec28:	e1a00008 	mov	r0, r8
  5aec2c:	eb11a725 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aec30:	e5dd3250 	ldrb	r3, [sp, #592]
  5aec34:	e35300ff 	cmp	r3, #255	; 0xff
  5aec38:	0a0001ab 	beq	5af2ec <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x13d8>
  5aec3c:	e5963000 	ldr	r3, [r6]
  5aec40:	e28daf8f 	add	sl, sp, #572	; 0x23c
  5aec44:	e1a0000a 	mov	r0, sl
  5aec48:	e3a0100d 	mov	r1, #13	; 0xd
  5aec4c:	e28d8098 	add	r8, sp, #152	; 0x98
  5aec50:	e593901c 	ldr	r9, [r3, #28]
  5aec54:	e3a03001 	mov	r3, #1	; 0x1
  5aec58:	e5cd323c 	strb	r3, [sp, #572]
  5aec5c:	e3a03000 	mov	r3, #0	; 0x0
  5aec60:	e5cd323d 	strb	r3, [sp, #573]
  5aec64:	eb0f606f 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5aec68:	e5dd323c 	ldrb	r3, [sp, #572]
  5aec6c:	e3a0100e 	mov	r1, #14	; 0xe
  5aec70:	e59d2048 	ldr	r2, [sp, #72]
  5aec74:	e35300ff 	cmp	r3, #255	; 0xff
  5aec78:	128a0001 	addne	r0, sl, #1	; 0x1
  5aec7c:	059d0248 	ldreq	r0, [sp, #584]
  5aec80:	eb0f6dca 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5aec84:	e59d324c 	ldr	r3, [sp, #588]
  5aec88:	e3e02000 	mvn	r2, #0	; 0x0
  5aec8c:	e59d000c 	ldr	r0, [sp, #12]
  5aec90:	e7d73012 	bfi	r3, r2, #0, #24
  5aec94:	e58d324c 	str	r3, [sp, #588]
  5aec98:	e1a03c23 	lsr	r3, r3, #24
  5aec9c:	e7c0301f 	bfc	r3, #0, #1
  5aeca0:	e5cd324f 	strb	r3, [sp, #591]
  5aeca4:	e5971014 	ldr	r1, [r7, #20]
  5aeca8:	ebfdd626 	bl	524548 <_ZNK13StringManager9getStringEi>
  5aecac:	e3a03000 	mov	r3, #0	; 0x0
  5aecb0:	e5cd3099 	strb	r3, [sp, #153]
  5aecb4:	e5cd3098 	strb	r3, [sp, #152]
  5aecb8:	e1a01000 	mov	r1, r0
  5aecbc:	e1a00008 	mov	r0, r8
  5aecc0:	eb11a979 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5aecc4:	e1a0100a 	mov	r1, sl
  5aecc8:	e1a02008 	mov	r2, r8
  5aeccc:	e1a00006 	mov	r0, r6
  5aecd0:	e12fff39 	blx	r9
  5aecd4:	e1a00008 	mov	r0, r8
  5aecd8:	eb11a6fa 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aecdc:	e5dd323c 	ldrb	r3, [sp, #572]
  5aece0:	e35300ff 	cmp	r3, #255	; 0xff
  5aece4:	0a00017c 	beq	5af2dc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x13c8>
  5aece8:	e5963000 	ldr	r3, [r6]
  5aecec:	e3a0100d 	mov	r1, #13	; 0xd
  5aecf0:	e59d0004 	ldr	r0, [sp, #4]
  5aecf4:	e28d708c 	add	r7, sp, #140	; 0x8c
  5aecf8:	e593801c 	ldr	r8, [r3, #28]
  5aecfc:	e3a03001 	mov	r3, #1	; 0x1
  5aed00:	e5cd3228 	strb	r3, [sp, #552]
  5aed04:	e3a03000 	mov	r3, #0	; 0x0
  5aed08:	e5cd3229 	strb	r3, [sp, #553]
  5aed0c:	eb0f6045 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5aed10:	e5dd3228 	ldrb	r3, [sp, #552]
  5aed14:	e3a0100e 	mov	r1, #14	; 0xe
  5aed18:	e59d204c 	ldr	r2, [sp, #76]
  5aed1c:	e35300ff 	cmp	r3, #255	; 0xff
  5aed20:	159d001c 	ldrne	r0, [sp, #28]
  5aed24:	059d0234 	ldreq	r0, [sp, #564]
  5aed28:	eb0f6da0 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5aed2c:	e59d3238 	ldr	r3, [sp, #568]
  5aed30:	e3e02000 	mvn	r2, #0	; 0x0
  5aed34:	e59dc018 	ldr	ip, [sp, #24]
  5aed38:	e7d73012 	bfi	r3, r2, #0, #24
  5aed3c:	e59d2008 	ldr	r2, [sp, #8]
  5aed40:	e58d3238 	str	r3, [sp, #568]
  5aed44:	e1a01005 	mov	r1, r5
  5aed48:	e1a03c23 	lsr	r3, r3, #24
  5aed4c:	e792000c 	ldr	r0, [r2, ip]
  5aed50:	e7c0301f 	bfc	r3, #0, #1
  5aed54:	e5cd323b 	strb	r3, [sp, #571]
  5aed58:	ebfabeb6 	bl	45e838 <_ZN18AchievementManager22IsAchievementCompletedEi>
  5aed5c:	e59d1004 	ldr	r1, [sp, #4]
  5aed60:	e1a02007 	mov	r2, r7
  5aed64:	e3a03001 	mov	r3, #1	; 0x1
  5aed68:	e5cd308c 	strb	r3, [sp, #140]
  5aed6c:	e3a03000 	mov	r3, #0	; 0x0
  5aed70:	e5cd308d 	strb	r3, [sp, #141]
  5aed74:	e5cd0090 	strb	r0, [sp, #144]
  5aed78:	e1a00006 	mov	r0, r6
  5aed7c:	e12fff38 	blx	r8
  5aed80:	e1a00007 	mov	r0, r7
  5aed84:	eb11a6cf 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aed88:	e5dd3228 	ldrb	r3, [sp, #552]
  5aed8c:	e35300ff 	cmp	r3, #255	; 0xff
  5aed90:	0a00014d 	beq	5af2cc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x13b8>
  5aed94:	e1a00006 	mov	r0, r6
  5aed98:	e28d7080 	add	r7, sp, #128	; 0x80
  5aed9c:	e3a03005 	mov	r3, #5	; 0x5
  5aeda0:	e58d6084 	str	r6, [sp, #132]
  5aeda4:	e5cd3080 	strb	r3, [sp, #128]
  5aeda8:	e3a03000 	mov	r3, #0	; 0x0
  5aedac:	e5cd3081 	strb	r3, [sp, #129]
  5aedb0:	eb0f6bb8 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5aedb4:	e59d0020 	ldr	r0, [sp, #32]
  5aedb8:	e1a01007 	mov	r1, r7
  5aedbc:	eb0f40eb 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5aedc0:	e2855001 	add	r5, r5, #1	; 0x1
  5aedc4:	e1a00007 	mov	r0, r7
  5aedc8:	eb11a6be 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aedcc:	e1550004 	cmp	r5, r4
  5aedd0:	1affff4f 	bne	5aeb14 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xc00>
  5aedd4:	e59d6024 	ldr	r6, [sp, #36]
  5aedd8:	e5963000 	ldr	r3, [r6]
  5aeddc:	e28d8f85 	add	r8, sp, #532	; 0x214
  5aede0:	e59f1164 	ldr	r1, [pc, #356]	; 5aef4c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1038>
  5aede4:	e1a00008 	mov	r0, r8
  5aede8:	e28d5074 	add	r5, sp, #116	; 0x74
  5aedec:	e08f1001 	add	r1, pc, r1
  5aedf0:	e593701c 	ldr	r7, [r3, #28]
  5aedf4:	ebffa8cb 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5aedf8:	e3031155 	movw	r1, #12629	; 0x3155
  5aedfc:	e59d000c 	ldr	r0, [sp, #12]
  5aee00:	ebfdd5d0 	bl	524548 <_ZNK13StringManager9getStringEi>
  5aee04:	e3a03000 	mov	r3, #0	; 0x0
  5aee08:	e5cd3075 	strb	r3, [sp, #117]
  5aee0c:	e5cd3074 	strb	r3, [sp, #116]
  5aee10:	e1a01000 	mov	r1, r0
  5aee14:	e1a00005 	mov	r0, r5
  5aee18:	eb11a923 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5aee1c:	e1a01008 	mov	r1, r8
  5aee20:	e1a02005 	mov	r2, r5
  5aee24:	e1a00006 	mov	r0, r6
  5aee28:	e12fff37 	blx	r7
  5aee2c:	e1a00005 	mov	r0, r5
  5aee30:	eb11a6a4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aee34:	e5dd3214 	ldrb	r3, [sp, #532]
  5aee38:	e35300ff 	cmp	r3, #255	; 0xff
  5aee3c:	0a00016a 	beq	5af3ec <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x14d8>
  5aee40:	e5963000 	ldr	r3, [r6]
  5aee44:	e28d8c02 	add	r8, sp, #512	; 0x200
  5aee48:	e59f1100 	ldr	r1, [pc, #256]	; 5aef50 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x103c>
  5aee4c:	e1a00008 	mov	r0, r8
  5aee50:	e08f1001 	add	r1, pc, r1
  5aee54:	e593701c 	ldr	r7, [r3, #28]
  5aee58:	ebffa8b2 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5aee5c:	e59d3020 	ldr	r3, [sp, #32]
  5aee60:	e3530000 	cmp	r3, #0	; 0x0
  5aee64:	e58d306c 	str	r3, [sp, #108]
  5aee68:	e3a03005 	mov	r3, #5	; 0x5
  5aee6c:	e5cd3068 	strb	r3, [sp, #104]
  5aee70:	e3a03000 	mov	r3, #0	; 0x0
  5aee74:	e5cd3069 	strb	r3, [sp, #105]
  5aee78:	0a000001 	beq	5aee84 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xf70>
  5aee7c:	e59d0020 	ldr	r0, [sp, #32]
  5aee80:	eb0f6b84 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5aee84:	e28d5068 	add	r5, sp, #104	; 0x68
  5aee88:	e1a01008 	mov	r1, r8
  5aee8c:	e1a02005 	mov	r2, r5
  5aee90:	e1a00006 	mov	r0, r6
  5aee94:	e12fff37 	blx	r7
  5aee98:	e1a00005 	mov	r0, r5
  5aee9c:	eb11a689 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aeea0:	e5dd3200 	ldrb	r3, [sp, #512]
  5aeea4:	e35300ff 	cmp	r3, #255	; 0xff
  5aeea8:	0a000153 	beq	5af3fc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x14e8>
  5aeeac:	e1a00006 	mov	r0, r6
  5aeeb0:	e28d505c 	add	r5, sp, #92	; 0x5c
  5aeeb4:	e3a03005 	mov	r3, #5	; 0x5
  5aeeb8:	e58d6060 	str	r6, [sp, #96]
  5aeebc:	e5cd305c 	strb	r3, [sp, #92]
  5aeec0:	e3a03000 	mov	r3, #0	; 0x0
  5aeec4:	e5cd305d 	strb	r3, [sp, #93]
  5aeec8:	eb0f6b72 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5aeecc:	e1a01005 	mov	r1, r5
  5aeed0:	e59d0034 	ldr	r0, [sp, #52]
  5aeed4:	eb0f40a5 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5aeed8:	e1a00005 	mov	r0, r5
  5aeedc:	eb11a679 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aeee0:	e59dc010 	ldr	ip, [sp, #16]
  5aeee4:	e35c0004 	cmp	ip, #4	; 0x4
  5aeee8:	dafffd6b 	ble	5ae49c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x588>
  5aeeec:	ea0000eb 	b	5af2a0 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x138c>
  5aeef0:	00004038 	.word	0x00004038
  5aeef4:	008d7574 	.word	0x008d7574
  5aeef8:	000024b8 	.word	0x000024b8
  5aeefc:	000047e0 	.word	0x000047e0
  5aef00:	00003748 	.word	0x00003748
  5aef04:	007a211c 	.word	0x007a211c
  5aef08:	007a2118 	.word	0x007a2118
  5aef0c:	007a211c 	.word	0x007a211c
  5aef10:	007a20f4 	.word	0x007a20f4
  5aef14:	007a2038 	.word	0x007a2038
  5aef18:	007a2034 	.word	0x007a2034
  5aef1c:	007a2034 	.word	0x007a2034
  5aef20:	007a1e58 	.word	0x007a1e58
  5aef24:	007a1e04 	.word	0x007a1e04
  5aef28:	007a1d00 	.word	0x007a1d00
  5aef2c:	007a1ce4 	.word	0x007a1ce4
  5aef30:	007a1ce8 	.word	0x007a1ce8
  5aef34:	007a1b18 	.word	0x007a1b18
  5aef38:	007a1ac8 	.word	0x007a1ac8
  5aef3c:	007a19f4 	.word	0x007a19f4
  5aef40:	007a19f0 	.word	0x007a19f0
  5aef44:	007a180c 	.word	0x007a180c
  5aef48:	007a17b8 	.word	0x007a17b8
  5aef4c:	007a140c 	.word	0x007a140c
  5aef50:	007a13bc 	.word	0x007a13bc
  5aef54:	00001670 	.word	0x00001670
  5aef58:	007a122c 	.word	0x007a122c
  5aef5c:	007a1228 	.word	0x007a1228
  5aef60:	007a1228 	.word	0x007a1228
  5aef64:	007a104c 	.word	0x007a104c
  5aef68:	007a0ffc 	.word	0x007a0ffc
  5aef6c:	e3540000 	cmp	r4, #0	; 0x0
  5aef70:	e59db014 	ldr	fp, [sp, #20]
  5aef74:	da000087 	ble	5af198 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1284>
  5aef78:	e51f302c 	ldr	r3, [pc, #-44]	; 5aef54 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1040>
  5aef7c:	e28dcfc6 	add	ip, sp, #792	; 0x318
  5aef80:	e59d2008 	ldr	r2, [sp, #8]
  5aef84:	e28d0f53 	add	r0, sp, #332	; 0x14c
  5aef88:	e3a05000 	mov	r5, #0	; 0x0
  5aef8c:	e58dc014 	str	ip, [sp, #20]
  5aef90:	e58d3018 	str	r3, [sp, #24]
  5aef94:	e1a09006 	mov	r9, r6
  5aef98:	e51f3048 	ldr	r3, [pc, #-72]	; 5aef58 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1044>
  5aef9c:	e59d1018 	ldr	r1, [sp, #24]
  5aefa0:	e08f3003 	add	r3, pc, r3
  5aefa4:	e58d3004 	str	r3, [sp, #4]
  5aefa8:	e51f3054 	ldr	r3, [pc, #-84]	; 5aef5c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1048>
  5aefac:	e58d0010 	str	r0, [sp, #16]
  5aefb0:	e08f3003 	add	r3, pc, r3
  5aefb4:	e58d3020 	str	r3, [sp, #32]
  5aefb8:	e51f3060 	ldr	r3, [pc, #-96]	; 5aef60 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x104c>
  5aefbc:	e792a001 	ldr	sl, [r2, r1]
  5aefc0:	e08f3003 	add	r3, pc, r3
  5aefc4:	e58db02c 	str	fp, [sp, #44]
  5aefc8:	e58d3028 	str	r3, [sp, #40]
  5aefcc:	ea000002 	b	5aefdc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x10c8>
  5aefd0:	e2855001 	add	r5, r5, #1	; 0x1
  5aefd4:	e1550004 	cmp	r5, r4
  5aefd8:	0a00006d 	beq	5af194 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1280>
  5aefdc:	e1a0000a 	mov	r0, sl
  5aefe0:	e1a01005 	mov	r1, r5
  5aefe4:	ebfabcf3 	bl	45e3b8 <_ZNK18AchievementManager20getAchievementFromIDEi>
  5aefe8:	e5903000 	ldr	r3, [r0]
  5aefec:	e1a06000 	mov	r6, r0
  5aeff0:	e3530004 	cmp	r3, #4	; 0x4
  5aeff4:	1afffff5 	bne	5aefd0 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x10bc>
  5aeff8:	e59d002c 	ldr	r0, [sp, #44]
  5aeffc:	ebffa867 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5af000:	e3a01000 	mov	r1, #0	; 0x0
  5af004:	e1a08000 	mov	r8, r0
  5af008:	e3a0003c 	mov	r0, #60	; 0x3c
  5af00c:	eb0f5f13 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5af010:	e1a01008 	mov	r1, r8
  5af014:	e1a07000 	mov	r7, r0
  5af018:	eb106ea2 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5af01c:	e59d1004 	ldr	r1, [sp, #4]
  5af020:	e5973000 	ldr	r3, [r7]
  5af024:	e59d0014 	ldr	r0, [sp, #20]
  5af028:	e593801c 	ldr	r8, [r3, #28]
  5af02c:	ebffa83d 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5af030:	e5961018 	ldr	r1, [r6, #24]
  5af034:	e59d000c 	ldr	r0, [sp, #12]
  5af038:	ebfdd542 	bl	524548 <_ZNK13StringManager9getStringEi>
  5af03c:	e3a03000 	mov	r3, #0	; 0x0
  5af040:	e5cd314d 	strb	r3, [sp, #333]
  5af044:	e5cd314c 	strb	r3, [sp, #332]
  5af048:	e1a01000 	mov	r1, r0
  5af04c:	e59d0010 	ldr	r0, [sp, #16]
  5af050:	eb11a895 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5af054:	e59d1014 	ldr	r1, [sp, #20]
  5af058:	e59d2010 	ldr	r2, [sp, #16]
  5af05c:	e1a00007 	mov	r0, r7
  5af060:	e12fff38 	blx	r8
  5af064:	e59d0010 	ldr	r0, [sp, #16]
  5af068:	eb11a616 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af06c:	e5ddc318 	ldrb	ip, [sp, #792]
  5af070:	e6af307c 	sxtb	r3, ip
  5af074:	e3730001 	cmn	r3, #1	; 0x1
  5af078:	0a0000a7 	beq	5af31c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1408>
  5af07c:	e5973000 	ldr	r3, [r7]
  5af080:	e28dbfc1 	add	fp, sp, #772	; 0x304
  5af084:	e59d1020 	ldr	r1, [sp, #32]
  5af088:	e1a0000b 	mov	r0, fp
  5af08c:	e28d8d05 	add	r8, sp, #320	; 0x140
  5af090:	e593301c 	ldr	r3, [r3, #28]
  5af094:	e58d3000 	str	r3, [sp]
  5af098:	ebffa822 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5af09c:	e5961014 	ldr	r1, [r6, #20]
  5af0a0:	e59d000c 	ldr	r0, [sp, #12]
  5af0a4:	ebfdd527 	bl	524548 <_ZNK13StringManager9getStringEi>
  5af0a8:	e3a02000 	mov	r2, #0	; 0x0
  5af0ac:	e5cd2141 	strb	r2, [sp, #321]
  5af0b0:	e5cd2140 	strb	r2, [sp, #320]
  5af0b4:	e1a01000 	mov	r1, r0
  5af0b8:	e1a00008 	mov	r0, r8
  5af0bc:	eb11a87a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5af0c0:	e59d3000 	ldr	r3, [sp]
  5af0c4:	e1a0100b 	mov	r1, fp
  5af0c8:	e1a02008 	mov	r2, r8
  5af0cc:	e1a00007 	mov	r0, r7
  5af0d0:	e12fff33 	blx	r3
  5af0d4:	e1a00008 	mov	r0, r8
  5af0d8:	eb11a5fa 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af0dc:	e5dd0304 	ldrb	r0, [sp, #772]
  5af0e0:	e6af3070 	sxtb	r3, r0
  5af0e4:	e3730001 	cmn	r3, #1	; 0x1
  5af0e8:	0a000087 	beq	5af30c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x13f8>
  5af0ec:	e5973000 	ldr	r3, [r7]
  5af0f0:	e28dbe2f 	add	fp, sp, #752	; 0x2f0
  5af0f4:	e59d1028 	ldr	r1, [sp, #40]
  5af0f8:	e1a0000b 	mov	r0, fp
  5af0fc:	e28d6f4d 	add	r6, sp, #308	; 0x134
  5af100:	e593801c 	ldr	r8, [r3, #28]
  5af104:	ebffa807 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5af108:	e59d3008 	ldr	r3, [sp, #8]
  5af10c:	e1a01005 	mov	r1, r5
  5af110:	e59d2018 	ldr	r2, [sp, #24]
  5af114:	e7930002 	ldr	r0, [r3, r2]
  5af118:	ebfabdc6 	bl	45e838 <_ZN18AchievementManager22IsAchievementCompletedEi>
  5af11c:	e1a0100b 	mov	r1, fp
  5af120:	e1a02006 	mov	r2, r6
  5af124:	e3a03001 	mov	r3, #1	; 0x1
  5af128:	e5cd3134 	strb	r3, [sp, #308]
  5af12c:	e3a03000 	mov	r3, #0	; 0x0
  5af130:	e5cd3135 	strb	r3, [sp, #309]
  5af134:	e5cd0138 	strb	r0, [sp, #312]
  5af138:	e1a00007 	mov	r0, r7
  5af13c:	e12fff38 	blx	r8
  5af140:	e1a00006 	mov	r0, r6
  5af144:	eb11a5df 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af148:	e5dd32f0 	ldrb	r3, [sp, #752]
  5af14c:	e35300ff 	cmp	r3, #255	; 0xff
  5af150:	0a000069 	beq	5af2fc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x13e8>
  5af154:	e1a00007 	mov	r0, r7
  5af158:	e28d6f4a 	add	r6, sp, #296	; 0x128
  5af15c:	e3a03005 	mov	r3, #5	; 0x5
  5af160:	e58d712c 	str	r7, [sp, #300]
  5af164:	e5cd3128 	strb	r3, [sp, #296]
  5af168:	e3a03000 	mov	r3, #0	; 0x0
  5af16c:	e5cd3129 	strb	r3, [sp, #297]
  5af170:	eb0f6ac8 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5af174:	e59d0038 	ldr	r0, [sp, #56]
  5af178:	e1a01006 	mov	r1, r6
  5af17c:	eb0f3ffb 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5af180:	e2855001 	add	r5, r5, #1	; 0x1
  5af184:	e1a00006 	mov	r0, r6
  5af188:	eb11a5ce 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af18c:	e1550004 	cmp	r5, r4
  5af190:	1affff91 	bne	5aefdc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x10c8>
  5af194:	e1a06009 	mov	r6, r9
  5af198:	e5963000 	ldr	r3, [r6]
  5af19c:	e28d7fb7 	add	r7, sp, #732	; 0x2dc
  5af1a0:	e51f1244 	ldr	r1, [pc, #-580]	; 5aef64 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1050>
  5af1a4:	e1a00007 	mov	r0, r7
  5af1a8:	e28d4f47 	add	r4, sp, #284	; 0x11c
  5af1ac:	e08f1001 	add	r1, pc, r1
  5af1b0:	e593501c 	ldr	r5, [r3, #28]
  5af1b4:	ebffa7db 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5af1b8:	e303116f 	movw	r1, #12655	; 0x316f
  5af1bc:	e59d000c 	ldr	r0, [sp, #12]
  5af1c0:	ebfdd4e0 	bl	524548 <_ZNK13StringManager9getStringEi>
  5af1c4:	e3a03000 	mov	r3, #0	; 0x0
  5af1c8:	e5cd311d 	strb	r3, [sp, #285]
  5af1cc:	e5cd311c 	strb	r3, [sp, #284]
  5af1d0:	e1a01000 	mov	r1, r0
  5af1d4:	e1a00004 	mov	r0, r4
  5af1d8:	eb11a833 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5af1dc:	e1a01007 	mov	r1, r7
  5af1e0:	e1a02004 	mov	r2, r4
  5af1e4:	e1a00006 	mov	r0, r6
  5af1e8:	e12fff35 	blx	r5
  5af1ec:	e1a00004 	mov	r0, r4
  5af1f0:	eb11a5b4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af1f4:	e5dd32dc 	ldrb	r3, [sp, #732]
  5af1f8:	e35300ff 	cmp	r3, #255	; 0xff
  5af1fc:	0a000072 	beq	5af3cc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x14b8>
  5af200:	e5963000 	ldr	r3, [r6]
  5af204:	e28d7fb2 	add	r7, sp, #712	; 0x2c8
  5af208:	e51f12a8 	ldr	r1, [pc, #-680]	; 5aef68 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1054>
  5af20c:	e1a00007 	mov	r0, r7
  5af210:	e08f1001 	add	r1, pc, r1
  5af214:	e593401c 	ldr	r4, [r3, #28]
  5af218:	ebffa7c2 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5af21c:	e59dc038 	ldr	ip, [sp, #56]
  5af220:	e3a03005 	mov	r3, #5	; 0x5
  5af224:	e5cd3110 	strb	r3, [sp, #272]
  5af228:	e35c0000 	cmp	ip, #0	; 0x0
  5af22c:	e3a03000 	mov	r3, #0	; 0x0
  5af230:	e58dc114 	str	ip, [sp, #276]
  5af234:	e5cd3111 	strb	r3, [sp, #273]
  5af238:	0a000001 	beq	5af244 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1330>
  5af23c:	e1a0000c 	mov	r0, ip
  5af240:	eb0f6a94 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5af244:	e28d5e11 	add	r5, sp, #272	; 0x110
  5af248:	e1a01007 	mov	r1, r7
  5af24c:	e1a02005 	mov	r2, r5
  5af250:	e1a00006 	mov	r0, r6
  5af254:	e12fff34 	blx	r4
  5af258:	e1a00005 	mov	r0, r5
  5af25c:	eb11a599 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af260:	e5dd32c8 	ldrb	r3, [sp, #712]
  5af264:	e35300ff 	cmp	r3, #255	; 0xff
  5af268:	0a00005b 	beq	5af3dc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x14c8>
  5af26c:	e1a00006 	mov	r0, r6
  5af270:	e28d4f41 	add	r4, sp, #260	; 0x104
  5af274:	e3a03005 	mov	r3, #5	; 0x5
  5af278:	e58d6108 	str	r6, [sp, #264]
  5af27c:	e5cd3104 	strb	r3, [sp, #260]
  5af280:	e3a03000 	mov	r3, #0	; 0x0
  5af284:	e5cd3105 	strb	r3, [sp, #261]
  5af288:	eb0f6a82 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5af28c:	e59d0034 	ldr	r0, [sp, #52]
  5af290:	e1a01004 	mov	r1, r4
  5af294:	eb0f3fb5 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5af298:	e1a00004 	mov	r0, r4
  5af29c:	eb11a589 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af2a0:	e59d1008 	ldr	r1, [sp, #8]
  5af2a4:	e59d0050 	ldr	r0, [sp, #80]
  5af2a8:	e59d23f4 	ldr	r2, [sp, #1012]
  5af2ac:	e7913000 	ldr	r3, [r1, r0]
  5af2b0:	e5933000 	ldr	r3, [r3]
  5af2b4:	e1520003 	cmp	r2, r3
  5af2b8:	1a000067 	bne	5af45c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1548>
  5af2bc:	e28ddfff 	add	sp, sp, #1020	; 0x3fc
  5af2c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5af2c4:	eb0f5e3e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af2c8:	eafffe26 	b	5aeb68 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xc54>
  5af2cc:	e59d0234 	ldr	r0, [sp, #564]
  5af2d0:	e59d1230 	ldr	r1, [sp, #560]
  5af2d4:	eb0f5e3a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af2d8:	eafffead 	b	5aed94 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xe80>
  5af2dc:	e59d0248 	ldr	r0, [sp, #584]
  5af2e0:	e59d1244 	ldr	r1, [sp, #580]
  5af2e4:	eb0f5e36 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af2e8:	eafffe7e 	b	5aece8 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xdd4>
  5af2ec:	e59d025c 	ldr	r0, [sp, #604]
  5af2f0:	e59d1258 	ldr	r1, [sp, #600]
  5af2f4:	eb0f5e32 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af2f8:	eafffe4f 	b	5aec3c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xd28>
  5af2fc:	e59d02fc 	ldr	r0, [sp, #764]
  5af300:	e59d12f8 	ldr	r1, [sp, #760]
  5af304:	eb0f5e2e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af308:	eaffff91 	b	5af154 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1240>
  5af30c:	e59d0310 	ldr	r0, [sp, #784]
  5af310:	e59d130c 	ldr	r1, [sp, #780]
  5af314:	eb0f5e2a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af318:	eaffff73 	b	5af0ec <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x11d8>
  5af31c:	e59d0324 	ldr	r0, [sp, #804]
  5af320:	e59d1320 	ldr	r1, [sp, #800]
  5af324:	eb0f5e26 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af328:	eaffff53 	b	5af07c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1168>
  5af32c:	e59d03c4 	ldr	r0, [sp, #964]
  5af330:	e59d13c0 	ldr	r1, [sp, #960]
  5af334:	eb0f5e22 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af338:	eafffd95 	b	5ae994 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xa80>
  5af33c:	e59d03d8 	ldr	r0, [sp, #984]
  5af340:	e59d13d4 	ldr	r1, [sp, #980]
  5af344:	eb0f5e1e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af348:	eafffd76 	b	5ae928 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xa14>
  5af34c:	e59d03ec 	ldr	r0, [sp, #1004]
  5af350:	e59d13e8 	ldr	r1, [sp, #1000]
  5af354:	eb0f5e1a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af358:	eafffd56 	b	5ae8b8 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x9a4>
  5af35c:	e59d0298 	ldr	r0, [sp, #664]
  5af360:	e59d1294 	ldr	r1, [sp, #660]
  5af364:	eb0f5e16 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af368:	eafffcc6 	b	5ae688 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x774>
  5af36c:	e59d02ac 	ldr	r0, [sp, #684]
  5af370:	e59d12a8 	ldr	r1, [sp, #680]
  5af374:	eb0f5e12 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af378:	eafffca8 	b	5ae620 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x70c>
  5af37c:	e59d02c0 	ldr	r0, [sp, #704]
  5af380:	e59d12bc 	ldr	r1, [sp, #700]
  5af384:	eb0f5e0e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af388:	eafffc89 	b	5ae5b4 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x6a0>
  5af38c:	e59d0360 	ldr	r0, [sp, #864]
  5af390:	e59d135c 	ldr	r1, [sp, #860]
  5af394:	eb0f5e0a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af398:	eafffbea 	b	5ae348 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x434>
  5af39c:	e59d0374 	ldr	r0, [sp, #884]
  5af3a0:	e59d1370 	ldr	r1, [sp, #880]
  5af3a4:	eb0f5e06 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af3a8:	eafffbcb 	b	5ae2dc <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x3c8>
  5af3ac:	e59d0388 	ldr	r0, [sp, #904]
  5af3b0:	e59d1384 	ldr	r1, [sp, #900]
  5af3b4:	eb0f5e02 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af3b8:	eafffbab 	b	5ae26c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x358>
  5af3bc:	e59d0270 	ldr	r0, [sp, #624]
  5af3c0:	e59d126c 	ldr	r1, [sp, #620]
  5af3c4:	eb0f5dfe 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af3c8:	eafffcf4 	b	5ae7a0 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x88c>
  5af3cc:	e59d02e8 	ldr	r0, [sp, #744]
  5af3d0:	e59d12e4 	ldr	r1, [sp, #740]
  5af3d4:	eb0f5dfa 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af3d8:	eaffff88 	b	5af200 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x12ec>
  5af3dc:	e59d02d4 	ldr	r0, [sp, #724]
  5af3e0:	e59d12d0 	ldr	r1, [sp, #720]
  5af3e4:	eb0f5df6 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af3e8:	eaffff9f 	b	5af26c <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x1358>
  5af3ec:	e59d0220 	ldr	r0, [sp, #544]
  5af3f0:	e59d121c 	ldr	r1, [sp, #540]
  5af3f4:	eb0f5df2 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af3f8:	eafffe90 	b	5aee40 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xf2c>
  5af3fc:	e59d020c 	ldr	r0, [sp, #524]
  5af400:	e59d1208 	ldr	r1, [sp, #520]
  5af404:	eb0f5dee 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af408:	eafffea7 	b	5aeeac <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xf98>
  5af40c:	e59d03b0 	ldr	r0, [sp, #944]
  5af410:	e59d13ac 	ldr	r1, [sp, #940]
  5af414:	eb0f5dea 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af418:	eafffd89 	b	5aea44 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xb30>
  5af41c:	e59d039c 	ldr	r0, [sp, #924]
  5af420:	e59d1398 	ldr	r1, [sp, #920]
  5af424:	eb0f5de6 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af428:	eafffda1 	b	5aeab4 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0xba0>
  5af42c:	e59d0284 	ldr	r0, [sp, #644]
  5af430:	e59d1280 	ldr	r1, [sp, #640]
  5af434:	eb0f5de2 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af438:	eafffcbd 	b	5ae734 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x820>
  5af43c:	e59d034c 	ldr	r0, [sp, #844]
  5af440:	e59d1348 	ldr	r1, [sp, #840]
  5af444:	eb0f5dde 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af448:	eafffbea 	b	5ae3f8 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x4e4>
  5af44c:	e59d0338 	ldr	r0, [sp, #824]
  5af450:	e59d1334 	ldr	r1, [sp, #820]
  5af454:	eb0f5dda 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5af458:	eafffc02 	b	5ae468 <_Z15NativeGetAchievRKN7gameswf12FunctionCallE+0x554>
  5af45c:	ebf70572 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
