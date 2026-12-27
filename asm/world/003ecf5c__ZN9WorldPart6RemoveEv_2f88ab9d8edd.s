/* _ZN9WorldPart6RemoveEv
 * WorldPart::Remove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17538
 * Address: 0x003ecf5c  Size: 0x980
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldPart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17538
 * Status: analysis listing
 */

003ecf5c <_ZN9WorldPart6RemoveEv>:
  3ecf5c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ecf60:	e59030f4 	ldr	r3, [r0, #244]
  3ecf64:	e5902104 	ldr	r2, [r0, #260]
  3ecf68:	e24dd094 	sub	sp, sp, #148	; 0x94
  3ecf6c:	e1a06000 	mov	r6, r0
  3ecf70:	e1520003 	cmp	r2, r3
  3ecf74:	0a000076 	beq	3ed154 <_ZN9WorldPart6RemoveEv+0x1f8>
  3ecf78:	e28d4080 	add	r4, sp, #128	; 0x80
  3ecf7c:	e28d8040 	add	r8, sp, #64	; 0x40
  3ecf80:	e28d7050 	add	r7, sp, #80	; 0x50
  3ecf84:	e28d9060 	add	r9, sp, #96	; 0x60
  3ecf88:	e28da070 	add	sl, sp, #112	; 0x70
  3ecf8c:	e2800060 	add	r0, r0, #96	; 0x60
  3ecf90:	e286105c 	add	r1, r6, #92	; 0x5c
  3ecf94:	e58d0038 	str	r0, [sp, #56]
  3ecf98:	e58d103c 	str	r1, [sp, #60]
  3ecf9c:	e59620fc 	ldr	r2, [r6, #252]
  3ecfa0:	e5935000 	ldr	r5, [r3]
  3ecfa4:	e2422004 	sub	r2, r2, #4	; 0x4
  3ecfa8:	e1530002 	cmp	r3, r2
  3ecfac:	12833004 	addne	r3, r3, #4	; 0x4
  3ecfb0:	158630f4 	strne	r3, [r6, #244]
  3ecfb4:	0a000201 	beq	3ed7c0 <_ZN9WorldPart6RemoveEv+0x864>
  3ecfb8:	e59620e8 	ldr	r2, [r6, #232]
  3ecfbc:	e59610d8 	ldr	r1, [r6, #216]
  3ecfc0:	e58d200c 	str	r2, [sp, #12]
  3ecfc4:	e0612002 	rsb	r2, r1, r2
  3ecfc8:	e59630e0 	ldr	r3, [r6, #224]
  3ecfcc:	e596e0dc 	ldr	lr, [r6, #220]
  3ecfd0:	e1a02142 	asr	r2, r2, #2
  3ecfd4:	e2422001 	sub	r2, r2, #1	; 0x1
  3ecfd8:	e58d3004 	str	r3, [sp, #4]
  3ecfdc:	e59db004 	ldr	fp, [sp, #4]
  3ecfe0:	e59630cc 	ldr	r3, [r6, #204]
  3ecfe4:	e06b000e 	rsb	r0, fp, lr
  3ecfe8:	e58de018 	str	lr, [sp, #24]
  3ecfec:	e596b0d0 	ldr	fp, [r6, #208]
  3ecff0:	e596c0d4 	ldr	ip, [r6, #212]
  3ecff4:	e1a00140 	asr	r0, r0, #2
  3ecff8:	e58d0010 	str	r0, [sp, #16]
  3ecffc:	e58db008 	str	fp, [sp, #8]
  3ed000:	e063b00c 	rsb	fp, r3, ip
  3ed004:	e58d3080 	str	r3, [sp, #128]
  3ed008:	e080b14b 	add	fp, r0, fp, asr #2
  3ed00c:	e59d0008 	ldr	r0, [sp, #8]
  3ed010:	e08b2382 	add	r2, fp, r2, lsl #7
  3ed014:	e58dc088 	str	ip, [sp, #136]
  3ed018:	e58d108c 	str	r1, [sp, #140]
  3ed01c:	e58d0084 	str	r0, [sp, #132]
  3ed020:	e1a00142 	asr	r0, r2, #2
  3ed024:	e596b0e4 	ldr	fp, [r6, #228]
  3ed028:	e3500000 	cmp	r0, #0	; 0x0
  3ed02c:	e58db01c 	str	fp, [sp, #28]
  3ed030:	da000080 	ble	3ed238 <_ZN9WorldPart6RemoveEv+0x2dc>
  3ed034:	e5932000 	ldr	r2, [r3]
  3ed038:	e1550002 	cmp	r5, r2
  3ed03c:	0a0001af 	beq	3ed700 <_ZN9WorldPart6RemoveEv+0x7a4>
  3ed040:	e5942000 	ldr	r2, [r4]
  3ed044:	e59db01c 	ldr	fp, [sp, #28]
  3ed048:	ea000020 	b	3ed0d0 <_ZN9WorldPart6RemoveEv+0x174>
  3ed04c:	e59d3080 	ldr	r3, [sp, #128]
  3ed050:	e5931000 	ldr	r1, [r3]
  3ed054:	e1550001 	cmp	r5, r1
  3ed058:	0a00002c 	beq	3ed110 <_ZN9WorldPart6RemoveEv+0x1b4>
  3ed05c:	e5943008 	ldr	r3, [r4, #8]
  3ed060:	e2822004 	add	r2, r2, #4	; 0x4
  3ed064:	e5842000 	str	r2, [r4]
  3ed068:	e1520003 	cmp	r2, r3
  3ed06c:	0a00003a 	beq	3ed15c <_ZN9WorldPart6RemoveEv+0x200>
  3ed070:	e59d3080 	ldr	r3, [sp, #128]
  3ed074:	e5931000 	ldr	r1, [r3]
  3ed078:	e1550001 	cmp	r5, r1
  3ed07c:	0a000041 	beq	3ed188 <_ZN9WorldPart6RemoveEv+0x22c>
  3ed080:	e5943008 	ldr	r3, [r4, #8]
  3ed084:	e2822004 	add	r2, r2, #4	; 0x4
  3ed088:	e5842000 	str	r2, [r4]
  3ed08c:	e1520003 	cmp	r2, r3
  3ed090:	0a000041 	beq	3ed19c <_ZN9WorldPart6RemoveEv+0x240>
  3ed094:	e59d3080 	ldr	r3, [sp, #128]
  3ed098:	e5931000 	ldr	r1, [r3]
  3ed09c:	e1550001 	cmp	r5, r1
  3ed0a0:	0a000048 	beq	3ed1c8 <_ZN9WorldPart6RemoveEv+0x26c>
  3ed0a4:	e5943008 	ldr	r3, [r4, #8]
  3ed0a8:	e2822004 	add	r2, r2, #4	; 0x4
  3ed0ac:	e5842000 	str	r2, [r4]
  3ed0b0:	e1520003 	cmp	r2, r3
  3ed0b4:	0a000048 	beq	3ed1dc <_ZN9WorldPart6RemoveEv+0x280>
  3ed0b8:	e2500001 	subs	r0, r0, #1	; 0x1
  3ed0bc:	0a00004f 	beq	3ed200 <_ZN9WorldPart6RemoveEv+0x2a4>
  3ed0c0:	e59d3080 	ldr	r3, [sp, #128]
  3ed0c4:	e5931000 	ldr	r1, [r3]
  3ed0c8:	e1550001 	cmp	r5, r1
  3ed0cc:	0a000187 	beq	3ed6f0 <_ZN9WorldPart6RemoveEv+0x794>
  3ed0d0:	e5943008 	ldr	r3, [r4, #8]
  3ed0d4:	e2822004 	add	r2, r2, #4	; 0x4
  3ed0d8:	e5842000 	str	r2, [r4]
  3ed0dc:	e1520003 	cmp	r2, r3
  3ed0e0:	1affffd9 	bne	3ed04c <_ZN9WorldPart6RemoveEv+0xf0>
  3ed0e4:	e594300c 	ldr	r3, [r4, #12]
  3ed0e8:	e2832004 	add	r2, r3, #4	; 0x4
  3ed0ec:	e584200c 	str	r2, [r4, #12]
  3ed0f0:	e5932004 	ldr	r2, [r3, #4]
  3ed0f4:	e2823c02 	add	r3, r2, #512	; 0x200
  3ed0f8:	e984000c 	stmib	r4, {r2, r3}
  3ed0fc:	e5842000 	str	r2, [r4]
  3ed100:	e59d3080 	ldr	r3, [sp, #128]
  3ed104:	e5931000 	ldr	r1, [r3]
  3ed108:	e1550001 	cmp	r5, r1
  3ed10c:	1affffd2 	bne	3ed05c <_ZN9WorldPart6RemoveEv+0x100>
  3ed110:	e59d1084 	ldr	r1, [sp, #132]
  3ed114:	e15e0003 	cmp	lr, r3
  3ed118:	e59dc088 	ldr	ip, [sp, #136]
  3ed11c:	e58d1004 	str	r1, [sp, #4]
  3ed120:	e59d108c 	ldr	r1, [sp, #140]
  3ed124:	1a000050 	bne	3ed26c <_ZN9WorldPart6RemoveEv+0x310>
  3ed128:	e1d530f0 	ldrsh	r3, [r5]
  3ed12c:	e3530001 	cmp	r3, #1	; 0x1
  3ed130:	0a0000de 	beq	3ed4b0 <_ZN9WorldPart6RemoveEv+0x554>
  3ed134:	e1a00005 	mov	r0, r5
  3ed138:	eb04fb0d 	bl	52bd74 <_ZN11SSegmentExtD1Ev>
  3ed13c:	e1a00005 	mov	r0, r5
  3ed140:	ebfe7d47 	bl	38c664 <_ZdlPv>
  3ed144:	e59630f4 	ldr	r3, [r6, #244]
  3ed148:	e5962104 	ldr	r2, [r6, #260]
  3ed14c:	e1520003 	cmp	r2, r3
  3ed150:	1affff91 	bne	3ecf9c <_ZN9WorldPart6RemoveEv+0x40>
  3ed154:	e28dd094 	add	sp, sp, #148	; 0x94
  3ed158:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3ed15c:	e594300c 	ldr	r3, [r4, #12]
  3ed160:	e2832004 	add	r2, r3, #4	; 0x4
  3ed164:	e584200c 	str	r2, [r4, #12]
  3ed168:	e5932004 	ldr	r2, [r3, #4]
  3ed16c:	e2823c02 	add	r3, r2, #512	; 0x200
  3ed170:	e984000c 	stmib	r4, {r2, r3}
  3ed174:	e5842000 	str	r2, [r4]
  3ed178:	e59d3080 	ldr	r3, [sp, #128]
  3ed17c:	e5931000 	ldr	r1, [r3]
  3ed180:	e1550001 	cmp	r5, r1
  3ed184:	1affffbd 	bne	3ed080 <_ZN9WorldPart6RemoveEv+0x124>
  3ed188:	e59d2084 	ldr	r2, [sp, #132]
  3ed18c:	e59dc088 	ldr	ip, [sp, #136]
  3ed190:	e59d108c 	ldr	r1, [sp, #140]
  3ed194:	e58d2004 	str	r2, [sp, #4]
  3ed198:	ea000031 	b	3ed264 <_ZN9WorldPart6RemoveEv+0x308>
  3ed19c:	e594300c 	ldr	r3, [r4, #12]
  3ed1a0:	e2832004 	add	r2, r3, #4	; 0x4
  3ed1a4:	e584200c 	str	r2, [r4, #12]
  3ed1a8:	e5932004 	ldr	r2, [r3, #4]
  3ed1ac:	e2823c02 	add	r3, r2, #512	; 0x200
  3ed1b0:	e984000c 	stmib	r4, {r2, r3}
  3ed1b4:	e5842000 	str	r2, [r4]
  3ed1b8:	e59d3080 	ldr	r3, [sp, #128]
  3ed1bc:	e5931000 	ldr	r1, [r3]
  3ed1c0:	e1550001 	cmp	r5, r1
  3ed1c4:	1affffb6 	bne	3ed0a4 <_ZN9WorldPart6RemoveEv+0x148>
  3ed1c8:	e59db084 	ldr	fp, [sp, #132]
  3ed1cc:	e59dc088 	ldr	ip, [sp, #136]
  3ed1d0:	e59d108c 	ldr	r1, [sp, #140]
  3ed1d4:	e58db004 	str	fp, [sp, #4]
  3ed1d8:	ea000021 	b	3ed264 <_ZN9WorldPart6RemoveEv+0x308>
  3ed1dc:	e594300c 	ldr	r3, [r4, #12]
  3ed1e0:	e2500001 	subs	r0, r0, #1	; 0x1
  3ed1e4:	e2832004 	add	r2, r3, #4	; 0x4
  3ed1e8:	e584200c 	str	r2, [r4, #12]
  3ed1ec:	e5932004 	ldr	r2, [r3, #4]
  3ed1f0:	e2823c02 	add	r3, r2, #512	; 0x200
  3ed1f4:	e984000c 	stmib	r4, {r2, r3}
  3ed1f8:	e5842000 	str	r2, [r4]
  3ed1fc:	1affffaf 	bne	3ed0c0 <_ZN9WorldPart6RemoveEv+0x164>
  3ed200:	e59d000c 	ldr	r0, [sp, #12]
  3ed204:	e59d108c 	ldr	r1, [sp, #140]
  3ed208:	e59dc088 	ldr	ip, [sp, #136]
  3ed20c:	e0612000 	rsb	r2, r1, r0
  3ed210:	e59d3080 	ldr	r3, [sp, #128]
  3ed214:	e58db01c 	str	fp, [sp, #28]
  3ed218:	e1a02142 	asr	r2, r2, #2
  3ed21c:	e063b00c 	rsb	fp, r3, ip
  3ed220:	e2422001 	sub	r2, r2, #1	; 0x1
  3ed224:	e58d2008 	str	r2, [sp, #8]
  3ed228:	e59d0008 	ldr	r0, [sp, #8]
  3ed22c:	e59d2010 	ldr	r2, [sp, #16]
  3ed230:	e082b14b 	add	fp, r2, fp, asr #2
  3ed234:	e08b2380 	add	r2, fp, r0, lsl #7
  3ed238:	e3520002 	cmp	r2, #2	; 0x2
  3ed23c:	059dc088 	ldreq	ip, [sp, #136]
  3ed240:	0a000140 	beq	3ed748 <_ZN9WorldPart6RemoveEv+0x7ec>
  3ed244:	e3520003 	cmp	r2, #3	; 0x3
  3ed248:	0a00012f 	beq	3ed70c <_ZN9WorldPart6RemoveEv+0x7b0>
  3ed24c:	e3520001 	cmp	r2, #1	; 0x1
  3ed250:	059dc088 	ldreq	ip, [sp, #136]
  3ed254:	0a000149 	beq	3ed780 <_ZN9WorldPart6RemoveEv+0x824>
  3ed258:	e59d3018 	ldr	r3, [sp, #24]
  3ed25c:	e59dc01c 	ldr	ip, [sp, #28]
  3ed260:	e59d100c 	ldr	r1, [sp, #12]
  3ed264:	e15e0003 	cmp	lr, r3
  3ed268:	0affffae 	beq	3ed128 <_ZN9WorldPart6RemoveEv+0x1cc>
  3ed26c:	e2830004 	add	r0, r3, #4	; 0x4
  3ed270:	e150000c 	cmp	r0, ip
  3ed274:	0a000180 	beq	3ed87c <_ZN9WorldPart6RemoveEv+0x920>
  3ed278:	e59d2004 	ldr	r2, [sp, #4]
  3ed27c:	e58dc01c 	str	ip, [sp, #28]
  3ed280:	e1a0b002 	mov	fp, r2
  3ed284:	e58d1020 	str	r1, [sp, #32]
  3ed288:	e58d2024 	str	r2, [sp, #36]
  3ed28c:	e06bb003 	rsb	fp, fp, r3
  3ed290:	e58db028 	str	fp, [sp, #40]
  3ed294:	e59620e8 	ldr	r2, [r6, #232]
  3ed298:	e58d2018 	str	r2, [sp, #24]
  3ed29c:	e596b0cc 	ldr	fp, [r6, #204]
  3ed2a0:	e58db010 	str	fp, [sp, #16]
  3ed2a4:	e59620d8 	ldr	r2, [r6, #216]
  3ed2a8:	e0622001 	rsb	r2, r2, r1
  3ed2ac:	e58d2014 	str	r2, [sp, #20]
  3ed2b0:	e596b0d4 	ldr	fp, [r6, #212]
  3ed2b4:	e59d2018 	ldr	r2, [sp, #24]
  3ed2b8:	e58db008 	str	fp, [sp, #8]
  3ed2bc:	e596b0d8 	ldr	fp, [r6, #216]
  3ed2c0:	e06b2002 	rsb	r2, fp, r2
  3ed2c4:	e59db014 	ldr	fp, [sp, #20]
  3ed2c8:	e58d2030 	str	r2, [sp, #48]
  3ed2cc:	e59620e0 	ldr	r2, [r6, #224]
  3ed2d0:	e1a0b14b 	asr	fp, fp, #2
  3ed2d4:	e58db014 	str	fp, [sp, #20]
  3ed2d8:	e59db010 	ldr	fp, [sp, #16]
  3ed2dc:	e58d200c 	str	r2, [sp, #12]
  3ed2e0:	e59d2008 	ldr	r2, [sp, #8]
  3ed2e4:	e06b2002 	rsb	r2, fp, r2
  3ed2e8:	e59db030 	ldr	fp, [sp, #48]
  3ed2ec:	e58d202c 	str	r2, [sp, #44]
  3ed2f0:	e1a0214b 	asr	r2, fp, #2
  3ed2f4:	e59db00c 	ldr	fp, [sp, #12]
  3ed2f8:	e2422001 	sub	r2, r2, #1	; 0x1
  3ed2fc:	e58d2034 	str	r2, [sp, #52]
  3ed300:	e59d202c 	ldr	r2, [sp, #44]
  3ed304:	e06bb00e 	rsb	fp, fp, lr
  3ed308:	e58db030 	str	fp, [sp, #48]
  3ed30c:	e1a0b142 	asr	fp, r2, #2
  3ed310:	e59d2014 	ldr	r2, [sp, #20]
  3ed314:	e2422001 	sub	r2, r2, #1	; 0x1
  3ed318:	e58d202c 	str	r2, [sp, #44]
  3ed31c:	e59d2030 	ldr	r2, [sp, #48]
  3ed320:	e1a02142 	asr	r2, r2, #2
  3ed324:	e58d2014 	str	r2, [sp, #20]
  3ed328:	e59d2028 	ldr	r2, [sp, #40]
  3ed32c:	e08b2142 	add	r2, fp, r2, asr #2
  3ed330:	e58d2028 	str	r2, [sp, #40]
  3ed334:	e59d2014 	ldr	r2, [sp, #20]
  3ed338:	e082b00b 	add	fp, r2, fp
  3ed33c:	e59d202c 	ldr	r2, [sp, #44]
  3ed340:	e58db030 	str	fp, [sp, #48]
  3ed344:	e59db028 	ldr	fp, [sp, #40]
  3ed348:	e08bb382 	add	fp, fp, r2, lsl #7
  3ed34c:	e58db02c 	str	fp, [sp, #44]
  3ed350:	e59d2034 	ldr	r2, [sp, #52]
  3ed354:	e59db030 	ldr	fp, [sp, #48]
  3ed358:	e08bb382 	add	fp, fp, r2, lsl #7
  3ed35c:	e59d202c 	ldr	r2, [sp, #44]
  3ed360:	e58db028 	str	fp, [sp, #40]
  3ed364:	e15200ab 	cmp	r2, fp, lsr #1
  3ed368:	2a000081 	bcs	3ed574 <_ZN9WorldPart6RemoveEv+0x618>
  3ed36c:	e59db010 	ldr	fp, [sp, #16]
  3ed370:	e15b0003 	cmp	fp, r3
  3ed374:	0a00003a 	beq	3ed464 <_ZN9WorldPart6RemoveEv+0x508>
  3ed378:	e3520000 	cmp	r2, #0	; 0x0
  3ed37c:	e59de004 	ldr	lr, [sp, #4]
  3ed380:	e58d106c 	str	r1, [sp, #108]
  3ed384:	e58d0070 	str	r0, [sp, #112]
  3ed388:	e59d101c 	ldr	r1, [sp, #28]
  3ed38c:	e59d0024 	ldr	r0, [sp, #36]
  3ed390:	e59d2020 	ldr	r2, [sp, #32]
  3ed394:	e58d3060 	str	r3, [sp, #96]
  3ed398:	d1a0300b 	movle	r3, fp
  3ed39c:	e58de064 	str	lr, [sp, #100]
  3ed3a0:	e58dc068 	str	ip, [sp, #104]
  3ed3a4:	e58d0074 	str	r0, [sp, #116]
  3ed3a8:	e58d1078 	str	r1, [sp, #120]
  3ed3ac:	e58d207c 	str	r2, [sp, #124]
  3ed3b0:	da00002b 	ble	3ed464 <_ZN9WorldPart6RemoveEv+0x508>
  3ed3b4:	e59d202c 	ldr	r2, [sp, #44]
  3ed3b8:	ea00000a 	b	3ed3e8 <_ZN9WorldPart6RemoveEv+0x48c>
  3ed3bc:	e5990004 	ldr	r0, [r9, #4]
  3ed3c0:	e2411004 	sub	r1, r1, #4	; 0x4
  3ed3c4:	e58a1000 	str	r1, [sl]
  3ed3c8:	e1530000 	cmp	r3, r0
  3ed3cc:	0a000015 	beq	3ed428 <_ZN9WorldPart6RemoveEv+0x4cc>
  3ed3d0:	e2430004 	sub	r0, r3, #4	; 0x4
  3ed3d4:	e5890000 	str	r0, [r9]
  3ed3d8:	e5133004 	ldr	r3, [r3, #-4]
  3ed3dc:	e2522001 	subs	r2, r2, #1	; 0x1
  3ed3e0:	e5813000 	str	r3, [r1]
  3ed3e4:	0a00001b 	beq	3ed458 <_ZN9WorldPart6RemoveEv+0x4fc>
  3ed3e8:	e59a1000 	ldr	r1, [sl]
  3ed3ec:	e59a0004 	ldr	r0, [sl, #4]
  3ed3f0:	e5993000 	ldr	r3, [r9]
  3ed3f4:	e1510000 	cmp	r1, r0
  3ed3f8:	1affffef 	bne	3ed3bc <_ZN9WorldPart6RemoveEv+0x460>
  3ed3fc:	e59a100c 	ldr	r1, [sl, #12]
  3ed400:	e2410004 	sub	r0, r1, #4	; 0x4
  3ed404:	e58a000c 	str	r0, [sl, #12]
  3ed408:	e5110004 	ldr	r0, [r1, #-4]
  3ed40c:	e2801c02 	add	r1, r0, #512	; 0x200
  3ed410:	e98a0003 	stmib	sl, {r0, r1}
  3ed414:	e2411004 	sub	r1, r1, #4	; 0x4
  3ed418:	e5990004 	ldr	r0, [r9, #4]
  3ed41c:	e58a1000 	str	r1, [sl]
  3ed420:	e1530000 	cmp	r3, r0
  3ed424:	1affffe9 	bne	3ed3d0 <_ZN9WorldPart6RemoveEv+0x474>
  3ed428:	e599300c 	ldr	r3, [r9, #12]
  3ed42c:	e2522001 	subs	r2, r2, #1	; 0x1
  3ed430:	e2430004 	sub	r0, r3, #4	; 0x4
  3ed434:	e589000c 	str	r0, [r9, #12]
  3ed438:	e5130004 	ldr	r0, [r3, #-4]
  3ed43c:	e2803c02 	add	r3, r0, #512	; 0x200
  3ed440:	e9890009 	stmib	r9, {r0, r3}
  3ed444:	e2430004 	sub	r0, r3, #4	; 0x4
  3ed448:	e5890000 	str	r0, [r9]
  3ed44c:	e5133004 	ldr	r3, [r3, #-4]
  3ed450:	e5813000 	str	r3, [r1]
  3ed454:	1affffe3 	bne	3ed3e8 <_ZN9WorldPart6RemoveEv+0x48c>
  3ed458:	e596b0d4 	ldr	fp, [r6, #212]
  3ed45c:	e59630cc 	ldr	r3, [r6, #204]
  3ed460:	e58db008 	str	fp, [sp, #8]
  3ed464:	e59dc008 	ldr	ip, [sp, #8]
  3ed468:	e24c2004 	sub	r2, ip, #4	; 0x4
  3ed46c:	e1530002 	cmp	r3, r2
  3ed470:	12833004 	addne	r3, r3, #4	; 0x4
  3ed474:	158630cc 	strne	r3, [r6, #204]
  3ed478:	1affff2a 	bne	3ed128 <_ZN9WorldPart6RemoveEv+0x1cc>
  3ed47c:	e59600d0 	ldr	r0, [r6, #208]
  3ed480:	ebfe7c77 	bl	38c664 <_ZdlPv>
  3ed484:	e59630d8 	ldr	r3, [r6, #216]
  3ed488:	e2832004 	add	r2, r3, #4	; 0x4
  3ed48c:	e58620d8 	str	r2, [r6, #216]
  3ed490:	e5933004 	ldr	r3, [r3, #4]
  3ed494:	e2832c02 	add	r2, r3, #512	; 0x200
  3ed498:	e58620d4 	str	r2, [r6, #212]
  3ed49c:	e58630cc 	str	r3, [r6, #204]
  3ed4a0:	e58630d0 	str	r3, [r6, #208]
  3ed4a4:	e1d530f0 	ldrsh	r3, [r5]
  3ed4a8:	e3530001 	cmp	r3, #1	; 0x1
  3ed4ac:	1affff20 	bne	3ed134 <_ZN9WorldPart6RemoveEv+0x1d8>
  3ed4b0:	e5961064 	ldr	r1, [r6, #100]
  3ed4b4:	e3510000 	cmp	r1, #0	; 0x0
  3ed4b8:	0a000102 	beq	3ed8c8 <_ZN9WorldPart6RemoveEv+0x96c>
  3ed4bc:	e59d2038 	ldr	r2, [sp, #56]
  3ed4c0:	e1a03001 	mov	r3, r1
  3ed4c4:	ea000005 	b	3ed4e0 <_ZN9WorldPart6RemoveEv+0x584>
  3ed4c8:	e593000c 	ldr	r0, [r3, #12]
  3ed4cc:	e1a03002 	mov	r3, r2
  3ed4d0:	e1a02003 	mov	r2, r3
  3ed4d4:	e3500000 	cmp	r0, #0	; 0x0
  3ed4d8:	0a000008 	beq	3ed500 <_ZN9WorldPart6RemoveEv+0x5a4>
  3ed4dc:	e1a03000 	mov	r3, r0
  3ed4e0:	e5930010 	ldr	r0, [r3, #16]
  3ed4e4:	e1550000 	cmp	r5, r0
  3ed4e8:	8afffff6 	bhi	3ed4c8 <_ZN9WorldPart6RemoveEv+0x56c>
  3ed4ec:	2a0000be 	bcs	3ed7ec <_ZN9WorldPart6RemoveEv+0x890>
  3ed4f0:	e5930008 	ldr	r0, [r3, #8]
  3ed4f4:	e1a02003 	mov	r2, r3
  3ed4f8:	e3500000 	cmp	r0, #0	; 0x0
  3ed4fc:	1afffff6 	bne	3ed4dc <_ZN9WorldPart6RemoveEv+0x580>
  3ed500:	e1a02003 	mov	r2, r3
  3ed504:	e5960068 	ldr	r0, [r6, #104]
  3ed508:	e1500003 	cmp	r0, r3
  3ed50c:	e58d0004 	str	r0, [sp, #4]
  3ed510:	158d3004 	strne	r3, [sp, #4]
  3ed514:	0a0000cc 	beq	3ed84c <_ZN9WorldPart6RemoveEv+0x8f0>
  3ed518:	e59de004 	ldr	lr, [sp, #4]
  3ed51c:	e152000e 	cmp	r2, lr
  3ed520:	0affff03 	beq	3ed134 <_ZN9WorldPart6RemoveEv+0x1d8>
  3ed524:	e59db038 	ldr	fp, [sp, #56]
  3ed528:	e58d500c 	str	r5, [sp, #12]
  3ed52c:	e1a05002 	mov	r5, r2
  3ed530:	e58d4008 	str	r4, [sp, #8]
  3ed534:	e59d0004 	ldr	r0, [sp, #4]
  3ed538:	eb214748 	bl	c3f260 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7124>
  3ed53c:	e1a0100b 	mov	r1, fp
  3ed540:	e1a04000 	mov	r4, r0
  3ed544:	e59d0004 	ldr	r0, [sp, #4]
  3ed548:	eb214803 	bl	c3f55c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7420>
  3ed54c:	e58d4004 	str	r4, [sp, #4]
  3ed550:	ebfe7c43 	bl	38c664 <_ZdlPv>
  3ed554:	e5963070 	ldr	r3, [r6, #112]
  3ed558:	e1550004 	cmp	r5, r4
  3ed55c:	e2433001 	sub	r3, r3, #1	; 0x1
  3ed560:	e5863070 	str	r3, [r6, #112]
  3ed564:	1afffff2 	bne	3ed534 <_ZN9WorldPart6RemoveEv+0x5d8>
  3ed568:	e59d4008 	ldr	r4, [sp, #8]
  3ed56c:	e59d500c 	ldr	r5, [sp, #12]
  3ed570:	eafffeef 	b	3ed134 <_ZN9WorldPart6RemoveEv+0x1d8>
  3ed574:	e15e0000 	cmp	lr, r0
  3ed578:	0a00004c 	beq	3ed6b0 <_ZN9WorldPart6RemoveEv+0x754>
  3ed57c:	e59db020 	ldr	fp, [sp, #32]
  3ed580:	e59d2018 	ldr	r2, [sp, #24]
  3ed584:	e58dc058 	str	ip, [sp, #88]
  3ed588:	e06b2002 	rsb	r2, fp, r2
  3ed58c:	e58d2010 	str	r2, [sp, #16]
  3ed590:	e59d201c 	ldr	r2, [sp, #28]
  3ed594:	e59db024 	ldr	fp, [sp, #36]
  3ed598:	e0602002 	rsb	r2, r0, r2
  3ed59c:	e58d2008 	str	r2, [sp, #8]
  3ed5a0:	e59d2010 	ldr	r2, [sp, #16]
  3ed5a4:	e58db044 	str	fp, [sp, #68]
  3ed5a8:	e59db014 	ldr	fp, [sp, #20]
  3ed5ac:	e1a02142 	asr	r2, r2, #2
  3ed5b0:	e58d2010 	str	r2, [sp, #16]
  3ed5b4:	e59d2008 	ldr	r2, [sp, #8]
  3ed5b8:	e58d105c 	str	r1, [sp, #92]
  3ed5bc:	e59d101c 	ldr	r1, [sp, #28]
  3ed5c0:	e08bb142 	add	fp, fp, r2, asr #2
  3ed5c4:	e58db008 	str	fp, [sp, #8]
  3ed5c8:	e59db010 	ldr	fp, [sp, #16]
  3ed5cc:	e59dc008 	ldr	ip, [sp, #8]
  3ed5d0:	e24b2001 	sub	r2, fp, #1	; 0x1
  3ed5d4:	e59db004 	ldr	fp, [sp, #4]
  3ed5d8:	e58d0040 	str	r0, [sp, #64]
  3ed5dc:	e08c2382 	add	r2, ip, r2, lsl #7
  3ed5e0:	e58d1048 	str	r1, [sp, #72]
  3ed5e4:	e58db054 	str	fp, [sp, #84]
  3ed5e8:	e3520000 	cmp	r2, #0	; 0x0
  3ed5ec:	e59db020 	ldr	fp, [sp, #32]
  3ed5f0:	d1a0000e 	movle	r0, lr
  3ed5f4:	e58d3050 	str	r3, [sp, #80]
  3ed5f8:	e58db04c 	str	fp, [sp, #76]
  3ed5fc:	ca000008 	bgt	3ed624 <_ZN9WorldPart6RemoveEv+0x6c8>
  3ed600:	ea00002a 	b	3ed6b0 <_ZN9WorldPart6RemoveEv+0x754>
  3ed604:	e5971008 	ldr	r1, [r7, #8]
  3ed608:	e5873000 	str	r3, [r7]
  3ed60c:	e1530001 	cmp	r3, r1
  3ed610:	0a000019 	beq	3ed67c <_ZN9WorldPart6RemoveEv+0x720>
  3ed614:	e2522001 	subs	r2, r2, #1	; 0x1
  3ed618:	0a000021 	beq	3ed6a4 <_ZN9WorldPart6RemoveEv+0x748>
  3ed61c:	e59d3050 	ldr	r3, [sp, #80]
  3ed620:	e59d0040 	ldr	r0, [sp, #64]
  3ed624:	e5901000 	ldr	r1, [r0]
  3ed628:	e5831000 	str	r1, [r3]
  3ed62c:	e5981000 	ldr	r1, [r8]
  3ed630:	e5980008 	ldr	r0, [r8, #8]
  3ed634:	e2811004 	add	r1, r1, #4	; 0x4
  3ed638:	e5973000 	ldr	r3, [r7]
  3ed63c:	e1510000 	cmp	r1, r0
  3ed640:	e5881000 	str	r1, [r8]
  3ed644:	e2833004 	add	r3, r3, #4	; 0x4
  3ed648:	1affffed 	bne	3ed604 <_ZN9WorldPart6RemoveEv+0x6a8>
  3ed64c:	e598100c 	ldr	r1, [r8, #12]
  3ed650:	e2810004 	add	r0, r1, #4	; 0x4
  3ed654:	e588000c 	str	r0, [r8, #12]
  3ed658:	e5911004 	ldr	r1, [r1, #4]
  3ed65c:	e2810c02 	add	r0, r1, #512	; 0x200
  3ed660:	e5880008 	str	r0, [r8, #8]
  3ed664:	e5881000 	str	r1, [r8]
  3ed668:	e5881004 	str	r1, [r8, #4]
  3ed66c:	e5971008 	ldr	r1, [r7, #8]
  3ed670:	e5873000 	str	r3, [r7]
  3ed674:	e1530001 	cmp	r3, r1
  3ed678:	1affffe5 	bne	3ed614 <_ZN9WorldPart6RemoveEv+0x6b8>
  3ed67c:	e597300c 	ldr	r3, [r7, #12]
  3ed680:	e2522001 	subs	r2, r2, #1	; 0x1
  3ed684:	e2831004 	add	r1, r3, #4	; 0x4
  3ed688:	e587100c 	str	r1, [r7, #12]
  3ed68c:	e5933004 	ldr	r3, [r3, #4]
  3ed690:	e2831c02 	add	r1, r3, #512	; 0x200
  3ed694:	e5871008 	str	r1, [r7, #8]
  3ed698:	e5873000 	str	r3, [r7]
  3ed69c:	e5873004 	str	r3, [r7, #4]
  3ed6a0:	1affffdd 	bne	3ed61c <_ZN9WorldPart6RemoveEv+0x6c0>
  3ed6a4:	e596c0e0 	ldr	ip, [r6, #224]
  3ed6a8:	e59600dc 	ldr	r0, [r6, #220]
  3ed6ac:	e58dc00c 	str	ip, [sp, #12]
  3ed6b0:	e59de00c 	ldr	lr, [sp, #12]
  3ed6b4:	e150000e 	cmp	r0, lr
  3ed6b8:	12400004 	subne	r0, r0, #4	; 0x4
  3ed6bc:	158600dc 	strne	r0, [r6, #220]
  3ed6c0:	1afffe98 	bne	3ed128 <_ZN9WorldPart6RemoveEv+0x1cc>
  3ed6c4:	ebfe7be6 	bl	38c664 <_ZdlPv>
  3ed6c8:	e59630e8 	ldr	r3, [r6, #232]
  3ed6cc:	e2432004 	sub	r2, r3, #4	; 0x4
  3ed6d0:	e58620e8 	str	r2, [r6, #232]
  3ed6d4:	e5133004 	ldr	r3, [r3, #-4]
  3ed6d8:	e2832f7f 	add	r2, r3, #508	; 0x1fc
  3ed6dc:	e58620dc 	str	r2, [r6, #220]
  3ed6e0:	e58630e0 	str	r3, [r6, #224]
  3ed6e4:	e2833c02 	add	r3, r3, #512	; 0x200
  3ed6e8:	e58630e4 	str	r3, [r6, #228]
  3ed6ec:	eafffe8d 	b	3ed128 <_ZN9WorldPart6RemoveEv+0x1cc>
  3ed6f0:	e59dc084 	ldr	ip, [sp, #132]
  3ed6f4:	e59d108c 	ldr	r1, [sp, #140]
  3ed6f8:	e58dc008 	str	ip, [sp, #8]
  3ed6fc:	e59dc088 	ldr	ip, [sp, #136]
  3ed700:	e59d0008 	ldr	r0, [sp, #8]
  3ed704:	e58d0004 	str	r0, [sp, #4]
  3ed708:	eafffed5 	b	3ed264 <_ZN9WorldPart6RemoveEv+0x308>
  3ed70c:	e5932000 	ldr	r2, [r3]
  3ed710:	e1550002 	cmp	r5, r2
  3ed714:	0a00006d 	beq	3ed8d0 <_ZN9WorldPart6RemoveEv+0x974>
  3ed718:	e59dc088 	ldr	ip, [sp, #136]
  3ed71c:	e2833004 	add	r3, r3, #4	; 0x4
  3ed720:	e58d3080 	str	r3, [sp, #128]
  3ed724:	e153000c 	cmp	r3, ip
  3ed728:	1a000006 	bne	3ed748 <_ZN9WorldPart6RemoveEv+0x7ec>
  3ed72c:	e59d108c 	ldr	r1, [sp, #140]
  3ed730:	e1a00004 	mov	r0, r4
  3ed734:	e2811004 	add	r1, r1, #4	; 0x4
  3ed738:	eb0087b0 	bl	40f600 <_ZNSt15_Deque_iteratorIP11SSegmentExtRS1_PS1_E11_M_set_nodeEPS3_>
  3ed73c:	e59d3084 	ldr	r3, [sp, #132]
  3ed740:	e59dc088 	ldr	ip, [sp, #136]
  3ed744:	e58d3080 	str	r3, [sp, #128]
  3ed748:	e5932000 	ldr	r2, [r3]
  3ed74c:	e1550002 	cmp	r5, r2
  3ed750:	0a000057 	beq	3ed8b4 <_ZN9WorldPart6RemoveEv+0x958>
  3ed754:	e2833004 	add	r3, r3, #4	; 0x4
  3ed758:	e58d3080 	str	r3, [sp, #128]
  3ed75c:	e153000c 	cmp	r3, ip
  3ed760:	1a000006 	bne	3ed780 <_ZN9WorldPart6RemoveEv+0x824>
  3ed764:	e59d108c 	ldr	r1, [sp, #140]
  3ed768:	e1a00004 	mov	r0, r4
  3ed76c:	e2811004 	add	r1, r1, #4	; 0x4
  3ed770:	eb0087a2 	bl	40f600 <_ZNSt15_Deque_iteratorIP11SSegmentExtRS1_PS1_E11_M_set_nodeEPS3_>
  3ed774:	e59d3084 	ldr	r3, [sp, #132]
  3ed778:	e59dc088 	ldr	ip, [sp, #136]
  3ed77c:	e58d3080 	str	r3, [sp, #128]
  3ed780:	e5932000 	ldr	r2, [r3]
  3ed784:	e1550002 	cmp	r5, r2
  3ed788:	0a000044 	beq	3ed8a0 <_ZN9WorldPart6RemoveEv+0x944>
  3ed78c:	e2833004 	add	r3, r3, #4	; 0x4
  3ed790:	e58d3080 	str	r3, [sp, #128]
  3ed794:	e153000c 	cmp	r3, ip
  3ed798:	1596e0dc 	ldrne	lr, [r6, #220]
  3ed79c:	1afffead 	bne	3ed258 <_ZN9WorldPart6RemoveEv+0x2fc>
  3ed7a0:	e59d108c 	ldr	r1, [sp, #140]
  3ed7a4:	e1a00004 	mov	r0, r4
  3ed7a8:	e2811004 	add	r1, r1, #4	; 0x4
  3ed7ac:	eb008793 	bl	40f600 <_ZNSt15_Deque_iteratorIP11SSegmentExtRS1_PS1_E11_M_set_nodeEPS3_>
  3ed7b0:	e59d3084 	ldr	r3, [sp, #132]
  3ed7b4:	e596e0dc 	ldr	lr, [r6, #220]
  3ed7b8:	e58d3080 	str	r3, [sp, #128]
  3ed7bc:	eafffea5 	b	3ed258 <_ZN9WorldPart6RemoveEv+0x2fc>
  3ed7c0:	e59600f8 	ldr	r0, [r6, #248]
  3ed7c4:	ebfe7ba6 	bl	38c664 <_ZdlPv>
  3ed7c8:	e5963100 	ldr	r3, [r6, #256]
  3ed7cc:	e2832004 	add	r2, r3, #4	; 0x4
  3ed7d0:	e5862100 	str	r2, [r6, #256]
  3ed7d4:	e5933004 	ldr	r3, [r3, #4]
  3ed7d8:	e2832c02 	add	r2, r3, #512	; 0x200
  3ed7dc:	e58620fc 	str	r2, [r6, #252]
  3ed7e0:	e58630f4 	str	r3, [r6, #244]
  3ed7e4:	e58630f8 	str	r3, [r6, #248]
  3ed7e8:	eafffdf2 	b	3ecfb8 <_ZN9WorldPart6RemoveEv+0x5c>
  3ed7ec:	e593c008 	ldr	ip, [r3, #8]
  3ed7f0:	e593000c 	ldr	r0, [r3, #12]
  3ed7f4:	ea000004 	b	3ed80c <_ZN9WorldPart6RemoveEv+0x8b0>
  3ed7f8:	e59ce010 	ldr	lr, [ip, #16]
  3ed7fc:	e155000e 	cmp	r5, lr
  3ed800:	91a0300c 	movls	r3, ip
  3ed804:	859cc00c 	ldrhi	ip, [ip, #12]
  3ed808:	959cc008 	ldrls	ip, [ip, #8]
  3ed80c:	e35c0000 	cmp	ip, #0	; 0x0
  3ed810:	1afffff8 	bne	3ed7f8 <_ZN9WorldPart6RemoveEv+0x89c>
  3ed814:	e3500000 	cmp	r0, #0	; 0x0
  3ed818:	0affff39 	beq	3ed504 <_ZN9WorldPart6RemoveEv+0x5a8>
  3ed81c:	e590c010 	ldr	ip, [r0, #16]
  3ed820:	e155000c 	cmp	r5, ip
  3ed824:	31a02000 	movcc	r2, r0
  3ed828:	2590000c 	ldrcs	r0, [r0, #12]
  3ed82c:	35900008 	ldrcc	r0, [r0, #8]
  3ed830:	e3500000 	cmp	r0, #0	; 0x0
  3ed834:	1afffff8 	bne	3ed81c <_ZN9WorldPart6RemoveEv+0x8c0>
  3ed838:	e5960068 	ldr	r0, [r6, #104]
  3ed83c:	e1500003 	cmp	r0, r3
  3ed840:	e58d0004 	str	r0, [sp, #4]
  3ed844:	158d3004 	strne	r3, [sp, #4]
  3ed848:	1affff32 	bne	3ed518 <_ZN9WorldPart6RemoveEv+0x5bc>
  3ed84c:	e59d3038 	ldr	r3, [sp, #56]
  3ed850:	e1530002 	cmp	r3, r2
  3ed854:	1affff2f 	bne	3ed518 <_ZN9WorldPart6RemoveEv+0x5bc>
  3ed858:	e59d003c 	ldr	r0, [sp, #60]
  3ed85c:	eb0070b6 	bl	409b3c <_ZNSt8_Rb_treeIP11SSegmentExtS1_St9_IdentityIS1_ESt4lessIS1_ESaIS1_EE8_M_eraseEPSt13_Rb_tree_nodeIS1_E>
  3ed860:	e59db038 	ldr	fp, [sp, #56]
  3ed864:	e3a0c000 	mov	ip, #0	; 0x0
  3ed868:	e586c064 	str	ip, [r6, #100]
  3ed86c:	e586c070 	str	ip, [r6, #112]
  3ed870:	e586b068 	str	fp, [r6, #104]
  3ed874:	e586b06c 	str	fp, [r6, #108]
  3ed878:	eafffe2d 	b	3ed134 <_ZN9WorldPart6RemoveEv+0x1d8>
  3ed87c:	e591b004 	ldr	fp, [r1, #4]
  3ed880:	e2810004 	add	r0, r1, #4	; 0x4
  3ed884:	e58d0020 	str	r0, [sp, #32]
  3ed888:	e28b2c02 	add	r2, fp, #512	; 0x200
  3ed88c:	e1a0000b 	mov	r0, fp
  3ed890:	e58db024 	str	fp, [sp, #36]
  3ed894:	e58d201c 	str	r2, [sp, #28]
  3ed898:	e59db004 	ldr	fp, [sp, #4]
  3ed89c:	eafffe7a 	b	3ed28c <_ZN9WorldPart6RemoveEv+0x330>
  3ed8a0:	e59de084 	ldr	lr, [sp, #132]
  3ed8a4:	e59d108c 	ldr	r1, [sp, #140]
  3ed8a8:	e58de004 	str	lr, [sp, #4]
  3ed8ac:	e596e0dc 	ldr	lr, [r6, #220]
  3ed8b0:	eafffe6b 	b	3ed264 <_ZN9WorldPart6RemoveEv+0x308>
  3ed8b4:	e59db084 	ldr	fp, [sp, #132]
  3ed8b8:	e59d108c 	ldr	r1, [sp, #140]
  3ed8bc:	e58db004 	str	fp, [sp, #4]
  3ed8c0:	e596e0dc 	ldr	lr, [r6, #220]
  3ed8c4:	eafffe66 	b	3ed264 <_ZN9WorldPart6RemoveEv+0x308>
  3ed8c8:	e59d3038 	ldr	r3, [sp, #56]
  3ed8cc:	eaffff0b 	b	3ed500 <_ZN9WorldPart6RemoveEv+0x5a4>
  3ed8d0:	e59d2084 	ldr	r2, [sp, #132]
  3ed8d4:	e58d2004 	str	r2, [sp, #4]
  3ed8d8:	eafffe61 	b	3ed264 <_ZN9WorldPart6RemoveEv+0x308>
