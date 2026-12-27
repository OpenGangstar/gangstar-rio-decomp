/* _ZN7DayTimeC2Ev
 * DayTime::DayTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18130
 * Address: 0x005cfef0  Size: 0xd64
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 18130
 * Status: analysis listing
 */

005cfef0 <_ZN7DayTimeC2Ev>:
  5cfef0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5cfef4:	ed2d8b02 	vstmdb	sp!, {d8}
  5cfef8:	eef78a00 	fconsts	s17, #112
  5cfefc:	ed9f8af1 	flds	s16, [pc, #964]
  5cff00:	e59f53fc 	ldr	r5, [pc, #1020]	; 5d0304 <_ZN7DayTimeC2Ev+0x414>
  5cff04:	e1a04000 	mov	r4, r0
  5cff08:	e59f23f8 	ldr	r2, [pc, #1016]	; 5d0308 <_ZN7DayTimeC2Ev+0x418>
  5cff0c:	e2803c01 	add	r3, r0, #256	; 0x100
  5cff10:	e08f5005 	add	r5, pc, r5
  5cff14:	e3a07000 	mov	r7, #0	; 0x0
  5cff18:	e2806f49 	add	r6, r0, #292	; 0x124
  5cff1c:	e5c07040 	strb	r7, [r0, #64]
  5cff20:	e7952002 	ldr	r2, [r5, r2]
  5cff24:	ed808a33 	fsts	s16, [r0, #204]
  5cff28:	e5c070c0 	strb	r7, [r0, #192]
  5cff2c:	ed808a34 	fsts	s16, [r0, #208]
  5cff30:	ed808a35 	fsts	s16, [r0, #212]
  5cff34:	ed808a37 	fsts	s16, [r0, #220]
  5cff38:	ed808a38 	fsts	s16, [r0, #224]
  5cff3c:	ed808a39 	fsts	s16, [r0, #228]
  5cff40:	e58070ec 	str	r7, [r0, #236]
  5cff44:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  5cff48:	edc08a36 	fsts	s17, [r0, #216]
  5cff4c:	edc08a3a 	fsts	s17, [r0, #232]
  5cff50:	e58070f0 	str	r7, [r0, #240]
  5cff54:	e2822008 	add	r2, r2, #8	; 0x8
  5cff58:	e58070f4 	str	r7, [r0, #244]
  5cff5c:	e1a01007 	mov	r1, r7
  5cff60:	e5802000 	str	r2, [r0]
  5cff64:	e3a02040 	mov	r2, #64	; 0x40
  5cff68:	e58470f8 	str	r7, [r4, #248]
  5cff6c:	e1a00006 	mov	r0, r6
  5cff70:	e58470fc 	str	r7, [r4, #252]
  5cff74:	e3a0b001 	mov	fp, #1	; 0x1
  5cff78:	e5847100 	str	r7, [r4, #256]
  5cff7c:	e30d8d00 	movw	r8, #56576	; 0xdd00
  5cff80:	e5837004 	str	r7, [r3, #4]
  5cff84:	e30cab80 	movw	sl, #52096	; 0xcb80
  5cff88:	e5c47164 	strb	r7, [r4, #356]
  5cff8c:	e30c9500 	movw	r9, #50432	; 0xc500
  5cff90:	ebf682f6 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  5cff94:	eef26a0c 	fconsts	s13, #44
  5cff98:	e30f2cc0 	movw	r2, #64704	; 0xfcc0
  5cff9c:	e3a03000 	mov	r3, #0	; 0x0
  5cffa0:	e340219b 	movt	r2, #411	; 0x19b
  5cffa4:	e1c421f0 	strd	r2, [r4, #16]
  5cffa8:	e30f2cbf 	movw	r2, #64703	; 0xfcbf
  5cffac:	e3a03000 	mov	r3, #0	; 0x0
  5cffb0:	e340219b 	movt	r2, #411	; 0x19b
  5cffb4:	edc48a2a 	fsts	s17, [r4, #168]
  5cffb8:	e1c421f8 	strd	r2, [r4, #24]
  5cffbc:	edc48a49 	fsts	s17, [r4, #292]
  5cffc0:	e3a0308c 	mov	r3, #140	; 0x8c
  5cffc4:	edc48a4e 	fsts	s17, [r4, #312]
  5cffc8:	e5843070 	str	r3, [r4, #112]
  5cffcc:	edc48a53 	fsts	s17, [r4, #332]
  5cffd0:	e584306c 	str	r3, [r4, #108]
  5cffd4:	edc48a58 	fsts	s17, [r4, #352]
  5cffd8:	e5c4b164 	strb	fp, [r4, #356]
  5cffdc:	edc48a0c 	fsts	s17, [r4, #48]
  5cffe0:	edc46a17 	fsts	s13, [r4, #92]
  5cffe4:	eef36a03 	fconsts	s13, #51
  5cffe8:	e5847180 	str	r7, [r4, #384]
  5cffec:	edc48a14 	fsts	s17, [r4, #80]
  5cfff0:	e5847188 	str	r7, [r4, #392]
  5cfff4:	e30ece80 	movw	ip, #61056	; 0xee80
  5cfff8:	e584718c 	str	r7, [r4, #396]
  5cfffc:	e340c036 	movt	ip, #54	; 0x36
  5d0000:	e5847190 	str	r7, [r4, #400]
  5d0004:	ed9f7ab0 	flds	s14, [pc, #704]
  5d0008:	e5847194 	str	r7, [r4, #404]
  5d000c:	e340806d 	movt	r8, #109	; 0x6d
  5d0010:	e5847198 	str	r7, [r4, #408]
  5d0014:	e300214e 	movw	r2, #334	; 0x14e
  5d0018:	e584719c 	str	r7, [r4, #412]
  5d001c:	e1a0300b 	mov	r3, fp
  5d0020:	e58471a0 	str	r7, [r4, #416]
  5d0024:	e340a0a4 	movt	sl, #164	; 0xa4
  5d0028:	e5c471a4 	strb	r7, [r4, #420]
  5d002c:	e34093dc 	movt	r9, #988	; 0x3dc
  5d0030:	eef17a02 	fconsts	s15, #18
  5d0034:	edc46a18 	fsts	s13, [r4, #96]
  5d0038:	e5c47034 	strb	r7, [r4, #52]
  5d003c:	e3a00f4a 	mov	r0, #296	; 0x128
  5d0040:	e584704c 	str	r7, [r4, #76]
  5d0044:	e5c47064 	strb	r7, [r4, #100]
  5d0048:	e5847068 	str	r7, [r4, #104]
  5d004c:	e59fe2b8 	ldr	lr, [pc, #696]	; 5d030c <_ZN7DayTimeC2Ev+0x41c>
  5d0050:	e59f12b8 	ldr	r1, [pc, #696]	; 5d0310 <_ZN7DayTimeC2Ev+0x420>
  5d0054:	e08f1001 	add	r1, pc, r1
  5d0058:	eef26a04 	fconsts	s13, #36
  5d005c:	edc47a15 	fsts	s15, [r4, #84]
  5d0060:	eddf7a9a 	flds	s15, [pc, #616]
  5d0064:	edc47a27 	fsts	s15, [r4, #156]
  5d0068:	eddf7a99 	flds	s15, [pc, #612]
  5d006c:	edc47a29 	fsts	s15, [r4, #164]
  5d0070:	edc46a26 	fsts	s13, [r4, #152]
  5d0074:	eef27a03 	fconsts	s15, #35
  5d0078:	eef16a04 	fconsts	s13, #20
  5d007c:	edc47a16 	fsts	s15, [r4, #88]
  5d0080:	eddf7a94 	flds	s15, [pc, #592]
  5d0084:	edc46a28 	fsts	s13, [r4, #160]
  5d0088:	ed848a2b 	fsts	s16, [r4, #172]
  5d008c:	eddf6a92 	flds	s13, [pc, #584]
  5d0090:	edc47a25 	fsts	s15, [r4, #148]
  5d0094:	edc46a2c 	fsts	s13, [r4, #176]
  5d0098:	edc47a24 	fsts	s15, [r4, #144]
  5d009c:	eddf6a8f 	flds	s13, [pc, #572]
  5d00a0:	eef07a08 	fconsts	s15, #8
  5d00a4:	edc46a2d 	fsts	s13, [r4, #180]
  5d00a8:	eddf6a8d 	flds	s13, [pc, #564]
  5d00ac:	edc46a2e 	fsts	s13, [r4, #184]
  5d00b0:	eddf6a8c 	flds	s13, [pc, #560]
  5d00b4:	edc46a32 	fsts	s13, [r4, #200]
  5d00b8:	eddf6a8b 	flds	s13, [pc, #556]
  5d00bc:	edc46a35 	fsts	s13, [r4, #212]
  5d00c0:	eddf6a8a 	flds	s13, [pc, #552]
  5d00c4:	edc46a34 	fsts	s13, [r4, #208]
  5d00c8:	eddf6a89 	flds	s13, [pc, #548]
  5d00cc:	edc46a33 	fsts	s13, [r4, #204]
  5d00d0:	eddf6a88 	flds	s13, [pc, #544]
  5d00d4:	edc46a22 	fsts	s13, [r4, #136]
  5d00d8:	eddf6a87 	flds	s13, [pc, #540]
  5d00dc:	edc46a23 	fsts	s13, [r4, #140]
  5d00e0:	e584c084 	str	ip, [r4, #132]
  5d00e4:	e584c07c 	str	ip, [r4, #124]
  5d00e8:	ed847a38 	fsts	s14, [r4, #224]
  5d00ec:	eef36a04 	fconsts	s13, #52
  5d00f0:	e795e00e 	ldr	lr, [r5, lr]
  5d00f4:	e59fc218 	ldr	ip, [pc, #536]	; 5d0314 <_ZN7DayTimeC2Ev+0x424>
  5d00f8:	ed847a39 	fsts	s14, [r4, #228]
  5d00fc:	e5848074 	str	r8, [r4, #116]
  5d0100:	ed848a11 	fsts	s16, [r4, #68]
  5d0104:	e584a078 	str	sl, [r4, #120]
  5d0108:	ed848a36 	fsts	s16, [r4, #216]
  5d010c:	e5849080 	str	r9, [r4, #128]
  5d0110:	ed848a3a 	fsts	s16, [r4, #232]
  5d0114:	ed848a37 	fsts	s16, [r4, #220]
  5d0118:	ed848a2f 	fsts	s16, [r4, #188]
  5d011c:	e5c47041 	strb	r7, [r4, #65]
  5d0120:	e795c00c 	ldr	ip, [r5, ip]
  5d0124:	edc46a31 	fsts	s13, [r4, #196]
  5d0128:	edcc7a00 	fsts	s15, [ip]
  5d012c:	e58e7000 	str	r7, [lr]
  5d0130:	eddf7a72 	flds	s15, [pc, #456]
  5d0134:	edc47a12 	fsts	s15, [r4, #72]
  5d0138:	ebf6f05b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d013c:	e1a01007 	mov	r1, r7
  5d0140:	e1a08000 	mov	r8, r0
  5d0144:	eb02c813 	bl	682198 <_ZN6glitch5scene15CEmptySceneNodeC1Ei>
  5d0148:	e1580007 	cmp	r8, r7
  5d014c:	0a000005 	beq	5d0168 <_ZN7DayTimeC2Ev+0x278>
  5d0150:	e5983000 	ldr	r3, [r8]
  5d0154:	e1a0100b 	mov	r1, fp
  5d0158:	e513000c 	ldr	r0, [r3, #-12]
  5d015c:	e2800004 	add	r0, r0, #4	; 0x4
  5d0160:	e0880000 	add	r0, r8, r0
  5d0164:	ebf6dab5 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d0168:	e59470f8 	ldr	r7, [r4, #248]
  5d016c:	e58480f8 	str	r8, [r4, #248]
  5d0170:	e3570000 	cmp	r7, #0	; 0x0
  5d0174:	0a000007 	beq	5d0198 <_ZN7DayTimeC2Ev+0x2a8>
  5d0178:	e5973000 	ldr	r3, [r7]
  5d017c:	e3a01001 	mov	r1, #1	; 0x1
  5d0180:	e513a00c 	ldr	sl, [r3, #-12]
  5d0184:	e087800a 	add	r8, r7, sl
  5d0188:	e2880004 	add	r0, r8, #4	; 0x4
  5d018c:	ebf6dab9 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0190:	e3500000 	cmp	r0, #0	; 0x0
  5d0194:	0a000217 	beq	5d09f8 <_ZN7DayTimeC2Ev+0xb08>
  5d0198:	e59f1178 	ldr	r1, [pc, #376]	; 5d0318 <_ZN7DayTimeC2Ev+0x428>
  5d019c:	e300214f 	movw	r2, #335	; 0x14f
  5d01a0:	e3a03001 	mov	r3, #1	; 0x1
  5d01a4:	e3a00f4a 	mov	r0, #296	; 0x128
  5d01a8:	e08f1001 	add	r1, pc, r1
  5d01ac:	ebf6f03e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d01b0:	e3a01000 	mov	r1, #0	; 0x0
  5d01b4:	e1a07000 	mov	r7, r0
  5d01b8:	eb02c7f6 	bl	682198 <_ZN6glitch5scene15CEmptySceneNodeC1Ei>
  5d01bc:	e3570000 	cmp	r7, #0	; 0x0
  5d01c0:	0a000005 	beq	5d01dc <_ZN7DayTimeC2Ev+0x2ec>
  5d01c4:	e5973000 	ldr	r3, [r7]
  5d01c8:	e3a01001 	mov	r1, #1	; 0x1
  5d01cc:	e513000c 	ldr	r0, [r3, #-12]
  5d01d0:	e2800004 	add	r0, r0, #4	; 0x4
  5d01d4:	e0870000 	add	r0, r7, r0
  5d01d8:	ebf6da98 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d01dc:	e59480fc 	ldr	r8, [r4, #252]
  5d01e0:	e58470fc 	str	r7, [r4, #252]
  5d01e4:	e3580000 	cmp	r8, #0	; 0x0
  5d01e8:	0a000007 	beq	5d020c <_ZN7DayTimeC2Ev+0x31c>
  5d01ec:	e5983000 	ldr	r3, [r8]
  5d01f0:	e3a01001 	mov	r1, #1	; 0x1
  5d01f4:	e513a00c 	ldr	sl, [r3, #-12]
  5d01f8:	e088700a 	add	r7, r8, sl
  5d01fc:	e2870004 	add	r0, r7, #4	; 0x4
  5d0200:	ebf6da9c 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0204:	e3500000 	cmp	r0, #0	; 0x0
  5d0208:	0a0001f1 	beq	5d09d4 <_ZN7DayTimeC2Ev+0xae4>
  5d020c:	e59f1108 	ldr	r1, [pc, #264]	; 5d031c <_ZN7DayTimeC2Ev+0x42c>
  5d0210:	e3a02e15 	mov	r2, #336	; 0x150
  5d0214:	e3a03001 	mov	r3, #1	; 0x1
  5d0218:	e3a00f4e 	mov	r0, #312	; 0x138
  5d021c:	e08f1001 	add	r1, pc, r1
  5d0220:	ebf6f021 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d0224:	e3a01001 	mov	r1, #1	; 0x1
  5d0228:	e1a07000 	mov	r7, r0
  5d022c:	eb02ca0a 	bl	682a5c <_ZN6glitch5scene15CLightSceneNodeC1Eb>
  5d0230:	e3570000 	cmp	r7, #0	; 0x0
  5d0234:	0a000005 	beq	5d0250 <_ZN7DayTimeC2Ev+0x360>
  5d0238:	e5973000 	ldr	r3, [r7]
  5d023c:	e3a01001 	mov	r1, #1	; 0x1
  5d0240:	e513000c 	ldr	r0, [r3, #-12]
  5d0244:	e2800004 	add	r0, r0, #4	; 0x4
  5d0248:	e0870000 	add	r0, r7, r0
  5d024c:	ebf6da7b 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d0250:	e5948100 	ldr	r8, [r4, #256]
  5d0254:	e5847100 	str	r7, [r4, #256]
  5d0258:	e3580000 	cmp	r8, #0	; 0x0
  5d025c:	0a000007 	beq	5d0280 <_ZN7DayTimeC2Ev+0x390>
  5d0260:	e5983000 	ldr	r3, [r8]
  5d0264:	e3a01001 	mov	r1, #1	; 0x1
  5d0268:	e513a00c 	ldr	sl, [r3, #-12]
  5d026c:	e088700a 	add	r7, r8, sl
  5d0270:	e2870004 	add	r0, r7, #4	; 0x4
  5d0274:	ebf6da7f 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0278:	e3500000 	cmp	r0, #0	; 0x0
  5d027c:	0a0001cb 	beq	5d09b0 <_ZN7DayTimeC2Ev+0xac0>
  5d0280:	e59f1098 	ldr	r1, [pc, #152]	; 5d0320 <_ZN7DayTimeC2Ev+0x430>
  5d0284:	e3002151 	movw	r2, #337	; 0x151
  5d0288:	e3a03001 	mov	r3, #1	; 0x1
  5d028c:	e3a00f4e 	mov	r0, #312	; 0x138
  5d0290:	e08f1001 	add	r1, pc, r1
  5d0294:	ebf6f004 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d0298:	e3a01001 	mov	r1, #1	; 0x1
  5d029c:	e1a07000 	mov	r7, r0
  5d02a0:	eb02c9ed 	bl	682a5c <_ZN6glitch5scene15CLightSceneNodeC1Eb>
  5d02a4:	e3570000 	cmp	r7, #0	; 0x0
  5d02a8:	0a000027 	beq	5d034c <_ZN7DayTimeC2Ev+0x45c>
  5d02ac:	e5973000 	ldr	r3, [r7]
  5d02b0:	e3a01001 	mov	r1, #1	; 0x1
  5d02b4:	e513000c 	ldr	r0, [r3, #-12]
  5d02b8:	e2800004 	add	r0, r0, #4	; 0x4
  5d02bc:	e0870000 	add	r0, r7, r0
  5d02c0:	ebf6da5e 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d02c4:	ea000020 	b	5d034c <_ZN7DayTimeC2Ev+0x45c>
  5d02c8:	00000000 	.word	0x00000000
  5d02cc:	3d9fbe77 	.word	0x3d9fbe77
  5d02d0:	42b40000 	.word	0x42b40000
  5d02d4:	42200000 	.word	0x42200000
  5d02d8:	3f19999a 	.word	0x3f19999a
  5d02dc:	42c80000 	.word	0x42c80000
  5d02e0:	43480000 	.word	0x43480000
  5d02e4:	43af0000 	.word	0x43af0000
  5d02e8:	42480000 	.word	0x42480000
  5d02ec:	3d99999a 	.word	0x3d99999a
  5d02f0:	3da7ef9e 	.word	0x3da7ef9e
  5d02f4:	3dd91687 	.word	0x3dd91687
  5d02f8:	3fa66666 	.word	0x3fa66666
  5d02fc:	3ecccccd 	.word	0x3ecccccd
  5d0300:	c2dc0000 	.word	0xc2dc0000
  5d0304:	008b5594 	.word	0x008b5594
  5d0308:	00000de4 	.word	0x00000de4
  5d030c:	00003548 	.word	0x00003548
  5d0310:	00782810 	.word	0x00782810
  5d0314:	000006f4 	.word	0x000006f4
  5d0318:	007826bc 	.word	0x007826bc
  5d031c:	00782648 	.word	0x00782648
  5d0320:	007825d4 	.word	0x007825d4
  5d0324:	000025b4 	.word	0x000025b4
  5d0328:	00000f54 	.word	0x00000f54
  5d032c:	00004470 	.word	0x00004470
  5d0330:	00782430 	.word	0x00782430
  5d0334:	00782428 	.word	0x00782428
  5d0338:	00782328 	.word	0x00782328
  5d033c:	00782298 	.word	0x00782298
  5d0340:	00782154 	.word	0x00782154
  5d0344:	007821e4 	.word	0x007821e4
  5d0348:	00000000 	.word	0x00000000
  5d034c:	e5948104 	ldr	r8, [r4, #260]
  5d0350:	e5847104 	str	r7, [r4, #260]
  5d0354:	e3580000 	cmp	r8, #0	; 0x0
  5d0358:	0a000007 	beq	5d037c <_ZN7DayTimeC2Ev+0x48c>
  5d035c:	e5983000 	ldr	r3, [r8]
  5d0360:	e3a01001 	mov	r1, #1	; 0x1
  5d0364:	e513a00c 	ldr	sl, [r3, #-12]
  5d0368:	e088700a 	add	r7, r8, sl
  5d036c:	e2870004 	add	r0, r7, #4	; 0x4
  5d0370:	ebf6da40 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0374:	e3500000 	cmp	r0, #0	; 0x0
  5d0378:	0a000183 	beq	5d098c <_ZN7DayTimeC2Ev+0xa9c>
  5d037c:	ebf70489 	bl	3915a8 <_Z9GetDevicev>
  5d0380:	e51f8064 	ldr	r8, [pc, #-100]	; 5d0324 <_ZN7DayTimeC2Ev+0x434>
  5d0384:	e5907018 	ldr	r7, [r0, #24]
  5d0388:	e7950008 	ldr	r0, [r5, r8]
  5d038c:	ebf87799 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d0390:	e5943100 	ldr	r3, [r4, #256]
  5d0394:	e3530000 	cmp	r3, #0	; 0x0
  5d0398:	e5902000 	ldr	r2, [r0]
  5d039c:	e1a0a000 	mov	sl, r0
  5d03a0:	e5929070 	ldr	r9, [r2, #112]
  5d03a4:	e58d3034 	str	r3, [sp, #52]
  5d03a8:	0a000005 	beq	5d03c4 <_ZN7DayTimeC2Ev+0x4d4>
  5d03ac:	e5932000 	ldr	r2, [r3]
  5d03b0:	e3a01001 	mov	r1, #1	; 0x1
  5d03b4:	e512000c 	ldr	r0, [r2, #-12]
  5d03b8:	e2800004 	add	r0, r0, #4	; 0x4
  5d03bc:	e0830000 	add	r0, r3, r0
  5d03c0:	ebf6da1e 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d03c4:	e1a0000a 	mov	r0, sl
  5d03c8:	e28d1034 	add	r1, sp, #52	; 0x34
  5d03cc:	e12fff39 	blx	r9
  5d03d0:	e59da034 	ldr	sl, [sp, #52]
  5d03d4:	e35a0000 	cmp	sl, #0	; 0x0
  5d03d8:	0a000007 	beq	5d03fc <_ZN7DayTimeC2Ev+0x50c>
  5d03dc:	e59a3000 	ldr	r3, [sl]
  5d03e0:	e3a01001 	mov	r1, #1	; 0x1
  5d03e4:	e513b00c 	ldr	fp, [r3, #-12]
  5d03e8:	e08a900b 	add	r9, sl, fp
  5d03ec:	e2890004 	add	r0, r9, #4	; 0x4
  5d03f0:	ebf6da20 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d03f4:	e3500000 	cmp	r0, #0	; 0x0
  5d03f8:	0a00015a 	beq	5d0968 <_ZN7DayTimeC2Ev+0xa78>
  5d03fc:	e7950008 	ldr	r0, [r5, r8]
  5d0400:	ebf8777c 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d0404:	e5943104 	ldr	r3, [r4, #260]
  5d0408:	e3530000 	cmp	r3, #0	; 0x0
  5d040c:	e5902000 	ldr	r2, [r0]
  5d0410:	e1a0a000 	mov	sl, r0
  5d0414:	e5929070 	ldr	r9, [r2, #112]
  5d0418:	e58d3030 	str	r3, [sp, #48]
  5d041c:	0a000005 	beq	5d0438 <_ZN7DayTimeC2Ev+0x548>
  5d0420:	e5932000 	ldr	r2, [r3]
  5d0424:	e3a01001 	mov	r1, #1	; 0x1
  5d0428:	e512000c 	ldr	r0, [r2, #-12]
  5d042c:	e2800004 	add	r0, r0, #4	; 0x4
  5d0430:	e0830000 	add	r0, r3, r0
  5d0434:	ebf6da01 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d0438:	e1a0000a 	mov	r0, sl
  5d043c:	e28d1030 	add	r1, sp, #48	; 0x30
  5d0440:	e12fff39 	blx	r9
  5d0444:	e59da030 	ldr	sl, [sp, #48]
  5d0448:	e35a0000 	cmp	sl, #0	; 0x0
  5d044c:	0a000007 	beq	5d0470 <_ZN7DayTimeC2Ev+0x580>
  5d0450:	e59a3000 	ldr	r3, [sl]
  5d0454:	e3a01001 	mov	r1, #1	; 0x1
  5d0458:	e513b00c 	ldr	fp, [r3, #-12]
  5d045c:	e08a900b 	add	r9, sl, fp
  5d0460:	e2890004 	add	r0, r9, #4	; 0x4
  5d0464:	ebf6da03 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0468:	e3500000 	cmp	r0, #0	; 0x0
  5d046c:	0a00012f 	beq	5d0930 <_ZN7DayTimeC2Ev+0xa40>
  5d0470:	e51f3150 	ldr	r3, [pc, #-336]	; 5d0328 <_ZN7DayTimeC2Ev+0x438>
  5d0474:	e7959003 	ldr	r9, [r5, r3]
  5d0478:	e599b000 	ldr	fp, [r9]
  5d047c:	e21bb001 	ands	fp, fp, #1	; 0x1
  5d0480:	0a000118 	beq	5d08e8 <_ZN7DayTimeC2Ev+0x9f8>
  5d0484:	e51fa160 	ldr	sl, [pc, #-352]	; 5d032c <_ZN7DayTimeC2Ev+0x43c>
  5d0488:	e51f1160 	ldr	r1, [pc, #-352]	; 5d0330 <_ZN7DayTimeC2Ev+0x440>
  5d048c:	e28d002c 	add	r0, sp, #44	; 0x2c
  5d0490:	e795200a 	ldr	r2, [r5, sl]
  5d0494:	e08f1001 	add	r1, pc, r1
  5d0498:	ebf70392 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  5d049c:	e59d102c 	ldr	r1, [sp, #44]
  5d04a0:	e3510000 	cmp	r1, #0	; 0x0
  5d04a4:	0a0001e0 	beq	5d0c2c <_ZN7DayTimeC2Ev+0xd3c>
  5d04a8:	e51f217c 	ldr	r2, [pc, #-380]	; 5d0334 <_ZN7DayTimeC2Ev+0x444>
  5d04ac:	e28d0028 	add	r0, sp, #40	; 0x28
  5d04b0:	e08f2002 	add	r2, pc, r2
  5d04b4:	eb032125 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  5d04b8:	e59da028 	ldr	sl, [sp, #40]
  5d04bc:	e35a0000 	cmp	sl, #0	; 0x0
  5d04c0:	0a000005 	beq	5d04dc <_ZN7DayTimeC2Ev+0x5ec>
  5d04c4:	e59a3000 	ldr	r3, [sl]
  5d04c8:	e3a01001 	mov	r1, #1	; 0x1
  5d04cc:	e513000c 	ldr	r0, [r3, #-12]
  5d04d0:	e2800004 	add	r0, r0, #4	; 0x4
  5d04d4:	e08a0000 	add	r0, sl, r0
  5d04d8:	ebf6d9d8 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d04dc:	e59490f4 	ldr	r9, [r4, #244]
  5d04e0:	e584a0f4 	str	sl, [r4, #244]
  5d04e4:	e3590000 	cmp	r9, #0	; 0x0
  5d04e8:	0a000007 	beq	5d050c <_ZN7DayTimeC2Ev+0x61c>
  5d04ec:	e5993000 	ldr	r3, [r9]
  5d04f0:	e3a01001 	mov	r1, #1	; 0x1
  5d04f4:	e513b00c 	ldr	fp, [r3, #-12]
  5d04f8:	e089a00b 	add	sl, r9, fp
  5d04fc:	e28a0004 	add	r0, sl, #4	; 0x4
  5d0500:	ebf6d9dc 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0504:	e3500000 	cmp	r0, #0	; 0x0
  5d0508:	0a000197 	beq	5d0b6c <_ZN7DayTimeC2Ev+0xc7c>
  5d050c:	e59da028 	ldr	sl, [sp, #40]
  5d0510:	e35a0000 	cmp	sl, #0	; 0x0
  5d0514:	0a000007 	beq	5d0538 <_ZN7DayTimeC2Ev+0x648>
  5d0518:	e59a3000 	ldr	r3, [sl]
  5d051c:	e3a01001 	mov	r1, #1	; 0x1
  5d0520:	e513b00c 	ldr	fp, [r3, #-12]
  5d0524:	e08a900b 	add	r9, sl, fp
  5d0528:	e2890004 	add	r0, r9, #4	; 0x4
  5d052c:	ebf6d9d1 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0530:	e3500000 	cmp	r0, #0	; 0x0
  5d0534:	0a000177 	beq	5d0b18 <_ZN7DayTimeC2Ev+0xc28>
  5d0538:	e59400f4 	ldr	r0, [r4, #244]
  5d053c:	e3500000 	cmp	r0, #0	; 0x0
  5d0540:	0a00017f 	beq	5d0b44 <_ZN7DayTimeC2Ev+0xc54>
  5d0544:	e5903000 	ldr	r3, [r0]
  5d0548:	ed5f7a82 	flds	s15, [pc, #-520]
  5d054c:	e28d100c 	add	r1, sp, #12	; 0xc
  5d0550:	e59330a0 	ldr	r3, [r3, #160]
  5d0554:	edcd7a05 	fsts	s15, [sp, #20]
  5d0558:	edcd7a03 	fsts	s15, [sp, #12]
  5d055c:	edcd7a04 	fsts	s15, [sp, #16]
  5d0560:	eef77a00 	fconsts	s15, #112
  5d0564:	edcd7a06 	fsts	s15, [sp, #24]
  5d0568:	e12fff33 	blx	r3
  5d056c:	e59730d8 	ldr	r3, [r7, #216]
  5d0570:	e3530000 	cmp	r3, #0	; 0x0
  5d0574:	0a000185 	beq	5d0b90 <_ZN7DayTimeC2Ev+0xca0>
  5d0578:	e1a00003 	mov	r0, r3
  5d057c:	e28410f4 	add	r1, r4, #244	; 0xf4
  5d0580:	e5933000 	ldr	r3, [r3]
  5d0584:	e1a0e00f 	mov	lr, pc
  5d0588:	e593f070 	ldr	pc, [r3, #112]
  5d058c:	e59430f4 	ldr	r3, [r4, #244]
  5d0590:	e3530000 	cmp	r3, #0	; 0x0
  5d0594:	0a000187 	beq	5d0bb8 <_ZN7DayTimeC2Ev+0xcc8>
  5d0598:	e1a00003 	mov	r0, r3
  5d059c:	e3e01001 	mvn	r1, #1	; 0x1
  5d05a0:	e5933000 	ldr	r3, [r3]
  5d05a4:	e1a0e00f 	mov	lr, pc
  5d05a8:	e593f0d4 	ldr	pc, [r3, #212]
  5d05ac:	e51f327c 	ldr	r3, [pc, #-636]	; 5d0338 <_ZN7DayTimeC2Ev+0x448>
  5d05b0:	e59420f8 	ldr	r2, [r4, #248]
  5d05b4:	e28d0024 	add	r0, sp, #36	; 0x24
  5d05b8:	e1a01007 	mov	r1, r7
  5d05bc:	e08f3003 	add	r3, pc, r3
  5d05c0:	e3a0c000 	mov	ip, #0	; 0x0
  5d05c4:	e58dc000 	str	ip, [sp]
  5d05c8:	ebfffc73 	bl	5cf79c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_>
  5d05cc:	e59da024 	ldr	sl, [sp, #36]
  5d05d0:	e35a0000 	cmp	sl, #0	; 0x0
  5d05d4:	0a000005 	beq	5d05f0 <_ZN7DayTimeC2Ev+0x700>
  5d05d8:	e59a3000 	ldr	r3, [sl]
  5d05dc:	e3a01001 	mov	r1, #1	; 0x1
  5d05e0:	e5130010 	ldr	r0, [r3, #-16]
  5d05e4:	e2800004 	add	r0, r0, #4	; 0x4
  5d05e8:	e08a0000 	add	r0, sl, r0
  5d05ec:	ebf6d993 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d05f0:	e59490ec 	ldr	r9, [r4, #236]
  5d05f4:	e584a0ec 	str	sl, [r4, #236]
  5d05f8:	e3590000 	cmp	r9, #0	; 0x0
  5d05fc:	0a000007 	beq	5d0620 <_ZN7DayTimeC2Ev+0x730>
  5d0600:	e5993000 	ldr	r3, [r9]
  5d0604:	e3a01001 	mov	r1, #1	; 0x1
  5d0608:	e513b010 	ldr	fp, [r3, #-16]
  5d060c:	e089a00b 	add	sl, r9, fp
  5d0610:	e28a0004 	add	r0, sl, #4	; 0x4
  5d0614:	ebf6d997 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0618:	e3500000 	cmp	r0, #0	; 0x0
  5d061c:	0a000134 	beq	5d0af4 <_ZN7DayTimeC2Ev+0xc04>
  5d0620:	e59da024 	ldr	sl, [sp, #36]
  5d0624:	e35a0000 	cmp	sl, #0	; 0x0
  5d0628:	0a000007 	beq	5d064c <_ZN7DayTimeC2Ev+0x75c>
  5d062c:	e59a3000 	ldr	r3, [sl]
  5d0630:	e3a01001 	mov	r1, #1	; 0x1
  5d0634:	e513b010 	ldr	fp, [r3, #-16]
  5d0638:	e08a900b 	add	r9, sl, fp
  5d063c:	e2890004 	add	r0, r9, #4	; 0x4
  5d0640:	ebf6d98c 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0644:	e3500000 	cmp	r0, #0	; 0x0
  5d0648:	0a000120 	beq	5d0ad0 <_ZN7DayTimeC2Ev+0xbe0>
  5d064c:	e51f3318 	ldr	r3, [pc, #-792]	; 5d033c <_ZN7DayTimeC2Ev+0x44c>
  5d0650:	e1a01007 	mov	r1, r7
  5d0654:	e59420fc 	ldr	r2, [r4, #252]
  5d0658:	e28d0020 	add	r0, sp, #32	; 0x20
  5d065c:	e08f3003 	add	r3, pc, r3
  5d0660:	e3a0c000 	mov	ip, #0	; 0x0
  5d0664:	e58dc000 	str	ip, [sp]
  5d0668:	ebfffc4b 	bl	5cf79c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_>
  5d066c:	e59d7020 	ldr	r7, [sp, #32]
  5d0670:	e3570000 	cmp	r7, #0	; 0x0
  5d0674:	0a000005 	beq	5d0690 <_ZN7DayTimeC2Ev+0x7a0>
  5d0678:	e5973000 	ldr	r3, [r7]
  5d067c:	e3a01001 	mov	r1, #1	; 0x1
  5d0680:	e5130010 	ldr	r0, [r3, #-16]
  5d0684:	e2800004 	add	r0, r0, #4	; 0x4
  5d0688:	e0870000 	add	r0, r7, r0
  5d068c:	ebf6d96b 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d0690:	e594a0f0 	ldr	sl, [r4, #240]
  5d0694:	e58470f0 	str	r7, [r4, #240]
  5d0698:	e35a0000 	cmp	sl, #0	; 0x0
  5d069c:	0a000007 	beq	5d06c0 <_ZN7DayTimeC2Ev+0x7d0>
  5d06a0:	e59a3000 	ldr	r3, [sl]
  5d06a4:	e3a01001 	mov	r1, #1	; 0x1
  5d06a8:	e5139010 	ldr	r9, [r3, #-16]
  5d06ac:	e08a7009 	add	r7, sl, r9
  5d06b0:	e2870004 	add	r0, r7, #4	; 0x4
  5d06b4:	ebf6d96f 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d06b8:	e3500000 	cmp	r0, #0	; 0x0
  5d06bc:	0a0000fa 	beq	5d0aac <_ZN7DayTimeC2Ev+0xbbc>
  5d06c0:	e59d7020 	ldr	r7, [sp, #32]
  5d06c4:	e3570000 	cmp	r7, #0	; 0x0
  5d06c8:	0a000007 	beq	5d06ec <_ZN7DayTimeC2Ev+0x7fc>
  5d06cc:	e5973000 	ldr	r3, [r7]
  5d06d0:	e3a01001 	mov	r1, #1	; 0x1
  5d06d4:	e5139010 	ldr	r9, [r3, #-16]
  5d06d8:	e087a009 	add	sl, r7, r9
  5d06dc:	e28a0004 	add	r0, sl, #4	; 0x4
  5d06e0:	ebf6d964 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d06e4:	e3500000 	cmp	r0, #0	; 0x0
  5d06e8:	0a0000e6 	beq	5d0a88 <_ZN7DayTimeC2Ev+0xb98>
  5d06ec:	ebf703b5 	bl	3915c8 <_Z14GetVideoDriverv>
  5d06f0:	e3a01001 	mov	r1, #1	; 0x1
  5d06f4:	e3a02000 	mov	r2, #0	; 0x0
  5d06f8:	e5903000 	ldr	r3, [r0]
  5d06fc:	e1a0e00f 	mov	lr, pc
  5d0700:	e593f084 	ldr	pc, [r3, #132]
  5d0704:	e51f13cc 	ldr	r1, [pc, #-972]	; 5d0340 <_ZN7DayTimeC2Ev+0x450>
  5d0708:	e3002163 	movw	r2, #355	; 0x163
  5d070c:	e3a03001 	mov	r3, #1	; 0x1
  5d0710:	e08f1001 	add	r1, pc, r1
  5d0714:	e3a00f69 	mov	r0, #420	; 0x1a4
  5d0718:	ebf6eee3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d071c:	e51f13e0 	ldr	r1, [pc, #-992]	; 5d0344 <_ZN7DayTimeC2Ev+0x454>
  5d0720:	e3a02000 	mov	r2, #0	; 0x0
  5d0724:	e08f1001 	add	r1, pc, r1
  5d0728:	e1a07000 	mov	r7, r0
  5d072c:	ebfa80ff 	bl	470b30 <_ZN21CustomSkyBoxSceneNodeC1EPKci>
  5d0730:	e3570000 	cmp	r7, #0	; 0x0
  5d0734:	0a000005 	beq	5d0750 <_ZN7DayTimeC2Ev+0x860>
  5d0738:	e5973000 	ldr	r3, [r7]
  5d073c:	e3a01001 	mov	r1, #1	; 0x1
  5d0740:	e513000c 	ldr	r0, [r3, #-12]
  5d0744:	e2800004 	add	r0, r0, #4	; 0x4
  5d0748:	e0870000 	add	r0, r7, r0
  5d074c:	ebf6d93b 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d0750:	e594a180 	ldr	sl, [r4, #384]
  5d0754:	e5847180 	str	r7, [r4, #384]
  5d0758:	e35a0000 	cmp	sl, #0	; 0x0
  5d075c:	0a000007 	beq	5d0780 <_ZN7DayTimeC2Ev+0x890>
  5d0760:	e59a3000 	ldr	r3, [sl]
  5d0764:	e3a01001 	mov	r1, #1	; 0x1
  5d0768:	e513900c 	ldr	r9, [r3, #-12]
  5d076c:	e08a7009 	add	r7, sl, r9
  5d0770:	e2870004 	add	r0, r7, #4	; 0x4
  5d0774:	ebf6d93f 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d0778:	e3500000 	cmp	r0, #0	; 0x0
  5d077c:	0a0000b8 	beq	5d0a64 <_ZN7DayTimeC2Ev+0xb74>
  5d0780:	e7950008 	ldr	r0, [r5, r8]
  5d0784:	ebf8769b 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d0788:	e5943180 	ldr	r3, [r4, #384]
  5d078c:	e3530000 	cmp	r3, #0	; 0x0
  5d0790:	e5902000 	ldr	r2, [r0]
  5d0794:	e1a05000 	mov	r5, r0
  5d0798:	e5927070 	ldr	r7, [r2, #112]
  5d079c:	e58d301c 	str	r3, [sp, #28]
  5d07a0:	0a000005 	beq	5d07bc <_ZN7DayTimeC2Ev+0x8cc>
  5d07a4:	e5932000 	ldr	r2, [r3]
  5d07a8:	e3a01001 	mov	r1, #1	; 0x1
  5d07ac:	e512000c 	ldr	r0, [r2, #-12]
  5d07b0:	e2800004 	add	r0, r0, #4	; 0x4
  5d07b4:	e0830000 	add	r0, r3, r0
  5d07b8:	ebf6d920 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d07bc:	e1a00005 	mov	r0, r5
  5d07c0:	e28d101c 	add	r1, sp, #28	; 0x1c
  5d07c4:	e12fff37 	blx	r7
  5d07c8:	e59d501c 	ldr	r5, [sp, #28]
  5d07cc:	e3550000 	cmp	r5, #0	; 0x0
  5d07d0:	0a000007 	beq	5d07f4 <_ZN7DayTimeC2Ev+0x904>
  5d07d4:	e5953000 	ldr	r3, [r5]
  5d07d8:	e3a01001 	mov	r1, #1	; 0x1
  5d07dc:	e513800c 	ldr	r8, [r3, #-12]
  5d07e0:	e0857008 	add	r7, r5, r8
  5d07e4:	e2870004 	add	r0, r7, #4	; 0x4
  5d07e8:	ebf6d922 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d07ec:	e3500000 	cmp	r0, #0	; 0x0
  5d07f0:	0a000092 	beq	5d0a40 <_ZN7DayTimeC2Ev+0xb50>
  5d07f4:	ebf70373 	bl	3915c8 <_Z14GetVideoDriverv>
  5d07f8:	e3a01001 	mov	r1, #1	; 0x1
  5d07fc:	e1a02001 	mov	r2, r1
  5d0800:	e3a05000 	mov	r5, #0	; 0x0
  5d0804:	e5903000 	ldr	r3, [r0]
  5d0808:	e1a0e00f 	mov	lr, pc
  5d080c:	e593f084 	ldr	pc, [r3, #132]
  5d0810:	e5d400c0 	ldrb	r0, [r4, #192]
  5d0814:	eb016949 	bl	62ad40 <_ZN7Vehicle15changeEnvMapTexEb>
  5d0818:	e3e03000 	mvn	r3, #0	; 0x0
  5d081c:	e3e0c033 	mvn	ip, #51	; 0x33
  5d0820:	e3a0e019 	mov	lr, #25	; 0x19
  5d0824:	e5c43122 	strb	r3, [r4, #290]
  5d0828:	e1a00006 	mov	r0, r6
  5d082c:	e5c4311b 	strb	r3, [r4, #283]
  5d0830:	e1a01005 	mov	r1, r5
  5d0834:	e5c43117 	strb	r3, [r4, #279]
  5d0838:	e3a02040 	mov	r2, #64	; 0x40
  5d083c:	e5c4311f 	strb	r3, [r4, #287]
  5d0840:	e5c43123 	strb	r3, [r4, #291]
  5d0844:	e5c43120 	strb	r3, [r4, #288]
  5d0848:	e5c43121 	strb	r3, [r4, #289]
  5d084c:	e5c45164 	strb	r5, [r4, #356]
  5d0850:	e5c4c11e 	strb	ip, [r4, #286]
  5d0854:	e5c4e116 	strb	lr, [r4, #278]
  5d0858:	e5c4c118 	strb	ip, [r4, #280]
  5d085c:	e5c4c119 	strb	ip, [r4, #281]
  5d0860:	e5c4c11a 	strb	ip, [r4, #282]
  5d0864:	e5c4e114 	strb	lr, [r4, #276]
  5d0868:	e5c4e115 	strb	lr, [r4, #277]
  5d086c:	e5c4c11c 	strb	ip, [r4, #284]
  5d0870:	e5c4c11d 	strb	ip, [r4, #285]
  5d0874:	ebf680bd 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  5d0878:	eef77a00 	fconsts	s15, #112
  5d087c:	e59d702c 	ldr	r7, [sp, #44]
  5d0880:	e2863020 	add	r3, r6, #32	; 0x20
  5d0884:	e5c45164 	strb	r5, [r4, #356]
  5d0888:	e1570005 	cmp	r7, r5
  5d088c:	edc47a58 	fsts	s15, [r4, #352]
  5d0890:	edc47a49 	fsts	s15, [r4, #292]
  5d0894:	edc47a4e 	fsts	s15, [r4, #312]
  5d0898:	edc47a53 	fsts	s15, [r4, #332]
  5d089c:	eddf7acf 	flds	s15, [pc, #828]
  5d08a0:	edc67a08 	fsts	s15, [r6, #32]
  5d08a4:	eddf7ace 	flds	s15, [pc, #824]
  5d08a8:	edc37a02 	fsts	s15, [r3, #8]
  5d08ac:	eddf7acd 	flds	s15, [pc, #820]
  5d08b0:	edc37a01 	fsts	s15, [r3, #4]
  5d08b4:	0a000007 	beq	5d08d8 <_ZN7DayTimeC2Ev+0x9e8>
  5d08b8:	e5973000 	ldr	r3, [r7]
  5d08bc:	e3a01001 	mov	r1, #1	; 0x1
  5d08c0:	e513600c 	ldr	r6, [r3, #-12]
  5d08c4:	e0875006 	add	r5, r7, r6
  5d08c8:	e2850004 	add	r0, r5, #4	; 0x4
  5d08cc:	ebf6d8e9 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d08d0:	e3500000 	cmp	r0, #0	; 0x0
  5d08d4:	0a000050 	beq	5d0a1c <_ZN7DayTimeC2Ev+0xb2c>
  5d08d8:	e1a00004 	mov	r0, r4
  5d08dc:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5d08e0:	ecbd8b02 	vldmia	sp!, {d8}
  5d08e4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d08e8:	e1a00009 	mov	r0, r9
  5d08ec:	ebf68171 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5d08f0:	e3500000 	cmp	r0, #0	; 0x0
  5d08f4:	0afffee2 	beq	5d0484 <_ZN7DayTimeC2Ev+0x594>
  5d08f8:	e59fa2ec 	ldr	sl, [pc, #748]	; 5d0bec <_ZN7DayTimeC2Ev+0xcfc>
  5d08fc:	e1a0100b 	mov	r1, fp
  5d0900:	e795b00a 	ldr	fp, [r5, sl]
  5d0904:	e1a0000b 	mov	r0, fp
  5d0908:	ebfa6fb9 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  5d090c:	e1a00009 	mov	r0, r9
  5d0910:	ebf68216 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5d0914:	e59f32d4 	ldr	r3, [pc, #724]	; 5d0bf0 <_ZN7DayTimeC2Ev+0xd00>
  5d0918:	e1a0000b 	mov	r0, fp
  5d091c:	e7951003 	ldr	r1, [r5, r3]
  5d0920:	e59f32cc 	ldr	r3, [pc, #716]	; 5d0bf4 <_ZN7DayTimeC2Ev+0xd04>
  5d0924:	e7952003 	ldr	r2, [r5, r3]
  5d0928:	ebf6803c 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5d092c:	eafffed5 	b	5d0488 <_ZN7DayTimeC2Ev+0x598>
  5d0930:	e1a00009 	mov	r0, r9
  5d0934:	e79a300b 	ldr	r3, [sl, fp]
  5d0938:	e1a0e00f 	mov	lr, pc
  5d093c:	e593f008 	ldr	pc, [r3, #8]
  5d0940:	e79a300b 	ldr	r3, [sl, fp]
  5d0944:	e1a00009 	mov	r0, r9
  5d0948:	e1a0e00f 	mov	lr, pc
  5d094c:	e593f004 	ldr	pc, [r3, #4]
  5d0950:	e59f32a0 	ldr	r3, [pc, #672]	; 5d0bf8 <_ZN7DayTimeC2Ev+0xd08>
  5d0954:	e7959003 	ldr	r9, [r5, r3]
  5d0958:	e599b000 	ldr	fp, [r9]
  5d095c:	e21bb001 	ands	fp, fp, #1	; 0x1
  5d0960:	1afffec7 	bne	5d0484 <_ZN7DayTimeC2Ev+0x594>
  5d0964:	eaffffdf 	b	5d08e8 <_ZN7DayTimeC2Ev+0x9f8>
  5d0968:	e1a00009 	mov	r0, r9
  5d096c:	e79a300b 	ldr	r3, [sl, fp]
  5d0970:	e1a0e00f 	mov	lr, pc
  5d0974:	e593f008 	ldr	pc, [r3, #8]
  5d0978:	e79a300b 	ldr	r3, [sl, fp]
  5d097c:	e1a00009 	mov	r0, r9
  5d0980:	e1a0e00f 	mov	lr, pc
  5d0984:	e593f004 	ldr	pc, [r3, #4]
  5d0988:	eafffe9b 	b	5d03fc <_ZN7DayTimeC2Ev+0x50c>
  5d098c:	e1a00007 	mov	r0, r7
  5d0990:	e798300a 	ldr	r3, [r8, sl]
  5d0994:	e1a0e00f 	mov	lr, pc
  5d0998:	e593f008 	ldr	pc, [r3, #8]
  5d099c:	e798300a 	ldr	r3, [r8, sl]
  5d09a0:	e1a00007 	mov	r0, r7
  5d09a4:	e1a0e00f 	mov	lr, pc
  5d09a8:	e593f004 	ldr	pc, [r3, #4]
  5d09ac:	eafffe72 	b	5d037c <_ZN7DayTimeC2Ev+0x48c>
  5d09b0:	e1a00007 	mov	r0, r7
  5d09b4:	e798300a 	ldr	r3, [r8, sl]
  5d09b8:	e1a0e00f 	mov	lr, pc
  5d09bc:	e593f008 	ldr	pc, [r3, #8]
  5d09c0:	e798300a 	ldr	r3, [r8, sl]
  5d09c4:	e1a00007 	mov	r0, r7
  5d09c8:	e1a0e00f 	mov	lr, pc
  5d09cc:	e593f004 	ldr	pc, [r3, #4]
  5d09d0:	eafffe2a 	b	5d0280 <_ZN7DayTimeC2Ev+0x390>
  5d09d4:	e1a00007 	mov	r0, r7
  5d09d8:	e798300a 	ldr	r3, [r8, sl]
  5d09dc:	e1a0e00f 	mov	lr, pc
  5d09e0:	e593f008 	ldr	pc, [r3, #8]
  5d09e4:	e798300a 	ldr	r3, [r8, sl]
  5d09e8:	e1a00007 	mov	r0, r7
  5d09ec:	e1a0e00f 	mov	lr, pc
  5d09f0:	e593f004 	ldr	pc, [r3, #4]
  5d09f4:	eafffe04 	b	5d020c <_ZN7DayTimeC2Ev+0x31c>
  5d09f8:	e1a00008 	mov	r0, r8
  5d09fc:	e797300a 	ldr	r3, [r7, sl]
  5d0a00:	e1a0e00f 	mov	lr, pc
  5d0a04:	e593f008 	ldr	pc, [r3, #8]
  5d0a08:	e797300a 	ldr	r3, [r7, sl]
  5d0a0c:	e1a00008 	mov	r0, r8
  5d0a10:	e1a0e00f 	mov	lr, pc
  5d0a14:	e593f004 	ldr	pc, [r3, #4]
  5d0a18:	eafffdde 	b	5d0198 <_ZN7DayTimeC2Ev+0x2a8>
  5d0a1c:	e1a00005 	mov	r0, r5
  5d0a20:	e7973006 	ldr	r3, [r7, r6]
  5d0a24:	e1a0e00f 	mov	lr, pc
  5d0a28:	e593f008 	ldr	pc, [r3, #8]
  5d0a2c:	e7973006 	ldr	r3, [r7, r6]
  5d0a30:	e1a00005 	mov	r0, r5
  5d0a34:	e1a0e00f 	mov	lr, pc
  5d0a38:	e593f004 	ldr	pc, [r3, #4]
  5d0a3c:	eaffffa5 	b	5d08d8 <_ZN7DayTimeC2Ev+0x9e8>
  5d0a40:	e1a00007 	mov	r0, r7
  5d0a44:	e7953008 	ldr	r3, [r5, r8]
  5d0a48:	e1a0e00f 	mov	lr, pc
  5d0a4c:	e593f008 	ldr	pc, [r3, #8]
  5d0a50:	e7953008 	ldr	r3, [r5, r8]
  5d0a54:	e1a00007 	mov	r0, r7
  5d0a58:	e1a0e00f 	mov	lr, pc
  5d0a5c:	e593f004 	ldr	pc, [r3, #4]
  5d0a60:	eaffff63 	b	5d07f4 <_ZN7DayTimeC2Ev+0x904>
  5d0a64:	e1a00007 	mov	r0, r7
  5d0a68:	e79a3009 	ldr	r3, [sl, r9]
  5d0a6c:	e1a0e00f 	mov	lr, pc
  5d0a70:	e593f008 	ldr	pc, [r3, #8]
  5d0a74:	e79a3009 	ldr	r3, [sl, r9]
  5d0a78:	e1a00007 	mov	r0, r7
  5d0a7c:	e1a0e00f 	mov	lr, pc
  5d0a80:	e593f004 	ldr	pc, [r3, #4]
  5d0a84:	eaffff3d 	b	5d0780 <_ZN7DayTimeC2Ev+0x890>
  5d0a88:	e1a0000a 	mov	r0, sl
  5d0a8c:	e7973009 	ldr	r3, [r7, r9]
  5d0a90:	e1a0e00f 	mov	lr, pc
  5d0a94:	e593f008 	ldr	pc, [r3, #8]
  5d0a98:	e7973009 	ldr	r3, [r7, r9]
  5d0a9c:	e1a0000a 	mov	r0, sl
  5d0aa0:	e1a0e00f 	mov	lr, pc
  5d0aa4:	e593f004 	ldr	pc, [r3, #4]
  5d0aa8:	eaffff0f 	b	5d06ec <_ZN7DayTimeC2Ev+0x7fc>
  5d0aac:	e1a00007 	mov	r0, r7
  5d0ab0:	e79a3009 	ldr	r3, [sl, r9]
  5d0ab4:	e1a0e00f 	mov	lr, pc
  5d0ab8:	e593f008 	ldr	pc, [r3, #8]
  5d0abc:	e79a3009 	ldr	r3, [sl, r9]
  5d0ac0:	e1a00007 	mov	r0, r7
  5d0ac4:	e1a0e00f 	mov	lr, pc
  5d0ac8:	e593f004 	ldr	pc, [r3, #4]
  5d0acc:	eafffefb 	b	5d06c0 <_ZN7DayTimeC2Ev+0x7d0>
  5d0ad0:	e1a00009 	mov	r0, r9
  5d0ad4:	e79a300b 	ldr	r3, [sl, fp]
  5d0ad8:	e1a0e00f 	mov	lr, pc
  5d0adc:	e593f008 	ldr	pc, [r3, #8]
  5d0ae0:	e79a300b 	ldr	r3, [sl, fp]
  5d0ae4:	e1a00009 	mov	r0, r9
  5d0ae8:	e1a0e00f 	mov	lr, pc
  5d0aec:	e593f004 	ldr	pc, [r3, #4]
  5d0af0:	eafffed5 	b	5d064c <_ZN7DayTimeC2Ev+0x75c>
  5d0af4:	e1a0000a 	mov	r0, sl
  5d0af8:	e799300b 	ldr	r3, [r9, fp]
  5d0afc:	e1a0e00f 	mov	lr, pc
  5d0b00:	e593f008 	ldr	pc, [r3, #8]
  5d0b04:	e799300b 	ldr	r3, [r9, fp]
  5d0b08:	e1a0000a 	mov	r0, sl
  5d0b0c:	e1a0e00f 	mov	lr, pc
  5d0b10:	e593f004 	ldr	pc, [r3, #4]
  5d0b14:	eafffec1 	b	5d0620 <_ZN7DayTimeC2Ev+0x730>
  5d0b18:	e1a00009 	mov	r0, r9
  5d0b1c:	e79a300b 	ldr	r3, [sl, fp]
  5d0b20:	e1a0e00f 	mov	lr, pc
  5d0b24:	e593f008 	ldr	pc, [r3, #8]
  5d0b28:	e79a300b 	ldr	r3, [sl, fp]
  5d0b2c:	e1a00009 	mov	r0, r9
  5d0b30:	e1a0e00f 	mov	lr, pc
  5d0b34:	e593f004 	ldr	pc, [r3, #4]
  5d0b38:	e59400f4 	ldr	r0, [r4, #244]
  5d0b3c:	e3500000 	cmp	r0, #0	; 0x0
  5d0b40:	1afffe7f 	bne	5d0544 <_ZN7DayTimeC2Ev+0x654>
  5d0b44:	e59f00b0 	ldr	r0, [pc, #176]	; 5d0bfc <_ZN7DayTimeC2Ev+0xd0c>
  5d0b48:	e3a010a6 	mov	r1, #166	; 0xa6
  5d0b4c:	e59f20ac 	ldr	r2, [pc, #172]	; 5d0c00 <_ZN7DayTimeC2Ev+0xd10>
  5d0b50:	e59f30ac 	ldr	r3, [pc, #172]	; 5d0c04 <_ZN7DayTimeC2Ev+0xd14>
  5d0b54:	e08f0000 	add	r0, pc, r0
  5d0b58:	e08f2002 	add	r2, pc, r2
  5d0b5c:	e08f3003 	add	r3, pc, r3
  5d0b60:	ebf68206 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d0b64:	e59400f4 	ldr	r0, [r4, #244]
  5d0b68:	eafffe75 	b	5d0544 <_ZN7DayTimeC2Ev+0x654>
  5d0b6c:	e1a0000a 	mov	r0, sl
  5d0b70:	e799300b 	ldr	r3, [r9, fp]
  5d0b74:	e1a0e00f 	mov	lr, pc
  5d0b78:	e593f008 	ldr	pc, [r3, #8]
  5d0b7c:	e799300b 	ldr	r3, [r9, fp]
  5d0b80:	e1a0000a 	mov	r0, sl
  5d0b84:	e1a0e00f 	mov	lr, pc
  5d0b88:	e593f004 	ldr	pc, [r3, #4]
  5d0b8c:	eafffe5e 	b	5d050c <_ZN7DayTimeC2Ev+0x61c>
  5d0b90:	e59f0070 	ldr	r0, [pc, #112]	; 5d0c08 <_ZN7DayTimeC2Ev+0xd18>
  5d0b94:	e3a010a6 	mov	r1, #166	; 0xa6
  5d0b98:	e59f206c 	ldr	r2, [pc, #108]	; 5d0c0c <_ZN7DayTimeC2Ev+0xd1c>
  5d0b9c:	e59f306c 	ldr	r3, [pc, #108]	; 5d0c10 <_ZN7DayTimeC2Ev+0xd20>
  5d0ba0:	e08f0000 	add	r0, pc, r0
  5d0ba4:	e08f2002 	add	r2, pc, r2
  5d0ba8:	e08f3003 	add	r3, pc, r3
  5d0bac:	ebf681f3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d0bb0:	e59730d8 	ldr	r3, [r7, #216]
  5d0bb4:	eafffe6f 	b	5d0578 <_ZN7DayTimeC2Ev+0x688>
  5d0bb8:	e59f0054 	ldr	r0, [pc, #84]	; 5d0c14 <_ZN7DayTimeC2Ev+0xd24>
  5d0bbc:	e3a010a6 	mov	r1, #166	; 0xa6
  5d0bc0:	e59f2050 	ldr	r2, [pc, #80]	; 5d0c18 <_ZN7DayTimeC2Ev+0xd28>
  5d0bc4:	e59f3050 	ldr	r3, [pc, #80]	; 5d0c1c <_ZN7DayTimeC2Ev+0xd2c>
  5d0bc8:	e08f0000 	add	r0, pc, r0
  5d0bcc:	e08f2002 	add	r2, pc, r2
  5d0bd0:	e08f3003 	add	r3, pc, r3
  5d0bd4:	ebf681e9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d0bd8:	e59430f4 	ldr	r3, [r4, #244]
  5d0bdc:	eafffe6d 	b	5d0598 <_ZN7DayTimeC2Ev+0x6a8>
  5d0be0:	bed67c67 	.word	0xbed67c67
  5d0be4:	3f41c6e3 	.word	0x3f41c6e3
  5d0be8:	bf00654e 	.word	0xbf00654e
  5d0bec:	00004470 	.word	0x00004470
  5d0bf0:	000045e4 	.word	0x000045e4
  5d0bf4:	00001838 	.word	0x00001838
  5d0bf8:	00000f54 	.word	0x00000f54
  5d0bfc:	00759240 	.word	0x00759240
  5d0c00:	007818e4 	.word	0x007818e4
  5d0c04:	00759274 	.word	0x00759274
  5d0c08:	007591f4 	.word	0x007591f4
  5d0c0c:	00781be4 	.word	0x00781be4
  5d0c10:	00759228 	.word	0x00759228
  5d0c14:	007591cc 	.word	0x007591cc
  5d0c18:	00781870 	.word	0x00781870
  5d0c1c:	00759200 	.word	0x00759200
  5d0c20:	00759158 	.word	0x00759158
  5d0c24:	007817fc 	.word	0x007817fc
  5d0c28:	0075918c 	.word	0x0075918c
  5d0c2c:	e51f0014 	ldr	r0, [pc, #-20]	; 5d0c20 <_ZN7DayTimeC2Ev+0xd30>
  5d0c30:	e3a010a6 	mov	r1, #166	; 0xa6
  5d0c34:	e51f2018 	ldr	r2, [pc, #-24]	; 5d0c24 <_ZN7DayTimeC2Ev+0xd34>
  5d0c38:	e51f3018 	ldr	r3, [pc, #-24]	; 5d0c28 <_ZN7DayTimeC2Ev+0xd38>
  5d0c3c:	e08f0000 	add	r0, pc, r0
  5d0c40:	e08f2002 	add	r2, pc, r2
  5d0c44:	e08f3003 	add	r3, pc, r3
  5d0c48:	ebf681cc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d0c4c:	e59d102c 	ldr	r1, [sp, #44]
  5d0c50:	eafffe14 	b	5d04a8 <_ZN7DayTimeC2Ev+0x5b8>
