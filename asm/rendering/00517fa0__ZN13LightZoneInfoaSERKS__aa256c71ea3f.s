/* _ZN13LightZoneInfoaSERKS_
 * LightZoneInfo::operator=(LightZoneInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3102
 * Address: 0x00517fa0  Size: 0x994
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3102
 * Status: analysis listing
 */

00517fa0 <_ZN13LightZoneInfoaSERKS_>:
  517fa0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  517fa4:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  517fa8:	e59f897c 	ldr	r8, [pc, #2428]	; 51892c <_ZN13LightZoneInfoaSERKS_+0x98c>
  517fac:	e1a07000 	mov	r7, r0
  517fb0:	e58d100c 	str	r1, [sp, #12]
  517fb4:	e5913000 	ldr	r3, [r1]
  517fb8:	e08f8008 	add	r8, pc, r8
  517fbc:	e5906004 	ldr	r6, [r0, #4]
  517fc0:	e5803000 	str	r3, [r0]
  517fc4:	e5914004 	ldr	r4, [r1, #4]
  517fc8:	e1560004 	cmp	r6, r4
  517fcc:	0a00000c 	beq	518004 <_ZN13LightZoneInfoaSERKS_+0x64>
  517fd0:	e244400c 	sub	r4, r4, #12	; 0xc
  517fd4:	e5943008 	ldr	r3, [r4, #8]
  517fd8:	e3530000 	cmp	r3, #0	; 0x0
  517fdc:	ba000206 	blt	5187fc <_ZN13LightZoneInfoaSERKS_+0x85c>
  517fe0:	e59f3948 	ldr	r3, [pc, #2376]	; 518930 <_ZN13LightZoneInfoaSERKS_+0x990>
  517fe4:	e7985003 	ldr	r5, [r8, r3]
  517fe8:	e1540005 	cmp	r4, r5
  517fec:	1a000226 	bne	51888c <_ZN13LightZoneInfoaSERKS_+0x8ec>
  517ff0:	e284400c 	add	r4, r4, #12	; 0xc
  517ff4:	e246600c 	sub	r6, r6, #12	; 0xc
  517ff8:	e1560005 	cmp	r6, r5
  517ffc:	1a000219 	bne	518868 <_ZN13LightZoneInfoaSERKS_+0x8c8>
  518000:	e5874004 	str	r4, [r7, #4]
  518004:	e59d100c 	ldr	r1, [sp, #12]
  518008:	e1510007 	cmp	r1, r7
  51800c:	e5d13008 	ldrb	r3, [r1, #8]
  518010:	e5c73008 	strb	r3, [r7, #8]
  518014:	0a000112 	beq	518464 <_ZN13LightZoneInfoaSERKS_+0x4c4>
  518018:	e591a010 	ldr	sl, [r1, #16]
  51801c:	e591500c 	ldr	r5, [r1, #12]
  518020:	e597600c 	ldr	r6, [r7, #12]
  518024:	e5973014 	ldr	r3, [r7, #20]
  518028:	e065400a 	rsb	r4, r5, sl
  51802c:	e1a02006 	mov	r2, r6
  518030:	e0663003 	rsb	r3, r6, r3
  518034:	e1a04144 	asr	r4, r4, #2
  518038:	e58d4008 	str	r4, [sp, #8]
  51803c:	e1540143 	cmp	r4, r3, asr #2
  518040:	9a00010d 	bls	51847c <_ZN13LightZoneInfoaSERKS_+0x4dc>
  518044:	e3540000 	cmp	r4, #0	; 0x0
  518048:	01a06004 	moveq	r6, r4
  51804c:	0a000006 	beq	51806c <_ZN13LightZoneInfoaSERKS_+0xcc>
  518050:	e3740107 	cmn	r4, #-1073741823	; 0xc0000001
  518054:	8a0001fd 	bhi	518850 <_ZN13LightZoneInfoaSERKS_+0x8b0>
  518058:	e1a04104 	lsl	r4, r4, #2
  51805c:	e58d4008 	str	r4, [sp, #8]
  518060:	e1a00004 	mov	r0, r4
  518064:	ebf9d17c 	bl	38c65c <_Znwj>
  518068:	e1a06000 	mov	r6, r0
  51806c:	e15a0005 	cmp	sl, r5
  518070:	0a000014 	beq	5180c8 <_ZN13LightZoneInfoaSERKS_+0x128>
  518074:	e59f98b4 	ldr	r9, [pc, #2228]	; 518930 <_ZN13LightZoneInfoaSERKS_+0x990>
  518078:	e3a04000 	mov	r4, #0	; 0x0
  51807c:	e28d2034 	add	r2, sp, #52	; 0x34
  518080:	e58d2010 	str	r2, [sp, #16]
  518084:	e0863004 	add	r3, r6, r4
  518088:	e3530000 	cmp	r3, #0	; 0x0
  51808c:	0a000009 	beq	5180b8 <_ZN13LightZoneInfoaSERKS_+0x118>
  518090:	e795b004 	ldr	fp, [r5, r4]
  518094:	e24bb00c 	sub	fp, fp, #12	; 0xc
  518098:	e59b3008 	ldr	r3, [fp, #8]
  51809c:	e3530000 	cmp	r3, #0	; 0x0
  5180a0:	ba000128 	blt	518548 <_ZN13LightZoneInfoaSERKS_+0x5a8>
  5180a4:	e7983009 	ldr	r3, [r8, r9]
  5180a8:	e15b0003 	cmp	fp, r3
  5180ac:	1a0001e8 	bne	518854 <_ZN13LightZoneInfoaSERKS_+0x8b4>
  5180b0:	e28b000c 	add	r0, fp, #12	; 0xc
  5180b4:	e7860004 	str	r0, [r6, r4]
  5180b8:	e2844004 	add	r4, r4, #4	; 0x4
  5180bc:	e0853004 	add	r3, r5, r4
  5180c0:	e15a0003 	cmp	sl, r3
  5180c4:	1affffee 	bne	518084 <_ZN13LightZoneInfoaSERKS_+0xe4>
  5180c8:	e597400c 	ldr	r4, [r7, #12]
  5180cc:	e597a010 	ldr	sl, [r7, #16]
  5180d0:	e154000a 	cmp	r4, sl
  5180d4:	0a000008 	beq	5180fc <_ZN13LightZoneInfoaSERKS_+0x15c>
  5180d8:	e59f3850 	ldr	r3, [pc, #2128]	; 518930 <_ZN13LightZoneInfoaSERKS_+0x990>
  5180dc:	e7988003 	ldr	r8, [r8, r3]
  5180e0:	e4945004 	ldr	r5, [r4], #4
  5180e4:	e245500c 	sub	r5, r5, #12	; 0xc
  5180e8:	e1550008 	cmp	r5, r8
  5180ec:	1a0001eb 	bne	5188a0 <_ZN13LightZoneInfoaSERKS_+0x900>
  5180f0:	e15a0004 	cmp	sl, r4
  5180f4:	1afffff9 	bne	5180e0 <_ZN13LightZoneInfoaSERKS_+0x140>
  5180f8:	e597a00c 	ldr	sl, [r7, #12]
  5180fc:	e35a0000 	cmp	sl, #0	; 0x0
  518100:	0a000001 	beq	51810c <_ZN13LightZoneInfoaSERKS_+0x16c>
  518104:	e1a0000a 	mov	r0, sl
  518108:	ebf9d155 	bl	38c664 <_ZdlPv>
  51810c:	e59d3008 	ldr	r3, [sp, #8]
  518110:	e587600c 	str	r6, [r7, #12]
  518114:	e0864003 	add	r4, r6, r3
  518118:	e5874014 	str	r4, [r7, #20]
  51811c:	e5874010 	str	r4, [r7, #16]
  518120:	e59d200c 	ldr	r2, [sp, #12]
  518124:	e5976018 	ldr	r6, [r7, #24]
  518128:	e592301c 	ldr	r3, [r2, #28]
  51812c:	e1a0a006 	mov	sl, r6
  518130:	e5924018 	ldr	r4, [r2, #24]
  518134:	e58d3008 	str	r3, [sp, #8]
  518138:	e1a05004 	mov	r5, r4
  51813c:	e5973020 	ldr	r3, [r7, #32]
  518140:	e59d1008 	ldr	r1, [sp, #8]
  518144:	e0663003 	rsb	r3, r6, r3
  518148:	e0642001 	rsb	r2, r4, r1
  51814c:	e1a031c3 	asr	r3, r3, #3
  518150:	e1a021c2 	asr	r2, r2, #3
  518154:	e0831183 	add	r1, r3, r3, lsl #3
  518158:	e0820182 	add	r0, r2, r2, lsl #3
  51815c:	e0833081 	add	r3, r3, r1, lsl #1
  518160:	e0822080 	add	r2, r2, r0, lsl #1
  518164:	e0633483 	rsb	r3, r3, r3, lsl #9
  518168:	e0622482 	rsb	r2, r2, r2, lsl #9
  51816c:	e0833903 	add	r3, r3, r3, lsl #18
  518170:	e0822902 	add	r2, r2, r2, lsl #18
  518174:	e2633000 	rsb	r3, r3, #0	; 0x0
  518178:	e2622000 	rsb	r2, r2, #0	; 0x0
  51817c:	e58d2018 	str	r2, [sp, #24]
  518180:	e1530002 	cmp	r3, r2
  518184:	e1a08002 	mov	r8, r2
  518188:	2a0000f3 	bcs	51855c <_ZN13LightZoneInfoaSERKS_+0x5bc>
  51818c:	e3520000 	cmp	r2, #0	; 0x0
  518190:	058d2020 	streq	r2, [sp, #32]
  518194:	0a000008 	beq	5181bc <_ZN13LightZoneInfoaSERKS_+0x21c>
  518198:	e306384b 	movw	r3, #26699	; 0x684b
  51819c:	e59d2018 	ldr	r2, [sp, #24]
  5181a0:	e340312f 	movt	r3, #303	; 0x12f
  5181a4:	e1520003 	cmp	r2, r3
  5181a8:	8a0001a8 	bhi	518850 <_ZN13LightZoneInfoaSERKS_+0x8b0>
  5181ac:	e3a000d8 	mov	r0, #216	; 0xd8
  5181b0:	e0000290 	mul	r0, r0, r2
  5181b4:	ebf9d128 	bl	38c65c <_Znwj>
  5181b8:	e58d0020 	str	r0, [sp, #32]
  5181bc:	e59d1008 	ldr	r1, [sp, #8]
  5181c0:	e1510004 	cmp	r1, r4
  5181c4:	0a00008e 	beq	518404 <_ZN13LightZoneInfoaSERKS_+0x464>
  5181c8:	e59d4020 	ldr	r4, [sp, #32]
  5181cc:	e3062db7 	movw	r2, #28087	; 0x6db7
  5181d0:	e3063db7 	movw	r3, #28087	; 0x6db7
  5181d4:	e3091249 	movw	r1, #37449	; 0x9249
  5181d8:	e34b26db 	movt	r2, #46811	; 0xb6db
  5181dc:	e34336db 	movt	r3, #14043	; 0x36db
  5181e0:	e3401924 	movt	r1, #2340	; 0x924
  5181e4:	e58d2010 	str	r2, [sp, #16]
  5181e8:	e58d3014 	str	r3, [sp, #20]
  5181ec:	e58d101c 	str	r1, [sp, #28]
  5181f0:	e58d7024 	str	r7, [sp, #36]
  5181f4:	e3540000 	cmp	r4, #0	; 0x0
  5181f8:	0a00007b 	beq	5183ec <_ZN13LightZoneInfoaSERKS_+0x44c>
  5181fc:	e5953000 	ldr	r3, [r5]
  518200:	e5843000 	str	r3, [r4]
  518204:	e1c520d8 	ldrd	r2, [r5, #8]
  518208:	e1c420f8 	strd	r2, [r4, #8]
  51820c:	e3a02000 	mov	r2, #0	; 0x0
  518210:	e5953010 	ldr	r3, [r5, #16]
  518214:	e5956014 	ldr	r6, [r5, #20]
  518218:	e5842010 	str	r2, [r4, #16]
  51821c:	e0636006 	rsb	r6, r3, r6
  518220:	e5842014 	str	r2, [r4, #20]
  518224:	e5842018 	str	r2, [r4, #24]
  518228:	e59d3010 	ldr	r3, [sp, #16]
  51822c:	e1a06146 	asr	r6, r6, #2
  518230:	e0060693 	mul	r6, r3, r6
  518234:	e1560002 	cmp	r6, r2
  518238:	01a06002 	moveq	r6, r2
  51823c:	01a00006 	moveq	r0, r6
  518240:	0a000006 	beq	518260 <_ZN13LightZoneInfoaSERKS_+0x2c0>
  518244:	e59d101c 	ldr	r1, [sp, #28]
  518248:	e1560001 	cmp	r6, r1
  51824c:	8a00017f 	bhi	518850 <_ZN13LightZoneInfoaSERKS_+0x8b0>
  518250:	e1a03286 	lsl	r3, r6, #5
  518254:	e0436106 	sub	r6, r3, r6, lsl #2
  518258:	e1a00006 	mov	r0, r6
  51825c:	ebf9d0fe 	bl	38c65c <_Znwj>
  518260:	e5840010 	str	r0, [r4, #16]
  518264:	e0806006 	add	r6, r0, r6
  518268:	e5840014 	str	r0, [r4, #20]
  51826c:	e5846018 	str	r6, [r4, #24]
  518270:	e5956010 	ldr	r6, [r5, #16]
  518274:	e595c014 	ldr	ip, [r5, #20]
  518278:	e156000c 	cmp	r6, ip
  51827c:	0a00001f 	beq	518300 <_ZN13LightZoneInfoaSERKS_+0x360>
  518280:	e1a02006 	mov	r2, r6
  518284:	e1a03000 	mov	r3, r0
  518288:	e3530000 	cmp	r3, #0	; 0x0
  51828c:	0a00000d 	beq	5182c8 <_ZN13LightZoneInfoaSERKS_+0x328>
  518290:	e5d21000 	ldrb	r1, [r2]
  518294:	e5c31000 	strb	r1, [r3]
  518298:	e5921004 	ldr	r1, [r2, #4]
  51829c:	e5831004 	str	r1, [r3, #4]
  5182a0:	e5921008 	ldr	r1, [r2, #8]
  5182a4:	e5831008 	str	r1, [r3, #8]
  5182a8:	e592100c 	ldr	r1, [r2, #12]
  5182ac:	e583100c 	str	r1, [r3, #12]
  5182b0:	edd27a04 	flds	s15, [r2, #16]
  5182b4:	edc37a04 	fsts	s15, [r3, #16]
  5182b8:	edd27a05 	flds	s15, [r2, #20]
  5182bc:	edc37a05 	fsts	s15, [r3, #20]
  5182c0:	edd27a06 	flds	s15, [r2, #24]
  5182c4:	edc37a06 	fsts	s15, [r3, #24]
  5182c8:	e282201c 	add	r2, r2, #28	; 0x1c
  5182cc:	e283301c 	add	r3, r3, #28	; 0x1c
  5182d0:	e15c0002 	cmp	ip, r2
  5182d4:	1affffeb 	bne	518288 <_ZN13LightZoneInfoaSERKS_+0x2e8>
  5182d8:	e286601c 	add	r6, r6, #28	; 0x1c
  5182dc:	e59d2014 	ldr	r2, [sp, #20]
  5182e0:	e066300c 	rsb	r3, r6, ip
  5182e4:	e1a03123 	lsr	r3, r3, #2
  5182e8:	e0030392 	mul	r3, r2, r3
  5182ec:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  5182f0:	e2833001 	add	r3, r3, #1	; 0x1
  5182f4:	e1a02283 	lsl	r2, r3, #5
  5182f8:	e0423103 	sub	r3, r2, r3, lsl #2
  5182fc:	e0800003 	add	r0, r0, r3
  518300:	e5840014 	str	r0, [r4, #20]
  518304:	e2853024 	add	r3, r5, #36	; 0x24
  518308:	e5d5201c 	ldrb	r2, [r5, #28]
  51830c:	e284b024 	add	fp, r4, #36	; 0x24
  518310:	e285606c 	add	r6, r5, #108	; 0x6c
  518314:	e284c06c 	add	ip, r4, #108	; 0x6c
  518318:	e28570a4 	add	r7, r5, #164	; 0xa4
  51831c:	e28480a4 	add	r8, r4, #164	; 0xa4
  518320:	e5c4201c 	strb	r2, [r4, #28]
  518324:	e28590b8 	add	r9, r5, #184	; 0xb8
  518328:	e5952020 	ldr	r2, [r5, #32]
  51832c:	e284a0b8 	add	sl, r4, #184	; 0xb8
  518330:	e5842020 	str	r2, [r4, #32]
  518334:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  518338:	e88b000f 	stm	fp, {r0, r1, r2, r3}
  51833c:	edd57a0d 	flds	s15, [r5, #52]
  518340:	edc47a0d 	fsts	s15, [r4, #52]
  518344:	edd57a0e 	flds	s15, [r5, #56]
  518348:	edc47a0e 	fsts	s15, [r4, #56]
  51834c:	edd57a0f 	flds	s15, [r5, #60]
  518350:	edc47a0f 	fsts	s15, [r4, #60]
  518354:	edd57a10 	flds	s15, [r5, #64]
  518358:	edc47a10 	fsts	s15, [r4, #64]
  51835c:	edd57a11 	flds	s15, [r5, #68]
  518360:	edc47a11 	fsts	s15, [r4, #68]
  518364:	edd57a12 	flds	s15, [r5, #72]
  518368:	edc47a12 	fsts	s15, [r4, #72]
  51836c:	edd57a13 	flds	s15, [r5, #76]
  518370:	edc47a13 	fsts	s15, [r4, #76]
  518374:	edd57a14 	flds	s15, [r5, #80]
  518378:	edc47a14 	fsts	s15, [r4, #80]
  51837c:	edd57a15 	flds	s15, [r5, #84]
  518380:	edc47a15 	fsts	s15, [r4, #84]
  518384:	edd57a16 	flds	s15, [r5, #88]
  518388:	edc47a16 	fsts	s15, [r4, #88]
  51838c:	edd57a17 	flds	s15, [r5, #92]
  518390:	edc47a17 	fsts	s15, [r4, #92]
  518394:	edd57a18 	flds	s15, [r5, #96]
  518398:	edc47a18 	fsts	s15, [r4, #96]
  51839c:	edd57a19 	flds	s15, [r5, #100]
  5183a0:	edc47a19 	fsts	s15, [r4, #100]
  5183a4:	edd57a1a 	flds	s15, [r5, #104]
  5183a8:	edc47a1a 	fsts	s15, [r4, #104]
  5183ac:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  5183b0:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5183b4:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  5183b8:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5183bc:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  5183c0:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5183c4:	e8960003 	ldm	r6, {r0, r1}
  5183c8:	e88c0003 	stm	ip, {r0, r1}
  5183cc:	e8b7000f 	ldm	r7!, {r0, r1, r2, r3}
  5183d0:	e8a8000f 	stmia	r8!, {r0, r1, r2, r3}
  5183d4:	e5973000 	ldr	r3, [r7]
  5183d8:	e5883000 	str	r3, [r8]
  5183dc:	e8b9000f 	ldm	r9!, {r0, r1, r2, r3}
  5183e0:	e8aa000f 	stmia	sl!, {r0, r1, r2, r3}
  5183e4:	e8990007 	ldm	r9, {r0, r1, r2}
  5183e8:	e88a0007 	stm	sl, {r0, r1, r2}
  5183ec:	e59d3008 	ldr	r3, [sp, #8]
  5183f0:	e28550d8 	add	r5, r5, #216	; 0xd8
  5183f4:	e1550003 	cmp	r5, r3
  5183f8:	128440d8 	addne	r4, r4, #216	; 0xd8
  5183fc:	1affff7c 	bne	5181f4 <_ZN13LightZoneInfoaSERKS_+0x254>
  518400:	e59d7024 	ldr	r7, [sp, #36]
  518404:	e5974018 	ldr	r4, [r7, #24]
  518408:	e597501c 	ldr	r5, [r7, #28]
  51840c:	e1540005 	cmp	r4, r5
  518410:	0a000007 	beq	518434 <_ZN13LightZoneInfoaSERKS_+0x494>
  518414:	e5940010 	ldr	r0, [r4, #16]
  518418:	e3500000 	cmp	r0, #0	; 0x0
  51841c:	0a000000 	beq	518424 <_ZN13LightZoneInfoaSERKS_+0x484>
  518420:	ebf9d08f 	bl	38c664 <_ZdlPv>
  518424:	e28440d8 	add	r4, r4, #216	; 0xd8
  518428:	e1550004 	cmp	r5, r4
  51842c:	1afffff8 	bne	518414 <_ZN13LightZoneInfoaSERKS_+0x474>
  518430:	e5975018 	ldr	r5, [r7, #24]
  518434:	e3550000 	cmp	r5, #0	; 0x0
  518438:	0a000001 	beq	518444 <_ZN13LightZoneInfoaSERKS_+0x4a4>
  51843c:	e1a00005 	mov	r0, r5
  518440:	ebf9d087 	bl	38c664 <_ZdlPv>
  518444:	e59d1020 	ldr	r1, [sp, #32]
  518448:	e3a030d8 	mov	r3, #216	; 0xd8
  51844c:	e5871018 	str	r1, [r7, #24]
  518450:	e59d2018 	ldr	r2, [sp, #24]
  518454:	e0231293 	mla	r3, r3, r2, r1
  518458:	e1a08003 	mov	r8, r3
  51845c:	e5873020 	str	r3, [r7, #32]
  518460:	e587801c 	str	r8, [r7, #28]
  518464:	e59d200c 	ldr	r2, [sp, #12]
  518468:	e1a00007 	mov	r0, r7
  51846c:	e5d23024 	ldrb	r3, [r2, #36]
  518470:	e5c73024 	strb	r3, [r7, #36]
  518474:	e28dd03c 	add	sp, sp, #60	; 0x3c
  518478:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  51847c:	e5979010 	ldr	r9, [r7, #16]
  518480:	e066b009 	rsb	fp, r6, r9
  518484:	e1a0b14b 	asr	fp, fp, #2
  518488:	e154000b 	cmp	r4, fp
  51848c:	8a00008f 	bhi	5186d0 <_ZN13LightZoneInfoaSERKS_+0x730>
  518490:	e3540000 	cmp	r4, #0	; 0x0
  518494:	d1a04104 	lslle	r4, r4, #2
  518498:	da00001c 	ble	518510 <_ZN13LightZoneInfoaSERKS_+0x570>
  51849c:	e59fc48c 	ldr	ip, [pc, #1164]	; 518930 <_ZN13LightZoneInfoaSERKS_+0x990>
  5184a0:	e3a0a000 	mov	sl, #0	; 0x0
  5184a4:	e28d1030 	add	r1, sp, #48	; 0x30
  5184a8:	e58d7014 	str	r7, [sp, #20]
  5184ac:	e58d1010 	str	r1, [sp, #16]
  5184b0:	e796900a 	ldr	r9, [r6, sl]
  5184b4:	e795b00a 	ldr	fp, [r5, sl]
  5184b8:	e159000b 	cmp	r9, fp
  5184bc:	0a00000b 	beq	5184f0 <_ZN13LightZoneInfoaSERKS_+0x550>
  5184c0:	e24bb00c 	sub	fp, fp, #12	; 0xc
  5184c4:	e59b3008 	ldr	r3, [fp, #8]
  5184c8:	e3530000 	cmp	r3, #0	; 0x0
  5184cc:	ba0000c0 	blt	5187d4 <_ZN13LightZoneInfoaSERKS_+0x834>
  5184d0:	e798700c 	ldr	r7, [r8, ip]
  5184d4:	e15b0007 	cmp	fp, r7
  5184d8:	1a0000d5 	bne	518834 <_ZN13LightZoneInfoaSERKS_+0x894>
  5184dc:	e28bb00c 	add	fp, fp, #12	; 0xc
  5184e0:	e249900c 	sub	r9, r9, #12	; 0xc
  5184e4:	e1590007 	cmp	r9, r7
  5184e8:	1a000103 	bne	5188fc <_ZN13LightZoneInfoaSERKS_+0x95c>
  5184ec:	e786b00a 	str	fp, [r6, sl]
  5184f0:	e2544001 	subs	r4, r4, #1	; 0x1
  5184f4:	e28aa004 	add	sl, sl, #4	; 0x4
  5184f8:	1affffec 	bne	5184b0 <_ZN13LightZoneInfoaSERKS_+0x510>
  5184fc:	e59d2008 	ldr	r2, [sp, #8]
  518500:	e59d7014 	ldr	r7, [sp, #20]
  518504:	e1a04102 	lsl	r4, r2, #2
  518508:	e5979010 	ldr	r9, [r7, #16]
  51850c:	e0862004 	add	r2, r6, r4
  518510:	e1590002 	cmp	r9, r2
  518514:	0a000008 	beq	51853c <_ZN13LightZoneInfoaSERKS_+0x59c>
  518518:	e59f3410 	ldr	r3, [pc, #1040]	; 518930 <_ZN13LightZoneInfoaSERKS_+0x990>
  51851c:	e1a05002 	mov	r5, r2
  518520:	e7986003 	ldr	r6, [r8, r3]
  518524:	e4958004 	ldr	r8, [r5], #4
  518528:	e248800c 	sub	r8, r8, #12	; 0xc
  51852c:	e1580006 	cmp	r8, r6
  518530:	1a0000e8 	bne	5188d8 <_ZN13LightZoneInfoaSERKS_+0x938>
  518534:	e1590005 	cmp	r9, r5
  518538:	1afffff9 	bne	518524 <_ZN13LightZoneInfoaSERKS_+0x584>
  51853c:	e597300c 	ldr	r3, [r7, #12]
  518540:	e0834004 	add	r4, r3, r4
  518544:	eafffef4 	b	51811c <_ZN13LightZoneInfoaSERKS_+0x17c>
  518548:	e1a0000b 	mov	r0, fp
  51854c:	e59d1010 	ldr	r1, [sp, #16]
  518550:	e3a02000 	mov	r2, #0	; 0x0
  518554:	ebfbc819 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  518558:	eafffed5 	b	5180b4 <_ZN13LightZoneInfoaSERKS_+0x114>
  51855c:	e597501c 	ldr	r5, [r7, #28]
  518560:	e0663005 	rsb	r3, r6, r5
  518564:	e1a031c3 	asr	r3, r3, #3
  518568:	e0832183 	add	r2, r3, r3, lsl #3
  51856c:	e0833082 	add	r3, r3, r2, lsl #1
  518570:	e0633483 	rsb	r3, r3, r3, lsl #9
  518574:	e0833903 	add	r3, r3, r3, lsl #18
  518578:	e2633000 	rsb	r3, r3, #0	; 0x0
  51857c:	e1580003 	cmp	r8, r3
  518580:	8a00001a 	bhi	5185f0 <_ZN13LightZoneInfoaSERKS_+0x650>
  518584:	e3580000 	cmp	r8, #0	; 0x0
  518588:	da00000a 	ble	5185b8 <_ZN13LightZoneInfoaSERKS_+0x618>
  51858c:	e3a05000 	mov	r5, #0	; 0x0
  518590:	e1a0a008 	mov	sl, r8
  518594:	e0860005 	add	r0, r6, r5
  518598:	e0841005 	add	r1, r4, r5
  51859c:	ebfff3af 	bl	515460 <_ZN11TimedValuesaSERKS_>
  5185a0:	e25aa001 	subs	sl, sl, #1	; 0x1
  5185a4:	e28550d8 	add	r5, r5, #216	; 0xd8
  5185a8:	1afffff9 	bne	518594 <_ZN13LightZoneInfoaSERKS_+0x5f4>
  5185ac:	e3a0a0d8 	mov	sl, #216	; 0xd8
  5185b0:	e597501c 	ldr	r5, [r7, #28]
  5185b4:	e02a689a 	mla	sl, sl, r8, r6
  5185b8:	e155000a 	cmp	r5, sl
  5185bc:	0a000006 	beq	5185dc <_ZN13LightZoneInfoaSERKS_+0x63c>
  5185c0:	e59a0010 	ldr	r0, [sl, #16]
  5185c4:	e3500000 	cmp	r0, #0	; 0x0
  5185c8:	0a000000 	beq	5185d0 <_ZN13LightZoneInfoaSERKS_+0x630>
  5185cc:	ebf9d024 	bl	38c664 <_ZdlPv>
  5185d0:	e28aa0d8 	add	sl, sl, #216	; 0xd8
  5185d4:	e155000a 	cmp	r5, sl
  5185d8:	1afffff8 	bne	5185c0 <_ZN13LightZoneInfoaSERKS_+0x620>
  5185dc:	e5973018 	ldr	r3, [r7, #24]
  5185e0:	e3a020d8 	mov	r2, #216	; 0xd8
  5185e4:	e0283892 	mla	r8, r2, r8, r3
  5185e8:	e587801c 	str	r8, [r7, #28]
  5185ec:	eaffff9c 	b	518464 <_ZN13LightZoneInfoaSERKS_+0x4c4>
  5185f0:	e3a020d8 	mov	r2, #216	; 0xd8
  5185f4:	e0234392 	mla	r3, r2, r3, r4
  5185f8:	e0643003 	rsb	r3, r4, r3
  5185fc:	e1a031c3 	asr	r3, r3, #3
  518600:	e0832183 	add	r2, r3, r3, lsl #3
  518604:	e0833082 	add	r3, r3, r2, lsl #1
  518608:	e0633483 	rsb	r3, r3, r3, lsl #9
  51860c:	e0833903 	add	r3, r3, r3, lsl #18
  518610:	e2638000 	rsb	r8, r3, #0	; 0x0
  518614:	e3580000 	cmp	r8, #0	; 0x0
  518618:	da00000d 	ble	518654 <_ZN13LightZoneInfoaSERKS_+0x6b4>
  51861c:	e3a05000 	mov	r5, #0	; 0x0
  518620:	e0860005 	add	r0, r6, r5
  518624:	e0841005 	add	r1, r4, r5
  518628:	ebfff38c 	bl	515460 <_ZN11TimedValuesaSERKS_>
  51862c:	e2588001 	subs	r8, r8, #1	; 0x1
  518630:	e28550d8 	add	r5, r5, #216	; 0xd8
  518634:	1afffff9 	bne	518620 <_ZN13LightZoneInfoaSERKS_+0x680>
  518638:	e59d200c 	ldr	r2, [sp, #12]
  51863c:	e59d300c 	ldr	r3, [sp, #12]
  518640:	e592201c 	ldr	r2, [r2, #28]
  518644:	e58d2008 	str	r2, [sp, #8]
  518648:	e5934018 	ldr	r4, [r3, #24]
  51864c:	e5976018 	ldr	r6, [r7, #24]
  518650:	e597501c 	ldr	r5, [r7, #28]
  518654:	e0663005 	rsb	r3, r6, r5
  518658:	e3a080d8 	mov	r8, #216	; 0xd8
  51865c:	e59d1008 	ldr	r1, [sp, #8]
  518660:	e1a031c3 	asr	r3, r3, #3
  518664:	e0832183 	add	r2, r3, r3, lsl #3
  518668:	e0833082 	add	r3, r3, r2, lsl #1
  51866c:	e0633483 	rsb	r3, r3, r3, lsl #9
  518670:	e0833903 	add	r3, r3, r3, lsl #18
  518674:	e2633000 	rsb	r3, r3, #0	; 0x0
  518678:	e0244398 	mla	r4, r8, r3, r4
  51867c:	e1540001 	cmp	r4, r1
  518680:	059d2018 	ldreq	r2, [sp, #24]
  518684:	00286298 	mlaeq	r8, r8, r2, r6
  518688:	0affff74 	beq	518460 <_ZN13LightZoneInfoaSERKS_+0x4c0>
  51868c:	e1a06001 	mov	r6, r1
  518690:	ea000000 	b	518698 <_ZN13LightZoneInfoaSERKS_+0x6f8>
  518694:	e28550d8 	add	r5, r5, #216	; 0xd8
  518698:	e3550000 	cmp	r5, #0	; 0x0
  51869c:	0a000002 	beq	5186ac <_ZN13LightZoneInfoaSERKS_+0x70c>
  5186a0:	e1a00005 	mov	r0, r5
  5186a4:	e1a01004 	mov	r1, r4
  5186a8:	ebffd800 	bl	50e6b0 <_ZN11TimedValuesC1ERKS_>
  5186ac:	e28440d8 	add	r4, r4, #216	; 0xd8
  5186b0:	e1560004 	cmp	r6, r4
  5186b4:	1afffff6 	bne	518694 <_ZN13LightZoneInfoaSERKS_+0x6f4>
  5186b8:	e59d1018 	ldr	r1, [sp, #24]
  5186bc:	e3a080d8 	mov	r8, #216	; 0xd8
  5186c0:	e5973018 	ldr	r3, [r7, #24]
  5186c4:	e0283198 	mla	r8, r8, r1, r3
  5186c8:	e587801c 	str	r8, [r7, #28]
  5186cc:	eaffff64 	b	518464 <_ZN13LightZoneInfoaSERKS_+0x4c4>
  5186d0:	e35b0000 	cmp	fp, #0	; 0x0
  5186d4:	da00001d 	ble	518750 <_ZN13LightZoneInfoaSERKS_+0x7b0>
  5186d8:	e28d302c 	add	r3, sp, #44	; 0x2c
  5186dc:	e58d4008 	str	r4, [sp, #8]
  5186e0:	e3a0a000 	mov	sl, #0	; 0x0
  5186e4:	e28d9030 	add	r9, sp, #48	; 0x30
  5186e8:	e1a04003 	mov	r4, r3
  5186ec:	e58d7010 	str	r7, [sp, #16]
  5186f0:	e795000a 	ldr	r0, [r5, sl]
  5186f4:	e796300a 	ldr	r3, [r6, sl]
  5186f8:	e1530000 	cmp	r3, r0
  5186fc:	0a000009 	beq	518728 <_ZN13LightZoneInfoaSERKS_+0x788>
  518700:	e1a01009 	mov	r1, r9
  518704:	e1a02004 	mov	r2, r4
  518708:	e240000c 	sub	r0, r0, #12	; 0xc
  51870c:	ebfbb263 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  518710:	e1a01009 	mov	r1, r9
  518714:	e1a07000 	mov	r7, r0
  518718:	e796000a 	ldr	r0, [r6, sl]
  51871c:	e240000c 	sub	r0, r0, #12	; 0xc
  518720:	ebfbb24e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  518724:	e786700a 	str	r7, [r6, sl]
  518728:	e25bb001 	subs	fp, fp, #1	; 0x1
  51872c:	e28aa004 	add	sl, sl, #4	; 0x4
  518730:	1affffee 	bne	5186f0 <_ZN13LightZoneInfoaSERKS_+0x750>
  518734:	e59d7010 	ldr	r7, [sp, #16]
  518738:	e59d300c 	ldr	r3, [sp, #12]
  51873c:	e59d4008 	ldr	r4, [sp, #8]
  518740:	e597600c 	ldr	r6, [r7, #12]
  518744:	e593a010 	ldr	sl, [r3, #16]
  518748:	e593500c 	ldr	r5, [r3, #12]
  51874c:	e5979010 	ldr	r9, [r7, #16]
  518750:	e066b009 	rsb	fp, r6, r9
  518754:	e3cbb003 	bic	fp, fp, #3	; 0x3
  518758:	e085b00b 	add	fp, r5, fp
  51875c:	e15b000a 	cmp	fp, sl
  518760:	00864104 	addeq	r4, r6, r4, lsl #2
  518764:	0afffe6c 	beq	51811c <_ZN13LightZoneInfoaSERKS_+0x17c>
  518768:	e59f31c0 	ldr	r3, [pc, #448]	; 518930 <_ZN13LightZoneInfoaSERKS_+0x990>
  51876c:	e3a05000 	mov	r5, #0	; 0x0
  518770:	e58d4010 	str	r4, [sp, #16]
  518774:	e28d1028 	add	r1, sp, #40	; 0x28
  518778:	e1a04003 	mov	r4, r3
  51877c:	e58d1008 	str	r1, [sp, #8]
  518780:	e0893005 	add	r3, r9, r5
  518784:	e3530000 	cmp	r3, #0	; 0x0
  518788:	0a000009 	beq	5187b4 <_ZN13LightZoneInfoaSERKS_+0x814>
  51878c:	e79b6005 	ldr	r6, [fp, r5]
  518790:	e246600c 	sub	r6, r6, #12	; 0xc
  518794:	e5963008 	ldr	r3, [r6, #8]
  518798:	e3530000 	cmp	r3, #0	; 0x0
  51879c:	ba00001f 	blt	518820 <_ZN13LightZoneInfoaSERKS_+0x880>
  5187a0:	e7983004 	ldr	r3, [r8, r4]
  5187a4:	e1560003 	cmp	r6, r3
  5187a8:	1a000045 	bne	5188c4 <_ZN13LightZoneInfoaSERKS_+0x924>
  5187ac:	e286000c 	add	r0, r6, #12	; 0xc
  5187b0:	e7890005 	str	r0, [r9, r5]
  5187b4:	e2855004 	add	r5, r5, #4	; 0x4
  5187b8:	e08b3005 	add	r3, fp, r5
  5187bc:	e15a0003 	cmp	sl, r3
  5187c0:	1affffee 	bne	518780 <_ZN13LightZoneInfoaSERKS_+0x7e0>
  5187c4:	e59d4010 	ldr	r4, [sp, #16]
  5187c8:	e597300c 	ldr	r3, [r7, #12]
  5187cc:	e0834104 	add	r4, r3, r4, lsl #2
  5187d0:	eafffe51 	b	51811c <_ZN13LightZoneInfoaSERKS_+0x17c>
  5187d4:	e1a0000b 	mov	r0, fp
  5187d8:	e59d1010 	ldr	r1, [sp, #16]
  5187dc:	e3a02000 	mov	r2, #0	; 0x0
  5187e0:	e58dc004 	str	ip, [sp, #4]
  5187e4:	ebfbc775 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5187e8:	e59dc004 	ldr	ip, [sp, #4]
  5187ec:	e796900a 	ldr	r9, [r6, sl]
  5187f0:	e798700c 	ldr	r7, [r8, ip]
  5187f4:	e1a0b000 	mov	fp, r0
  5187f8:	eaffff38 	b	5184e0 <_ZN13LightZoneInfoaSERKS_+0x540>
  5187fc:	e1a00004 	mov	r0, r4
  518800:	e28d1030 	add	r1, sp, #48	; 0x30
  518804:	e3a02000 	mov	r2, #0	; 0x0
  518808:	ebfbc76c 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  51880c:	e59f311c 	ldr	r3, [pc, #284]	; 518930 <_ZN13LightZoneInfoaSERKS_+0x990>
  518810:	e5976004 	ldr	r6, [r7, #4]
  518814:	e7985003 	ldr	r5, [r8, r3]
  518818:	e1a04000 	mov	r4, r0
  51881c:	eafffdf4 	b	517ff4 <_ZN13LightZoneInfoaSERKS_+0x54>
  518820:	e1a00006 	mov	r0, r6
  518824:	e59d1008 	ldr	r1, [sp, #8]
  518828:	e3a02000 	mov	r2, #0	; 0x0
  51882c:	ebfbc763 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  518830:	eaffffde 	b	5187b0 <_ZN13LightZoneInfoaSERKS_+0x810>
  518834:	e28b0008 	add	r0, fp, #8	; 0x8
  518838:	e3a01001 	mov	r1, #1	; 0x1
  51883c:	e58dc004 	str	ip, [sp, #4]
  518840:	eb1dadef 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  518844:	e796900a 	ldr	r9, [r6, sl]
  518848:	e59dc004 	ldr	ip, [sp, #4]
  51884c:	eaffff22 	b	5184dc <_ZN13LightZoneInfoaSERKS_+0x53c>
  518850:	eb1c819a 	bl	c38ec0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0xd84>
  518854:	e28b0008 	add	r0, fp, #8	; 0x8
  518858:	e3a01001 	mov	r1, #1	; 0x1
  51885c:	eb1dade8 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  518860:	e28b000c 	add	r0, fp, #12	; 0xc
  518864:	eafffe12 	b	5180b4 <_ZN13LightZoneInfoaSERKS_+0x114>
  518868:	e2860008 	add	r0, r6, #8	; 0x8
  51886c:	e3e01000 	mvn	r1, #0	; 0x0
  518870:	eb1dad9a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  518874:	e3500000 	cmp	r0, #0	; 0x0
  518878:	cafffde0 	bgt	518000 <_ZN13LightZoneInfoaSERKS_+0x60>
  51887c:	e1a00006 	mov	r0, r6
  518880:	e3a01000 	mov	r1, #0	; 0x0
  518884:	ebf9cebd 	bl	38c380 <_Z10CustomFreePvi>
  518888:	eafffddc 	b	518000 <_ZN13LightZoneInfoaSERKS_+0x60>
  51888c:	e2840008 	add	r0, r4, #8	; 0x8
  518890:	e3a01001 	mov	r1, #1	; 0x1
  518894:	eb1dadda 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  518898:	e5976004 	ldr	r6, [r7, #4]
  51889c:	eafffdd3 	b	517ff0 <_ZN13LightZoneInfoaSERKS_+0x50>
  5188a0:	e2850008 	add	r0, r5, #8	; 0x8
  5188a4:	e3e01000 	mvn	r1, #0	; 0x0
  5188a8:	eb1dad8c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5188ac:	e3500000 	cmp	r0, #0	; 0x0
  5188b0:	cafffe0e 	bgt	5180f0 <_ZN13LightZoneInfoaSERKS_+0x150>
  5188b4:	e1a00005 	mov	r0, r5
  5188b8:	e3a01000 	mov	r1, #0	; 0x0
  5188bc:	ebf9ceaf 	bl	38c380 <_Z10CustomFreePvi>
  5188c0:	eafffe0a 	b	5180f0 <_ZN13LightZoneInfoaSERKS_+0x150>
  5188c4:	e2860008 	add	r0, r6, #8	; 0x8
  5188c8:	e3a01001 	mov	r1, #1	; 0x1
  5188cc:	eb1dadcc 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  5188d0:	e286000c 	add	r0, r6, #12	; 0xc
  5188d4:	eaffffb5 	b	5187b0 <_ZN13LightZoneInfoaSERKS_+0x810>
  5188d8:	e2880008 	add	r0, r8, #8	; 0x8
  5188dc:	e3e01000 	mvn	r1, #0	; 0x0
  5188e0:	eb1dad7e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5188e4:	e3500000 	cmp	r0, #0	; 0x0
  5188e8:	caffff11 	bgt	518534 <_ZN13LightZoneInfoaSERKS_+0x594>
  5188ec:	e1a00008 	mov	r0, r8
  5188f0:	e3a01000 	mov	r1, #0	; 0x0
  5188f4:	ebf9cea1 	bl	38c380 <_Z10CustomFreePvi>
  5188f8:	eaffff0d 	b	518534 <_ZN13LightZoneInfoaSERKS_+0x594>
  5188fc:	e2890008 	add	r0, r9, #8	; 0x8
  518900:	e3e01000 	mvn	r1, #0	; 0x0
  518904:	e58dc004 	str	ip, [sp, #4]
  518908:	eb1dad74 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  51890c:	e59dc004 	ldr	ip, [sp, #4]
  518910:	e3500000 	cmp	r0, #0	; 0x0
  518914:	cafffef4 	bgt	5184ec <_ZN13LightZoneInfoaSERKS_+0x54c>
  518918:	e1a00009 	mov	r0, r9
  51891c:	e3a01000 	mov	r1, #0	; 0x0
  518920:	ebf9ce96 	bl	38c380 <_Z10CustomFreePvi>
  518924:	e59dc004 	ldr	ip, [sp, #4]
  518928:	eafffeef 	b	5184ec <_ZN13LightZoneInfoaSERKS_+0x54c>
  51892c:	0096d4ec 	.word	0x0096d4ec
  518930:	000041b8 	.word	0x000041b8
