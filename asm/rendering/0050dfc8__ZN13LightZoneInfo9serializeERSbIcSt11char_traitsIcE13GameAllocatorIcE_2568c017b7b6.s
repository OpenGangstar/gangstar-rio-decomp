/* _ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * LightZoneInfo::serialize(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11844
 * Address: 0x0050dfc8  Size: 0x6e8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11844
 * Status: analysis listing
 */

0050dfc8 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  50dfc8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50dfcc:	e59f26b0 	ldr	r2, [pc, #1712]	; 50e684 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6bc>
  50dfd0:	e24ddd17 	sub	sp, sp, #1472	; 0x5c0
  50dfd4:	e59f96ac 	ldr	r9, [pc, #1708]	; 50e688 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6c0>
  50dfd8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  50dfdc:	e1a0a000 	mov	sl, r0
  50dfe0:	e08f9009 	add	r9, pc, r9
  50dfe4:	e1a05001 	mov	r5, r1
  50dfe8:	e58d2020 	str	r2, [sp, #32]
  50dfec:	e59dc020 	ldr	ip, [sp, #32]
  50dff0:	e5d02024 	ldrb	r2, [r0, #36]
  50dff4:	e799300c 	ldr	r3, [r9, ip]
  50dff8:	e3520000 	cmp	r2, #0	; 0x0
  50dffc:	13a00000 	movne	r0, #0	; 0x0
  50e000:	e5933000 	ldr	r3, [r3]
  50e004:	e58d35c4 	str	r3, [sp, #1476]
  50e008:	0a000008 	beq	50e030 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x68>
  50e00c:	e59d2020 	ldr	r2, [sp, #32]
  50e010:	e7993002 	ldr	r3, [r9, r2]
  50e014:	e59d25c4 	ldr	r2, [sp, #1476]
  50e018:	e5933000 	ldr	r3, [r3]
  50e01c:	e1520003 	cmp	r2, r3
  50e020:	1a000196 	bne	50e680 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6b8>
  50e024:	e28ddf73 	add	sp, sp, #460	; 0x1cc
  50e028:	e28ddb01 	add	sp, sp, #1024	; 0x400
  50e02c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50e030:	e59a1004 	ldr	r1, [sl, #4]
  50e034:	e511700c 	ldr	r7, [r1, #-12]
  50e038:	e3570000 	cmp	r7, #0	; 0x0
  50e03c:	0a000018 	beq	50e0a4 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdc>
  50e040:	e5954000 	ldr	r4, [r5]
  50e044:	e244300c 	sub	r3, r4, #12	; 0xc
  50e048:	e514600c 	ldr	r6, [r4, #-12]
  50e04c:	e5932004 	ldr	r2, [r3, #4]
  50e050:	e0876006 	add	r6, r7, r6
  50e054:	e1560002 	cmp	r6, r2
  50e058:	9a000126 	bls	50e4f8 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x530>
  50e05c:	e1a01006 	mov	r1, r6
  50e060:	e1a00005 	mov	r0, r5
  50e064:	ebfc0803 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  50e068:	e59a1004 	ldr	r1, [sl, #4]
  50e06c:	e5954000 	ldr	r4, [r5]
  50e070:	e514300c 	ldr	r3, [r4, #-12]
  50e074:	e3570001 	cmp	r7, #1	; 0x1
  50e078:	e0840003 	add	r0, r4, r3
  50e07c:	0a000158 	beq	50e5e4 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x61c>
  50e080:	e1a02007 	mov	r2, r7
  50e084:	ebf98bca 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  50e088:	e5952000 	ldr	r2, [r5]
  50e08c:	e3a03000 	mov	r3, #0	; 0x0
  50e090:	e242100c 	sub	r1, r2, #12	; 0xc
  50e094:	e0810006 	add	r0, r1, r6
  50e098:	e5813008 	str	r3, [r1, #8]
  50e09c:	e502600c 	str	r6, [r2, #-12]
  50e0a0:	e5c0300c 	strb	r3, [r0, #12]
  50e0a4:	e5954000 	ldr	r4, [r5]
  50e0a8:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  50e0ac:	e3433fff 	movt	r3, #16383	; 0x3fff
  50e0b0:	e244100c 	sub	r1, r4, #12	; 0xc
  50e0b4:	e514200c 	ldr	r2, [r4, #-12]
  50e0b8:	e0623003 	rsb	r3, r2, r3
  50e0bc:	e3530003 	cmp	r3, #3	; 0x3
  50e0c0:	9a00016b 	bls	50e674 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6ac>
  50e0c4:	e5913004 	ldr	r3, [r1, #4]
  50e0c8:	e2826004 	add	r6, r2, #4	; 0x4
  50e0cc:	e1560003 	cmp	r6, r3
  50e0d0:	8a000002 	bhi	50e0e0 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x118>
  50e0d4:	e5913008 	ldr	r3, [r1, #8]
  50e0d8:	e3530000 	cmp	r3, #0	; 0x0
  50e0dc:	da000151 	ble	50e628 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x660>
  50e0e0:	e59f75a4 	ldr	r7, [pc, #1444]	; 50e68c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6c4>
  50e0e4:	e08f7007 	add	r7, pc, r7
  50e0e8:	e1540007 	cmp	r4, r7
  50e0ec:	8a000002 	bhi	50e0fc <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x134>
  50e0f0:	e0842002 	add	r2, r4, r2
  50e0f4:	e1520007 	cmp	r2, r7
  50e0f8:	2a00013c 	bcs	50e5f0 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x628>
  50e0fc:	e1a01006 	mov	r1, r6
  50e100:	e1a00005 	mov	r0, r5
  50e104:	ebfc07db 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  50e108:	e59f1580 	ldr	r1, [pc, #1408]	; 50e690 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6c8>
  50e10c:	e5954000 	ldr	r4, [r5]
  50e110:	e08f1001 	add	r1, pc, r1
  50e114:	e514000c 	ldr	r0, [r4, #-12]
  50e118:	e3a02004 	mov	r2, #4	; 0x4
  50e11c:	e28d3048 	add	r3, sp, #72	; 0x48
  50e120:	e58d3024 	str	r3, [sp, #36]
  50e124:	e0840000 	add	r0, r4, r0
  50e128:	e3a04000 	mov	r4, #0	; 0x0
  50e12c:	ebf98ba0 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  50e130:	e5953000 	ldr	r3, [r5]
  50e134:	e59d0024 	ldr	r0, [sp, #36]
  50e138:	e3a02032 	mov	r2, #50	; 0x32
  50e13c:	e243100c 	sub	r1, r3, #12	; 0xc
  50e140:	e081c006 	add	ip, r1, r6
  50e144:	e5814008 	str	r4, [r1, #8]
  50e148:	e503600c 	str	r6, [r3, #-12]
  50e14c:	e5cc400c 	strb	r4, [ip, #12]
  50e150:	e5951000 	ldr	r1, [r5]
  50e154:	eb009e79 	bl	535b40 <_ZN10FileStreamC1EPKci>
  50e158:	e28d3038 	add	r3, sp, #56	; 0x38
  50e15c:	e243300c 	sub	r3, r3, #12	; 0xc
  50e160:	e1a02004 	mov	r2, r4
  50e164:	e1a00003 	mov	r0, r3
  50e168:	e59d1024 	ldr	r1, [sp, #36]
  50e16c:	e58d3014 	str	r3, [sp, #20]
  50e170:	eb009c3d 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  50e174:	e59d0014 	ldr	r0, [sp, #20]
  50e178:	e3a0100a 	mov	r1, #10	; 0xa
  50e17c:	eb009d7a 	bl	53576c <_ZN10DataStream10WriteShortEi>
  50e180:	e59d0014 	ldr	r0, [sp, #20]
  50e184:	e5da1008 	ldrb	r1, [sl, #8]
  50e188:	eb009d71 	bl	535754 <_ZN10DataStream12WriteBooleanEb>
  50e18c:	e59a201c 	ldr	r2, [sl, #28]
  50e190:	e59a3018 	ldr	r3, [sl, #24]
  50e194:	e59d0014 	ldr	r0, [sp, #20]
  50e198:	e0633002 	rsb	r3, r3, r2
  50e19c:	e1a031c3 	asr	r3, r3, #3
  50e1a0:	e0832183 	add	r2, r3, r3, lsl #3
  50e1a4:	e0833082 	add	r3, r3, r2, lsl #1
  50e1a8:	e0633483 	rsb	r3, r3, r3, lsl #9
  50e1ac:	e0833903 	add	r3, r3, r3, lsl #18
  50e1b0:	e2631000 	rsb	r1, r3, #0	; 0x0
  50e1b4:	eb009d69 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50e1b8:	e59ac018 	ldr	ip, [sl, #24]
  50e1bc:	e58dc010 	str	ip, [sp, #16]
  50e1c0:	e59a301c 	ldr	r3, [sl, #28]
  50e1c4:	e06c3003 	rsb	r3, ip, r3
  50e1c8:	e1a031c3 	asr	r3, r3, #3
  50e1cc:	e0832183 	add	r2, r3, r3, lsl #3
  50e1d0:	e0833082 	add	r3, r3, r2, lsl #1
  50e1d4:	e0633483 	rsb	r3, r3, r3, lsl #9
  50e1d8:	e0833903 	add	r3, r3, r3, lsl #18
  50e1dc:	e1530004 	cmp	r3, r4
  50e1e0:	0a000065 	beq	50e37c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3b4>
  50e1e4:	e59f24a8 	ldr	r2, [pc, #1192]	; 50e694 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6cc>
  50e1e8:	e1a03004 	mov	r3, r4
  50e1ec:	e59d1024 	ldr	r1, [sp, #36]
  50e1f0:	e1a0b002 	mov	fp, r2
  50e1f4:	e58d4018 	str	r4, [sp, #24]
  50e1f8:	e241100c 	sub	r1, r1, #12	; 0xc
  50e1fc:	e58d400c 	str	r4, [sp, #12]
  50e200:	e58d101c 	str	r1, [sp, #28]
  50e204:	e58da008 	str	sl, [sp, #8]
  50e208:	e59d2008 	ldr	r2, [sp, #8]
  50e20c:	e5928010 	ldr	r8, [r2, #16]
  50e210:	e592500c 	ldr	r5, [r2, #12]
  50e214:	e58d303c 	str	r3, [sp, #60]
  50e218:	e0656008 	rsb	r6, r5, r8
  50e21c:	e58d3040 	str	r3, [sp, #64]
  50e220:	e58d3044 	str	r3, [sp, #68]
  50e224:	e1b06146 	asrs	r6, r6, #2
  50e228:	01a06003 	moveq	r6, r3
  50e22c:	01a04003 	moveq	r4, r3
  50e230:	0a00000a 	beq	50e260 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x298>
  50e234:	e3760107 	cmn	r6, #-1073741823	; 0xc0000001
  50e238:	8a000109 	bhi	50e664 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x69c>
  50e23c:	e1a06106 	lsl	r6, r6, #2
  50e240:	e58d3000 	str	r3, [sp]
  50e244:	e1a00006 	mov	r0, r6
  50e248:	ebf9f903 	bl	38c65c <_Znwj>
  50e24c:	e59dc008 	ldr	ip, [sp, #8]
  50e250:	e59d3000 	ldr	r3, [sp]
  50e254:	e59c8010 	ldr	r8, [ip, #16]
  50e258:	e59c500c 	ldr	r5, [ip, #12]
  50e25c:	e1a04000 	mov	r4, r0
  50e260:	e1550008 	cmp	r5, r8
  50e264:	e0846006 	add	r6, r4, r6
  50e268:	e58d403c 	str	r4, [sp, #60]
  50e26c:	e58d6044 	str	r6, [sp, #68]
  50e270:	e58d4040 	str	r4, [sp, #64]
  50e274:	0a00000f 	beq	50e2b8 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2f0>
  50e278:	e3540000 	cmp	r4, #0	; 0x0
  50e27c:	0a000009 	beq	50e2a8 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2e0>
  50e280:	e5956000 	ldr	r6, [r5]
  50e284:	e246a00c 	sub	sl, r6, #12	; 0xc
  50e288:	e59a2008 	ldr	r2, [sl, #8]
  50e28c:	e3520000 	cmp	r2, #0	; 0x0
  50e290:	ba00009c 	blt	50e508 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x540>
  50e294:	e799200b 	ldr	r2, [r9, fp]
  50e298:	e15a0002 	cmp	sl, r2
  50e29c:	1a0000da 	bne	50e60c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x644>
  50e2a0:	e28a700c 	add	r7, sl, #12	; 0xc
  50e2a4:	e5847000 	str	r7, [r4]
  50e2a8:	e2855004 	add	r5, r5, #4	; 0x4
  50e2ac:	e2844004 	add	r4, r4, #4	; 0x4
  50e2b0:	e1580005 	cmp	r8, r5
  50e2b4:	1affffef 	bne	50e278 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2b0>
  50e2b8:	e59d2018 	ldr	r2, [sp, #24]
  50e2bc:	e3a0c0d8 	mov	ip, #216	; 0xd8
  50e2c0:	e59d1010 	ldr	r1, [sp, #16]
  50e2c4:	e58d4040 	str	r4, [sp, #64]
  50e2c8:	e58d3000 	str	r3, [sp]
  50e2cc:	e020129c 	mla	r0, ip, r2, r1
  50e2d0:	e59d1014 	ldr	r1, [sp, #20]
  50e2d4:	e59d201c 	ldr	r2, [sp, #28]
  50e2d8:	ebfffdc2 	bl	50d9e8 <_ZN11TimedValues9serializeER10DataStreamSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS7_EE>
  50e2dc:	e59d403c 	ldr	r4, [sp, #60]
  50e2e0:	e59d6040 	ldr	r6, [sp, #64]
  50e2e4:	e59d3000 	ldr	r3, [sp]
  50e2e8:	e1540006 	cmp	r4, r6
  50e2ec:	0a000007 	beq	50e310 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x348>
  50e2f0:	e799700b 	ldr	r7, [r9, fp]
  50e2f4:	e4945004 	ldr	r5, [r4], #4
  50e2f8:	e245500c 	sub	r5, r5, #12	; 0xc
  50e2fc:	e1550007 	cmp	r5, r7
  50e300:	1a0000cb 	bne	50e634 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x66c>
  50e304:	e1560004 	cmp	r6, r4
  50e308:	1afffff9 	bne	50e2f4 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x32c>
  50e30c:	e59d603c 	ldr	r6, [sp, #60]
  50e310:	e3560000 	cmp	r6, #0	; 0x0
  50e314:	0a000003 	beq	50e328 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x360>
  50e318:	e1a00006 	mov	r0, r6
  50e31c:	e58d3000 	str	r3, [sp]
  50e320:	ebf9f8cf 	bl	38c664 <_ZdlPv>
  50e324:	e59d3000 	ldr	r3, [sp]
  50e328:	e59d2008 	ldr	r2, [sp, #8]
  50e32c:	e59d1008 	ldr	r1, [sp, #8]
  50e330:	e59dc00c 	ldr	ip, [sp, #12]
  50e334:	e5922018 	ldr	r2, [r2, #24]
  50e338:	e28cc001 	add	ip, ip, #1	; 0x1
  50e33c:	e58dc00c 	str	ip, [sp, #12]
  50e340:	e58d2010 	str	r2, [sp, #16]
  50e344:	e591201c 	ldr	r2, [r1, #28]
  50e348:	e58dc018 	str	ip, [sp, #24]
  50e34c:	e59dc010 	ldr	ip, [sp, #16]
  50e350:	e06c2002 	rsb	r2, ip, r2
  50e354:	e1a021c2 	asr	r2, r2, #3
  50e358:	e0821182 	add	r1, r2, r2, lsl #3
  50e35c:	e0822081 	add	r2, r2, r1, lsl #1
  50e360:	e59d100c 	ldr	r1, [sp, #12]
  50e364:	e0622482 	rsb	r2, r2, r2, lsl #9
  50e368:	e0822902 	add	r2, r2, r2, lsl #18
  50e36c:	e2622000 	rsb	r2, r2, #0	; 0x0
  50e370:	e1520001 	cmp	r2, r1
  50e374:	8affffa3 	bhi	50e208 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x240>
  50e378:	e59da008 	ldr	sl, [sp, #8]
  50e37c:	e59a1004 	ldr	r1, [sl, #4]
  50e380:	e59d0014 	ldr	r0, [sp, #20]
  50e384:	eb009d4b 	bl	5358b8 <_ZN10DataStream8WriteUTFEPKc>
  50e388:	e59d0014 	ldr	r0, [sp, #20]
  50e38c:	e3a01000 	mov	r1, #0	; 0x0
  50e390:	eb009cf2 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50e394:	e59a700c 	ldr	r7, [sl, #12]
  50e398:	e59a8010 	ldr	r8, [sl, #16]
  50e39c:	e0678008 	rsb	r8, r7, r8
  50e3a0:	e1b08148 	asrs	r8, r8, #2
  50e3a4:	01a06008 	moveq	r6, r8
  50e3a8:	0a00001a 	beq	50e418 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x450>
  50e3ac:	e59fb2e4 	ldr	fp, [pc, #740]	; 50e698 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6d0>
  50e3b0:	e3a03000 	mov	r3, #0	; 0x0
  50e3b4:	e1a04003 	mov	r4, r3
  50e3b8:	e1a06003 	mov	r6, r3
  50e3bc:	e08fb00b 	add	fp, pc, fp
  50e3c0:	ea000005 	b	50e3dc <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x414>
  50e3c4:	e3550007 	cmp	r5, #7	; 0x7
  50e3c8:	1a00000d 	bne	50e404 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x43c>
  50e3cc:	e2844001 	add	r4, r4, #1	; 0x1
  50e3d0:	e1580004 	cmp	r8, r4
  50e3d4:	e1a03004 	mov	r3, r4
  50e3d8:	9a00000e 	bls	50e418 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x450>
  50e3dc:	e7973103 	ldr	r3, [r7, r3, lsl #2]
  50e3e0:	e1a0100b 	mov	r1, fp
  50e3e4:	e1a00003 	mov	r0, r3
  50e3e8:	e513500c 	ldr	r5, [r3, #-12]
  50e3ec:	e3550007 	cmp	r5, #7	; 0x7
  50e3f0:	31a02005 	movcc	r2, r5
  50e3f4:	23a02007 	movcs	r2, #7	; 0x7
  50e3f8:	ebf98a45 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  50e3fc:	e3500000 	cmp	r0, #0	; 0x0
  50e400:	0affffef 	beq	50e3c4 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3fc>
  50e404:	e2844001 	add	r4, r4, #1	; 0x1
  50e408:	e2866001 	add	r6, r6, #1	; 0x1
  50e40c:	e1580004 	cmp	r8, r4
  50e410:	e1a03004 	mov	r3, r4
  50e414:	8afffff0 	bhi	50e3dc <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x414>
  50e418:	e1a01006 	mov	r1, r6
  50e41c:	e59d0014 	ldr	r0, [sp, #20]
  50e420:	eb009cce 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50e424:	e59a500c 	ldr	r5, [sl, #12]
  50e428:	e59a7010 	ldr	r7, [sl, #16]
  50e42c:	e0653007 	rsb	r3, r5, r7
  50e430:	e1b03123 	lsrs	r3, r3, #2
  50e434:	0a000023 	beq	50e4c8 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x500>
  50e438:	e59fb25c 	ldr	fp, [pc, #604]	; 50e69c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6d4>
  50e43c:	e3a08000 	mov	r8, #0	; 0x0
  50e440:	e1a04008 	mov	r4, r8
  50e444:	e08fb00b 	add	fp, pc, fp
  50e448:	ea000006 	b	50e468 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4a0>
  50e44c:	e3560007 	cmp	r6, #7	; 0x7
  50e450:	1a00000f 	bne	50e494 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4cc>
  50e454:	e0653007 	rsb	r3, r5, r7
  50e458:	e2844001 	add	r4, r4, #1	; 0x1
  50e45c:	e1a08004 	mov	r8, r4
  50e460:	e1540143 	cmp	r4, r3, asr #2
  50e464:	2a000017 	bcs	50e4c8 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x500>
  50e468:	e7953108 	ldr	r3, [r5, r8, lsl #2]
  50e46c:	e1a0100b 	mov	r1, fp
  50e470:	e1a08108 	lsl	r8, r8, #2
  50e474:	e1a00003 	mov	r0, r3
  50e478:	e513600c 	ldr	r6, [r3, #-12]
  50e47c:	e3560007 	cmp	r6, #7	; 0x7
  50e480:	31a02006 	movcc	r2, r6
  50e484:	23a02007 	movcs	r2, #7	; 0x7
  50e488:	ebf98a21 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  50e48c:	e3500000 	cmp	r0, #0	; 0x0
  50e490:	0affffed 	beq	50e44c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x484>
  50e494:	e7951008 	ldr	r1, [r5, r8]
  50e498:	e2844001 	add	r4, r4, #1	; 0x1
  50e49c:	e59d0014 	ldr	r0, [sp, #20]
  50e4a0:	e1a08004 	mov	r8, r4
  50e4a4:	eb009d03 	bl	5358b8 <_ZN10DataStream8WriteUTFEPKc>
  50e4a8:	e59d0014 	ldr	r0, [sp, #20]
  50e4ac:	e3a01000 	mov	r1, #0	; 0x0
  50e4b0:	eb009caa 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50e4b4:	e59a7010 	ldr	r7, [sl, #16]
  50e4b8:	e59a500c 	ldr	r5, [sl, #12]
  50e4bc:	e0653007 	rsb	r3, r5, r7
  50e4c0:	e1540143 	cmp	r4, r3, asr #2
  50e4c4:	3affffe7 	bcc	50e468 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4a0>
  50e4c8:	e59d0014 	ldr	r0, [sp, #20]
  50e4cc:	eb009fbc 	bl	5363c4 <_ZN6Stream5CloseEv>
  50e4d0:	e59d0024 	ldr	r0, [sp, #36]
  50e4d4:	eb009e2f 	bl	535d98 <_ZN10FileStream5CloseEv>
  50e4d8:	e59f31c0 	ldr	r3, [pc, #448]	; 50e6a0 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6d8>
  50e4dc:	e59d0024 	ldr	r0, [sp, #36]
  50e4e0:	e7993003 	ldr	r3, [r9, r3]
  50e4e4:	e2833008 	add	r3, r3, #8	; 0x8
  50e4e8:	e58d302c 	str	r3, [sp, #44]
  50e4ec:	eb009dbd 	bl	535be8 <_ZN10FileStreamD1Ev>
  50e4f0:	e3a00001 	mov	r0, #1	; 0x1
  50e4f4:	eafffec4 	b	50e00c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44>
  50e4f8:	e5933008 	ldr	r3, [r3, #8]
  50e4fc:	e3530000 	cmp	r3, #0	; 0x0
  50e500:	cafffed5 	bgt	50e05c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x94>
  50e504:	eafffed9 	b	50e070 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa8>
  50e508:	e516700c 	ldr	r7, [r6, #-12]
  50e50c:	e59a2004 	ldr	r2, [sl, #4]
  50e510:	e3770113 	cmn	r7, #-1073741820	; 0xc0000004
  50e514:	8a000053 	bhi	50e668 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6a0>
  50e518:	e1570002 	cmp	r7, r2
  50e51c:	9a000002 	bls	50e52c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x564>
  50e520:	e1a01082 	lsl	r1, r2, #1
  50e524:	e1570001 	cmp	r7, r1
  50e528:	31a07001 	movcc	r7, r1
  50e52c:	e287101d 	add	r1, r7, #29	; 0x1d
  50e530:	e287000d 	add	r0, r7, #13	; 0xd
  50e534:	e3510a01 	cmp	r1, #4096	; 0x1000
  50e538:	93a0c000 	movls	ip, #0	; 0x0
  50e53c:	83a0c001 	movhi	ip, #1	; 0x1
  50e540:	e1520007 	cmp	r2, r7
  50e544:	23a0c000 	movcs	ip, #0	; 0x0
  50e548:	e35c0000 	cmp	ip, #0	; 0x0
  50e54c:	0a000007 	beq	50e570 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5a8>
  50e550:	e1a01a01 	lsl	r1, r1, #20
  50e554:	e2877a01 	add	r7, r7, #4096	; 0x1000
  50e558:	e1a01a21 	lsr	r1, r1, #20
  50e55c:	e0617007 	rsb	r7, r1, r7
  50e560:	e3e0110f 	mvn	r1, #-1073741821	; 0xc0000003
  50e564:	e1570001 	cmp	r7, r1
  50e568:	21a07001 	movcs	r7, r1
  50e56c:	e287000d 	add	r0, r7, #13	; 0xd
  50e570:	e58d3000 	str	r3, [sp]
  50e574:	ebf9f77b 	bl	38c368 <_Z11CustomAllocj>
  50e578:	e5807004 	str	r7, [r0, #4]
  50e57c:	e1a0c000 	mov	ip, r0
  50e580:	e59d3000 	ldr	r3, [sp]
  50e584:	e5803008 	str	r3, [r0, #8]
  50e588:	e516200c 	ldr	r2, [r6, #-12]
  50e58c:	e3520000 	cmp	r2, #0	; 0x0
  50e590:	0280700c 	addeq	r7, r0, #12	; 0xc
  50e594:	01a02003 	moveq	r2, r3
  50e598:	1a000003 	bne	50e5ac <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5e4>
  50e59c:	e58c2000 	str	r2, [ip]
  50e5a0:	e58c3008 	str	r3, [ip, #8]
  50e5a4:	e7c73002 	strb	r3, [r7, r2]
  50e5a8:	eaffff3d 	b	50e2a4 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2dc>
  50e5ac:	e3520001 	cmp	r2, #1	; 0x1
  50e5b0:	e280700c 	add	r7, r0, #12	; 0xc
  50e5b4:	e28a100c 	add	r1, sl, #12	; 0xc
  50e5b8:	0a000005 	beq	50e5d4 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x60c>
  50e5bc:	e1a00007 	mov	r0, r7
  50e5c0:	e88d1008 	stm	sp, {r3, ip}
  50e5c4:	ebf98a7a 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  50e5c8:	e516200c 	ldr	r2, [r6, #-12]
  50e5cc:	e89d1008 	ldm	sp, {r3, ip}
  50e5d0:	eafffff1 	b	50e59c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5d4>
  50e5d4:	e5da200c 	ldrb	r2, [sl, #12]
  50e5d8:	e5c0200c 	strb	r2, [r0, #12]
  50e5dc:	e516200c 	ldr	r2, [r6, #-12]
  50e5e0:	eaffffed 	b	50e59c <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5d4>
  50e5e4:	e5d12000 	ldrb	r2, [r1]
  50e5e8:	e7c42003 	strb	r2, [r4, r3]
  50e5ec:	eafffea5 	b	50e088 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc0>
  50e5f0:	e1a01006 	mov	r1, r6
  50e5f4:	e1a00005 	mov	r0, r5
  50e5f8:	ebfc069e 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  50e5fc:	e0641007 	rsb	r1, r4, r7
  50e600:	e5954000 	ldr	r4, [r5]
  50e604:	e0841001 	add	r1, r4, r1
  50e608:	eafffec1 	b	50e114 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x14c>
  50e60c:	e28a0008 	add	r0, sl, #8	; 0x8
  50e610:	e3a01001 	mov	r1, #1	; 0x1
  50e614:	e58d3000 	str	r3, [sp]
  50e618:	e28a700c 	add	r7, sl, #12	; 0xc
  50e61c:	eb1dd678 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  50e620:	e59d3000 	ldr	r3, [sp]
  50e624:	eaffff1e 	b	50e2a4 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2dc>
  50e628:	e59f1074 	ldr	r1, [pc, #116]	; 50e6a4 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6dc>
  50e62c:	e08f1001 	add	r1, pc, r1
  50e630:	eafffeb7 	b	50e114 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x14c>
  50e634:	e2850008 	add	r0, r5, #8	; 0x8
  50e638:	e3e01000 	mvn	r1, #0	; 0x0
  50e63c:	e58d3000 	str	r3, [sp]
  50e640:	eb1dd626 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  50e644:	e59d3000 	ldr	r3, [sp]
  50e648:	e3500000 	cmp	r0, #0	; 0x0
  50e64c:	caffff2c 	bgt	50e304 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x33c>
  50e650:	e1a00005 	mov	r0, r5
  50e654:	e3a01000 	mov	r1, #0	; 0x0
  50e658:	ebf9f748 	bl	38c380 <_Z10CustomFreePvi>
  50e65c:	e59d3000 	ldr	r3, [sp]
  50e660:	eaffff27 	b	50e304 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x33c>
  50e664:	eb1caa15 	bl	c38ec0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0xd84>
  50e668:	e59f0038 	ldr	r0, [pc, #56]	; 50e6a8 <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6e0>
  50e66c:	e08f0000 	add	r0, pc, r0
  50e670:	eb1cabae 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  50e674:	e59f0030 	ldr	r0, [pc, #48]	; 50e6ac <_ZN13LightZoneInfo9serializeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6e4>
  50e678:	e08f0000 	add	r0, pc, r0
  50e67c:	eb1cabab 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  50e680:	ebf988e9 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  50e684:	00004038 	.word	0x00004038
  50e688:	009774c4 	.word	0x009774c4
  50e68c:	00836070 	.word	0x00836070
  50e690:	00836044 	.word	0x00836044
  50e694:	000041b8 	.word	0x000041b8
  50e698:	00835d90 	.word	0x00835d90
  50e69c:	00835d08 	.word	0x00835d08
  50e6a0:	00003058 	.word	0x00003058
  50e6a4:	00835b28 	.word	0x00835b28
  50e6a8:	0081fc70 	.word	0x0081fc70
  50e6ac:	0081e738 	.word	0x0081e738
