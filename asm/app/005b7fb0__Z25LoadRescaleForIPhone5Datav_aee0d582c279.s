/* _Z25LoadRescaleForIPhone5Datav
 * LoadRescaleForIPhone5Data()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2063
 * Address: 0x005b7fb0  Size: 0xab0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:LoadRescaleForIPhone5Data
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2063
 * Status: analysis listing
 */

005b7fb0 <_Z25LoadRescaleForIPhone5Datav>:
  5b7fb0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5b7fb4:	ed2d8b02 	vstmdb	sp!, {d8}
  5b7fb8:	e59f4a68 	ldr	r4, [pc, #2664]	; 5b8a28 <_Z25LoadRescaleForIPhone5Datav+0xa78>
  5b7fbc:	e59f1a68 	ldr	r1, [pc, #2664]	; 5b8a2c <_Z25LoadRescaleForIPhone5Datav+0xa7c>
  5b7fc0:	e24ddd27 	sub	sp, sp, #2496	; 0x9c0
  5b7fc4:	e08f4004 	add	r4, pc, r4
  5b7fc8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5b7fcc:	e59fca5c 	ldr	ip, [pc, #2652]	; 5b8a30 <_Z25LoadRescaleForIPhone5Datav+0xa80>
  5b7fd0:	e28d6f6a 	add	r6, sp, #424	; 0x1a8
  5b7fd4:	e7943001 	ldr	r3, [r4, r1]
  5b7fd8:	e2462004 	sub	r2, r6, #4	; 0x4
  5b7fdc:	e58d107c 	str	r1, [sp, #124]
  5b7fe0:	e59f1a4c 	ldr	r1, [pc, #2636]	; 5b8a34 <_Z25LoadRescaleForIPhone5Datav+0xa84>
  5b7fe4:	e5933000 	ldr	r3, [r3]
  5b7fe8:	e58d206c 	str	r2, [sp, #108]
  5b7fec:	e08f1001 	add	r1, pc, r1
  5b7ff0:	e3a02001 	mov	r2, #1	; 0x1
  5b7ff4:	e59d006c 	ldr	r0, [sp, #108]
  5b7ff8:	e58dc038 	str	ip, [sp, #56]
  5b7ffc:	e58d39c4 	str	r3, [sp, #2500]
  5b8000:	ebfdf88c 	bl	536238 <_ZN9ResStreamC1EPKci>
  5b8004:	e28d3f56 	add	r3, sp, #344	; 0x158
  5b8008:	e59d106c 	ldr	r1, [sp, #108]
  5b800c:	e2433004 	sub	r3, r3, #4	; 0x4
  5b8010:	e3a02000 	mov	r2, #0	; 0x0
  5b8014:	e1a00003 	mov	r0, r3
  5b8018:	e58d303c 	str	r3, [sp, #60]
  5b801c:	ebfdf492 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5b8020:	e59d003c 	ldr	r0, [sp, #60]
  5b8024:	ebfdf4ef 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5b8028:	e59d1038 	ldr	r1, [sp, #56]
  5b802c:	e7945001 	ldr	r5, [r4, r1]
  5b8030:	e285300c 	add	r3, r5, #12	; 0xc
  5b8034:	e58d316c 	str	r3, [sp, #364]
  5b8038:	e58d3164 	str	r3, [sp, #356]
  5b803c:	e58d3168 	str	r3, [sp, #360]
  5b8040:	e3500000 	cmp	r0, #0	; 0x0
  5b8044:	e58d0048 	str	r0, [sp, #72]
  5b8048:	da000105 	ble	5b8464 <_Z25LoadRescaleForIPhone5Datav+0x4b4>
  5b804c:	e28d3d17 	add	r3, sp, #1472	; 0x5c0
  5b8050:	e28d1f5a 	add	r1, sp, #360	; 0x168
  5b8054:	e2833008 	add	r3, r3, #8	; 0x8
  5b8058:	e58d3020 	str	r3, [sp, #32]
  5b805c:	e28d3f52 	add	r3, sp, #328	; 0x148
  5b8060:	e58d3074 	str	r3, [sp, #116]
  5b8064:	e59d3020 	ldr	r3, [sp, #32]
  5b8068:	e28d2098 	add	r2, sp, #152	; 0x98
  5b806c:	e58d101c 	str	r1, [sp, #28]
  5b8070:	e28dcf6a 	add	ip, sp, #424	; 0x1a8
  5b8074:	e2433004 	sub	r3, r3, #4	; 0x4
  5b8078:	e58d3020 	str	r3, [sp, #32]
  5b807c:	e59d301c 	ldr	r3, [sp, #28]
  5b8080:	e246600c 	sub	r6, r6, #12	; 0xc
  5b8084:	e58dc044 	str	ip, [sp, #68]
  5b8088:	e28dcf5e 	add	ip, sp, #376	; 0x178
  5b808c:	e2433004 	sub	r3, r3, #4	; 0x4
  5b8090:	e58d301c 	str	r3, [sp, #28]
  5b8094:	e59f399c 	ldr	r3, [pc, #2460]	; 5b8a38 <_Z25LoadRescaleForIPhone5Datav+0xa88>
  5b8098:	e58d2008 	str	r2, [sp, #8]
  5b809c:	e28d2f66 	add	r2, sp, #408	; 0x198
  5b80a0:	e58dc078 	str	ip, [sp, #120]
  5b80a4:	e08f3003 	add	r3, pc, r3
  5b80a8:	e58d2040 	str	r2, [sp, #64]
  5b80ac:	e59fc988 	ldr	ip, [pc, #2440]	; 5b8a3c <_Z25LoadRescaleForIPhone5Datav+0xa8c>
  5b80b0:	e59f2988 	ldr	r2, [pc, #2440]	; 5b8a40 <_Z25LoadRescaleForIPhone5Datav+0xa90>
  5b80b4:	e58d3054 	str	r3, [sp, #84]
  5b80b8:	e59f3984 	ldr	r3, [pc, #2436]	; 5b8a44 <_Z25LoadRescaleForIPhone5Datav+0xa94>
  5b80bc:	e59f1984 	ldr	r1, [pc, #2436]	; 5b8a48 <_Z25LoadRescaleForIPhone5Datav+0xa98>
  5b80c0:	e08f3003 	add	r3, pc, r3
  5b80c4:	e58d3058 	str	r3, [sp, #88]
  5b80c8:	e59f397c 	ldr	r3, [pc, #2428]	; 5b8a4c <_Z25LoadRescaleForIPhone5Datav+0xa9c>
  5b80cc:	e58d2030 	str	r2, [sp, #48]
  5b80d0:	e58dc02c 	str	ip, [sp, #44]
  5b80d4:	e08f3003 	add	r3, pc, r3
  5b80d8:	e59f2970 	ldr	r2, [pc, #2416]	; 5b8a50 <_Z25LoadRescaleForIPhone5Datav+0xaa0>
  5b80dc:	e59fc970 	ldr	ip, [pc, #2416]	; 5b8a54 <_Z25LoadRescaleForIPhone5Datav+0xaa4>
  5b80e0:	e58d1028 	str	r1, [sp, #40]
  5b80e4:	e58d305c 	str	r3, [sp, #92]
  5b80e8:	e59d1044 	ldr	r1, [sp, #68]
  5b80ec:	e59f3964 	ldr	r3, [pc, #2404]	; 5b8a58 <_Z25LoadRescaleForIPhone5Datav+0xaa8>
  5b80f0:	e2411008 	sub	r1, r1, #8	; 0x8
  5b80f4:	e58d204c 	str	r2, [sp, #76]
  5b80f8:	e58d1044 	str	r1, [sp, #68]
  5b80fc:	e08f3003 	add	r3, pc, r3
  5b8100:	e59d1040 	ldr	r1, [sp, #64]
  5b8104:	e58dc050 	str	ip, [sp, #80]
  5b8108:	e28dcf62 	add	ip, sp, #392	; 0x188
  5b810c:	e58d3060 	str	r3, [sp, #96]
  5b8110:	e3a03000 	mov	r3, #0	; 0x0
  5b8114:	e59d2008 	ldr	r2, [sp, #8]
  5b8118:	e241100c 	sub	r1, r1, #12	; 0xc
  5b811c:	e58d3014 	str	r3, [sp, #20]
  5b8120:	e58dc024 	str	ip, [sp, #36]
  5b8124:	e242200c 	sub	r2, r2, #12	; 0xc
  5b8128:	e59d3074 	ldr	r3, [sp, #116]
  5b812c:	e59dc078 	ldr	ip, [sp, #120]
  5b8130:	e58d1040 	str	r1, [sp, #64]
  5b8134:	e2433004 	sub	r3, r3, #4	; 0x4
  5b8138:	e58d200c 	str	r2, [sp, #12]
  5b813c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  5b8140:	e58d6084 	str	r6, [sp, #132]
  5b8144:	e28d2f66 	add	r2, sp, #408	; 0x198
  5b8148:	e58d1018 	str	r1, [sp, #24]
  5b814c:	e24cc008 	sub	ip, ip, #8	; 0x8
  5b8150:	e58d2080 	str	r2, [sp, #128]
  5b8154:	e58d3068 	str	r3, [sp, #104]
  5b8158:	e58dc070 	str	ip, [sp, #112]
  5b815c:	e59d3008 	ldr	r3, [sp, #8]
  5b8160:	e3a02b01 	mov	r2, #1024	; 0x400
  5b8164:	e59d1020 	ldr	r1, [sp, #32]
  5b8168:	e59d003c 	ldr	r0, [sp, #60]
  5b816c:	e2837024 	add	r7, r3, #36	; 0x24
  5b8170:	ebfdf4fe 	bl	535570 <_ZN10DataStream10ReadStringEPci>
  5b8174:	e59d1020 	ldr	r1, [sp, #32]
  5b8178:	e59d2044 	ldr	r2, [sp, #68]
  5b817c:	e59d0024 	ldr	r0, [sp, #36]
  5b8180:	eb1ad9e5 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5b8184:	e1a00007 	mov	r0, r7
  5b8188:	eb1a074e 	bl	c39ec8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1d8c>
  5b818c:	e59dc030 	ldr	ip, [sp, #48]
  5b8190:	e59d1028 	ldr	r1, [sp, #40]
  5b8194:	e3a03000 	mov	r3, #0	; 0x0
  5b8198:	e58d312c 	str	r3, [sp, #300]
  5b819c:	e794000c 	ldr	r0, [r4, ip]
  5b81a0:	e794c001 	ldr	ip, [r4, r1]
  5b81a4:	e1a01003 	mov	r1, r3
  5b81a8:	e5cd3130 	strb	r3, [sp, #304]
  5b81ac:	e28cc008 	add	ip, ip, #8	; 0x8
  5b81b0:	e58dc0bc 	str	ip, [sp, #188]
  5b81b4:	e59dc008 	ldr	ip, [sp, #8]
  5b81b8:	e5902004 	ldr	r2, [r0, #4]
  5b81bc:	e24c6004 	sub	r6, ip, #4	; 0x4
  5b81c0:	e59dc018 	ldr	ip, [sp, #24]
  5b81c4:	e5cd3131 	strb	r3, [sp, #305]
  5b81c8:	e28c5004 	add	r5, ip, #4	; 0x4
  5b81cc:	e58d208c 	str	r2, [sp, #140]
  5b81d0:	e58d3134 	str	r3, [sp, #308]
  5b81d4:	e58d3138 	str	r3, [sp, #312]
  5b81d8:	e58d313c 	str	r3, [sp, #316]
  5b81dc:	e58d3140 	str	r3, [sp, #320]
  5b81e0:	e59dc00c 	ldr	ip, [sp, #12]
  5b81e4:	e512200c 	ldr	r2, [r2, #-12]
  5b81e8:	e5900008 	ldr	r0, [r0, #8]
  5b81ec:	e78c0002 	str	r0, [ip, r2]
  5b81f0:	e58d3090 	str	r3, [sp, #144]
  5b81f4:	e59d308c 	ldr	r3, [sp, #140]
  5b81f8:	e513000c 	ldr	r0, [r3, #-12]
  5b81fc:	e08c0000 	add	r0, ip, r0
  5b8200:	eb1a4198 	bl	c48868 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1072c>
  5b8204:	e59d102c 	ldr	r1, [sp, #44]
  5b8208:	e3a02008 	mov	r2, #8	; 0x8
  5b820c:	e1a00006 	mov	r0, r6
  5b8210:	e7943001 	ldr	r3, [r4, r1]
  5b8214:	e59d1024 	ldr	r1, [sp, #36]
  5b8218:	e283c020 	add	ip, r3, #32	; 0x20
  5b821c:	e283300c 	add	r3, r3, #12	; 0xc
  5b8220:	e58dc0bc 	str	ip, [sp, #188]
  5b8224:	e58d308c 	str	r3, [sp, #140]
  5b8228:	eb1abcf5 	bl	c67604 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2f4c8>
  5b822c:	e1a00007 	mov	r0, r7
  5b8230:	e1a01006 	mov	r1, r6
  5b8234:	eb1a418b 	bl	c48868 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1072c>
  5b8238:	e59d101c 	ldr	r1, [sp, #28]
  5b823c:	e59d000c 	ldr	r0, [sp, #12]
  5b8240:	eb1a5c58 	bl	c4f3a8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1726c>
  5b8244:	e59d1018 	ldr	r1, [sp, #24]
  5b8248:	eb1a5c56 	bl	c4f3a8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1726c>
  5b824c:	e1a01005 	mov	r1, r5
  5b8250:	eb1a5c54 	bl	c4f3a8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1726c>
  5b8254:	e59d1040 	ldr	r1, [sp, #64]
  5b8258:	eb1a4cd0 	bl	c4b5a0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13464>
  5b825c:	e1a00005 	mov	r0, r5
  5b8260:	e59d1054 	ldr	r1, [sp, #84]
  5b8264:	eb1ad907 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  5b8268:	e59d1058 	ldr	r1, [sp, #88]
  5b826c:	e3500000 	cmp	r0, #0	; 0x0
  5b8270:	e1a00005 	mov	r0, r5
  5b8274:	03a09000 	moveq	r9, #0	; 0x0
  5b8278:	eb1ad902 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  5b827c:	e59d105c 	ldr	r1, [sp, #92]
  5b8280:	e3500000 	cmp	r0, #0	; 0x0
  5b8284:	e1a00005 	mov	r0, r5
  5b8288:	03a09001 	moveq	r9, #1	; 0x1
  5b828c:	eb1ad8fd 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  5b8290:	e59d1060 	ldr	r1, [sp, #96]
  5b8294:	e3500000 	cmp	r0, #0	; 0x0
  5b8298:	e1a00005 	mov	r0, r5
  5b829c:	03a09002 	moveq	r9, #2	; 0x2
  5b82a0:	eb1ad8f8 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  5b82a4:	e3500000 	cmp	r0, #0	; 0x0
  5b82a8:	e59d001c 	ldr	r0, [sp, #28]
  5b82ac:	03a09003 	moveq	r9, #3	; 0x3
  5b82b0:	16ef2079 	uxtbne	r2, r9
  5b82b4:	058d9034 	streq	r9, [sp, #52]
  5b82b8:	158d2034 	strne	r2, [sp, #52]
  5b82bc:	eb003e74 	bl	5c7c94 <_ZN15MyHostInterfaceD0Ev+0x2a4>
  5b82c0:	e2803004 	add	r3, r0, #4	; 0x4
  5b82c4:	e58d3010 	str	r3, [sp, #16]
  5b82c8:	e5905008 	ldr	r5, [r0, #8]
  5b82cc:	e1a0b000 	mov	fp, r0
  5b82d0:	e1a08003 	mov	r8, r3
  5b82d4:	e3550000 	cmp	r5, #0	; 0x0
  5b82d8:	0a000011 	beq	5b8324 <_Z25LoadRescaleForIPhone5Datav+0x374>
  5b82dc:	e59da168 	ldr	sl, [sp, #360]
  5b82e0:	e51a700c 	ldr	r7, [sl, #-12]
  5b82e4:	e5953010 	ldr	r3, [r5, #16]
  5b82e8:	e1a0100a 	mov	r1, sl
  5b82ec:	e1a00003 	mov	r0, r3
  5b82f0:	e513600c 	ldr	r6, [r3, #-12]
  5b82f4:	e1570006 	cmp	r7, r6
  5b82f8:	31a02007 	movcc	r2, r7
  5b82fc:	21a02006 	movcs	r2, r6
  5b8300:	ebf6e283 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5b8304:	e3500000 	cmp	r0, #0	; 0x0
  5b8308:	00670006 	rsbeq	r0, r7, r6
  5b830c:	e3500000 	cmp	r0, #0	; 0x0
  5b8310:	a1a08005 	movge	r8, r5
  5b8314:	b595500c 	ldrlt	r5, [r5, #12]
  5b8318:	a5955008 	ldrge	r5, [r5, #8]
  5b831c:	e3550000 	cmp	r5, #0	; 0x0
  5b8320:	1affffef 	bne	5b82e4 <_Z25LoadRescaleForIPhone5Datav+0x334>
  5b8324:	e59dc010 	ldr	ip, [sp, #16]
  5b8328:	e1a05008 	mov	r5, r8
  5b832c:	e15c0008 	cmp	ip, r8
  5b8330:	0a00006b 	beq	5b84e4 <_Z25LoadRescaleForIPhone5Datav+0x534>
  5b8334:	e59d2168 	ldr	r2, [sp, #360]
  5b8338:	e5983010 	ldr	r3, [r8, #16]
  5b833c:	e1a00002 	mov	r0, r2
  5b8340:	e512600c 	ldr	r6, [r2, #-12]
  5b8344:	e1a01003 	mov	r1, r3
  5b8348:	e513700c 	ldr	r7, [r3, #-12]
  5b834c:	e1570006 	cmp	r7, r6
  5b8350:	31a02007 	movcc	r2, r7
  5b8354:	21a02006 	movcs	r2, r6
  5b8358:	ebf6e26d 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5b835c:	e3500000 	cmp	r0, #0	; 0x0
  5b8360:	00670006 	rsbeq	r0, r7, r6
  5b8364:	e3500000 	cmp	r0, #0	; 0x0
  5b8368:	ba00005d 	blt	5b84e4 <_Z25LoadRescaleForIPhone5Datav+0x534>
  5b836c:	e5956018 	ldr	r6, [r5, #24]
  5b8370:	ed9d8a63 	flds	s16, [sp, #396]
  5b8374:	e595701c 	ldr	r7, [r5, #28]
  5b8378:	e1560007 	cmp	r6, r7
  5b837c:	0a000122 	beq	5b880c <_Z25LoadRescaleForIPhone5Datav+0x85c>
  5b8380:	e3560000 	cmp	r6, #0	; 0x0
  5b8384:	159d1034 	ldrne	r1, [sp, #52]
  5b8388:	1d868a01 	fstsne	s16, [r6, #4]
  5b838c:	15c61000 	strbne	r1, [r6]
  5b8390:	15956018 	ldrne	r6, [r5, #24]
  5b8394:	e2866008 	add	r6, r6, #8	; 0x8
  5b8398:	e5856018 	str	r6, [r5, #24]
  5b839c:	e59d3038 	ldr	r3, [sp, #56]
  5b83a0:	e59d104c 	ldr	r1, [sp, #76]
  5b83a4:	e59d60b8 	ldr	r6, [sp, #184]
  5b83a8:	e59dc02c 	ldr	ip, [sp, #44]
  5b83ac:	e7945003 	ldr	r5, [r4, r3]
  5b83b0:	e246600c 	sub	r6, r6, #12	; 0xc
  5b83b4:	e7942001 	ldr	r2, [r4, r1]
  5b83b8:	e794300c 	ldr	r3, [r4, ip]
  5b83bc:	e1560005 	cmp	r6, r5
  5b83c0:	e2822008 	add	r2, r2, #8	; 0x8
  5b83c4:	e58d2094 	str	r2, [sp, #148]
  5b83c8:	e2831020 	add	r1, r3, #32	; 0x20
  5b83cc:	e283300c 	add	r3, r3, #12	; 0xc
  5b83d0:	e58d10bc 	str	r1, [sp, #188]
  5b83d4:	e58d308c 	str	r3, [sp, #140]
  5b83d8:	1a000189 	bne	5b8a04 <_Z25LoadRescaleForIPhone5Datav+0xa54>
  5b83dc:	e59d2050 	ldr	r2, [sp, #80]
  5b83e0:	e59dc008 	ldr	ip, [sp, #8]
  5b83e4:	e7943002 	ldr	r3, [r4, r2]
  5b83e8:	e28c0018 	add	r0, ip, #24	; 0x18
  5b83ec:	e2833008 	add	r3, r3, #8	; 0x8
  5b83f0:	e58d3094 	str	r3, [sp, #148]
  5b83f4:	eb1a0f37 	bl	c3c0d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3f9c>
  5b83f8:	e59d1030 	ldr	r1, [sp, #48]
  5b83fc:	e59d3028 	ldr	r3, [sp, #40]
  5b8400:	e59dc008 	ldr	ip, [sp, #8]
  5b8404:	e7942001 	ldr	r2, [r4, r1]
  5b8408:	e7941003 	ldr	r1, [r4, r3]
  5b840c:	e28c0024 	add	r0, ip, #36	; 0x24
  5b8410:	e59dc00c 	ldr	ip, [sp, #12]
  5b8414:	e5923004 	ldr	r3, [r2, #4]
  5b8418:	e2811008 	add	r1, r1, #8	; 0x8
  5b841c:	e5922008 	ldr	r2, [r2, #8]
  5b8420:	e58d308c 	str	r3, [sp, #140]
  5b8424:	e513300c 	ldr	r3, [r3, #-12]
  5b8428:	e78c2003 	str	r2, [ip, r3]
  5b842c:	e3a03000 	mov	r3, #0	; 0x0
  5b8430:	e58d10bc 	str	r1, [sp, #188]
  5b8434:	e58d3090 	str	r3, [sp, #144]
  5b8438:	eb1a0665 	bl	c39dd4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1c98>
  5b843c:	e59d6188 	ldr	r6, [sp, #392]
  5b8440:	e246600c 	sub	r6, r6, #12	; 0xc
  5b8444:	e1550006 	cmp	r5, r6
  5b8448:	1a000163 	bne	5b89dc <_Z25LoadRescaleForIPhone5Datav+0xa2c>
  5b844c:	e59d3014 	ldr	r3, [sp, #20]
  5b8450:	e59dc048 	ldr	ip, [sp, #72]
  5b8454:	e2833001 	add	r3, r3, #1	; 0x1
  5b8458:	e58d3014 	str	r3, [sp, #20]
  5b845c:	e153000c 	cmp	r3, ip
  5b8460:	1affff3d 	bne	5b815c <_Z25LoadRescaleForIPhone5Datav+0x1ac>
  5b8464:	e59d003c 	ldr	r0, [sp, #60]
  5b8468:	ebfdf7d5 	bl	5363c4 <_ZN6Stream5CloseEv>
  5b846c:	e59d006c 	ldr	r0, [sp, #108]
  5b8470:	ebfde8b1 	bl	53273c <_ZN12BufferStream5CloseEv>
  5b8474:	e59d616c 	ldr	r6, [sp, #364]
  5b8478:	e246600c 	sub	r6, r6, #12	; 0xc
  5b847c:	e1560005 	cmp	r6, r5
  5b8480:	1a00014b 	bne	5b89b4 <_Z25LoadRescaleForIPhone5Datav+0xa04>
  5b8484:	e59d6168 	ldr	r6, [sp, #360]
  5b8488:	e246600c 	sub	r6, r6, #12	; 0xc
  5b848c:	e1560005 	cmp	r6, r5
  5b8490:	1a00013d 	bne	5b898c <_Z25LoadRescaleForIPhone5Datav+0x9dc>
  5b8494:	e59d6164 	ldr	r6, [sp, #356]
  5b8498:	e246600c 	sub	r6, r6, #12	; 0xc
  5b849c:	e1560005 	cmp	r6, r5
  5b84a0:	1a00012f 	bne	5b8964 <_Z25LoadRescaleForIPhone5Datav+0x9b4>
  5b84a4:	e59f35b0 	ldr	r3, [pc, #1456]	; 5b8a5c <_Z25LoadRescaleForIPhone5Datav+0xaac>
  5b84a8:	e59d006c 	ldr	r0, [sp, #108]
  5b84ac:	e7943003 	ldr	r3, [r4, r3]
  5b84b0:	e2833008 	add	r3, r3, #8	; 0x8
  5b84b4:	e58d3154 	str	r3, [sp, #340]
  5b84b8:	ebfdf791 	bl	536304 <_ZN9ResStreamD1Ev>
  5b84bc:	e59d107c 	ldr	r1, [sp, #124]
  5b84c0:	e59d29c4 	ldr	r2, [sp, #2500]
  5b84c4:	e7943001 	ldr	r3, [r4, r1]
  5b84c8:	e5933000 	ldr	r3, [r3]
  5b84cc:	e1520003 	cmp	r2, r3
  5b84d0:	1a000122 	bne	5b8960 <_Z25LoadRescaleForIPhone5Datav+0x9b0>
  5b84d4:	e28ddf73 	add	sp, sp, #460	; 0x1cc
  5b84d8:	e28ddb02 	add	sp, sp, #2048	; 0x800
  5b84dc:	ecbd8b02 	vldmia	sp!, {d8}
  5b84e0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5b84e4:	e59d1018 	ldr	r1, [sp, #24]
  5b84e8:	e59d0068 	ldr	r0, [sp, #104]
  5b84ec:	eb1adc32 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  5b84f0:	e59d1010 	ldr	r1, [sp, #16]
  5b84f4:	e3a03000 	mov	r3, #0	; 0x0
  5b84f8:	e58d314c 	str	r3, [sp, #332]
  5b84fc:	e1510008 	cmp	r1, r8
  5b8500:	e58d3148 	str	r3, [sp, #328]
  5b8504:	e58d3150 	str	r3, [sp, #336]
  5b8508:	0a000048 	beq	5b8630 <_Z25LoadRescaleForIPhone5Datav+0x680>
  5b850c:	e59d6144 	ldr	r6, [sp, #324]
  5b8510:	e5987010 	ldr	r7, [r8, #16]
  5b8514:	e1a00006 	mov	r0, r6
  5b8518:	e516300c 	ldr	r3, [r6, #-12]
  5b851c:	e1a01007 	mov	r1, r7
  5b8520:	e58d3064 	str	r3, [sp, #100]
  5b8524:	e517a00c 	ldr	sl, [r7, #-12]
  5b8528:	e15a0003 	cmp	sl, r3
  5b852c:	31a0300a 	movcc	r3, sl
  5b8530:	e58d3004 	str	r3, [sp, #4]
  5b8534:	e1a02003 	mov	r2, r3
  5b8538:	ebf6e1f5 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5b853c:	e59d3004 	ldr	r3, [sp, #4]
  5b8540:	e3500000 	cmp	r0, #0	; 0x0
  5b8544:	059dc064 	ldreq	ip, [sp, #100]
  5b8548:	006a000c 	rsbeq	r0, sl, ip
  5b854c:	e3500000 	cmp	r0, #0	; 0x0
  5b8550:	ba000016 	blt	5b85b0 <_Z25LoadRescaleForIPhone5Datav+0x600>
  5b8554:	e1a01006 	mov	r1, r6
  5b8558:	e1a00007 	mov	r0, r7
  5b855c:	e1a02003 	mov	r2, r3
  5b8560:	ebf6e1eb 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5b8564:	e3500000 	cmp	r0, #0	; 0x0
  5b8568:	059d1064 	ldreq	r1, [sp, #100]
  5b856c:	0061000a 	rsbeq	r0, r1, sl
  5b8570:	e3500000 	cmp	r0, #0	; 0x0
  5b8574:	ba00004e 	blt	5b86b4 <_Z25LoadRescaleForIPhone5Datav+0x704>
  5b8578:	e59dc038 	ldr	ip, [sp, #56]
  5b857c:	e246600c 	sub	r6, r6, #12	; 0xc
  5b8580:	e794300c 	ldr	r3, [r4, ip]
  5b8584:	e1560003 	cmp	r6, r3
  5b8588:	0affff77 	beq	5b836c <_Z25LoadRescaleForIPhone5Datav+0x3bc>
  5b858c:	e2860008 	add	r0, r6, #8	; 0x8
  5b8590:	e3e01000 	mvn	r1, #0	; 0x0
  5b8594:	eb1b2e51 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5b8598:	e3500000 	cmp	r0, #0	; 0x0
  5b859c:	caffff72 	bgt	5b836c <_Z25LoadRescaleForIPhone5Datav+0x3bc>
  5b85a0:	e1a00006 	mov	r0, r6
  5b85a4:	e59d1084 	ldr	r1, [sp, #132]
  5b85a8:	eb1ad671 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5b85ac:	eaffff6e 	b	5b836c <_Z25LoadRescaleForIPhone5Datav+0x3bc>
  5b85b0:	e59b300c 	ldr	r3, [fp, #12]
  5b85b4:	e1580003 	cmp	r8, r3
  5b85b8:	01a01008 	moveq	r1, r8
  5b85bc:	0a000082 	beq	5b87cc <_Z25LoadRescaleForIPhone5Datav+0x81c>
  5b85c0:	e1a00008 	mov	r0, r8
  5b85c4:	eb1a1b5d 	bl	c3f340 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7204>
  5b85c8:	e59d3144 	ldr	r3, [sp, #324]
  5b85cc:	e1a01003 	mov	r1, r3
  5b85d0:	e513700c 	ldr	r7, [r3, #-12]
  5b85d4:	e5902010 	ldr	r2, [r0, #16]
  5b85d8:	e1a05000 	mov	r5, r0
  5b85dc:	e1a00002 	mov	r0, r2
  5b85e0:	e512600c 	ldr	r6, [r2, #-12]
  5b85e4:	e1570006 	cmp	r7, r6
  5b85e8:	31a02007 	movcc	r2, r7
  5b85ec:	21a02006 	movcs	r2, r6
  5b85f0:	ebf6e1c7 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5b85f4:	e3500000 	cmp	r0, #0	; 0x0
  5b85f8:	00670006 	rsbeq	r0, r7, r6
  5b85fc:	e3500000 	cmp	r0, #0	; 0x0
  5b8600:	ba000014 	blt	5b8658 <_Z25LoadRescaleForIPhone5Datav+0x6a8>
  5b8604:	e59d0078 	ldr	r0, [sp, #120]
  5b8608:	e1a0100b 	mov	r1, fp
  5b860c:	e59d2068 	ldr	r2, [sp, #104]
  5b8610:	eb003ac4 	bl	5c7128 <_ZNSt8_Rb_treeISsSt4pairIKSsSt6vectorI15FlashElementFixSaIS3_EEESt10_Select1stIS6_ESt4lessISsESaIS6_EE16_M_insert_uniqueERKS6_>
  5b8614:	e59d5178 	ldr	r5, [sp, #376]
  5b8618:	e59d0148 	ldr	r0, [sp, #328]
  5b861c:	e3500000 	cmp	r0, #0	; 0x0
  5b8620:	0a000000 	beq	5b8628 <_Z25LoadRescaleForIPhone5Datav+0x678>
  5b8624:	ebf7500e 	bl	38c664 <_ZdlPv>
  5b8628:	e59d6144 	ldr	r6, [sp, #324]
  5b862c:	eaffffd1 	b	5b8578 <_Z25LoadRescaleForIPhone5Datav+0x5c8>
  5b8630:	e59b3014 	ldr	r3, [fp, #20]
  5b8634:	e3530000 	cmp	r3, #0	; 0x0
  5b8638:	1a000039 	bne	5b8724 <_Z25LoadRescaleForIPhone5Datav+0x774>
  5b863c:	e59d0070 	ldr	r0, [sp, #112]
  5b8640:	e1a0100b 	mov	r1, fp
  5b8644:	e59d2068 	ldr	r2, [sp, #104]
  5b8648:	eb003ab6 	bl	5c7128 <_ZNSt8_Rb_treeISsSt4pairIKSsSt6vectorI15FlashElementFixSaIS3_EEESt10_Select1stIS6_ESt4lessISsESaIS6_EE16_M_insert_uniqueERKS6_>
  5b864c:	e59d5170 	ldr	r5, [sp, #368]
  5b8650:	e59d0148 	ldr	r0, [sp, #328]
  5b8654:	eafffff0 	b	5b861c <_Z25LoadRescaleForIPhone5Datav+0x66c>
  5b8658:	e595100c 	ldr	r1, [r5, #12]
  5b865c:	e3510000 	cmp	r1, #0	; 0x0
  5b8660:	0a000062 	beq	5b87f0 <_Z25LoadRescaleForIPhone5Datav+0x840>
  5b8664:	e3a00020 	mov	r0, #32	; 0x20
  5b8668:	ebf74ffb 	bl	38c65c <_Znwj>
  5b866c:	e1a05000 	mov	r5, r0
  5b8670:	e2900010 	adds	r0, r0, #16	; 0x10
  5b8674:	0a000004 	beq	5b868c <_Z25LoadRescaleForIPhone5Datav+0x6dc>
  5b8678:	e59d1068 	ldr	r1, [sp, #104]
  5b867c:	eb1adbce 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  5b8680:	e2850014 	add	r0, r5, #20	; 0x14
  5b8684:	e59d1074 	ldr	r1, [sp, #116]
  5b8688:	eb0039d5 	bl	5c6de4 <_ZNSt6vectorI15FlashElementFixSaIS0_EEC1ERKS2_>
  5b868c:	e59d3010 	ldr	r3, [sp, #16]
  5b8690:	e1a02008 	mov	r2, r8
  5b8694:	e3a00001 	mov	r0, #1	; 0x1
  5b8698:	e1a01005 	mov	r1, r5
  5b869c:	eb1a1b4e 	bl	c3f3dc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x72a0>
  5b86a0:	e59b3014 	ldr	r3, [fp, #20]
  5b86a4:	e2833001 	add	r3, r3, #1	; 0x1
  5b86a8:	e58b3014 	str	r3, [fp, #20]
  5b86ac:	e59d0148 	ldr	r0, [sp, #328]
  5b86b0:	eaffffd9 	b	5b861c <_Z25LoadRescaleForIPhone5Datav+0x66c>
  5b86b4:	e59b3010 	ldr	r3, [fp, #16]
  5b86b8:	e1580003 	cmp	r8, r3
  5b86bc:	0a00009f 	beq	5b8940 <_Z25LoadRescaleForIPhone5Datav+0x990>
  5b86c0:	e1a00008 	mov	r0, r8
  5b86c4:	eb1a1afe 	bl	c3f2c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7188>
  5b86c8:	e59d3144 	ldr	r3, [sp, #324]
  5b86cc:	e513600c 	ldr	r6, [r3, #-12]
  5b86d0:	e5902010 	ldr	r2, [r0, #16]
  5b86d4:	e1a05000 	mov	r5, r0
  5b86d8:	e1a00003 	mov	r0, r3
  5b86dc:	e1a01002 	mov	r1, r2
  5b86e0:	e512700c 	ldr	r7, [r2, #-12]
  5b86e4:	e1570006 	cmp	r7, r6
  5b86e8:	31a02007 	movcc	r2, r7
  5b86ec:	21a02006 	movcs	r2, r6
  5b86f0:	ebf6e187 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5b86f4:	e3500000 	cmp	r0, #0	; 0x0
  5b86f8:	00670006 	rsbeq	r0, r7, r6
  5b86fc:	e3500000 	cmp	r0, #0	; 0x0
  5b8700:	ba00002d 	blt	5b87bc <_Z25LoadRescaleForIPhone5Datav+0x80c>
  5b8704:	e59d2024 	ldr	r2, [sp, #36]
  5b8708:	e1a0100b 	mov	r1, fp
  5b870c:	e2420008 	sub	r0, r2, #8	; 0x8
  5b8710:	e59d2068 	ldr	r2, [sp, #104]
  5b8714:	eb003a83 	bl	5c7128 <_ZNSt8_Rb_treeISsSt4pairIKSsSt6vectorI15FlashElementFixSaIS3_EEESt10_Select1stIS6_ESt4lessISsESaIS6_EE16_M_insert_uniqueERKS6_>
  5b8718:	e59d5180 	ldr	r5, [sp, #384]
  5b871c:	e59d0148 	ldr	r0, [sp, #328]
  5b8720:	eaffffbd 	b	5b861c <_Z25LoadRescaleForIPhone5Datav+0x66c>
  5b8724:	e59b6010 	ldr	r6, [fp, #16]
  5b8728:	e59d3144 	ldr	r3, [sp, #324]
  5b872c:	e5962010 	ldr	r2, [r6, #16]
  5b8730:	e1a01003 	mov	r1, r3
  5b8734:	e513700c 	ldr	r7, [r3, #-12]
  5b8738:	e1a00002 	mov	r0, r2
  5b873c:	e512500c 	ldr	r5, [r2, #-12]
  5b8740:	e1570005 	cmp	r7, r5
  5b8744:	31a02007 	movcc	r2, r7
  5b8748:	21a02005 	movcs	r2, r5
  5b874c:	ebf6e170 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5b8750:	e3500000 	cmp	r0, #0	; 0x0
  5b8754:	00670005 	rsbeq	r0, r7, r5
  5b8758:	e3500000 	cmp	r0, #0	; 0x0
  5b875c:	aaffffb6 	bge	5b863c <_Z25LoadRescaleForIPhone5Datav+0x68c>
  5b8760:	e59d2010 	ldr	r2, [sp, #16]
  5b8764:	e1520006 	cmp	r2, r6
  5b8768:	0a00001e 	beq	5b87e8 <_Z25LoadRescaleForIPhone5Datav+0x838>
  5b876c:	e59d0068 	ldr	r0, [sp, #104]
  5b8770:	e2861010 	add	r1, r6, #16	; 0x10
  5b8774:	eb1ad71a 	bl	c6e3e4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x362a8>
  5b8778:	e3500000 	cmp	r0, #0	; 0x0
  5b877c:	a3a07000 	movge	r7, #0	; 0x0
  5b8780:	ba000018 	blt	5b87e8 <_Z25LoadRescaleForIPhone5Datav+0x838>
  5b8784:	e3a00020 	mov	r0, #32	; 0x20
  5b8788:	ebf74fb3 	bl	38c65c <_Znwj>
  5b878c:	e1a05000 	mov	r5, r0
  5b8790:	e2900010 	adds	r0, r0, #16	; 0x10
  5b8794:	0a000004 	beq	5b87ac <_Z25LoadRescaleForIPhone5Datav+0x7fc>
  5b8798:	e59d1068 	ldr	r1, [sp, #104]
  5b879c:	eb1adb86 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  5b87a0:	e2850014 	add	r0, r5, #20	; 0x14
  5b87a4:	e59d1074 	ldr	r1, [sp, #116]
  5b87a8:	eb00398d 	bl	5c6de4 <_ZNSt6vectorI15FlashElementFixSaIS0_EEC1ERKS2_>
  5b87ac:	e1a00007 	mov	r0, r7
  5b87b0:	e1a02006 	mov	r2, r6
  5b87b4:	e59d3010 	ldr	r3, [sp, #16]
  5b87b8:	eaffffb6 	b	5b8698 <_Z25LoadRescaleForIPhone5Datav+0x6e8>
  5b87bc:	e598100c 	ldr	r1, [r8, #12]
  5b87c0:	e3510000 	cmp	r1, #0	; 0x0
  5b87c4:	11a01005 	movne	r1, r5
  5b87c8:	0a000055 	beq	5b8924 <_Z25LoadRescaleForIPhone5Datav+0x974>
  5b87cc:	e1a0000b 	mov	r0, fp
  5b87d0:	e1a02001 	mov	r2, r1
  5b87d4:	e59d3068 	ldr	r3, [sp, #104]
  5b87d8:	eb003a2c 	bl	5c7090 <_ZNSt8_Rb_treeISsSt4pairIKSsSt6vectorI15FlashElementFixSaIS3_EEESt10_Select1stIS6_ESt4lessISsESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  5b87dc:	e1a05000 	mov	r5, r0
  5b87e0:	e59d0148 	ldr	r0, [sp, #328]
  5b87e4:	eaffff8c 	b	5b861c <_Z25LoadRescaleForIPhone5Datav+0x66c>
  5b87e8:	e3a07001 	mov	r7, #1	; 0x1
  5b87ec:	eaffffe4 	b	5b8784 <_Z25LoadRescaleForIPhone5Datav+0x7d4>
  5b87f0:	e1a02005 	mov	r2, r5
  5b87f4:	e1a0000b 	mov	r0, fp
  5b87f8:	e59d3068 	ldr	r3, [sp, #104]
  5b87fc:	eb003a23 	bl	5c7090 <_ZNSt8_Rb_treeISsSt4pairIKSsSt6vectorI15FlashElementFixSaIS3_EEESt10_Select1stIS6_ESt4lessISsESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  5b8800:	e1a05000 	mov	r5, r0
  5b8804:	e59d0148 	ldr	r0, [sp, #328]
  5b8808:	eaffff83 	b	5b861c <_Z25LoadRescaleForIPhone5Datav+0x66c>
  5b880c:	e5953014 	ldr	r3, [r5, #20]
  5b8810:	e0633006 	rsb	r3, r3, r6
  5b8814:	e1b0a1c3 	asrs	sl, r3, #3
  5b8818:	03a02001 	moveq	r2, #1	; 0x1
  5b881c:	1a00003b 	bne	5b8910 <_Z25LoadRescaleForIPhone5Datav+0x960>
  5b8820:	e3e0320e 	mvn	r3, #-536870912	; 0xe0000000
  5b8824:	e1520003 	cmp	r2, r3
  5b8828:	31a03002 	movcc	r3, r2
  5b882c:	e3530000 	cmp	r3, #0	; 0x0
  5b8830:	01a08003 	moveq	r8, r3
  5b8834:	01a0b008 	moveq	fp, r8
  5b8838:	0a000003 	beq	5b884c <_Z25LoadRescaleForIPhone5Datav+0x89c>
  5b883c:	e1a0b183 	lsl	fp, r3, #3
  5b8840:	e1a0000b 	mov	r0, fp
  5b8844:	ebf74f84 	bl	38c65c <_Znwj>
  5b8848:	e1a08000 	mov	r8, r0
  5b884c:	e098318a 	adds	r3, r8, sl, lsl #3
  5b8850:	1d838a01 	fstsne	s16, [r3, #4]
  5b8854:	159d2034 	ldrne	r2, [sp, #52]
  5b8858:	17c8218a 	strbne	r2, [r8, sl, lsl #3]
  5b885c:	e595a014 	ldr	sl, [r5, #20]
  5b8860:	e156000a 	cmp	r6, sl
  5b8864:	01a03008 	moveq	r3, r8
  5b8868:	0a00000d 	beq	5b88a4 <_Z25LoadRescaleForIPhone5Datav+0x8f4>
  5b886c:	e28a2008 	add	r2, sl, #8	; 0x8
  5b8870:	e3a03000 	mov	r3, #0	; 0x0
  5b8874:	e0622007 	rsb	r2, r2, r7
  5b8878:	e3c22007 	bic	r2, r2, #7	; 0x7
  5b887c:	e282e008 	add	lr, r2, #8	; 0x8
  5b8880:	e0982003 	adds	r2, r8, r3
  5b8884:	108a1003 	addne	r1, sl, r3
  5b8888:	e2833008 	add	r3, r3, #8	; 0x8
  5b888c:	18910003 	ldmne	r1, {r0, r1}
  5b8890:	18820003 	stmne	r2, {r0, r1}
  5b8894:	e153000e 	cmp	r3, lr
  5b8898:	1afffff8 	bne	5b8880 <_Z25LoadRescaleForIPhone5Datav+0x8d0>
  5b889c:	e08a6003 	add	r6, sl, r3
  5b88a0:	e0883003 	add	r3, r8, r3
  5b88a4:	e595c018 	ldr	ip, [r5, #24]
  5b88a8:	e2837008 	add	r7, r3, #8	; 0x8
  5b88ac:	e156000c 	cmp	r6, ip
  5b88b0:	0a00000d 	beq	5b88ec <_Z25LoadRescaleForIPhone5Datav+0x93c>
  5b88b4:	e1a03006 	mov	r3, r6
  5b88b8:	e1a02007 	mov	r2, r7
  5b88bc:	e3520000 	cmp	r2, #0	; 0x0
  5b88c0:	18930003 	ldmne	r3, {r0, r1}
  5b88c4:	e2833008 	add	r3, r3, #8	; 0x8
  5b88c8:	18820003 	stmne	r2, {r0, r1}
  5b88cc:	e15c0003 	cmp	ip, r3
  5b88d0:	e2822008 	add	r2, r2, #8	; 0x8
  5b88d4:	1afffff8 	bne	5b88bc <_Z25LoadRescaleForIPhone5Datav+0x90c>
  5b88d8:	e2863008 	add	r3, r6, #8	; 0x8
  5b88dc:	e063300c 	rsb	r3, r3, ip
  5b88e0:	e3c33007 	bic	r3, r3, #7	; 0x7
  5b88e4:	e2833008 	add	r3, r3, #8	; 0x8
  5b88e8:	e0877003 	add	r7, r7, r3
  5b88ec:	e5950014 	ldr	r0, [r5, #20]
  5b88f0:	e3500000 	cmp	r0, #0	; 0x0
  5b88f4:	0a000000 	beq	5b88fc <_Z25LoadRescaleForIPhone5Datav+0x94c>
  5b88f8:	ebf74f59 	bl	38c664 <_ZdlPv>
  5b88fc:	e088300b 	add	r3, r8, fp
  5b8900:	e5857018 	str	r7, [r5, #24]
  5b8904:	e585301c 	str	r3, [r5, #28]
  5b8908:	e5858014 	str	r8, [r5, #20]
  5b890c:	eafffea2 	b	5b839c <_Z25LoadRescaleForIPhone5Datav+0x3ec>
  5b8910:	e1a0208a 	lsl	r2, sl, #1
  5b8914:	e152000a 	cmp	r2, sl
  5b8918:	33e0320e 	mvncc	r3, #-536870912	; 0xe0000000
  5b891c:	3affffc6 	bcc	5b883c <_Z25LoadRescaleForIPhone5Datav+0x88c>
  5b8920:	eaffffbe 	b	5b8820 <_Z25LoadRescaleForIPhone5Datav+0x870>
  5b8924:	e1a0000b 	mov	r0, fp
  5b8928:	e1a02008 	mov	r2, r8
  5b892c:	e59d3068 	ldr	r3, [sp, #104]
  5b8930:	eb0039d6 	bl	5c7090 <_ZNSt8_Rb_treeISsSt4pairIKSsSt6vectorI15FlashElementFixSaIS3_EEESt10_Select1stIS6_ESt4lessISsESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  5b8934:	e1a05000 	mov	r5, r0
  5b8938:	e59d0148 	ldr	r0, [sp, #328]
  5b893c:	eaffff36 	b	5b861c <_Z25LoadRescaleForIPhone5Datav+0x66c>
  5b8940:	e1a0000b 	mov	r0, fp
  5b8944:	e1a02008 	mov	r2, r8
  5b8948:	e3a01000 	mov	r1, #0	; 0x0
  5b894c:	e59d3068 	ldr	r3, [sp, #104]
  5b8950:	eb0039ce 	bl	5c7090 <_ZNSt8_Rb_treeISsSt4pairIKSsSt6vectorI15FlashElementFixSaIS3_EEESt10_Select1stIS6_ESt4lessISsESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  5b8954:	e1a05000 	mov	r5, r0
  5b8958:	e59d0148 	ldr	r0, [sp, #328]
  5b895c:	eaffff2e 	b	5b861c <_Z25LoadRescaleForIPhone5Datav+0x66c>
  5b8960:	ebf6e031 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5b8964:	e2860008 	add	r0, r6, #8	; 0x8
  5b8968:	e3e01000 	mvn	r1, #0	; 0x0
  5b896c:	eb1b2d5b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5b8970:	e3500000 	cmp	r0, #0	; 0x0
  5b8974:	cafffeca 	bgt	5b84a4 <_Z25LoadRescaleForIPhone5Datav+0x4f4>
  5b8978:	e28d1f66 	add	r1, sp, #408	; 0x198
  5b897c:	e1a00006 	mov	r0, r6
  5b8980:	e2411008 	sub	r1, r1, #8	; 0x8
  5b8984:	eb1ad57a 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5b8988:	eafffec5 	b	5b84a4 <_Z25LoadRescaleForIPhone5Datav+0x4f4>
  5b898c:	e2860008 	add	r0, r6, #8	; 0x8
  5b8990:	e3e01000 	mvn	r1, #0	; 0x0
  5b8994:	eb1b2d51 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5b8998:	e3500000 	cmp	r0, #0	; 0x0
  5b899c:	cafffebc 	bgt	5b8494 <_Z25LoadRescaleForIPhone5Datav+0x4e4>
  5b89a0:	e28d1f66 	add	r1, sp, #408	; 0x198
  5b89a4:	e1a00006 	mov	r0, r6
  5b89a8:	e2411008 	sub	r1, r1, #8	; 0x8
  5b89ac:	eb1ad570 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5b89b0:	eafffeb7 	b	5b8494 <_Z25LoadRescaleForIPhone5Datav+0x4e4>
  5b89b4:	e2860008 	add	r0, r6, #8	; 0x8
  5b89b8:	e3e01000 	mvn	r1, #0	; 0x0
  5b89bc:	eb1b2d47 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5b89c0:	e3500000 	cmp	r0, #0	; 0x0
  5b89c4:	cafffeae 	bgt	5b8484 <_Z25LoadRescaleForIPhone5Datav+0x4d4>
  5b89c8:	e28d1f66 	add	r1, sp, #408	; 0x198
  5b89cc:	e1a00006 	mov	r0, r6
  5b89d0:	e2411008 	sub	r1, r1, #8	; 0x8
  5b89d4:	eb1ad566 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5b89d8:	eafffea9 	b	5b8484 <_Z25LoadRescaleForIPhone5Datav+0x4d4>
  5b89dc:	e2860008 	add	r0, r6, #8	; 0x8
  5b89e0:	e3e01000 	mvn	r1, #0	; 0x0
  5b89e4:	eb1b2d3d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5b89e8:	e3500000 	cmp	r0, #0	; 0x0
  5b89ec:	cafffe96 	bgt	5b844c <_Z25LoadRescaleForIPhone5Datav+0x49c>
  5b89f0:	e59d2080 	ldr	r2, [sp, #128]
  5b89f4:	e1a00006 	mov	r0, r6
  5b89f8:	e2421004 	sub	r1, r2, #4	; 0x4
  5b89fc:	eb1ad55c 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5b8a00:	eafffe91 	b	5b844c <_Z25LoadRescaleForIPhone5Datav+0x49c>
  5b8a04:	e2860008 	add	r0, r6, #8	; 0x8
  5b8a08:	e3e01000 	mvn	r1, #0	; 0x0
  5b8a0c:	eb1b2d33 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5b8a10:	e3500000 	cmp	r0, #0	; 0x0
  5b8a14:	cafffe70 	bgt	5b83dc <_Z25LoadRescaleForIPhone5Datav+0x42c>
  5b8a18:	e1a00006 	mov	r0, r6
  5b8a1c:	e59d1080 	ldr	r1, [sp, #128]
  5b8a20:	eb1ad553 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5b8a24:	eafffe6c 	b	5b83dc <_Z25LoadRescaleForIPhone5Datav+0x42c>
  5b8a28:	008cd4e0 	.word	0x008cd4e0
  5b8a2c:	00004038 	.word	0x00004038
  5b8a30:	00004b4c 	.word	0x00004b4c
  5b8a34:	007997ac 	.word	0x007997ac
  5b8a38:	007996dc 	.word	0x007996dc
  5b8a3c:	00001580 	.word	0x00001580
  5b8a40:	00000dfc 	.word	0x00000dfc
  5b8a44:	007996c4 	.word	0x007996c4
  5b8a48:	00003700 	.word	0x00003700
  5b8a4c:	007996b4 	.word	0x007996b4
  5b8a50:	00004970 	.word	0x00004970
  5b8a54:	0000077c 	.word	0x0000077c
  5b8a58:	00799694 	.word	0x00799694
  5b8a5c:	00003058 	.word	0x00003058
