/* _ZN3Map7loadMapERKN7Structs8LocationEi
 * Map::loadMap(Structs::Location const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14801
 * Address: 0x00433fc8  Size: 0x4dc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14801
 * Status: analysis listing
 */

00433fc8 <_ZN3Map7loadMapERKN7Structs8LocationEi>:
  433fc8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  433fcc:	e59f5498 	ldr	r5, [pc, #1176]	; 43446c <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4a4>
  433fd0:	e59f8498 	ldr	r8, [pc, #1176]	; 434470 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4a8>
  433fd4:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  433fd8:	e08f5005 	add	r5, pc, r5
  433fdc:	e1a07001 	mov	r7, r1
  433fe0:	e1a06000 	mov	r6, r0
  433fe4:	e7953008 	ldr	r3, [r5, r8]
  433fe8:	e5932004 	ldr	r2, [r3, #4]
  433fec:	e5933000 	ldr	r3, [r3]
  433ff0:	e0632002 	rsb	r2, r3, r2
  433ff4:	e1510142 	cmp	r1, r2, asr #2
  433ff8:	2a000004 	bcs	434010 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x48>
  433ffc:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  434000:	e3530000 	cmp	r3, #0	; 0x0
  434004:	0a000001 	beq	434010 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x48>
  434008:	e28dd01c 	add	sp, sp, #28	; 0x1c
  43400c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  434010:	e3a00058 	mov	r0, #88	; 0x58
  434014:	ebfd6190 	bl	38c65c <_Znwj>
  434018:	e1a04000 	mov	r4, r0
  43401c:	ebfffd71 	bl	4335e8 <_ZN3MapC1Ev>
  434020:	ebfd7568 	bl	3915c8 <_Z14GetVideoDriverv>
  434024:	e5943000 	ldr	r3, [r4]
  434028:	e3530000 	cmp	r3, #0	; 0x0
  43402c:	e1a09000 	mov	r9, r0
  434030:	0a000002 	beq	434040 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x78>
  434034:	e59900c8 	ldr	r0, [r9, #200]
  434038:	e1a01004 	mov	r1, r4
  43403c:	eb0ca101 	bl	75c448 <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  434040:	e28da014 	add	sl, sp, #20	; 0x14
  434044:	e3a03000 	mov	r3, #0	; 0x0
  434048:	e59910c8 	ldr	r1, [r9, #200]
  43404c:	e1a0000a 	mov	r0, sl
  434050:	e596201c 	ldr	r2, [r6, #28]
  434054:	eb0c909a 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  434058:	e59d3014 	ldr	r3, [sp, #20]
  43405c:	e3530000 	cmp	r3, #0	; 0x0
  434060:	e58d3010 	str	r3, [sp, #16]
  434064:	0a000003 	beq	434078 <_ZN3Map7loadMapERKN7Structs8LocationEi+0xb0>
  434068:	e2830004 	add	r0, r3, #4	; 0x4
  43406c:	e3a01001 	mov	r1, #1	; 0x1
  434070:	ebfd4af2 	bl	386c40 <__aeabi_uwrite8+0x610>
  434074:	e59d3010 	ldr	r3, [sp, #16]
  434078:	e5942000 	ldr	r2, [r4]
  43407c:	e28d0018 	add	r0, sp, #24	; 0x18
  434080:	e5202008 	str	r2, [r0, #-8]!
  434084:	e5843000 	str	r3, [r4]
  434088:	ebff0247 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  43408c:	e1a0000a 	mov	r0, sl
  434090:	ebff0245 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  434094:	e594a000 	ldr	sl, [r4]
  434098:	e35a0000 	cmp	sl, #0	; 0x0
  43409c:	0a000077 	beq	434280 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x2b8>
  4340a0:	e3a01000 	mov	r1, #0	; 0x0
  4340a4:	e3a02002 	mov	r2, #2	; 0x2
  4340a8:	e1a0000a 	mov	r0, sl
  4340ac:	eb0caa8d 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  4340b0:	e1a0000a 	mov	r0, sl
  4340b4:	e3a01001 	mov	r1, #1	; 0x1
  4340b8:	e3a02002 	mov	r2, #2	; 0x2
  4340bc:	eb0caa89 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  4340c0:	e3a01002 	mov	r1, #2	; 0x2
  4340c4:	e1a0000a 	mov	r0, sl
  4340c8:	e1a02001 	mov	r2, r1
  4340cc:	eb0caa85 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  4340d0:	ed967a06 	flds	s14, [r6, #24]
  4340d4:	edd67a05 	flds	s15, [r6, #20]
  4340d8:	eeb87ac7 	fsitos	s14, s14
  4340dc:	e5943000 	ldr	r3, [r4]
  4340e0:	e3530000 	cmp	r3, #0	; 0x0
  4340e4:	eef87ae7 	fsitos	s15, s15
  4340e8:	ed847a11 	fsts	s14, [r4, #68]
  4340ec:	edc47a10 	fsts	s15, [r4, #64]
  4340f0:	edd67a05 	flds	s15, [r6, #20]
  4340f4:	ed966a06 	flds	s12, [r6, #24]
  4340f8:	ed967a03 	flds	s14, [r6, #12]
  4340fc:	edd66a04 	flds	s13, [r6, #16]
  434100:	eef87ae7 	fsitos	s15, s15
  434104:	eeb86ac6 	fsitos	s12, s12
  434108:	edc47a0c 	fsts	s15, [r4, #48]
  43410c:	eeb87ac7 	fsitos	s14, s14
  434110:	ed846a0d 	fsts	s12, [r4, #52]
  434114:	eef86ae6 	fsitos	s13, s13
  434118:	ed847a0e 	fsts	s14, [r4, #56]
  43411c:	edc46a0f 	fsts	s13, [r4, #60]
  434120:	1ef05a47 	fcpysne	s11, s14
  434124:	1eb06a67 	fcpysne	s12, s15
  434128:	0a00005e 	beq	4342a8 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x2e0>
  43412c:	ee777a67 	fsubs	s15, s14, s15
  434130:	edd36a06 	flds	s13, [r3, #24]
  434134:	e795b008 	ldr	fp, [r5, r8]
  434138:	ee356ac6 	fsubs	s12, s11, s12
  43413c:	eef86ae6 	fsitos	s13, s13
  434140:	ee866a26 	fdivs	s12, s12, s13
  434144:	eec67aa7 	fdivs	s15, s13, s15
  434148:	ed846a13 	fsts	s12, [r4, #76]
  43414c:	edc47a12 	fsts	s15, [r4, #72]
  434150:	e59b2004 	ldr	r2, [fp, #4]
  434154:	e59ba000 	ldr	sl, [fp]
  434158:	e06a3002 	rsb	r3, sl, r2
  43415c:	e1a03143 	asr	r3, r3, #2
  434160:	e1570003 	cmp	r7, r3
  434164:	2a000017 	bcs	4341c8 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x200>
  434168:	e78a4107 	str	r4, [sl, r7, lsl #2]
  43416c:	e5d63008 	ldrb	r3, [r6, #8]
  434170:	e3530000 	cmp	r3, #0	; 0x0
  434174:	e5c4300c 	strb	r3, [r4, #12]
  434178:	1affffa2 	bne	434008 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x40>
  43417c:	e5943000 	ldr	r3, [r4]
  434180:	e3530000 	cmp	r3, #0	; 0x0
  434184:	0a000055 	beq	4342e0 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x318>
  434188:	e2833018 	add	r3, r3, #24	; 0x18
  43418c:	e8930003 	ldm	r3, {r0, r1}
  434190:	e59f32dc 	ldr	r3, [pc, #732]	; 434474 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4ac>
  434194:	e7952003 	ldr	r2, [r5, r3]
  434198:	e59f32d8 	ldr	r3, [pc, #728]	; 434478 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4b0>
  43419c:	e8820003 	stm	r2, {r0, r1}
  4341a0:	edd47a0c 	flds	s15, [r4, #48]
  4341a4:	e7953003 	ldr	r3, [r5, r3]
  4341a8:	edc37a00 	fsts	s15, [r3]
  4341ac:	edd47a0d 	flds	s15, [r4, #52]
  4341b0:	edc37a01 	fsts	s15, [r3, #4]
  4341b4:	edd47a0e 	flds	s15, [r4, #56]
  4341b8:	edc37a02 	fsts	s15, [r3, #8]
  4341bc:	edd47a0f 	flds	s15, [r4, #60]
  4341c0:	edc37a03 	fsts	s15, [r3, #12]
  4341c4:	eaffff8f 	b	434008 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x40>
  4341c8:	e88d000c 	stm	sp, {r2, r3}
  4341cc:	eb0081ba 	bl	4548bc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x590>
  4341d0:	e2871001 	add	r1, r7, #1	; 0x1
  4341d4:	e89d000c 	ldm	sp, {r2, r3}
  4341d8:	e1500001 	cmp	r0, r1
  4341dc:	e1a09000 	mov	r9, r0
  4341e0:	9a000011 	bls	43422c <_ZN3Map7loadMapERKN7Structs8LocationEi+0x264>
  4341e4:	e08a1101 	add	r1, sl, r1, lsl #2
  4341e8:	e58b1004 	str	r1, [fp, #4]
  4341ec:	e06a1001 	rsb	r1, sl, r1
  4341f0:	e1a03141 	asr	r3, r1, #2
  4341f4:	e1590003 	cmp	r9, r3
  4341f8:	2affffda 	bcs	434168 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x1a0>
  4341fc:	e7952008 	ldr	r2, [r5, r8]
  434200:	e1a03009 	mov	r3, r9
  434204:	e3a00000 	mov	r0, #0	; 0x0
  434208:	e78a0109 	str	r0, [sl, r9, lsl #2]
  43420c:	e2833001 	add	r3, r3, #1	; 0x1
  434210:	e592a000 	ldr	sl, [r2]
  434214:	e1a09003 	mov	r9, r3
  434218:	e5921004 	ldr	r1, [r2, #4]
  43421c:	e06a1001 	rsb	r1, sl, r1
  434220:	e1530141 	cmp	r3, r1, asr #2
  434224:	3afffff7 	bcc	434208 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x240>
  434228:	eaffffce 	b	434168 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x1a0>
  43422c:	e0511000 	subs	r1, r1, r0
  434230:	0affffef 	beq	4341f4 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x22c>
  434234:	e59b0008 	ldr	r0, [fp, #8]
  434238:	e0620000 	rsb	r0, r2, r0
  43423c:	e1510140 	cmp	r1, r0, asr #2
  434240:	8a000030 	bhi	434308 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x340>
  434244:	e1a03001 	mov	r3, r1
  434248:	e3a00000 	mov	r0, #0	; 0x0
  43424c:	e3520000 	cmp	r2, #0	; 0x0
  434250:	15820000 	strne	r0, [r2]
  434254:	e2533001 	subs	r3, r3, #1	; 0x1
  434258:	e2822004 	add	r2, r2, #4	; 0x4
  43425c:	1afffffa 	bne	43424c <_ZN3Map7loadMapERKN7Structs8LocationEi+0x284>
  434260:	e7953008 	ldr	r3, [r5, r8]
  434264:	e5932004 	ldr	r2, [r3, #4]
  434268:	e593a000 	ldr	sl, [r3]
  43426c:	e0821101 	add	r1, r2, r1, lsl #2
  434270:	e5831004 	str	r1, [r3, #4]
  434274:	e06a3001 	rsb	r3, sl, r1
  434278:	e1a03143 	asr	r3, r3, #2
  43427c:	eaffffdc 	b	4341f4 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x22c>
  434280:	e59f01f4 	ldr	r0, [pc, #500]	; 43447c <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4b4>
  434284:	e3a010a6 	mov	r1, #166	; 0xa6
  434288:	e59f21f0 	ldr	r2, [pc, #496]	; 434480 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4b8>
  43428c:	e59f31f0 	ldr	r3, [pc, #496]	; 434484 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4bc>
  434290:	e08f0000 	add	r0, pc, r0
  434294:	e08f2002 	add	r2, pc, r2
  434298:	e08f3003 	add	r3, pc, r3
  43429c:	ebfcf437 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4342a0:	e594a000 	ldr	sl, [r4]
  4342a4:	eaffff7d 	b	4340a0 <_ZN3Map7loadMapERKN7Structs8LocationEi+0xd8>
  4342a8:	e59f01d8 	ldr	r0, [pc, #472]	; 434488 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4c0>
  4342ac:	e3a010a6 	mov	r1, #166	; 0xa6
  4342b0:	e59f21d4 	ldr	r2, [pc, #468]	; 43448c <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4c4>
  4342b4:	e59f31d4 	ldr	r3, [pc, #468]	; 434490 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4c8>
  4342b8:	e08f0000 	add	r0, pc, r0
  4342bc:	e08f2002 	add	r2, pc, r2
  4342c0:	e08f3003 	add	r3, pc, r3
  4342c4:	ebfcf42d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4342c8:	edd45a0e 	flds	s11, [r4, #56]
  4342cc:	ed946a0c 	flds	s12, [r4, #48]
  4342d0:	e5943000 	ldr	r3, [r4]
  4342d4:	eeb07a65 	fcpys	s14, s11
  4342d8:	eef07a46 	fcpys	s15, s12
  4342dc:	eaffff92 	b	43412c <_ZN3Map7loadMapERKN7Structs8LocationEi+0x164>
  4342e0:	e59f01ac 	ldr	r0, [pc, #428]	; 434494 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4cc>
  4342e4:	e3a010a6 	mov	r1, #166	; 0xa6
  4342e8:	e59f21a8 	ldr	r2, [pc, #424]	; 434498 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4d0>
  4342ec:	e59f31a8 	ldr	r3, [pc, #424]	; 43449c <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4d4>
  4342f0:	e08f0000 	add	r0, pc, r0
  4342f4:	e08f2002 	add	r2, pc, r2
  4342f8:	e08f3003 	add	r3, pc, r3
  4342fc:	ebfcf41f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  434300:	e5943000 	ldr	r3, [r4]
  434304:	eaffff9f 	b	434188 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x1c0>
  434308:	e30f0fff 	movw	r0, #65535	; 0xffff
  43430c:	e3430fff 	movt	r0, #16383	; 0x3fff
  434310:	e0690000 	rsb	r0, r9, r0
  434314:	e1510000 	cmp	r1, r0
  434318:	8a000050 	bhi	434460 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x498>
  43431c:	e1510009 	cmp	r1, r9
  434320:	20890001 	addcs	r0, r9, r1
  434324:	30890009 	addcc	r0, r9, r9
  434328:	e1590000 	cmp	r9, r0
  43432c:	83e00003 	mvnhi	r0, #3	; 0x3
  434330:	858d000c 	strhi	r0, [sp, #12]
  434334:	9a000041 	bls	434440 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x478>
  434338:	e58d1008 	str	r1, [sp, #8]
  43433c:	e88d000c 	stm	sp, {r2, r3}
  434340:	ebfd6008 	bl	38c368 <_Z11CustomAllocj>
  434344:	e89d000c 	ldm	sp, {r2, r3}
  434348:	e59d1008 	ldr	r1, [sp, #8]
  43434c:	e1a0a000 	mov	sl, r0
  434350:	e08a0103 	add	r0, sl, r3, lsl #2
  434354:	e3a0c000 	mov	ip, #0	; 0x0
  434358:	e1a03001 	mov	r3, r1
  43435c:	ea000000 	b	434364 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x39c>
  434360:	e2800004 	add	r0, r0, #4	; 0x4
  434364:	e3500000 	cmp	r0, #0	; 0x0
  434368:	1580c000 	strne	ip, [r0]
  43436c:	e2533001 	subs	r3, r3, #1	; 0x1
  434370:	1afffffa 	bne	434360 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x398>
  434374:	e7950008 	ldr	r0, [r5, r8]
  434378:	e5900000 	ldr	r0, [r0]
  43437c:	e1520000 	cmp	r2, r0
  434380:	01a0300a 	moveq	r3, sl
  434384:	0a00000c 	beq	4343bc <_ZN3Map7loadMapERKN7Structs8LocationEi+0x3f4>
  434388:	e280c004 	add	ip, r0, #4	; 0x4
  43438c:	e06cc002 	rsb	ip, ip, r2
  434390:	e3ccc003 	bic	ip, ip, #3	; 0x3
  434394:	e28cc004 	add	ip, ip, #4	; 0x4
  434398:	e08a2003 	add	r2, sl, r3
  43439c:	e3520000 	cmp	r2, #0	; 0x0
  4343a0:	17902003 	ldrne	r2, [r0, r3]
  4343a4:	178a2003 	strne	r2, [sl, r3]
  4343a8:	e2833004 	add	r3, r3, #4	; 0x4
  4343ac:	e153000c 	cmp	r3, ip
  4343b0:	1afffff8 	bne	434398 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x3d0>
  4343b4:	e0802003 	add	r2, r0, r3
  4343b8:	e08a3003 	add	r3, sl, r3
  4343bc:	e7950008 	ldr	r0, [r5, r8]
  4343c0:	e083b101 	add	fp, r3, r1, lsl #2
  4343c4:	e5901004 	ldr	r1, [r0, #4]
  4343c8:	e1510002 	cmp	r1, r2
  4343cc:	0a00000c 	beq	434404 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x43c>
  4343d0:	e2820004 	add	r0, r2, #4	; 0x4
  4343d4:	e3a03000 	mov	r3, #0	; 0x0
  4343d8:	e0600001 	rsb	r0, r0, r1
  4343dc:	e3c00003 	bic	r0, r0, #3	; 0x3
  4343e0:	e2800004 	add	r0, r0, #4	; 0x4
  4343e4:	e08b1003 	add	r1, fp, r3
  4343e8:	e3510000 	cmp	r1, #0	; 0x0
  4343ec:	17921003 	ldrne	r1, [r2, r3]
  4343f0:	178b1003 	strne	r1, [fp, r3]
  4343f4:	e2833004 	add	r3, r3, #4	; 0x4
  4343f8:	e1530000 	cmp	r3, r0
  4343fc:	1afffff8 	bne	4343e4 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x41c>
  434400:	e08bb003 	add	fp, fp, r3
  434404:	e7953008 	ldr	r3, [r5, r8]
  434408:	e5930000 	ldr	r0, [r3]
  43440c:	e3500000 	cmp	r0, #0	; 0x0
  434410:	0a000001 	beq	43441c <_ZN3Map7loadMapERKN7Structs8LocationEi+0x454>
  434414:	e3a01000 	mov	r1, #0	; 0x0
  434418:	ebfd5fd8 	bl	38c380 <_Z10CustomFreePvi>
  43441c:	e7952008 	ldr	r2, [r5, r8]
  434420:	e06a300b 	rsb	r3, sl, fp
  434424:	e59d000c 	ldr	r0, [sp, #12]
  434428:	e1a03143 	asr	r3, r3, #2
  43442c:	e08a1000 	add	r1, sl, r0
  434430:	e582a000 	str	sl, [r2]
  434434:	e5821008 	str	r1, [r2, #8]
  434438:	e582b004 	str	fp, [r2, #4]
  43443c:	eaffff6c 	b	4341f4 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x22c>
  434440:	e3e0a103 	mvn	sl, #-1073741824	; 0xc0000000
  434444:	e150000a 	cmp	r0, sl
  434448:	31a0a000 	movcc	sl, r0
  43444c:	e35a0000 	cmp	sl, #0	; 0x0
  434450:	e1a0010a 	lsl	r0, sl, #2
  434454:	e58d000c 	str	r0, [sp, #12]
  434458:	0affffbc 	beq	434350 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x388>
  43445c:	eaffffb5 	b	434338 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x370>
  434460:	e59f0038 	ldr	r0, [pc, #56]	; 4344a0 <_ZN3Map7loadMapERKN7Structs8LocationEi+0x4d8>
  434464:	e08f0000 	add	r0, pc, r0
  434468:	eb201430 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  43446c:	00a514cc 	.word	0x00a514cc
  434470:	00002308 	.word	0x00002308
  434474:	000029ac 	.word	0x000029ac
  434478:	000011a8 	.word	0x000011a8
  43447c:	008f5b04 	.word	0x008f5b04
  434480:	00902e10 	.word	0x00902e10
  434484:	008f5b38 	.word	0x008f5b38
  434488:	008f5adc 	.word	0x008f5adc
  43448c:	00902de8 	.word	0x00902de8
  434490:	008f5b10 	.word	0x008f5b10
  434494:	008f5aa4 	.word	0x008f5aa4
  434498:	00902db0 	.word	0x00902db0
  43449c:	008f5ad8 	.word	0x008f5ad8
  4344a0:	0085b344 	.word	0x0085b344
