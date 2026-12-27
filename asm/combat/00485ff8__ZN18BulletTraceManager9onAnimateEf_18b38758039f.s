/* _ZN18BulletTraceManager9onAnimateEf
 * BulletTraceManager::onAnimate(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8485
 * Address: 0x00485ff8  Size: 0x324
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager; source candidate from embedded path
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Alias symbol indices: 8485
 * Status: analysis listing
 */

00485ff8 <_ZN18BulletTraceManager9onAnimateEf>:
  485ff8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  485ffc:	e59032e8 	ldr	r3, [r0, #744]
  486000:	e59f92f4 	ldr	r9, [pc, #756]	; 4862fc <_ZN18BulletTraceManager9onAnimateEf+0x304>
  486004:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  486008:	e3530000 	cmp	r3, #0	; 0x0
  48600c:	e1a05000 	mov	r5, r0
  486010:	e08f9009 	add	r9, pc, r9
  486014:	da0000a6 	ble	4862b4 <_ZN18BulletTraceManager9onAnimateEf+0x2bc>
  486018:	e59f32e0 	ldr	r3, [pc, #736]	; 486300 <_ZN18BulletTraceManager9onAnimateEf+0x308>
  48601c:	e3a04000 	mov	r4, #0	; 0x0
  486020:	e59f22dc 	ldr	r2, [pc, #732]	; 486304 <_ZN18BulletTraceManager9onAnimateEf+0x30c>
  486024:	e08f3003 	add	r3, pc, r3
  486028:	e58d300c 	str	r3, [sp, #12]
  48602c:	e59f32d4 	ldr	r3, [pc, #724]	; 486308 <_ZN18BulletTraceManager9onAnimateEf+0x310>
  486030:	e58d2004 	str	r2, [sp, #4]
  486034:	e08f3003 	add	r3, pc, r3
  486038:	e58d3010 	str	r3, [sp, #16]
  48603c:	e59f32c8 	ldr	r3, [pc, #712]	; 48630c <_ZN18BulletTraceManager9onAnimateEf+0x314>
  486040:	e08f3003 	add	r3, pc, r3
  486044:	e58d3014 	str	r3, [sp, #20]
  486048:	e59f32c0 	ldr	r3, [pc, #704]	; 486310 <_ZN18BulletTraceManager9onAnimateEf+0x318>
  48604c:	e08f3003 	add	r3, pc, r3
  486050:	e58d3008 	str	r3, [sp, #8]
  486054:	e1a08104 	lsl	r8, r4, #2
  486058:	e1a07304 	lsl	r7, r4, #6
  48605c:	e0683007 	rsb	r3, r8, r7
  486060:	e0853003 	add	r3, r5, r3
  486064:	ed937a4d 	flds	s14, [r3, #308]
  486068:	edd37a4e 	flds	s15, [r3, #312]
  48606c:	ee777a27 	fadds	s15, s14, s15
  486070:	eeb77a00 	fconsts	s14, #112
  486074:	edc37a4d 	fsts	s15, [r3, #308]
  486078:	eef47ac7 	fcmpes	s15, s14
  48607c:	eef1fa10 	fmstat
  486080:	d59522e8 	ldrle	r2, [r5, #744]
  486084:	da000087 	ble	4862a8 <_ZN18BulletTraceManager9onAnimateEf+0x2b0>
  486088:	e5d32130 	ldrb	r2, [r3, #304]
  48608c:	e3520000 	cmp	r2, #0	; 0x0
  486090:	0a00005d 	beq	48620c <_ZN18BulletTraceManager9onAnimateEf+0x214>
  486094:	e5933108 	ldr	r3, [r3, #264]
  486098:	e3530000 	cmp	r3, #0	; 0x0
  48609c:	0284305f 	addeq	r3, r4, #95	; 0x5f
  4860a0:	10853184 	addne	r3, r5, r4, lsl #3
  4860a4:	12833fbf 	addne	r3, r3, #764	; 0x2fc
  4860a8:	00853183 	addeq	r3, r5, r3, lsl #3
  4860ac:	e5936000 	ldr	r6, [r3]
  4860b0:	e3560000 	cmp	r6, #0	; 0x0
  4860b4:	0a000080 	beq	4862bc <_ZN18BulletTraceManager9onAnimateEf+0x2c4>
  4860b8:	e5963000 	ldr	r3, [r6]
  4860bc:	e3a01001 	mov	r1, #1	; 0x1
  4860c0:	e513000c 	ldr	r0, [r3, #-12]
  4860c4:	e2800004 	add	r0, r0, #4	; 0x4
  4860c8:	e0860000 	add	r0, r6, r0
  4860cc:	ebfc02db 	bl	386c40 <__aeabi_uwrite8+0x610>
  4860d0:	e1a00006 	mov	r0, r6
  4860d4:	e3a01001 	mov	r1, #1	; 0x1
  4860d8:	e068b007 	rsb	fp, r8, r7
  4860dc:	e5963000 	ldr	r3, [r6]
  4860e0:	e1a0e00f 	mov	lr, pc
  4860e4:	e593f054 	ldr	pc, [r3, #84]
  4860e8:	e28b1f46 	add	r1, fp, #280	; 0x118
  4860ec:	e5963000 	ldr	r3, [r6]
  4860f0:	e0851001 	add	r1, r5, r1
  4860f4:	e1a00006 	mov	r0, r6
  4860f8:	e28da01c 	add	sl, sp, #28	; 0x1c
  4860fc:	e1a0e00f 	mov	lr, pc
  486100:	e593f0a8 	ldr	pc, [r3, #168]
  486104:	eddf7a7b 	flds	s15, [pc, #492]
  486108:	edcd7a0d 	fsts	s15, [sp, #52]
  48610c:	edcd7a07 	fsts	s15, [sp, #28]
  486110:	edcd7a08 	fsts	s15, [sp, #32]
  486114:	edcd7a09 	fsts	s15, [sp, #36]
  486118:	edcd7a0b 	fsts	s15, [sp, #44]
  48611c:	eef77a00 	fconsts	s15, #112
  486120:	e085200b 	add	r2, r5, fp
  486124:	e28d102c 	add	r1, sp, #44	; 0x2c
  486128:	e2822f49 	add	r2, r2, #292	; 0x124
  48612c:	e1a0000a 	mov	r0, sl
  486130:	edcd7a0a 	fsts	s15, [sp, #40]
  486134:	eeff7a00 	fconsts	s15, #240
  486138:	edcd7a0c 	fsts	s15, [sp, #48]
  48613c:	ebfc0c82 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  486140:	e5963000 	ldr	r3, [r6]
  486144:	e1a0100a 	mov	r1, sl
  486148:	e1a00006 	mov	r0, r6
  48614c:	e1a0e00f 	mov	lr, pc
  486150:	e593f0a0 	ldr	pc, [r3, #160]
  486154:	e1a00006 	mov	r0, r6
  486158:	e3a01001 	mov	r1, #1	; 0x1
  48615c:	eb084ae7 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  486160:	e1a00006 	mov	r0, r6
  486164:	eb084948 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  486168:	e590a000 	ldr	sl, [r0]
  48616c:	e59a3008 	ldr	r3, [sl, #8]
  486170:	e3530000 	cmp	r3, #0	; 0x0
  486174:	0a000058 	beq	4862dc <_ZN18BulletTraceManager9onAnimateEf+0x2e4>
  486178:	e1a00003 	mov	r0, r3
  48617c:	e5933000 	ldr	r3, [r3]
  486180:	e1a0e00f 	mov	lr, pc
  486184:	e593f044 	ldr	pc, [r3, #68]
  486188:	e590a000 	ldr	sl, [r0]
  48618c:	e35a0000 	cmp	sl, #0	; 0x0
  486190:	0a00000d 	beq	4861cc <_ZN18BulletTraceManager9onAnimateEf+0x1d4>
  486194:	e1a0000a 	mov	r0, sl
  486198:	e3a01000 	mov	r1, #0	; 0x0
  48619c:	e59a3000 	ldr	r3, [sl]
  4861a0:	e1a0e00f 	mov	lr, pc
  4861a4:	e593f044 	ldr	pc, [r3, #68]
  4861a8:	e59a3000 	ldr	r3, [sl]
  4861ac:	e1a0000a 	mov	r0, sl
  4861b0:	e59a1010 	ldr	r1, [sl, #16]
  4861b4:	e1a0e00f 	mov	lr, pc
  4861b8:	e593f010 	ldr	pc, [r3, #16]
  4861bc:	e59d2004 	ldr	r2, [sp, #4]
  4861c0:	e58a600c 	str	r6, [sl, #12]
  4861c4:	e7993002 	ldr	r3, [r9, r2]
  4861c8:	e58a3008 	str	r3, [sl, #8]
  4861cc:	e5963000 	ldr	r3, [r6]
  4861d0:	e3a01001 	mov	r1, #1	; 0x1
  4861d4:	e513b00c 	ldr	fp, [r3, #-12]
  4861d8:	e086a00b 	add	sl, r6, fp
  4861dc:	e28a0004 	add	r0, sl, #4	; 0x4
  4861e0:	ebfc02a4 	bl	386c78 <__aeabi_uwrite8+0x648>
  4861e4:	e3500000 	cmp	r0, #0	; 0x0
  4861e8:	1a000007 	bne	48620c <_ZN18BulletTraceManager9onAnimateEf+0x214>
  4861ec:	e1a0000a 	mov	r0, sl
  4861f0:	e796300b 	ldr	r3, [r6, fp]
  4861f4:	e1a0e00f 	mov	lr, pc
  4861f8:	e593f008 	ldr	pc, [r3, #8]
  4861fc:	e796300b 	ldr	r3, [r6, fp]
  486200:	e1a0000a 	mov	r0, sl
  486204:	e1a0e00f 	mov	lr, pc
  486208:	e593f004 	ldr	pc, [r3, #4]
  48620c:	e59522e8 	ldr	r2, [r5, #744]
  486210:	e0687007 	rsb	r7, r8, r7
  486214:	e0857007 	add	r7, r5, r7
  486218:	e2444001 	sub	r4, r4, #1	; 0x1
  48621c:	e2422001 	sub	r2, r2, #1	; 0x1
  486220:	e58522e8 	str	r2, [r5, #744]
  486224:	e1a03302 	lsl	r3, r2, #6
  486228:	e0433102 	sub	r3, r3, r2, lsl #2
  48622c:	e0853003 	add	r3, r5, r3
  486230:	e5931108 	ldr	r1, [r3, #264]
  486234:	e5871108 	str	r1, [r7, #264]
  486238:	edd37a43 	flds	s15, [r3, #268]
  48623c:	edc77a43 	fsts	s15, [r7, #268]
  486240:	edd37a44 	flds	s15, [r3, #272]
  486244:	edc77a44 	fsts	s15, [r7, #272]
  486248:	edd37a45 	flds	s15, [r3, #276]
  48624c:	edc77a45 	fsts	s15, [r7, #276]
  486250:	edd37a46 	flds	s15, [r3, #280]
  486254:	edc77a46 	fsts	s15, [r7, #280]
  486258:	edd37a47 	flds	s15, [r3, #284]
  48625c:	edc77a47 	fsts	s15, [r7, #284]
  486260:	edd37a48 	flds	s15, [r3, #288]
  486264:	edc77a48 	fsts	s15, [r7, #288]
  486268:	edd37a49 	flds	s15, [r3, #292]
  48626c:	edc77a49 	fsts	s15, [r7, #292]
  486270:	edd37a4a 	flds	s15, [r3, #296]
  486274:	edc77a4a 	fsts	s15, [r7, #296]
  486278:	edd37a4b 	flds	s15, [r3, #300]
  48627c:	edc77a4b 	fsts	s15, [r7, #300]
  486280:	e5d31130 	ldrb	r1, [r3, #304]
  486284:	e5c71130 	strb	r1, [r7, #304]
  486288:	edd37a4d 	flds	s15, [r3, #308]
  48628c:	edc77a4d 	fsts	s15, [r7, #308]
  486290:	edd37a4e 	flds	s15, [r3, #312]
  486294:	edc77a4e 	fsts	s15, [r7, #312]
  486298:	edd37a4f 	flds	s15, [r3, #316]
  48629c:	edc77a4f 	fsts	s15, [r7, #316]
  4862a0:	edd37a50 	flds	s15, [r3, #320]
  4862a4:	edc77a50 	fsts	s15, [r7, #320]
  4862a8:	e2844001 	add	r4, r4, #1	; 0x1
  4862ac:	e1540002 	cmp	r4, r2
  4862b0:	baffff67 	blt	486054 <_ZN18BulletTraceManager9onAnimateEf+0x5c>
  4862b4:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4862b8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4862bc:	e59f2050 	ldr	r2, [pc, #80]	; 486314 <_ZN18BulletTraceManager9onAnimateEf+0x31c>
  4862c0:	e3a010a6 	mov	r1, #166	; 0xa6
  4862c4:	e59f304c 	ldr	r3, [pc, #76]	; 486318 <_ZN18BulletTraceManager9onAnimateEf+0x320>
  4862c8:	e59d0008 	ldr	r0, [sp, #8]
  4862cc:	e08f2002 	add	r2, pc, r2
  4862d0:	e08f3003 	add	r3, pc, r3
  4862d4:	ebfbac29 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4862d8:	eaffff7c 	b	4860d0 <_ZN18BulletTraceManager9onAnimateEf+0xd8>
  4862dc:	e59d3014 	ldr	r3, [sp, #20]
  4862e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4862e4:	e59d000c 	ldr	r0, [sp, #12]
  4862e8:	e59d2010 	ldr	r2, [sp, #16]
  4862ec:	ebfbac23 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4862f0:	e59a3008 	ldr	r3, [sl, #8]
  4862f4:	eaffff9f 	b	486178 <_ZN18BulletTraceManager9onAnimateEf+0x180>
  4862f8:	00000000 	.word	0x00000000
  4862fc:	009ff494 	.word	0x009ff494
  486300:	008a3d70 	.word	0x008a3d70
  486304:	00001674 	.word	0x00001674
  486308:	008b3754 	.word	0x008b3754
  48630c:	008a3d90 	.word	0x008a3d90
  486310:	008a3d48 	.word	0x008a3d48
  486314:	008b3234 	.word	0x008b3234
  486318:	008a3b00 	.word	0x008a3b00
