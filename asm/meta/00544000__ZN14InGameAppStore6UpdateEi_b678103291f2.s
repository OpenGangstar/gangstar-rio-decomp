/* _ZN14InGameAppStore6UpdateEi
 * InGameAppStore::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7259
 * Address: 0x00544000  Size: 0x191c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameAppStore
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7259
 * Status: analysis listing
 */

00544000 <_ZN14InGameAppStore6UpdateEi>:
  544000:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  544004:	e1a04000 	mov	r4, r0
  544008:	e5900010 	ldr	r0, [r0, #16]
  54400c:	e24ddfe5 	sub	sp, sp, #916	; 0x394
  544010:	e59f54a8 	ldr	r5, [pc, #1192]	; 5444c0 <_ZN14InGameAppStore6UpdateEi+0x4c0>
  544014:	e1a06001 	mov	r6, r1
  544018:	e3500000 	cmp	r0, #0	; 0x0
  54401c:	e08f5005 	add	r5, pc, r5
  544020:	0a000011 	beq	54406c <_ZN14InGameAppStore6UpdateEi+0x6c>
  544024:	e3a01021 	mov	r1, #33	; 0x21
  544028:	eb147700 	bl	a61c30 <_ZN3iap10InAppStore6UpdateEj>
  54402c:	e28d0fde 	add	r0, sp, #888	; 0x378
  544030:	e5941010 	ldr	r1, [r4, #16]
  544034:	eb147e6f 	bl	a639f8 <_ZN3iap10InAppStore17GetLastServerDateEv>
  544038:	e59d3378 	ldr	r3, [sp, #888]
  54403c:	e243000c 	sub	r0, r3, #12	; 0xc
  544040:	e513700c 	ldr	r7, [r3, #-12]
  544044:	e3570000 	cmp	r7, #0	; 0x0
  544048:	0a000003 	beq	54405c <_ZN14InGameAppStore6UpdateEi+0x5c>
  54404c:	e5943014 	ldr	r3, [r4, #20]
  544050:	e3530000 	cmp	r3, #0	; 0x0
  544054:	03a07001 	moveq	r7, #1	; 0x1
  544058:	1a0004a0 	bne	5452e0 <_ZN14InGameAppStore6UpdateEi+0x12e0>
  54405c:	e28d1fe2 	add	r1, sp, #904	; 0x388
  544060:	eb1ca7c4 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  544064:	e3570000 	cmp	r7, #0	; 0x0
  544068:	1a000448 	bne	545190 <_ZN14InGameAppStore6UpdateEi+0x1190>
  54406c:	e594300c 	ldr	r3, [r4, #12]
  544070:	e2833001 	add	r3, r3, #1	; 0x1
  544074:	e3530007 	cmp	r3, #7	; 0x7
  544078:	908ff103 	addls	pc, pc, r3, lsl #2
  54407c:	ea00042f 	b	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  544080:	ea00047b 	b	545274 <_ZN14InGameAppStore6UpdateEi+0x1274>
  544084:	ea00045b 	b	5451f8 <_ZN14InGameAppStore6UpdateEi+0x11f8>
  544088:	ea000463 	b	54521c <_ZN14InGameAppStore6UpdateEi+0x121c>
  54408c:	ea000469 	b	545238 <_ZN14InGameAppStore6UpdateEi+0x1238>
  544090:	ea000480 	b	545298 <_ZN14InGameAppStore6UpdateEi+0x1298>
  544094:	ea000001 	b	5440a0 <_ZN14InGameAppStore6UpdateEi+0xa0>
  544098:	ea000434 	b	545170 <_ZN14InGameAppStore6UpdateEi+0x1170>
  54409c:	ea000433 	b	545170 <_ZN14InGameAppStore6UpdateEi+0x1170>
  5440a0:	e5940010 	ldr	r0, [r4, #16]
  5440a4:	eb147d17 	bl	a63508 <_ZN3iap10InAppStore21GetCurrentTransactionEv>
  5440a8:	e2507000 	subs	r7, r0, #0	; 0x0
  5440ac:	0a000423 	beq	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  5440b0:	e59f840c 	ldr	r8, [pc, #1036]	; 5444c4 <_ZN14InGameAppStore6UpdateEi+0x4c4>
  5440b4:	e7953008 	ldr	r3, [r5, r8]
  5440b8:	e5933000 	ldr	r3, [r3]
  5440bc:	e3530000 	cmp	r3, #0	; 0x0
  5440c0:	0a00041e 	beq	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  5440c4:	e59f33fc 	ldr	r3, [pc, #1020]	; 5444c8 <_ZN14InGameAppStore6UpdateEi+0x4c8>
  5440c8:	e7953003 	ldr	r3, [r5, r3]
  5440cc:	e5d33000 	ldrb	r3, [r3]
  5440d0:	e3530000 	cmp	r3, #0	; 0x0
  5440d4:	0a000419 	beq	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  5440d8:	e5973000 	ldr	r3, [r7]
  5440dc:	e1a0e00f 	mov	lr, pc
  5440e0:	e593f010 	ldr	pc, [r3, #16]
  5440e4:	e3500000 	cmp	r0, #0	; 0x0
  5440e8:	ba0004a0 	blt	545370 <_ZN14InGameAppStore6UpdateEi+0x1370>
  5440ec:	e3500003 	cmp	r0, #3	; 0x3
  5440f0:	da000412 	ble	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  5440f4:	e59f13d0 	ldr	r1, [pc, #976]	; 5444cc <_ZN14InGameAppStore6UpdateEi+0x4cc>
  5440f8:	e3a03005 	mov	r3, #5	; 0x5
  5440fc:	e1a00007 	mov	r0, r7
  544100:	e584300c 	str	r3, [r4, #12]
  544104:	e08f1001 	add	r1, pc, r1
  544108:	e5973000 	ldr	r3, [r7]
  54410c:	e1a0e00f 	mov	lr, pc
  544110:	e593f014 	ldr	pc, [r3, #20]
  544114:	e5973000 	ldr	r3, [r7]
  544118:	e1a0a000 	mov	sl, r0
  54411c:	e1a00007 	mov	r0, r7
  544120:	e1a0e00f 	mov	lr, pc
  544124:	e593f008 	ldr	pc, [r3, #8]
  544128:	e59f33a0 	ldr	r3, [pc, #928]	; 5444d0 <_ZN14InGameAppStore6UpdateEi+0x4d0>
  54412c:	e7953003 	ldr	r3, [r5, r3]
  544130:	e5931000 	ldr	r1, [r3]
  544134:	ebf8b23f 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  544138:	e59f1394 	ldr	r1, [pc, #916]	; 5444d4 <_ZN14InGameAppStore6UpdateEi+0x4d4>
  54413c:	e5973000 	ldr	r3, [r7]
  544140:	e08f1001 	add	r1, pc, r1
  544144:	e1a0b000 	mov	fp, r0
  544148:	e1a00007 	mov	r0, r7
  54414c:	e1a0e00f 	mov	lr, pc
  544150:	e593f018 	ldr	pc, [r3, #24]
  544154:	e35a0000 	cmp	sl, #0	; 0x0
  544158:	e1a09000 	mov	r9, r0
  54415c:	0a0005a3 	beq	5457f0 <_ZN14InGameAppStore6UpdateEi+0x17f0>
  544160:	e59f1370 	ldr	r1, [pc, #880]	; 5444d8 <_ZN14InGameAppStore6UpdateEi+0x4d8>
  544164:	e1a0000a 	mov	r0, sl
  544168:	e08f1001 	add	r1, pc, r1
  54416c:	ebf8b231 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  544170:	e3500000 	cmp	r0, #0	; 0x0
  544174:	158d900c 	strne	r9, [sp, #12]
  544178:	13a00000 	movne	r0, #0	; 0x0
  54417c:	058d000c 	streq	r0, [sp, #12]
  544180:	158d0028 	strne	r0, [sp, #40]
  544184:	058d9028 	streq	r9, [sp, #40]
  544188:	e35b0000 	cmp	fp, #0	; 0x0
  54418c:	1a00000b 	bne	5441c0 <_ZN14InGameAppStore6UpdateEi+0x1c0>
  544190:	e30d2e83 	movw	r2, #56963	; 0xde83
  544194:	e1a01fc9 	asr	r1, r9, #31
  544198:	e344231b 	movt	r2, #17179	; 0x431b
  54419c:	e3043240 	movw	r3, #16960	; 0x4240
  5441a0:	e340300f 	movt	r3, #15	; 0xf
  5441a4:	e0c2c992 	smull	ip, r2, r2, r9
  5441a8:	e0611942 	rsb	r1, r1, r2, asr #18
  5441ac:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  5441b0:	e58d100c 	str	r1, [sp, #12]
  5441b4:	e0639193 	mls	r3, r3, r1, r9
  5441b8:	e0020392 	mul	r2, r2, r3
  5441bc:	e58d2028 	str	r2, [sp, #40]
  5441c0:	e795a008 	ldr	sl, [r5, r8]
  5441c4:	e3002bb8 	movw	r2, #3000	; 0xbb8
  5441c8:	e59d1028 	ldr	r1, [sp, #40]
  5441cc:	e28defd7 	add	lr, sp, #860	; 0x35c
  5441d0:	e58de024 	str	lr, [sp, #36]
  5441d4:	e28dbe33 	add	fp, sp, #816	; 0x330
  5441d8:	e59a0000 	ldr	r0, [sl]
  5441dc:	ebfdc3a9 	bl	4b5088 <_ZN6Player7addCashEii>
  5441e0:	e59d100c 	ldr	r1, [sp, #12]
  5441e4:	e59a0000 	ldr	r0, [sl]
  5441e8:	ebfdcc9c 	bl	4b7460 <_ZN6Player12ForceLevelUpEi>
  5441ec:	e59d0024 	ldr	r0, [sp, #36]
  5441f0:	ebfc4cc2 	bl	457500 <_ZN8SaveGameC1Ev>
  5441f4:	ebfc6074 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5441f8:	e1a01000 	mov	r1, r0
  5441fc:	e59d0024 	ldr	r0, [sp, #36]
  544200:	ebfc4d18 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  544204:	eb147353 	bl	a60f58 <_ZN3iap10InAppStore16GetStoreInstanceEv>
  544208:	e5973000 	ldr	r3, [r7]
  54420c:	e1a0a000 	mov	sl, r0
  544210:	e1a00007 	mov	r0, r7
  544214:	e1a0e00f 	mov	lr, pc
  544218:	e593f008 	ldr	pc, [r3, #8]
  54421c:	e1a01000 	mov	r1, r0
  544220:	e1a0000a 	mov	r0, sl
  544224:	eb1477d1 	bl	a62170 <_ZN3iap10InAppStore11GetItemInfoEPKc>
  544228:	e1a0a000 	mov	sl, r0
  54422c:	eb1468b3 	bl	a5e500 <_ZNK3iap9StoreItem11GetCurrencyEv>
  544230:	e59f12a4 	ldr	r1, [pc, #676]	; 5444dc <_ZN14InGameAppStore6UpdateEi+0x4dc>
  544234:	e08f1001 	add	r1, pc, r1
  544238:	e58d0034 	str	r0, [sp, #52]
  54423c:	ebf8b42e 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  544240:	e59f1298 	ldr	r1, [pc, #664]	; 5444e0 <_ZN14InGameAppStore6UpdateEi+0x4e0>
  544244:	e28b2008 	add	r2, fp, #8	; 0x8
  544248:	e58d2014 	str	r2, [sp, #20]
  54424c:	e08f1001 	add	r1, pc, r1
  544250:	e3500000 	cmp	r0, #0	; 0x0
  544254:	12800009 	addne	r0, r0, #9	; 0x9
  544258:	158d0034 	strne	r0, [sp, #52]
  54425c:	e1a0000a 	mov	r0, sl
  544260:	e3a0a000 	mov	sl, #0	; 0x0
  544264:	eb1469dd 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  544268:	e59f2274 	ldr	r2, [pc, #628]	; 5444e4 <_ZN14InGameAppStore6UpdateEi+0x4e4>
  54426c:	e3073afc 	movw	r3, #31484	; 0x7afc
  544270:	e3403001 	movt	r3, #1	; 0x1
  544274:	e7952002 	ldr	r2, [r5, r2]
  544278:	e5922000 	ldr	r2, [r2]
  54427c:	e1cd03f8 	strd	r0, [sp, #56]
  544280:	e1a0000b 	mov	r0, fp
  544284:	e7921003 	ldr	r1, [r2, r3]
  544288:	eb0005af 	bl	54594c <_ZN14InGameAppStore11GetAllItemsEv>
  54428c:	e5973000 	ldr	r3, [r7]
  544290:	e1a00007 	mov	r0, r7
  544294:	e1a0e00f 	mov	lr, pc
  544298:	e593f008 	ldr	pc, [r3, #8]
  54429c:	e1a09000 	mov	r9, r0
  5442a0:	e1a01000 	mov	r1, r0
  5442a4:	e59f023c 	ldr	r0, [pc, #572]	; 5444e8 <_ZN14InGameAppStore6UpdateEi+0x4e8>
  5442a8:	e08f0000 	add	r0, pc, r0
  5442ac:	eb0f0315 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5442b0:	e1a0000b 	mov	r0, fp
  5442b4:	eb0012ce 	bl	548df4 <_ZN4glwt14ObjectArrayRefIPN3iap9StoreItemEE4SizeEv>
  5442b8:	e150000a 	cmp	r0, sl
  5442bc:	e1a0000b 	mov	r0, fp
  5442c0:	9a00038e 	bls	545100 <_ZN14InGameAppStore6UpdateEi+0x1100>
  5442c4:	e59d3334 	ldr	r3, [sp, #820]
  5442c8:	e3530000 	cmp	r3, #0	; 0x0
  5442cc:	0a000425 	beq	545368 <_ZN14InGameAppStore6UpdateEi+0x1368>
  5442d0:	eb0012c7 	bl	548df4 <_ZN4glwt14ObjectArrayRefIPN3iap9StoreItemEE4SizeEv>
  5442d4:	e150000a 	cmp	r0, sl
  5442d8:	9a000422 	bls	545368 <_ZN14InGameAppStore6UpdateEi+0x1368>
  5442dc:	e59d3334 	ldr	r3, [sp, #820]
  5442e0:	e5933018 	ldr	r3, [r3, #24]
  5442e4:	e083310a 	add	r3, r3, sl, lsl #2
  5442e8:	e5930000 	ldr	r0, [r3]
  5442ec:	e28aa001 	add	sl, sl, #1	; 0x1
  5442f0:	eb14675e 	bl	a5e070 <_ZNK3iap9StoreItem6GetUidEv>
  5442f4:	e1a01009 	mov	r1, r9
  5442f8:	ebf8b1ce 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5442fc:	e3500000 	cmp	r0, #0	; 0x0
  544300:	1affffea 	bne	5442b0 <_ZN14InGameAppStore6UpdateEi+0x2b0>
  544304:	e1a09000 	mov	r9, r0
  544308:	eb1bb244 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  54430c:	e5973000 	ldr	r3, [r7]
  544310:	e1a0a000 	mov	sl, r0
  544314:	e1a00007 	mov	r0, r7
  544318:	e1a0e00f 	mov	lr, pc
  54431c:	e593f008 	ldr	pc, [r3, #8]
  544320:	e28d3054 	add	r3, sp, #84	; 0x54
  544324:	e58d3014 	str	r3, [sp, #20]
  544328:	ebf8b11a 	bl	370798 <_ZN3glf11GlobalsBaseD1Ev-0xdb0>
  54432c:	e7953008 	ldr	r3, [r5, r8]
  544330:	e59dc014 	ldr	ip, [sp, #20]
  544334:	e5933000 	ldr	r3, [r3]
  544338:	e28cc034 	add	ip, ip, #52	; 0x34
  54433c:	e58dc018 	str	ip, [sp, #24]
  544340:	e58d004c 	str	r0, [sp, #76]
  544344:	e1a00003 	mov	r0, r3
  544348:	e593367c 	ldr	r3, [r3, #1660]
  54434c:	e58d3044 	str	r3, [sp, #68]
  544350:	ebfdc3f7 	bl	4b5334 <_ZN6Player7getCashEv>
  544354:	e58d0048 	str	r0, [sp, #72]
  544358:	e59d0018 	ldr	r0, [sp, #24]
  54435c:	eb1bd6d9 	bl	c39ec8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1d8c>
  544360:	e59f2184 	ldr	r2, [pc, #388]	; 5444ec <_ZN14InGameAppStore6UpdateEi+0x4ec>
  544364:	e59f3184 	ldr	r3, [pc, #388]	; 5444f0 <_ZN14InGameAppStore6UpdateEi+0x4f0>
  544368:	e1a01009 	mov	r1, r9
  54436c:	e59de014 	ldr	lr, [sp, #20]
  544370:	e7958002 	ldr	r8, [r5, r2]
  544374:	e7953003 	ldr	r3, [r5, r3]
  544378:	e58d90f8 	str	r9, [sp, #248]
  54437c:	e5982008 	ldr	r2, [r8, #8]
  544380:	e2833008 	add	r3, r3, #8	; 0x8
  544384:	e5cd90fc 	strb	r9, [sp, #252]
  544388:	e58d3088 	str	r3, [sp, #136]
  54438c:	e58d2054 	str	r2, [sp, #84]
  544390:	e5cd90fd 	strb	r9, [sp, #253]
  544394:	e58d9100 	str	r9, [sp, #256]
  544398:	e58d9104 	str	r9, [sp, #260]
  54439c:	e58d9108 	str	r9, [sp, #264]
  5443a0:	e58d910c 	str	r9, [sp, #268]
  5443a4:	e512300c 	ldr	r3, [r2, #-12]
  5443a8:	e598200c 	ldr	r2, [r8, #12]
  5443ac:	e78e2003 	str	r2, [lr, r3]
  5443b0:	e59d3054 	ldr	r3, [sp, #84]
  5443b4:	e58d9058 	str	r9, [sp, #88]
  5443b8:	e513000c 	ldr	r0, [r3, #-12]
  5443bc:	e08e0000 	add	r0, lr, r0
  5443c0:	eb1c1128 	bl	c48868 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1072c>
  5443c4:	e5982010 	ldr	r2, [r8, #16]
  5443c8:	e59d1014 	ldr	r1, [sp, #20]
  5443cc:	e5980014 	ldr	r0, [r8, #20]
  5443d0:	e58d205c 	str	r2, [sp, #92]
  5443d4:	e2813008 	add	r3, r1, #8	; 0x8
  5443d8:	e512200c 	ldr	r2, [r2, #-12]
  5443dc:	e1a01009 	mov	r1, r9
  5443e0:	e7830002 	str	r0, [r3, r2]
  5443e4:	e59d205c 	ldr	r2, [sp, #92]
  5443e8:	e512000c 	ldr	r0, [r2, #-12]
  5443ec:	e0830000 	add	r0, r3, r0
  5443f0:	eb1c111c 	bl	c48868 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1072c>
  5443f4:	e59d2014 	ldr	r2, [sp, #20]
  5443f8:	e5981004 	ldr	r1, [r8, #4]
  5443fc:	e2820028 	add	r0, r2, #40	; 0x28
  544400:	e59f30ec 	ldr	r3, [pc, #236]	; 5444f4 <_ZN14InGameAppStore6UpdateEi+0x4f4>
  544404:	e59f20ec 	ldr	r2, [pc, #236]	; 5444f8 <_ZN14InGameAppStore6UpdateEi+0x4f8>
  544408:	e511100c 	ldr	r1, [r1, #-12]
  54440c:	e598c018 	ldr	ip, [r8, #24]
  544410:	e59de014 	ldr	lr, [sp, #20]
  544414:	e7953003 	ldr	r3, [r5, r3]
  544418:	e7952002 	ldr	r2, [r5, r2]
  54441c:	e78ec001 	str	ip, [lr, r1]
  544420:	e2831020 	add	r1, r3, #32	; 0x20
  544424:	e2822008 	add	r2, r2, #8	; 0x8
  544428:	e58d105c 	str	r1, [sp, #92]
  54442c:	e58d2060 	str	r2, [sp, #96]
  544430:	e283100c 	add	r1, r3, #12	; 0xc
  544434:	e58d9078 	str	r9, [sp, #120]
  544438:	e2833034 	add	r3, r3, #52	; 0x34
  54443c:	e58d1054 	str	r1, [sp, #84]
  544440:	e58d3088 	str	r3, [sp, #136]
  544444:	e58d9064 	str	r9, [sp, #100]
  544448:	e58d9068 	str	r9, [sp, #104]
  54444c:	e58d906c 	str	r9, [sp, #108]
  544450:	e58d9070 	str	r9, [sp, #112]
  544454:	e58d9074 	str	r9, [sp, #116]
  544458:	eb1be517 	bl	c3d8bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x5780>
  54445c:	e59f2098 	ldr	r2, [pc, #152]	; 5444fc <_ZN14InGameAppStore6UpdateEi+0x4fc>
  544460:	e59f3098 	ldr	r3, [pc, #152]	; 544500 <_ZN14InGameAppStore6UpdateEi+0x500>
  544464:	e59dc014 	ldr	ip, [sp, #20]
  544468:	e7952002 	ldr	r2, [r5, r2]
  54446c:	e7953003 	ldr	r3, [r5, r3]
  544470:	e28c100c 	add	r1, ip, #12	; 0xc
  544474:	e59d0018 	ldr	r0, [sp, #24]
  544478:	e3a0c018 	mov	ip, #24	; 0x18
  54447c:	e283300c 	add	r3, r3, #12	; 0xc
  544480:	e2822008 	add	r2, r2, #8	; 0x8
  544484:	e58dc080 	str	ip, [sp, #128]
  544488:	e58d2060 	str	r2, [sp, #96]
  54448c:	e58d302c 	str	r3, [sp, #44]
  544490:	e58d3084 	str	r3, [sp, #132]
  544494:	eb1c10f3 	bl	c48868 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1072c>
  544498:	e59a205c 	ldr	r2, [sl, #92]
  54449c:	e28ac058 	add	ip, sl, #88	; 0x58
  5444a0:	e1a0800c 	mov	r8, ip
  5444a4:	e3520000 	cmp	r2, #0	; 0x0
  5444a8:	01a0300c 	moveq	r3, ip
  5444ac:	0a00002d 	beq	544568 <_ZN14InGameAppStore6UpdateEi+0x568>
  5444b0:	e1a0000c 	mov	r0, ip
  5444b4:	e1a03002 	mov	r3, r2
  5444b8:	e302e3d7 	movw	lr, #9175	; 0x23d7
  5444bc:	ea000021 	b	544548 <_ZN14InGameAppStore6UpdateEi+0x548>
  5444c0:	00941488 	.word	0x00941488
  5444c4:	00003748 	.word	0x00003748
  5444c8:	000013d0 	.word	0x000013d0
  5444cc:	008029a0 	.word	0x008029a0
  5444d0:	00000674 	.word	0x00000674
  5444d4:	008553d8 	.word	0x008553d8
  5444d8:	0080ac20 	.word	0x0080ac20
  5444dc:	00802884 	.word	0x00802884
  5444e0:	00850e94 	.word	0x00850e94
  5444e4:	000047e0 	.word	0x000047e0
  5444e8:	0080281c 	.word	0x0080281c
  5444ec:	000038a4 	.word	0x000038a4
  5444f0:	00003700 	.word	0x00003700
  5444f4:	00000e38 	.word	0x00000e38
  5444f8:	0000077c 	.word	0x0000077c
  5444fc:	00004970 	.word	0x00004970
  544500:	00004b4c 	.word	0x00004b4c
  544504:	0086e988 	.word	0x0086e988
  544508:	008207bc 	.word	0x008207bc
  54450c:	007e5c60 	.word	0x007e5c60
  544510:	007e5c3c 	.word	0x007e5c3c
  544514:	007e5c38 	.word	0x007e5c38
  544518:	0084bff4 	.word	0x0084bff4
  54451c:	0085901c 	.word	0x0085901c
  544520:	007e5374 	.word	0x007e5374
  544524:	0084bbb0 	.word	0x0084bbb0
  544528:	007e5350 	.word	0x007e5350
  54452c:	000044d0 	.word	0x000044d0
  544530:	00003da0 	.word	0x00003da0
  544534:	007e4ef0 	.word	0x007e4ef0
  544538:	0086974c 	.word	0x0086974c
  54453c:	007e4e84 	.word	0x007e4e84
  544540:	000012c8 	.word	0x000012c8
  544544:	e1a03001 	mov	r3, r1
  544548:	e5931010 	ldr	r1, [r3, #16]
  54454c:	e151000e 	cmp	r1, lr
  544550:	d593100c 	ldrle	r1, [r3, #12]
  544554:	d1a03000 	movle	r3, r0
  544558:	c5931008 	ldrgt	r1, [r3, #8]
  54455c:	e1a00003 	mov	r0, r3
  544560:	e3510000 	cmp	r1, #0	; 0x0
  544564:	1afffff6 	bne	544544 <_ZN14InGameAppStore6UpdateEi+0x544>
  544568:	e15c0003 	cmp	ip, r3
  54456c:	0a000003 	beq	544580 <_ZN14InGameAppStore6UpdateEi+0x580>
  544570:	e5930010 	ldr	r0, [r3, #16]
  544574:	e30213d8 	movw	r1, #9176	; 0x23d8
  544578:	e1500001 	cmp	r0, r1
  54457c:	da000000 	ble	544584 <_ZN14InGameAppStore6UpdateEi+0x584>
  544580:	e1a0300c 	mov	r3, ip
  544584:	e15c0003 	cmp	ip, r3
  544588:	0a0004c0 	beq	545890 <_ZN14InGameAppStore6UpdateEi+0x1890>
  54458c:	e3520000 	cmp	r2, #0	; 0x0
  544590:	0a000007 	beq	5445b4 <_ZN14InGameAppStore6UpdateEi+0x5b4>
  544594:	e30213d7 	movw	r1, #9175	; 0x23d7
  544598:	e5923010 	ldr	r3, [r2, #16]
  54459c:	e1530001 	cmp	r3, r1
  5445a0:	c1a08002 	movgt	r8, r2
  5445a4:	d592200c 	ldrle	r2, [r2, #12]
  5445a8:	c5922008 	ldrgt	r2, [r2, #8]
  5445ac:	e3520000 	cmp	r2, #0	; 0x0
  5445b0:	1afffff8 	bne	544598 <_ZN14InGameAppStore6UpdateEi+0x598>
  5445b4:	e15c0008 	cmp	ip, r8
  5445b8:	e1a03008 	mov	r3, r8
  5445bc:	0a000003 	beq	5445d0 <_ZN14InGameAppStore6UpdateEi+0x5d0>
  5445c0:	e5981010 	ldr	r1, [r8, #16]
  5445c4:	e30223d8 	movw	r2, #9176	; 0x23d8
  5445c8:	e1510002 	cmp	r1, r2
  5445cc:	da00001c 	ble	544644 <_ZN14InGameAppStore6UpdateEi+0x644>
  5445d0:	e15c0008 	cmp	ip, r8
  5445d4:	e30203d8 	movw	r0, #9176	; 0x23d8
  5445d8:	e3a01000 	mov	r1, #0	; 0x0
  5445dc:	e58d033c 	str	r0, [sp, #828]
  5445e0:	e58d1340 	str	r1, [sp, #832]
  5445e4:	e28a9054 	add	r9, sl, #84	; 0x54
  5445e8:	0a00049a 	beq	545858 <_ZN14InGameAppStore6UpdateEi+0x1858>
  5445ec:	e5982010 	ldr	r2, [r8, #16]
  5445f0:	e1520000 	cmp	r2, r0
  5445f4:	da000433 	ble	5456c8 <_ZN14InGameAppStore6UpdateEi+0x16c8>
  5445f8:	e59a3060 	ldr	r3, [sl, #96]
  5445fc:	e1580003 	cmp	r8, r3
  544600:	0a000009 	beq	54462c <_ZN14InGameAppStore6UpdateEi+0x62c>
  544604:	e1a00008 	mov	r0, r8
  544608:	eb1beb4c 	bl	c3f340 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7204>
  54460c:	e59d333c 	ldr	r3, [sp, #828]
  544610:	e5901010 	ldr	r1, [r0, #16]
  544614:	e1a02000 	mov	r2, r0
  544618:	e1510003 	cmp	r1, r3
  54461c:	aa0004a5 	bge	5458b8 <_ZN14InGameAppStore6UpdateEi+0x18b8>
  544620:	e590100c 	ldr	r1, [r0, #12]
  544624:	e3510000 	cmp	r1, #0	; 0x0
  544628:	0a00033f 	beq	54532c <_ZN14InGameAppStore6UpdateEi+0x132c>
  54462c:	e1a01008 	mov	r1, r8
  544630:	e28d3fcf 	add	r3, sp, #828	; 0x33c
  544634:	e1a00009 	mov	r0, r9
  544638:	e1a02001 	mov	r2, r1
  54463c:	ebfb3509 	bl	411a68 <_ZNSt8_Rb_treeIiSt4pairIKiPN4slim7XmlNodeEESt10_Select1stIS5_ESt4lessIiESaIS5_EE10_M_insert_EPKSt18_Rb_tree_node_baseSE_RKS5_>
  544640:	e1a03000 	mov	r3, r0
  544644:	e28dee32 	add	lr, sp, #800	; 0x320
  544648:	e58de018 	str	lr, [sp, #24]
  54464c:	e5933014 	ldr	r3, [r3, #20]
  544650:	e1a0000e 	mov	r0, lr
  544654:	e3a01007 	mov	r1, #7	; 0x7
  544658:	e28d8e2f 	add	r8, sp, #752	; 0x2f0
  54465c:	e58d3030 	str	r3, [sp, #48]
  544660:	eb156576 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  544664:	e51f1168 	ldr	r1, [pc, #-360]	; 544504 <_ZN14InGameAppStore6UpdateEi+0x504>
  544668:	e28d2e2e 	add	r2, sp, #736	; 0x2e0
  54466c:	e59d0018 	ldr	r0, [sp, #24]
  544670:	e08f1001 	add	r1, pc, r1
  544674:	e58d2010 	str	r2, [sp, #16]
  544678:	eb156e0d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  54467c:	e30213d8 	movw	r1, #9176	; 0x23d8
  544680:	e1a09000 	mov	r9, r0
  544684:	e1a00008 	mov	r0, r8
  544688:	eb1565a0 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  54468c:	e1a01008 	mov	r1, r8
  544690:	e1a00009 	mov	r0, r9
  544694:	e28d3e2d 	add	r3, sp, #720	; 0x2d0
  544698:	e58d301c 	str	r3, [sp, #28]
  54469c:	eb156999 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5446a0:	e1a00008 	mov	r0, r8
  5446a4:	e28d9e31 	add	r9, sp, #784	; 0x310
  5446a8:	eb1568e5 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5446ac:	e51f11ac 	ldr	r1, [pc, #-428]	; 544508 <_ZN14InGameAppStore6UpdateEi+0x508>
  5446b0:	e59d0018 	ldr	r0, [sp, #24]
  5446b4:	e28dcd0b 	add	ip, sp, #704	; 0x2c0
  5446b8:	e08f1001 	add	r1, pc, r1
  5446bc:	e58dc020 	str	ip, [sp, #32]
  5446c0:	eb156dfb 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5446c4:	e51f11c0 	ldr	r1, [pc, #-448]	; 54450c <_ZN14InGameAppStore6UpdateEi+0x50c>
  5446c8:	e59d8030 	ldr	r8, [sp, #48]
  5446cc:	e08f1001 	add	r1, pc, r1
  5446d0:	e1a03000 	mov	r3, r0
  5446d4:	e59d0010 	ldr	r0, [sp, #16]
  5446d8:	e58d3000 	str	r3, [sp]
  5446dc:	eb1565df 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  5446e0:	e59d3000 	ldr	r3, [sp]
  5446e4:	e59d1010 	ldr	r1, [sp, #16]
  5446e8:	e1a00003 	mov	r0, r3
  5446ec:	eb156985 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5446f0:	e59d0010 	ldr	r0, [sp, #16]
  5446f4:	eb1568d2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5446f8:	e51f11f0 	ldr	r1, [pc, #-496]	; 544510 <_ZN14InGameAppStore6UpdateEi+0x510>
  5446fc:	e59d0018 	ldr	r0, [sp, #24]
  544700:	e08f1001 	add	r1, pc, r1
  544704:	eb156dea 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544708:	e51f11fc 	ldr	r1, [pc, #-508]	; 544514 <_ZN14InGameAppStore6UpdateEi+0x514>
  54470c:	e08f1001 	add	r1, pc, r1
  544710:	e1a03000 	mov	r3, r0
  544714:	e59d001c 	ldr	r0, [sp, #28]
  544718:	e58d3000 	str	r3, [sp]
  54471c:	eb1565cf 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  544720:	e59d3000 	ldr	r3, [sp]
  544724:	e59d101c 	ldr	r1, [sp, #28]
  544728:	e1a00003 	mov	r0, r3
  54472c:	eb156975 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544730:	e59d001c 	ldr	r0, [sp, #28]
  544734:	eb1568c2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544738:	e3a01007 	mov	r1, #7	; 0x7
  54473c:	e1a00009 	mov	r0, r9
  544740:	eb15653e 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  544744:	e51f1234 	ldr	r1, [pc, #-564]	; 544518 <_ZN14InGameAppStore6UpdateEi+0x518>
  544748:	e1a00009 	mov	r0, r9
  54474c:	e08f1001 	add	r1, pc, r1
  544750:	eb156dd7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544754:	e28a1098 	add	r1, sl, #152	; 0x98
  544758:	e1a03000 	mov	r3, r0
  54475c:	e59d0020 	ldr	r0, [sp, #32]
  544760:	e58d3000 	str	r3, [sp]
  544764:	eb156697 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  544768:	e59d3000 	ldr	r3, [sp]
  54476c:	e59d1020 	ldr	r1, [sp, #32]
  544770:	e1a00003 	mov	r0, r3
  544774:	eb156963 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544778:	e59d0020 	ldr	r0, [sp, #32]
  54477c:	eb1568b0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544780:	e5b8c01c 	ldr	ip, [r8, #28]!
  544784:	e15c0008 	cmp	ip, r8
  544788:	0a00002f 	beq	54484c <_ZN14InGameAppStore6UpdateEi+0x84c>
  54478c:	e59c3008 	ldr	r3, [ip, #8]
  544790:	e3530000 	cmp	r3, #0	; 0x0
  544794:	0a000011 	beq	5447e0 <_ZN14InGameAppStore6UpdateEi+0x7e0>
  544798:	e5931004 	ldr	r1, [r3, #4]
  54479c:	e1a00009 	mov	r0, r9
  5447a0:	e28dee2b 	add	lr, sp, #688	; 0x2b0
  5447a4:	e58dc004 	str	ip, [sp, #4]
  5447a8:	e58de010 	str	lr, [sp, #16]
  5447ac:	eb156dc0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5447b0:	e59d104c 	ldr	r1, [sp, #76]
  5447b4:	e1a03000 	mov	r3, r0
  5447b8:	e59d0010 	ldr	r0, [sp, #16]
  5447bc:	e58d3000 	str	r3, [sp]
  5447c0:	eb156552 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5447c4:	e59d3000 	ldr	r3, [sp]
  5447c8:	e59d1010 	ldr	r1, [sp, #16]
  5447cc:	e1a00003 	mov	r0, r3
  5447d0:	eb15694c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5447d4:	e59d0010 	ldr	r0, [sp, #16]
  5447d8:	eb156899 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5447dc:	e59dc004 	ldr	ip, [sp, #4]
  5447e0:	e15c0008 	cmp	ip, r8
  5447e4:	0a000018 	beq	54484c <_ZN14InGameAppStore6UpdateEi+0x84c>
  5447e8:	e59cc000 	ldr	ip, [ip]
  5447ec:	e158000c 	cmp	r8, ip
  5447f0:	01a0c008 	moveq	ip, r8
  5447f4:	0a000014 	beq	54484c <_ZN14InGameAppStore6UpdateEi+0x84c>
  5447f8:	e59c3008 	ldr	r3, [ip, #8]
  5447fc:	e3530000 	cmp	r3, #0	; 0x0
  544800:	0a000011 	beq	54484c <_ZN14InGameAppStore6UpdateEi+0x84c>
  544804:	e5931004 	ldr	r1, [r3, #4]
  544808:	e28d0e2a 	add	r0, sp, #672	; 0x2a0
  54480c:	e58d0010 	str	r0, [sp, #16]
  544810:	e1a00009 	mov	r0, r9
  544814:	e58dc004 	str	ip, [sp, #4]
  544818:	eb156da5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  54481c:	e1cd23d8 	ldrd	r2, [sp, #56]
  544820:	e1a01000 	mov	r1, r0
  544824:	e59d0010 	ldr	r0, [sp, #16]
  544828:	e58d1008 	str	r1, [sp, #8]
  54482c:	eb15654f 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  544830:	e59d1008 	ldr	r1, [sp, #8]
  544834:	e1a00001 	mov	r0, r1
  544838:	e59d1010 	ldr	r1, [sp, #16]
  54483c:	eb156931 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544840:	e59d0010 	ldr	r0, [sp, #16]
  544844:	eb15687e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544848:	e59dc004 	ldr	ip, [sp, #4]
  54484c:	e158000c 	cmp	r8, ip
  544850:	0a00039a 	beq	5456c0 <_ZN14InGameAppStore6UpdateEi+0x16c0>
  544854:	e59c3000 	ldr	r3, [ip]
  544858:	e1580003 	cmp	r8, r3
  54485c:	0a000397 	beq	5456c0 <_ZN14InGameAppStore6UpdateEi+0x16c0>
  544860:	e5932008 	ldr	r2, [r3, #8]
  544864:	e3520000 	cmp	r2, #0	; 0x0
  544868:	0a000011 	beq	5448b4 <_ZN14InGameAppStore6UpdateEi+0x8b4>
  54486c:	e5921004 	ldr	r1, [r2, #4]
  544870:	e1a00009 	mov	r0, r9
  544874:	e58d3000 	str	r3, [sp]
  544878:	e28d2e29 	add	r2, sp, #656	; 0x290
  54487c:	e58d2010 	str	r2, [sp, #16]
  544880:	eb156d8b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544884:	e59d1034 	ldr	r1, [sp, #52]
  544888:	e1a02000 	mov	r2, r0
  54488c:	e59d0010 	ldr	r0, [sp, #16]
  544890:	e58d2008 	str	r2, [sp, #8]
  544894:	eb156571 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  544898:	e59d2008 	ldr	r2, [sp, #8]
  54489c:	e59d1010 	ldr	r1, [sp, #16]
  5448a0:	e1a00002 	mov	r0, r2
  5448a4:	eb156917 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5448a8:	e59d0010 	ldr	r0, [sp, #16]
  5448ac:	eb156864 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5448b0:	e59d3000 	ldr	r3, [sp]
  5448b4:	e1580003 	cmp	r8, r3
  5448b8:	0a00037e 	beq	5456b8 <_ZN14InGameAppStore6UpdateEi+0x16b8>
  5448bc:	e5933000 	ldr	r3, [r3]
  5448c0:	e1580003 	cmp	r8, r3
  5448c4:	0a00037b 	beq	5456b8 <_ZN14InGameAppStore6UpdateEi+0x16b8>
  5448c8:	e5932008 	ldr	r2, [r3, #8]
  5448cc:	e3520000 	cmp	r2, #0	; 0x0
  5448d0:	0a000012 	beq	544920 <_ZN14InGameAppStore6UpdateEi+0x920>
  5448d4:	e5921004 	ldr	r1, [r2, #4]
  5448d8:	e1a00009 	mov	r0, r9
  5448dc:	e28dcd0a 	add	ip, sp, #640	; 0x280
  5448e0:	e58d3000 	str	r3, [sp]
  5448e4:	e58dc010 	str	ip, [sp, #16]
  5448e8:	eb156d71 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5448ec:	e59de044 	ldr	lr, [sp, #68]
  5448f0:	e28e1001 	add	r1, lr, #1	; 0x1
  5448f4:	e1a02000 	mov	r2, r0
  5448f8:	e59d0010 	ldr	r0, [sp, #16]
  5448fc:	e58d2008 	str	r2, [sp, #8]
  544900:	eb156502 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544904:	e59d2008 	ldr	r2, [sp, #8]
  544908:	e59d1010 	ldr	r1, [sp, #16]
  54490c:	e1a00002 	mov	r0, r2
  544910:	eb1568fc 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544914:	e59d0010 	ldr	r0, [sp, #16]
  544918:	eb156849 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  54491c:	e59d3000 	ldr	r3, [sp]
  544920:	e1580003 	cmp	r8, r3
  544924:	0a000361 	beq	5456b0 <_ZN14InGameAppStore6UpdateEi+0x16b0>
  544928:	e5933000 	ldr	r3, [r3]
  54492c:	e1580003 	cmp	r8, r3
  544930:	0a00035e 	beq	5456b0 <_ZN14InGameAppStore6UpdateEi+0x16b0>
  544934:	e5932008 	ldr	r2, [r3, #8]
  544938:	e3520000 	cmp	r2, #0	; 0x0
  54493c:	0a000011 	beq	544988 <_ZN14InGameAppStore6UpdateEi+0x988>
  544940:	e5921004 	ldr	r1, [r2, #4]
  544944:	e28d0e27 	add	r0, sp, #624	; 0x270
  544948:	e58d0010 	str	r0, [sp, #16]
  54494c:	e1a00009 	mov	r0, r9
  544950:	e58d3000 	str	r3, [sp]
  544954:	eb156d56 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544958:	e59d1028 	ldr	r1, [sp, #40]
  54495c:	e1a02000 	mov	r2, r0
  544960:	e59d0010 	ldr	r0, [sp, #16]
  544964:	e58d2008 	str	r2, [sp, #8]
  544968:	eb1564e8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  54496c:	e59d2008 	ldr	r2, [sp, #8]
  544970:	e59d1010 	ldr	r1, [sp, #16]
  544974:	e1a00002 	mov	r0, r2
  544978:	eb1568e2 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  54497c:	e59d0010 	ldr	r0, [sp, #16]
  544980:	eb15682f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544984:	e59d3000 	ldr	r3, [sp]
  544988:	e1580003 	cmp	r8, r3
  54498c:	0a000345 	beq	5456a8 <_ZN14InGameAppStore6UpdateEi+0x16a8>
  544990:	e5933000 	ldr	r3, [r3]
  544994:	e1580003 	cmp	r8, r3
  544998:	0a000342 	beq	5456a8 <_ZN14InGameAppStore6UpdateEi+0x16a8>
  54499c:	e5932008 	ldr	r2, [r3, #8]
  5449a0:	e3520000 	cmp	r2, #0	; 0x0
  5449a4:	0a000011 	beq	5449f0 <_ZN14InGameAppStore6UpdateEi+0x9f0>
  5449a8:	e5921004 	ldr	r1, [r2, #4]
  5449ac:	e1a00009 	mov	r0, r9
  5449b0:	e58d3000 	str	r3, [sp]
  5449b4:	e28d2e26 	add	r2, sp, #608	; 0x260
  5449b8:	e58d2010 	str	r2, [sp, #16]
  5449bc:	eb156d3c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5449c0:	e59d100c 	ldr	r1, [sp, #12]
  5449c4:	e1a02000 	mov	r2, r0
  5449c8:	e59d0010 	ldr	r0, [sp, #16]
  5449cc:	e58d2008 	str	r2, [sp, #8]
  5449d0:	eb1564ce 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5449d4:	e59d2008 	ldr	r2, [sp, #8]
  5449d8:	e59d1010 	ldr	r1, [sp, #16]
  5449dc:	e1a00002 	mov	r0, r2
  5449e0:	eb1568c8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5449e4:	e59d0010 	ldr	r0, [sp, #16]
  5449e8:	eb156815 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5449ec:	e59d3000 	ldr	r3, [sp]
  5449f0:	e1580003 	cmp	r8, r3
  5449f4:	0a000329 	beq	5456a0 <_ZN14InGameAppStore6UpdateEi+0x16a0>
  5449f8:	e5933000 	ldr	r3, [r3]
  5449fc:	e1580003 	cmp	r8, r3
  544a00:	0a000326 	beq	5456a0 <_ZN14InGameAppStore6UpdateEi+0x16a0>
  544a04:	e5932008 	ldr	r2, [r3, #8]
  544a08:	e3520000 	cmp	r2, #0	; 0x0
  544a0c:	0a000011 	beq	544a58 <_ZN14InGameAppStore6UpdateEi+0xa58>
  544a10:	e5921004 	ldr	r1, [r2, #4]
  544a14:	e1a00009 	mov	r0, r9
  544a18:	e28dce25 	add	ip, sp, #592	; 0x250
  544a1c:	e58d3000 	str	r3, [sp]
  544a20:	e58dc00c 	str	ip, [sp, #12]
  544a24:	eb156d22 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544a28:	e59d1048 	ldr	r1, [sp, #72]
  544a2c:	e1a02000 	mov	r2, r0
  544a30:	e59d000c 	ldr	r0, [sp, #12]
  544a34:	e58d2008 	str	r2, [sp, #8]
  544a38:	eb1564b4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544a3c:	e59d2008 	ldr	r2, [sp, #8]
  544a40:	e59d100c 	ldr	r1, [sp, #12]
  544a44:	e1a00002 	mov	r0, r2
  544a48:	eb1568ae 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544a4c:	e59d000c 	ldr	r0, [sp, #12]
  544a50:	eb1567fb 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544a54:	e59d3000 	ldr	r3, [sp]
  544a58:	e1580003 	cmp	r8, r3
  544a5c:	0a00030d 	beq	545698 <_ZN14InGameAppStore6UpdateEi+0x1698>
  544a60:	e5933000 	ldr	r3, [r3]
  544a64:	e1580003 	cmp	r8, r3
  544a68:	0a00030a 	beq	545698 <_ZN14InGameAppStore6UpdateEi+0x1698>
  544a6c:	e5932008 	ldr	r2, [r3, #8]
  544a70:	e3520000 	cmp	r2, #0	; 0x0
  544a74:	0a000011 	beq	544ac0 <_ZN14InGameAppStore6UpdateEi+0xac0>
  544a78:	e5921004 	ldr	r1, [r2, #4]
  544a7c:	e1a00009 	mov	r0, r9
  544a80:	e28ded09 	add	lr, sp, #576	; 0x240
  544a84:	e58d3000 	str	r3, [sp]
  544a88:	e58de00c 	str	lr, [sp, #12]
  544a8c:	eb156d08 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544a90:	e3a01000 	mov	r1, #0	; 0x0
  544a94:	e1a02000 	mov	r2, r0
  544a98:	e59d000c 	ldr	r0, [sp, #12]
  544a9c:	e58d2008 	str	r2, [sp, #8]
  544aa0:	eb15649a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544aa4:	e59d2008 	ldr	r2, [sp, #8]
  544aa8:	e59d100c 	ldr	r1, [sp, #12]
  544aac:	e1a00002 	mov	r0, r2
  544ab0:	eb156894 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544ab4:	e59d000c 	ldr	r0, [sp, #12]
  544ab8:	eb1567e1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544abc:	e59d3000 	ldr	r3, [sp]
  544ac0:	e1580003 	cmp	r8, r3
  544ac4:	0a0002f1 	beq	545690 <_ZN14InGameAppStore6UpdateEi+0x1690>
  544ac8:	e5933000 	ldr	r3, [r3]
  544acc:	e1580003 	cmp	r8, r3
  544ad0:	0a0002ee 	beq	545690 <_ZN14InGameAppStore6UpdateEi+0x1690>
  544ad4:	e5932008 	ldr	r2, [r3, #8]
  544ad8:	e3520000 	cmp	r2, #0	; 0x0
  544adc:	0a000011 	beq	544b28 <_ZN14InGameAppStore6UpdateEi+0xb28>
  544ae0:	e5921004 	ldr	r1, [r2, #4]
  544ae4:	e28d0e23 	add	r0, sp, #560	; 0x230
  544ae8:	e58d000c 	str	r0, [sp, #12]
  544aec:	e1a00009 	mov	r0, r9
  544af0:	e58d3000 	str	r3, [sp]
  544af4:	eb156cee 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544af8:	e3a01000 	mov	r1, #0	; 0x0
  544afc:	e1a02000 	mov	r2, r0
  544b00:	e59d000c 	ldr	r0, [sp, #12]
  544b04:	e58d2008 	str	r2, [sp, #8]
  544b08:	eb156480 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544b0c:	e59d2008 	ldr	r2, [sp, #8]
  544b10:	e59d100c 	ldr	r1, [sp, #12]
  544b14:	e1a00002 	mov	r0, r2
  544b18:	eb15687a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544b1c:	e59d000c 	ldr	r0, [sp, #12]
  544b20:	eb1567c7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544b24:	e59d3000 	ldr	r3, [sp]
  544b28:	e1580003 	cmp	r8, r3
  544b2c:	0a0002d5 	beq	545688 <_ZN14InGameAppStore6UpdateEi+0x1688>
  544b30:	e5933000 	ldr	r3, [r3]
  544b34:	e1580003 	cmp	r8, r3
  544b38:	0a0002d2 	beq	545688 <_ZN14InGameAppStore6UpdateEi+0x1688>
  544b3c:	e5932008 	ldr	r2, [r3, #8]
  544b40:	e3520000 	cmp	r2, #0	; 0x0
  544b44:	0a000011 	beq	544b90 <_ZN14InGameAppStore6UpdateEi+0xb90>
  544b48:	e5921004 	ldr	r1, [r2, #4]
  544b4c:	e1a00009 	mov	r0, r9
  544b50:	e58d3000 	str	r3, [sp]
  544b54:	e28d2e22 	add	r2, sp, #544	; 0x220
  544b58:	e58d200c 	str	r2, [sp, #12]
  544b5c:	eb156cd4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544b60:	e3a01000 	mov	r1, #0	; 0x0
  544b64:	e1a02000 	mov	r2, r0
  544b68:	e59d000c 	ldr	r0, [sp, #12]
  544b6c:	e58d2008 	str	r2, [sp, #8]
  544b70:	eb156466 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544b74:	e59d2008 	ldr	r2, [sp, #8]
  544b78:	e59d100c 	ldr	r1, [sp, #12]
  544b7c:	e1a00002 	mov	r0, r2
  544b80:	eb156860 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544b84:	e59d000c 	ldr	r0, [sp, #12]
  544b88:	eb1567ad 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544b8c:	e59d3000 	ldr	r3, [sp]
  544b90:	e1580003 	cmp	r8, r3
  544b94:	0a00022e 	beq	545454 <_ZN14InGameAppStore6UpdateEi+0x1454>
  544b98:	e5933000 	ldr	r3, [r3]
  544b9c:	e1580003 	cmp	r8, r3
  544ba0:	0a00022b 	beq	545454 <_ZN14InGameAppStore6UpdateEi+0x1454>
  544ba4:	e5932008 	ldr	r2, [r3, #8]
  544ba8:	e3520000 	cmp	r2, #0	; 0x0
  544bac:	0a000011 	beq	544bf8 <_ZN14InGameAppStore6UpdateEi+0xbf8>
  544bb0:	e5921004 	ldr	r1, [r2, #4]
  544bb4:	e1a00009 	mov	r0, r9
  544bb8:	e28dce21 	add	ip, sp, #528	; 0x210
  544bbc:	e58d3000 	str	r3, [sp]
  544bc0:	e58dc00c 	str	ip, [sp, #12]
  544bc4:	eb156cba 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544bc8:	e3a01000 	mov	r1, #0	; 0x0
  544bcc:	e1a02000 	mov	r2, r0
  544bd0:	e59d000c 	ldr	r0, [sp, #12]
  544bd4:	e58d2008 	str	r2, [sp, #8]
  544bd8:	eb15644c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544bdc:	e59d2008 	ldr	r2, [sp, #8]
  544be0:	e59d100c 	ldr	r1, [sp, #12]
  544be4:	e1a00002 	mov	r0, r2
  544be8:	eb156846 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544bec:	e59d000c 	ldr	r0, [sp, #12]
  544bf0:	eb156793 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544bf4:	e59d3000 	ldr	r3, [sp]
  544bf8:	e1580003 	cmp	r8, r3
  544bfc:	0a000212 	beq	54544c <_ZN14InGameAppStore6UpdateEi+0x144c>
  544c00:	e5933000 	ldr	r3, [r3]
  544c04:	e1580003 	cmp	r8, r3
  544c08:	0a00020f 	beq	54544c <_ZN14InGameAppStore6UpdateEi+0x144c>
  544c0c:	e5932008 	ldr	r2, [r3, #8]
  544c10:	e3520000 	cmp	r2, #0	; 0x0
  544c14:	0a000011 	beq	544c60 <_ZN14InGameAppStore6UpdateEi+0xc60>
  544c18:	e5921004 	ldr	r1, [r2, #4]
  544c1c:	e1a00009 	mov	r0, r9
  544c20:	e28dec02 	add	lr, sp, #512	; 0x200
  544c24:	e58d3000 	str	r3, [sp]
  544c28:	e58de00c 	str	lr, [sp, #12]
  544c2c:	eb156ca0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544c30:	e3a01000 	mov	r1, #0	; 0x0
  544c34:	e1a02000 	mov	r2, r0
  544c38:	e59d000c 	ldr	r0, [sp, #12]
  544c3c:	e58d2008 	str	r2, [sp, #8]
  544c40:	eb156432 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544c44:	e59d2008 	ldr	r2, [sp, #8]
  544c48:	e59d100c 	ldr	r1, [sp, #12]
  544c4c:	e1a00002 	mov	r0, r2
  544c50:	eb15682c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544c54:	e59d000c 	ldr	r0, [sp, #12]
  544c58:	eb156779 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544c5c:	e59d3000 	ldr	r3, [sp]
  544c60:	e1580003 	cmp	r8, r3
  544c64:	0a0001f6 	beq	545444 <_ZN14InGameAppStore6UpdateEi+0x1444>
  544c68:	e5933000 	ldr	r3, [r3]
  544c6c:	e1580003 	cmp	r8, r3
  544c70:	0a0001f3 	beq	545444 <_ZN14InGameAppStore6UpdateEi+0x1444>
  544c74:	e5932008 	ldr	r2, [r3, #8]
  544c78:	e3520000 	cmp	r2, #0	; 0x0
  544c7c:	0a000011 	beq	544cc8 <_ZN14InGameAppStore6UpdateEi+0xcc8>
  544c80:	e5921004 	ldr	r1, [r2, #4]
  544c84:	e28d0e1f 	add	r0, sp, #496	; 0x1f0
  544c88:	e58d000c 	str	r0, [sp, #12]
  544c8c:	e1a00009 	mov	r0, r9
  544c90:	e58d3000 	str	r3, [sp]
  544c94:	eb156c86 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544c98:	e3a01000 	mov	r1, #0	; 0x0
  544c9c:	e1a02000 	mov	r2, r0
  544ca0:	e59d000c 	ldr	r0, [sp, #12]
  544ca4:	e58d2008 	str	r2, [sp, #8]
  544ca8:	eb156418 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544cac:	e59d2008 	ldr	r2, [sp, #8]
  544cb0:	e59d100c 	ldr	r1, [sp, #12]
  544cb4:	e1a00002 	mov	r0, r2
  544cb8:	eb156812 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544cbc:	e59d000c 	ldr	r0, [sp, #12]
  544cc0:	eb15675f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544cc4:	e59d3000 	ldr	r3, [sp]
  544cc8:	e1580003 	cmp	r8, r3
  544ccc:	0a0001da 	beq	54543c <_ZN14InGameAppStore6UpdateEi+0x143c>
  544cd0:	e5933000 	ldr	r3, [r3]
  544cd4:	e1580003 	cmp	r8, r3
  544cd8:	0a0001d7 	beq	54543c <_ZN14InGameAppStore6UpdateEi+0x143c>
  544cdc:	e5932008 	ldr	r2, [r3, #8]
  544ce0:	e3520000 	cmp	r2, #0	; 0x0
  544ce4:	0a000011 	beq	544d30 <_ZN14InGameAppStore6UpdateEi+0xd30>
  544ce8:	e5921004 	ldr	r1, [r2, #4]
  544cec:	e1a00009 	mov	r0, r9
  544cf0:	e58d3000 	str	r3, [sp]
  544cf4:	e28d2e1e 	add	r2, sp, #480	; 0x1e0
  544cf8:	e58d200c 	str	r2, [sp, #12]
  544cfc:	eb156c6c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544d00:	e3a01000 	mov	r1, #0	; 0x0
  544d04:	e1a02000 	mov	r2, r0
  544d08:	e59d000c 	ldr	r0, [sp, #12]
  544d0c:	e58d2008 	str	r2, [sp, #8]
  544d10:	eb1563fe 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544d14:	e59d2008 	ldr	r2, [sp, #8]
  544d18:	e59d100c 	ldr	r1, [sp, #12]
  544d1c:	e1a00002 	mov	r0, r2
  544d20:	eb1567f8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544d24:	e59d000c 	ldr	r0, [sp, #12]
  544d28:	eb156745 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544d2c:	e59d3000 	ldr	r3, [sp]
  544d30:	e1580003 	cmp	r8, r3
  544d34:	0a0001be 	beq	545434 <_ZN14InGameAppStore6UpdateEi+0x1434>
  544d38:	e5933000 	ldr	r3, [r3]
  544d3c:	e1580003 	cmp	r8, r3
  544d40:	0a0001bb 	beq	545434 <_ZN14InGameAppStore6UpdateEi+0x1434>
  544d44:	e5932008 	ldr	r2, [r3, #8]
  544d48:	e3520000 	cmp	r2, #0	; 0x0
  544d4c:	0a000011 	beq	544d98 <_ZN14InGameAppStore6UpdateEi+0xd98>
  544d50:	e5921004 	ldr	r1, [r2, #4]
  544d54:	e1a00009 	mov	r0, r9
  544d58:	e28dce1d 	add	ip, sp, #464	; 0x1d0
  544d5c:	e58d3000 	str	r3, [sp]
  544d60:	e58dc00c 	str	ip, [sp, #12]
  544d64:	eb156c52 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544d68:	e3a01000 	mov	r1, #0	; 0x0
  544d6c:	e1a02000 	mov	r2, r0
  544d70:	e59d000c 	ldr	r0, [sp, #12]
  544d74:	e58d2008 	str	r2, [sp, #8]
  544d78:	eb1563e4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544d7c:	e59d2008 	ldr	r2, [sp, #8]
  544d80:	e59d100c 	ldr	r1, [sp, #12]
  544d84:	e1a00002 	mov	r0, r2
  544d88:	eb1567de 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544d8c:	e59d000c 	ldr	r0, [sp, #12]
  544d90:	eb15672b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544d94:	e59d3000 	ldr	r3, [sp]
  544d98:	e1580003 	cmp	r8, r3
  544d9c:	0a0001a2 	beq	54542c <_ZN14InGameAppStore6UpdateEi+0x142c>
  544da0:	e5933000 	ldr	r3, [r3]
  544da4:	e1580003 	cmp	r8, r3
  544da8:	0a00019f 	beq	54542c <_ZN14InGameAppStore6UpdateEi+0x142c>
  544dac:	e5932008 	ldr	r2, [r3, #8]
  544db0:	e3520000 	cmp	r2, #0	; 0x0
  544db4:	0a000011 	beq	544e00 <_ZN14InGameAppStore6UpdateEi+0xe00>
  544db8:	e5921004 	ldr	r1, [r2, #4]
  544dbc:	e1a00009 	mov	r0, r9
  544dc0:	e28ded07 	add	lr, sp, #448	; 0x1c0
  544dc4:	e58d3000 	str	r3, [sp]
  544dc8:	e58de00c 	str	lr, [sp, #12]
  544dcc:	eb156c38 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544dd0:	e3a01000 	mov	r1, #0	; 0x0
  544dd4:	e1a02000 	mov	r2, r0
  544dd8:	e59d000c 	ldr	r0, [sp, #12]
  544ddc:	e58d2008 	str	r2, [sp, #8]
  544de0:	eb1563ca 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544de4:	e59d2008 	ldr	r2, [sp, #8]
  544de8:	e59d100c 	ldr	r1, [sp, #12]
  544dec:	e1a00002 	mov	r0, r2
  544df0:	eb1567c4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544df4:	e59d000c 	ldr	r0, [sp, #12]
  544df8:	eb156711 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544dfc:	e59d3000 	ldr	r3, [sp]
  544e00:	e1580003 	cmp	r8, r3
  544e04:	0a000186 	beq	545424 <_ZN14InGameAppStore6UpdateEi+0x1424>
  544e08:	e5933000 	ldr	r3, [r3]
  544e0c:	e1580003 	cmp	r8, r3
  544e10:	0a000183 	beq	545424 <_ZN14InGameAppStore6UpdateEi+0x1424>
  544e14:	e5932008 	ldr	r2, [r3, #8]
  544e18:	e3520000 	cmp	r2, #0	; 0x0
  544e1c:	0a000011 	beq	544e68 <_ZN14InGameAppStore6UpdateEi+0xe68>
  544e20:	e5921004 	ldr	r1, [r2, #4]
  544e24:	e28d0e1b 	add	r0, sp, #432	; 0x1b0
  544e28:	e58d000c 	str	r0, [sp, #12]
  544e2c:	e1a00009 	mov	r0, r9
  544e30:	e58d3000 	str	r3, [sp]
  544e34:	eb156c1e 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544e38:	e3a01000 	mov	r1, #0	; 0x0
  544e3c:	e1a02000 	mov	r2, r0
  544e40:	e59d000c 	ldr	r0, [sp, #12]
  544e44:	e58d2008 	str	r2, [sp, #8]
  544e48:	eb1563b0 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544e4c:	e59d2008 	ldr	r2, [sp, #8]
  544e50:	e59d100c 	ldr	r1, [sp, #12]
  544e54:	e1a00002 	mov	r0, r2
  544e58:	eb1567aa 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544e5c:	e59d000c 	ldr	r0, [sp, #12]
  544e60:	eb1566f7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544e64:	e59d3000 	ldr	r3, [sp]
  544e68:	e1580003 	cmp	r8, r3
  544e6c:	0a00016a 	beq	54541c <_ZN14InGameAppStore6UpdateEi+0x141c>
  544e70:	e5933000 	ldr	r3, [r3]
  544e74:	e1580003 	cmp	r8, r3
  544e78:	0a000167 	beq	54541c <_ZN14InGameAppStore6UpdateEi+0x141c>
  544e7c:	e5932008 	ldr	r2, [r3, #8]
  544e80:	e3520000 	cmp	r2, #0	; 0x0
  544e84:	0a000011 	beq	544ed0 <_ZN14InGameAppStore6UpdateEi+0xed0>
  544e88:	e5921004 	ldr	r1, [r2, #4]
  544e8c:	e1a00009 	mov	r0, r9
  544e90:	e58d3000 	str	r3, [sp]
  544e94:	e28d2e1a 	add	r2, sp, #416	; 0x1a0
  544e98:	e58d200c 	str	r2, [sp, #12]
  544e9c:	eb156c04 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544ea0:	e3a01000 	mov	r1, #0	; 0x0
  544ea4:	e1a02000 	mov	r2, r0
  544ea8:	e59d000c 	ldr	r0, [sp, #12]
  544eac:	e58d2008 	str	r2, [sp, #8]
  544eb0:	eb156396 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544eb4:	e59d2008 	ldr	r2, [sp, #8]
  544eb8:	e59d100c 	ldr	r1, [sp, #12]
  544ebc:	e1a00002 	mov	r0, r2
  544ec0:	eb156790 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544ec4:	e59d000c 	ldr	r0, [sp, #12]
  544ec8:	eb1566dd 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544ecc:	e59d3000 	ldr	r3, [sp]
  544ed0:	e1580003 	cmp	r8, r3
  544ed4:	0a00014e 	beq	545414 <_ZN14InGameAppStore6UpdateEi+0x1414>
  544ed8:	e5933000 	ldr	r3, [r3]
  544edc:	e1580003 	cmp	r8, r3
  544ee0:	0a00014b 	beq	545414 <_ZN14InGameAppStore6UpdateEi+0x1414>
  544ee4:	e5932008 	ldr	r2, [r3, #8]
  544ee8:	e3520000 	cmp	r2, #0	; 0x0
  544eec:	0a000011 	beq	544f38 <_ZN14InGameAppStore6UpdateEi+0xf38>
  544ef0:	e5921004 	ldr	r1, [r2, #4]
  544ef4:	e1a00009 	mov	r0, r9
  544ef8:	e28dce19 	add	ip, sp, #400	; 0x190
  544efc:	e58d3000 	str	r3, [sp]
  544f00:	e58dc00c 	str	ip, [sp, #12]
  544f04:	eb156bea 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544f08:	e3a01000 	mov	r1, #0	; 0x0
  544f0c:	e1a02000 	mov	r2, r0
  544f10:	e59d000c 	ldr	r0, [sp, #12]
  544f14:	e58d2008 	str	r2, [sp, #8]
  544f18:	eb15637c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544f1c:	e59d2008 	ldr	r2, [sp, #8]
  544f20:	e59d100c 	ldr	r1, [sp, #12]
  544f24:	e1a00002 	mov	r0, r2
  544f28:	eb156776 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544f2c:	e59d000c 	ldr	r0, [sp, #12]
  544f30:	eb1566c3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544f34:	e59d3000 	ldr	r3, [sp]
  544f38:	e1580003 	cmp	r8, r3
  544f3c:	0a000014 	beq	544f94 <_ZN14InGameAppStore6UpdateEi+0xf94>
  544f40:	e5933000 	ldr	r3, [r3]
  544f44:	e1580003 	cmp	r8, r3
  544f48:	0a000011 	beq	544f94 <_ZN14InGameAppStore6UpdateEi+0xf94>
  544f4c:	e5933008 	ldr	r3, [r3, #8]
  544f50:	e3530000 	cmp	r3, #0	; 0x0
  544f54:	0a00000e 	beq	544f94 <_ZN14InGameAppStore6UpdateEi+0xf94>
  544f58:	e5931004 	ldr	r1, [r3, #4]
  544f5c:	e1a00009 	mov	r0, r9
  544f60:	eb156bd3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544f64:	e28d8d06 	add	r8, sp, #384	; 0x180
  544f68:	e3a01000 	mov	r1, #0	; 0x0
  544f6c:	e1a03000 	mov	r3, r0
  544f70:	e1a00008 	mov	r0, r8
  544f74:	e58d3000 	str	r3, [sp]
  544f78:	eb156364 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  544f7c:	e59d3000 	ldr	r3, [sp]
  544f80:	e1a01008 	mov	r1, r8
  544f84:	e1a00003 	mov	r0, r3
  544f88:	eb15675e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544f8c:	e1a00008 	mov	r0, r8
  544f90:	eb1566ab 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  544f94:	e51f1a80 	ldr	r1, [pc, #-2688]	; 54451c <_ZN14InGameAppStore6UpdateEi+0x51c>
  544f98:	e59d0018 	ldr	r0, [sp, #24]
  544f9c:	e08f1001 	add	r1, pc, r1
  544fa0:	eb156bc3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  544fa4:	e1a01009 	mov	r1, r9
  544fa8:	eb156756 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  544fac:	e59de014 	ldr	lr, [sp, #20]
  544fb0:	e59d1018 	ldr	r1, [sp, #24]
  544fb4:	e28e0008 	add	r0, lr, #8	; 0x8
  544fb8:	eb1586a9 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  544fbc:	e3a0000c 	mov	r0, #12	; 0xc
  544fc0:	ebf91da5 	bl	38c65c <_Znwj>
  544fc4:	e59d102c 	ldr	r1, [sp, #44]
  544fc8:	e3a02000 	mov	r2, #0	; 0x0
  544fcc:	e1a03000 	mov	r3, r0
  544fd0:	e59d0030 	ldr	r0, [sp, #48]
  544fd4:	e5831008 	str	r1, [r3, #8]
  544fd8:	e51f1ac0 	ldr	r1, [pc, #-2752]	; 544520 <_ZN14InGameAppStore6UpdateEi+0x520>
  544fdc:	e5832004 	str	r2, [r3, #4]
  544fe0:	e5832000 	str	r2, [r3]
  544fe4:	e08f1001 	add	r1, pc, r1
  544fe8:	e58d336c 	str	r3, [sp, #876]
  544fec:	eb14a6cf 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  544ff0:	e51f1ad4 	ldr	r1, [pc, #-2772]	; 544524 <_ZN14InGameAppStore6UpdateEi+0x524>
  544ff4:	e08f1001 	add	r1, pc, r1
  544ff8:	e5908004 	ldr	r8, [r0, #4]
  544ffc:	e1a00008 	mov	r0, r8
  545000:	ebf8ae8c 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  545004:	e3500000 	cmp	r0, #0	; 0x0
  545008:	0a0000fd 	beq	545404 <_ZN14InGameAppStore6UpdateEi+0x1404>
  54500c:	e51f1aec 	ldr	r1, [pc, #-2796]	; 544528 <_ZN14InGameAppStore6UpdateEi+0x528>
  545010:	e1a00008 	mov	r0, r8
  545014:	e08f1001 	add	r1, pc, r1
  545018:	ebf8ae86 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  54501c:	e3500000 	cmp	r0, #0	; 0x0
  545020:	0a0000f7 	beq	545404 <_ZN14InGameAppStore6UpdateEi+0x1404>
  545024:	e59d336c 	ldr	r3, [sp, #876]
  545028:	e3a02001 	mov	r2, #1	; 0x1
  54502c:	e5832004 	str	r2, [r3, #4]
  545030:	e59d336c 	ldr	r3, [sp, #876]
  545034:	e30223d8 	movw	r2, #9176	; 0x23d8
  545038:	e5832000 	str	r2, [r3]
  54503c:	e59d336c 	ldr	r3, [sp, #876]
  545040:	e5933004 	ldr	r3, [r3, #4]
  545044:	e3530002 	cmp	r3, #2	; 0x2
  545048:	0a0001bc 	beq	545740 <_ZN14InGameAppStore6UpdateEi+0x1740>
  54504c:	e5da3120 	ldrb	r3, [sl, #288]
  545050:	e3530000 	cmp	r3, #0	; 0x0
  545054:	1a000100 	bne	54545c <_ZN14InGameAppStore6UpdateEi+0x145c>
  545058:	e59d2014 	ldr	r2, [sp, #20]
  54505c:	e28d0fd9 	add	r0, sp, #868	; 0x364
  545060:	e59d336c 	ldr	r3, [sp, #876]
  545064:	e28a8048 	add	r8, sl, #72	; 0x48
  545068:	e282100c 	add	r1, r2, #12	; 0xc
  54506c:	e2833008 	add	r3, r3, #8	; 0x8
  545070:	e58d3000 	str	r3, [sp]
  545074:	eb1c9827 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  545078:	e59d1364 	ldr	r1, [sp, #868]
  54507c:	e1a00001 	mov	r0, r1
  545080:	e58d1008 	str	r1, [sp, #8]
  545084:	ebf8ad36 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  545088:	e59d3000 	ldr	r3, [sp]
  54508c:	e59d1008 	ldr	r1, [sp, #8]
  545090:	e1a02000 	mov	r2, r0
  545094:	e1a00003 	mov	r0, r3
  545098:	eb1cab3a 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  54509c:	e59d0364 	ldr	r0, [sp, #868]
  5450a0:	e28d1fdf 	add	r1, sp, #892	; 0x37c
  5450a4:	e240000c 	sub	r0, r0, #12	; 0xc
  5450a8:	eb1ca3b2 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5450ac:	e1a00008 	mov	r0, r8
  5450b0:	eb0ec635 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  5450b4:	e59a2040 	ldr	r2, [sl, #64]
  5450b8:	e59a3038 	ldr	r3, [sl, #56]
  5450bc:	e2422004 	sub	r2, r2, #4	; 0x4
  5450c0:	e1530002 	cmp	r3, r2
  5450c4:	0a0001d8 	beq	54582c <_ZN14InGameAppStore6UpdateEi+0x182c>
  5450c8:	e3530000 	cmp	r3, #0	; 0x0
  5450cc:	159d236c 	ldrne	r2, [sp, #876]
  5450d0:	15832000 	strne	r2, [r3]
  5450d4:	159a3038 	ldrne	r3, [sl, #56]
  5450d8:	e2833004 	add	r3, r3, #4	; 0x4
  5450dc:	e58a3038 	str	r3, [sl, #56]
  5450e0:	e1a00008 	mov	r0, r8
  5450e4:	eb0ec62c 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  5450e8:	e1a00009 	mov	r0, r9
  5450ec:	eb156654 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5450f0:	e59d0018 	ldr	r0, [sp, #24]
  5450f4:	eb156652 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5450f8:	e59d0014 	ldr	r0, [sp, #20]
  5450fc:	eb1c91d7 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  545100:	e3a08000 	mov	r8, #0	; 0x0
  545104:	e3a00001 	mov	r0, #1	; 0x1
  545108:	e5848004 	str	r8, [r4, #4]
  54510c:	ebfffad4 	bl	543c64 <_Z22showTransactionSuccessb>
  545110:	e1a01007 	mov	r1, r7
  545114:	e1a02008 	mov	r2, r8
  545118:	e5940010 	ldr	r0, [r4, #16]
  54511c:	eb1479e1 	bl	a638a8 <_ZN3iap10InAppStore19CompleteTransactionEPNS_20StoreTransactionInfoEb>
  545120:	e51f3bfc 	ldr	r3, [pc, #-3068]	; 54452c <_ZN14InGameAppStore6UpdateEi+0x52c>
  545124:	e1a0000b 	mov	r0, fp
  545128:	e7953003 	ldr	r3, [r5, r3]
  54512c:	e2833008 	add	r3, r3, #8	; 0x8
  545130:	e58d3330 	str	r3, [sp, #816]
  545134:	eb0ebaa4 	bl	8f3bcc <_ZN4glwt12ReferencableD2Ev>
  545138:	e59d0024 	ldr	r0, [sp, #36]
  54513c:	ebfc490a 	bl	45756c <_ZN8SaveGameD1Ev>
  545140:	e5943008 	ldr	r3, [r4, #8]
  545144:	e3530000 	cmp	r3, #0	; 0x0
  545148:	da000006 	ble	545168 <_ZN14InGameAppStore6UpdateEi+0x1168>
  54514c:	e5d42001 	ldrb	r2, [r4, #1]
  545150:	e3520000 	cmp	r2, #0	; 0x0
  545154:	1a00001a 	bne	5451c4 <_ZN14InGameAppStore6UpdateEi+0x11c4>
  545158:	e0666003 	rsb	r6, r6, r3
  54515c:	e5846008 	str	r6, [r4, #8]
  545160:	e3560000 	cmp	r6, #0	; 0x0
  545164:	da00001f 	ble	5451e8 <_ZN14InGameAppStore6UpdateEi+0x11e8>
  545168:	e28ddfe5 	add	sp, sp, #916	; 0x394
  54516c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  545170:	e5940010 	ldr	r0, [r4, #16]
  545174:	eb1472d1 	bl	a61cc0 <_ZNK3iap10InAppStore8GetStateEv>
  545178:	e3500005 	cmp	r0, #5	; 0x5
  54517c:	1affffef 	bne	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  545180:	e3a03003 	mov	r3, #3	; 0x3
  545184:	e584300c 	str	r3, [r4, #12]
  545188:	e5943008 	ldr	r3, [r4, #8]
  54518c:	eaffffec 	b	545144 <_ZN14InGameAppStore6UpdateEi+0x1144>
  545190:	eb0b58c8 	bl	81b4b8 <_ZN6glitch2os5Timer11getRealTimeEv>
  545194:	e5941010 	ldr	r1, [r4, #16]
  545198:	e5840014 	str	r0, [r4, #20]
  54519c:	e28d0e37 	add	r0, sp, #880	; 0x370
  5451a0:	eb147a14 	bl	a639f8 <_ZN3iap10InAppStore17GetLastServerDateEv>
  5451a4:	e59d1370 	ldr	r1, [sp, #880]
  5451a8:	e2840018 	add	r0, r4, #24	; 0x18
  5451ac:	ebfac3b1 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5451b0:	e59d0370 	ldr	r0, [sp, #880]
  5451b4:	e28d1fe1 	add	r1, sp, #900	; 0x384
  5451b8:	e240000c 	sub	r0, r0, #12	; 0xc
  5451bc:	eb1ca36d 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5451c0:	eafffba9 	b	54406c <_ZN14InGameAppStore6UpdateEi+0x6c>
  5451c4:	e3a00001 	mov	r0, #1	; 0x1
  5451c8:	ebfffac5 	bl	543ce4 <_Z26showInAppPurchaseAlertViewb>
  5451cc:	e5943008 	ldr	r3, [r4, #8]
  5451d0:	e3a02000 	mov	r2, #0	; 0x0
  5451d4:	e5c42001 	strb	r2, [r4, #1]
  5451d8:	e0666003 	rsb	r6, r6, r3
  5451dc:	e5846008 	str	r6, [r4, #8]
  5451e0:	e3560000 	cmp	r6, #0	; 0x0
  5451e4:	caffffdf 	bgt	545168 <_ZN14InGameAppStore6UpdateEi+0x1168>
  5451e8:	e3a00000 	mov	r0, #0	; 0x0
  5451ec:	e5840008 	str	r0, [r4, #8]
  5451f0:	ebfffabb 	bl	543ce4 <_Z26showInAppPurchaseAlertViewb>
  5451f4:	eaffffdb 	b	545168 <_ZN14InGameAppStore6UpdateEi+0x1168>
  5451f8:	e5940010 	ldr	r0, [r4, #16]
  5451fc:	eb1472f2 	bl	a61dcc <_ZNK3iap10InAppStore14CanMakePaymentEv>
  545200:	e3500000 	cmp	r0, #0	; 0x0
  545204:	05c40000 	strbeq	r0, [r4]
  545208:	03e03001 	mvneq	r3, #1	; 0x1
  54520c:	13a03001 	movne	r3, #1	; 0x1
  545210:	e584300c 	str	r3, [r4, #12]
  545214:	e5943008 	ldr	r3, [r4, #8]
  545218:	eaffffc9 	b	545144 <_ZN14InGameAppStore6UpdateEi+0x1144>
  54521c:	e5d43000 	ldrb	r3, [r4]
  545220:	e3530000 	cmp	r3, #0	; 0x0
  545224:	0affffc5 	beq	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  545228:	e1a00004 	mov	r0, r4
  54522c:	eb0001ba 	bl	54591c <_ZN14InGameAppStore15RequestAllItemsEv>
  545230:	e5943008 	ldr	r3, [r4, #8]
  545234:	eaffffc2 	b	545144 <_ZN14InGameAppStore6UpdateEi+0x1144>
  545238:	e5940010 	ldr	r0, [r4, #16]
  54523c:	eb14729f 	bl	a61cc0 <_ZNK3iap10InAppStore8GetStateEv>
  545240:	e3500005 	cmp	r0, #5	; 0x5
  545244:	0a00003d 	beq	545340 <_ZN14InGameAppStore6UpdateEi+0x1340>
  545248:	e5940010 	ldr	r0, [r4, #16]
  54524c:	eb14729b 	bl	a61cc0 <_ZNK3iap10InAppStore8GetStateEv>
  545250:	e3700001 	cmn	r0, #1	; 0x1
  545254:	1affffb9 	bne	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  545258:	e3e03001 	mvn	r3, #1	; 0x1
  54525c:	e584300c 	str	r3, [r4, #12]
  545260:	e51f3d38 	ldr	r3, [pc, #-3384]	; 544530 <_ZN14InGameAppStore6UpdateEi+0x530>
  545264:	e3a02001 	mov	r2, #1	; 0x1
  545268:	e7953003 	ldr	r3, [r5, r3]
  54526c:	e5c32000 	strb	r2, [r3]
  545270:	eaffffb2 	b	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  545274:	e5940010 	ldr	r0, [r4, #16]
  545278:	eb1479ab 	bl	a6392c <_ZN3iap10InAppStore5ResetEv>
  54527c:	e3500000 	cmp	r0, #0	; 0x0
  545280:	0affffae 	beq	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  545284:	e3a02001 	mov	r2, #1	; 0x1
  545288:	e5943008 	ldr	r3, [r4, #8]
  54528c:	e584200c 	str	r2, [r4, #12]
  545290:	e5c42000 	strb	r2, [r4]
  545294:	eaffffaa 	b	545144 <_ZN14InGameAppStore6UpdateEi+0x1144>
  545298:	e5d45000 	ldrb	r5, [r4]
  54529c:	e3550000 	cmp	r5, #0	; 0x0
  5452a0:	1affffe0 	bne	545228 <_ZN14InGameAppStore6UpdateEi+0x1228>
  5452a4:	e5940010 	ldr	r0, [r4, #16]
  5452a8:	e1a01005 	mov	r1, r5
  5452ac:	e1a02005 	mov	r2, r5
  5452b0:	eb1472c7 	bl	a61dd4 <_ZNK3iap10InAppStore12GetItemCountEPKcS2_>
  5452b4:	e3500000 	cmp	r0, #0	; 0x0
  5452b8:	daffffa0 	ble	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  5452bc:	e5940010 	ldr	r0, [r4, #16]
  5452c0:	eb147890 	bl	a63508 <_ZN3iap10InAppStore21GetCurrentTransactionEv>
  5452c4:	e3500000 	cmp	r0, #0	; 0x0
  5452c8:	0affff9c 	beq	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  5452cc:	ebfffa03 	bl	543ae0 <_Z29dismissInAppPurchaseAlertViewv>
  5452d0:	e3a03004 	mov	r3, #4	; 0x4
  5452d4:	e5845008 	str	r5, [r4, #8]
  5452d8:	e584300c 	str	r3, [r4, #12]
  5452dc:	eaffffa1 	b	545168 <_ZN14InGameAppStore6UpdateEi+0x1168>
  5452e0:	e28d0fdd 	add	r0, sp, #884	; 0x374
  5452e4:	e5941010 	ldr	r1, [r4, #16]
  5452e8:	eb1479c2 	bl	a639f8 <_ZN3iap10InAppStore17GetLastServerDateEv>
  5452ec:	e59d1374 	ldr	r1, [sp, #884]
  5452f0:	e2840018 	add	r0, r4, #24	; 0x18
  5452f4:	ebfacb6a 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5452f8:	e28d1fe3 	add	r1, sp, #908	; 0x38c
  5452fc:	e2507000 	subs	r7, r0, #0	; 0x0
  545300:	13a07001 	movne	r7, #1	; 0x1
  545304:	e59d0374 	ldr	r0, [sp, #884]
  545308:	e240000c 	sub	r0, r0, #12	; 0xc
  54530c:	eb1ca319 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545310:	e59d0378 	ldr	r0, [sp, #888]
  545314:	e28d1fe2 	add	r1, sp, #904	; 0x388
  545318:	e240000c 	sub	r0, r0, #12	; 0xc
  54531c:	eb1ca315 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  545320:	e3570000 	cmp	r7, #0	; 0x0
  545324:	0afffb50 	beq	54406c <_ZN14InGameAppStore6UpdateEi+0x6c>
  545328:	eaffff98 	b	545190 <_ZN14InGameAppStore6UpdateEi+0x1190>
  54532c:	e28d3fcf 	add	r3, sp, #828	; 0x33c
  545330:	e1a00009 	mov	r0, r9
  545334:	ebfb31cb 	bl	411a68 <_ZNSt8_Rb_treeIiSt4pairIKiPN4slim7XmlNodeEESt10_Select1stIS5_ESt4lessIiESaIS5_EE10_M_insert_EPKSt18_Rb_tree_node_baseSE_RKS5_>
  545338:	e1a03000 	mov	r3, r0
  54533c:	eafffcc0 	b	544644 <_ZN14InGameAppStore6UpdateEi+0x644>
  545340:	e3a01000 	mov	r1, #0	; 0x0
  545344:	e3a03003 	mov	r3, #3	; 0x3
  545348:	e5c41000 	strb	r1, [r4]
  54534c:	e1a02001 	mov	r2, r1
  545350:	e584300c 	str	r3, [r4, #12]
  545354:	e5940010 	ldr	r0, [r4, #16]
  545358:	eb14729d 	bl	a61dd4 <_ZNK3iap10InAppStore12GetItemCountEPKcS2_>
  54535c:	e3500000 	cmp	r0, #0	; 0x0
  545360:	0affffbe 	beq	545260 <_ZN14InGameAppStore6UpdateEi+0x1260>
  545364:	eaffff75 	b	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  545368:	e59d3014 	ldr	r3, [sp, #20]
  54536c:	eafffbdd 	b	5442e8 <_ZN14InGameAppStore6UpdateEi+0x2e8>
  545370:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  545374:	e34f3fff 	movt	r3, #65535	; 0xffff
  545378:	e1500003 	cmp	r0, r3
  54537c:	aa000015 	bge	5453d8 <_ZN14InGameAppStore6UpdateEi+0x13d8>
  545380:	e30d34e0 	movw	r3, #54496	; 0xd4e0
  545384:	e34f3fff 	movt	r3, #65535	; 0xffff
  545388:	e1500003 	cmp	r0, r3
  54538c:	0a00011f 	beq	545810 <_ZN14InGameAppStore6UpdateEi+0x1810>
  545390:	e2803c2b 	add	r3, r0, #11008	; 0x2b00
  545394:	e2833020 	add	r3, r3, #32	; 0x20
  545398:	e3530001 	cmp	r3, #1	; 0x1
  54539c:	9a000126 	bls	54583c <_ZN14InGameAppStore6UpdateEi+0x183c>
  5453a0:	e30d34f9 	movw	r3, #54521	; 0xd4f9
  5453a4:	e34f3fff 	movt	r3, #65535	; 0xffff
  5453a8:	e1500003 	cmp	r0, r3
  5453ac:	0a00013a 	beq	54589c <_ZN14InGameAppStore6UpdateEi+0x189c>
  5453b0:	e5943004 	ldr	r3, [r4, #4]
  5453b4:	e3530002 	cmp	r3, #2	; 0x2
  5453b8:	ca0000d7 	bgt	54571c <_ZN14InGameAppStore6UpdateEi+0x171c>
  5453bc:	e1a01007 	mov	r1, r7
  5453c0:	e5940010 	ldr	r0, [r4, #16]
  5453c4:	eb147956 	bl	a63924 <_ZN3iap10InAppStore20ReprocessTransactionEPNS_20StoreTransactionInfoE>
  5453c8:	e5943004 	ldr	r3, [r4, #4]
  5453cc:	e2833001 	add	r3, r3, #1	; 0x1
  5453d0:	e5843004 	str	r3, [r4, #4]
  5453d4:	eaffff59 	b	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  5453d8:	e3700004 	cmn	r0, #4	; 0x4
  5453dc:	e3a03006 	mov	r3, #6	; 0x6
  5453e0:	e584300c 	str	r3, [r4, #12]
  5453e4:	0a000001 	beq	5453f0 <_ZN14InGameAppStore6UpdateEi+0x13f0>
  5453e8:	e3a00000 	mov	r0, #0	; 0x0
  5453ec:	ebfffa1c 	bl	543c64 <_Z22showTransactionSuccessb>
  5453f0:	e1a01007 	mov	r1, r7
  5453f4:	e5940010 	ldr	r0, [r4, #16]
  5453f8:	e3a02000 	mov	r2, #0	; 0x0
  5453fc:	eb147929 	bl	a638a8 <_ZN3iap10InAppStore19CompleteTransactionEPNS_20StoreTransactionInfoEb>
  545400:	eaffff4e 	b	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  545404:	e59d336c 	ldr	r3, [sp, #876]
  545408:	e3a02002 	mov	r2, #2	; 0x2
  54540c:	e5832004 	str	r2, [r3, #4]
  545410:	eaffff06 	b	545030 <_ZN14InGameAppStore6UpdateEi+0x1030>
  545414:	e1a03008 	mov	r3, r8
  545418:	eafffec6 	b	544f38 <_ZN14InGameAppStore6UpdateEi+0xf38>
  54541c:	e1a03008 	mov	r3, r8
  545420:	eafffeaa 	b	544ed0 <_ZN14InGameAppStore6UpdateEi+0xed0>
  545424:	e1a03008 	mov	r3, r8
  545428:	eafffe8e 	b	544e68 <_ZN14InGameAppStore6UpdateEi+0xe68>
  54542c:	e1a03008 	mov	r3, r8
  545430:	eafffe72 	b	544e00 <_ZN14InGameAppStore6UpdateEi+0xe00>
  545434:	e1a03008 	mov	r3, r8
  545438:	eafffe56 	b	544d98 <_ZN14InGameAppStore6UpdateEi+0xd98>
  54543c:	e1a03008 	mov	r3, r8
  545440:	eafffe3a 	b	544d30 <_ZN14InGameAppStore6UpdateEi+0xd30>
  545444:	e1a03008 	mov	r3, r8
  545448:	eafffe1e 	b	544cc8 <_ZN14InGameAppStore6UpdateEi+0xcc8>
  54544c:	e1a03008 	mov	r3, r8
  545450:	eafffe02 	b	544c60 <_ZN14InGameAppStore6UpdateEi+0xc60>
  545454:	e1a03008 	mov	r3, r8
  545458:	eafffde6 	b	544bf8 <_ZN14InGameAppStore6UpdateEi+0xbf8>
  54545c:	e28d8c03 	add	r8, sp, #768	; 0x300
  545460:	e3a01000 	mov	r1, #0	; 0x0
  545464:	e1a00008 	mov	r0, r8
  545468:	e28d2e16 	add	r2, sp, #352	; 0x160
  54546c:	e58d200c 	str	r2, [sp, #12]
  545470:	eb1561f2 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  545474:	e51f1f48 	ldr	r1, [pc, #-3912]	; 544534 <_ZN14InGameAppStore6UpdateEi+0x534>
  545478:	e1a00008 	mov	r0, r8
  54547c:	e28dcd05 	add	ip, sp, #320	; 0x140
  545480:	e28d3e15 	add	r3, sp, #336	; 0x150
  545484:	e08f1001 	add	r1, pc, r1
  545488:	e58dc01c 	str	ip, [sp, #28]
  54548c:	e58d3010 	str	r3, [sp, #16]
  545490:	eb156a87 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  545494:	e28d3e11 	add	r3, sp, #272	; 0x110
  545498:	e58d302c 	str	r3, [sp, #44]
  54549c:	e59d336c 	ldr	r3, [sp, #876]
  5454a0:	e28dee13 	add	lr, sp, #304	; 0x130
  5454a4:	e28d1e12 	add	r1, sp, #288	; 0x120
  5454a8:	e58de020 	str	lr, [sp, #32]
  5454ac:	e58d1028 	str	r1, [sp, #40]
  5454b0:	e5931004 	ldr	r1, [r3, #4]
  5454b4:	e1a02000 	mov	r2, r0
  5454b8:	e59d000c 	ldr	r0, [sp, #12]
  5454bc:	e58d2008 	str	r2, [sp, #8]
  5454c0:	eb156212 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5454c4:	e59d2008 	ldr	r2, [sp, #8]
  5454c8:	e59d100c 	ldr	r1, [sp, #12]
  5454cc:	e1a00002 	mov	r0, r2
  5454d0:	eb15660c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5454d4:	e59d000c 	ldr	r0, [sp, #12]
  5454d8:	eb156559 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5454dc:	e51f1fac 	ldr	r1, [pc, #-4012]	; 544538 <_ZN14InGameAppStore6UpdateEi+0x538>
  5454e0:	e1a00008 	mov	r0, r8
  5454e4:	e08f1001 	add	r1, pc, r1
  5454e8:	eb156a71 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5454ec:	e59d1018 	ldr	r1, [sp, #24]
  5454f0:	eb156604 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5454f4:	e51f1fc0 	ldr	r1, [pc, #-4032]	; 54453c <_ZN14InGameAppStore6UpdateEi+0x53c>
  5454f8:	e1a00008 	mov	r0, r8
  5454fc:	e08f1001 	add	r1, pc, r1
  545500:	eb156a6b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  545504:	e51f3fcc 	ldr	r3, [pc, #-4044]	; 544540 <_ZN14InGameAppStore6UpdateEi+0x540>
  545508:	e7953003 	ldr	r3, [r5, r3]
  54550c:	e5931000 	ldr	r1, [r3]
  545510:	e1a02000 	mov	r2, r0
  545514:	e59d0010 	ldr	r0, [sp, #16]
  545518:	e58d2008 	str	r2, [sp, #8]
  54551c:	eb1561fb 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  545520:	e59d2008 	ldr	r2, [sp, #8]
  545524:	e59d1010 	ldr	r1, [sp, #16]
  545528:	e1a00002 	mov	r0, r2
  54552c:	eb1565f5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  545530:	e59d0010 	ldr	r0, [sp, #16]
  545534:	eb156542 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  545538:	e59f13c0 	ldr	r1, [pc, #960]	; 545900 <_ZN14InGameAppStore6UpdateEi+0x1900>
  54553c:	e1a00008 	mov	r0, r8
  545540:	e08f1001 	add	r1, pc, r1
  545544:	eb156a5a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  545548:	e59a108c 	ldr	r1, [sl, #140]
  54554c:	e1a03000 	mov	r3, r0
  545550:	e59d001c 	ldr	r0, [sp, #28]
  545554:	e58d3000 	str	r3, [sp]
  545558:	eb1561ec 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  54555c:	e59d3000 	ldr	r3, [sp]
  545560:	e59d101c 	ldr	r1, [sp, #28]
  545564:	e1a00003 	mov	r0, r3
  545568:	eb1565e6 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  54556c:	e59d001c 	ldr	r0, [sp, #28]
  545570:	eb156533 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  545574:	e59f1388 	ldr	r1, [pc, #904]	; 545904 <_ZN14InGameAppStore6UpdateEi+0x1904>
  545578:	e1a00008 	mov	r0, r8
  54557c:	e08f1001 	add	r1, pc, r1
  545580:	eb156a4b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  545584:	e59a200c 	ldr	r2, [sl, #12]
  545588:	e59a1008 	ldr	r1, [sl, #8]
  54558c:	e0611002 	rsb	r1, r1, r2
  545590:	e1a01141 	asr	r1, r1, #2
  545594:	e1a03000 	mov	r3, r0
  545598:	e59d0020 	ldr	r0, [sp, #32]
  54559c:	e58d3000 	str	r3, [sp]
  5455a0:	eb1561da 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5455a4:	e59d3000 	ldr	r3, [sp]
  5455a8:	e59d1020 	ldr	r1, [sp, #32]
  5455ac:	e1a00003 	mov	r0, r3
  5455b0:	eb1565d4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5455b4:	e59d0020 	ldr	r0, [sp, #32]
  5455b8:	eb156521 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  5455bc:	e59f1344 	ldr	r1, [pc, #836]	; 545908 <_ZN14InGameAppStore6UpdateEi+0x1908>
  5455c0:	e1a00008 	mov	r0, r8
  5455c4:	e08f1001 	add	r1, pc, r1
  5455c8:	eb156a39 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  5455cc:	e59a2018 	ldr	r2, [sl, #24]
  5455d0:	e59a1014 	ldr	r1, [sl, #20]
  5455d4:	e0611002 	rsb	r1, r1, r2
  5455d8:	e1a01141 	asr	r1, r1, #2
  5455dc:	e1a03000 	mov	r3, r0
  5455e0:	e59d0028 	ldr	r0, [sp, #40]
  5455e4:	e58d3000 	str	r3, [sp]
  5455e8:	eb1561c8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  5455ec:	e59d3000 	ldr	r3, [sp]
  5455f0:	e59d1028 	ldr	r1, [sp, #40]
  5455f4:	e1a00003 	mov	r0, r3
  5455f8:	eb1565c2 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5455fc:	e59d0028 	ldr	r0, [sp, #40]
  545600:	eb15650f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  545604:	e59f1300 	ldr	r1, [pc, #768]	; 54590c <_ZN14InGameAppStore6UpdateEi+0x190c>
  545608:	e1a00008 	mov	r0, r8
  54560c:	e08f1001 	add	r1, pc, r1
  545610:	eb156a27 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  545614:	e58d000c 	str	r0, [sp, #12]
  545618:	e59a2034 	ldr	r2, [sl, #52]
  54561c:	e59a1038 	ldr	r1, [sl, #56]
  545620:	e59ac03c 	ldr	ip, [sl, #60]
  545624:	e59a3044 	ldr	r3, [sl, #68]
  545628:	e59ae030 	ldr	lr, [sl, #48]
  54562c:	e0623003 	rsb	r3, r2, r3
  545630:	e06c2001 	rsb	r2, ip, r1
  545634:	e59a1028 	ldr	r1, [sl, #40]
  545638:	e1a03143 	asr	r3, r3, #2
  54563c:	e1a02142 	asr	r2, r2, #2
  545640:	e061c00e 	rsb	ip, r1, lr
  545644:	e2433001 	sub	r3, r3, #1	; 0x1
  545648:	e59d002c 	ldr	r0, [sp, #44]
  54564c:	e082214c 	add	r2, r2, ip, asr #2
  545650:	e0821383 	add	r1, r2, r3, lsl #7
  545654:	eb1561ad 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  545658:	e59d102c 	ldr	r1, [sp, #44]
  54565c:	e59d000c 	ldr	r0, [sp, #12]
  545660:	eb1565a8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  545664:	e59d002c 	ldr	r0, [sp, #44]
  545668:	eb1564f5 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  54566c:	e1a0000a 	mov	r0, sl
  545670:	e1a01008 	mov	r1, r8
  545674:	e3a02001 	mov	r2, #1	; 0x1
  545678:	eb1bad7f 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  54567c:	e1a00008 	mov	r0, r8
  545680:	eb1564ef 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  545684:	eafffe73 	b	545058 <_ZN14InGameAppStore6UpdateEi+0x1058>
  545688:	e1a03008 	mov	r3, r8
  54568c:	eafffd3f 	b	544b90 <_ZN14InGameAppStore6UpdateEi+0xb90>
  545690:	e1a03008 	mov	r3, r8
  545694:	eafffd23 	b	544b28 <_ZN14InGameAppStore6UpdateEi+0xb28>
  545698:	e1a03008 	mov	r3, r8
  54569c:	eafffd07 	b	544ac0 <_ZN14InGameAppStore6UpdateEi+0xac0>
  5456a0:	e1a03008 	mov	r3, r8
  5456a4:	eafffceb 	b	544a58 <_ZN14InGameAppStore6UpdateEi+0xa58>
  5456a8:	e1a03008 	mov	r3, r8
  5456ac:	eafffccf 	b	5449f0 <_ZN14InGameAppStore6UpdateEi+0x9f0>
  5456b0:	e1a03008 	mov	r3, r8
  5456b4:	eafffcb3 	b	544988 <_ZN14InGameAppStore6UpdateEi+0x988>
  5456b8:	e1a03008 	mov	r3, r8
  5456bc:	eafffc97 	b	544920 <_ZN14InGameAppStore6UpdateEi+0x920>
  5456c0:	e1a03008 	mov	r3, r8
  5456c4:	eafffc7a 	b	5448b4 <_ZN14InGameAppStore6UpdateEi+0x8b4>
  5456c8:	0afffbdd 	beq	544644 <_ZN14InGameAppStore6UpdateEi+0x644>
  5456cc:	e59a3064 	ldr	r3, [sl, #100]
  5456d0:	e1580003 	cmp	r8, r3
  5456d4:	0a000083 	beq	5458e8 <_ZN14InGameAppStore6UpdateEi+0x18e8>
  5456d8:	e1a00008 	mov	r0, r8
  5456dc:	eb1be6f8 	bl	c3f2c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7188>
  5456e0:	e59d333c 	ldr	r3, [sp, #828]
  5456e4:	e5902010 	ldr	r2, [r0, #16]
  5456e8:	e1a01000 	mov	r1, r0
  5456ec:	e1530002 	cmp	r3, r2
  5456f0:	aa000076 	bge	5458d0 <_ZN14InGameAppStore6UpdateEi+0x18d0>
  5456f4:	e598300c 	ldr	r3, [r8, #12]
  5456f8:	e3530000 	cmp	r3, #0	; 0x0
  5456fc:	1afffbcb 	bne	544630 <_ZN14InGameAppStore6UpdateEi+0x630>
  545700:	e1a01003 	mov	r1, r3
  545704:	e1a00009 	mov	r0, r9
  545708:	e28d3fcf 	add	r3, sp, #828	; 0x33c
  54570c:	e1a02008 	mov	r2, r8
  545710:	ebfb30d4 	bl	411a68 <_ZNSt8_Rb_treeIiSt4pairIKiPN4slim7XmlNodeEESt10_Select1stIS5_ESt4lessIiESaIS5_EE10_M_insert_EPKSt18_Rb_tree_node_baseSE_RKS5_>
  545714:	e1a03000 	mov	r3, r0
  545718:	eafffbc9 	b	544644 <_ZN14InGameAppStore6UpdateEi+0x644>
  54571c:	e3a03006 	mov	r3, #6	; 0x6
  545720:	e3a00000 	mov	r0, #0	; 0x0
  545724:	e584300c 	str	r3, [r4, #12]
  545728:	ebfff94d 	bl	543c64 <_Z22showTransactionSuccessb>
  54572c:	e1a01007 	mov	r1, r7
  545730:	e5940010 	ldr	r0, [r4, #16]
  545734:	e3a02000 	mov	r2, #0	; 0x0
  545738:	eb14785a 	bl	a638a8 <_ZN3iap10InAppStore19CompleteTransactionEPNS_20StoreTransactionInfoEb>
  54573c:	eafffe7f 	b	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  545740:	e59f11c8 	ldr	r1, [pc, #456]	; 545910 <_ZN14InGameAppStore6UpdateEi+0x1910>
  545744:	e1a00009 	mov	r0, r9
  545748:	e28d2fda 	add	r2, sp, #872	; 0x368
  54574c:	e58d200c 	str	r2, [sp, #12]
  545750:	e08f1001 	add	r1, pc, r1
  545754:	e28d8e17 	add	r8, sp, #368	; 0x170
  545758:	eb1569d5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  54575c:	e3a01000 	mov	r1, #0	; 0x0
  545760:	e1a03000 	mov	r3, r0
  545764:	e1a00008 	mov	r0, r8
  545768:	e58d3000 	str	r3, [sp]
  54576c:	eb156167 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  545770:	e59d3000 	ldr	r3, [sp]
  545774:	e1a01008 	mov	r1, r8
  545778:	e1a00003 	mov	r0, r3
  54577c:	eb156561 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  545780:	e1a00008 	mov	r0, r8
  545784:	eb1564ae 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  545788:	e59f1184 	ldr	r1, [pc, #388]	; 545914 <_ZN14InGameAppStore6UpdateEi+0x1914>
  54578c:	e59d0018 	ldr	r0, [sp, #24]
  545790:	e08f1001 	add	r1, pc, r1
  545794:	eb1569c6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  545798:	e1a01009 	mov	r1, r9
  54579c:	eb156559 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  5457a0:	e59f1170 	ldr	r1, [pc, #368]	; 545918 <_ZN14InGameAppStore6UpdateEi+0x1918>
  5457a4:	e28d2d0e 	add	r2, sp, #896	; 0x380
  5457a8:	e59d000c 	ldr	r0, [sp, #12]
  5457ac:	e08f1001 	add	r1, pc, r1
  5457b0:	eb1ca459 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5457b4:	e59d3014 	ldr	r3, [sp, #20]
  5457b8:	e59d100c 	ldr	r1, [sp, #12]
  5457bc:	e283000c 	add	r0, r3, #12	; 0xc
  5457c0:	eb1c8655 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  5457c4:	e59d000c 	ldr	r0, [sp, #12]
  5457c8:	eb1ca529 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  5457cc:	e59dc014 	ldr	ip, [sp, #20]
  5457d0:	e3a01000 	mov	r1, #0	; 0x0
  5457d4:	e28c0034 	add	r0, ip, #52	; 0x34
  5457d8:	eb1c0bed 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  5457dc:	e59de014 	ldr	lr, [sp, #20]
  5457e0:	e59d1018 	ldr	r1, [sp, #24]
  5457e4:	e28e0008 	add	r0, lr, #8	; 0x8
  5457e8:	eb15849d 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  5457ec:	eafffe16 	b	54504c <_ZN14InGameAppStore6UpdateEi+0x104c>
  5457f0:	e1a01007 	mov	r1, r7
  5457f4:	e1a0200a 	mov	r2, sl
  5457f8:	e5940010 	ldr	r0, [r4, #16]
  5457fc:	eb147829 	bl	a638a8 <_ZN3iap10InAppStore19CompleteTransactionEPNS_20StoreTransactionInfoEb>
  545800:	e1a0000a 	mov	r0, sl
  545804:	ebfff916 	bl	543c64 <_Z22showTransactionSuccessb>
  545808:	e5943008 	ldr	r3, [r4, #8]
  54580c:	eafffe4c 	b	545144 <_ZN14InGameAppStore6UpdateEi+0x1144>
  545810:	e1a01007 	mov	r1, r7
  545814:	e5940010 	ldr	r0, [r4, #16]
  545818:	e3a02000 	mov	r2, #0	; 0x0
  54581c:	eb147821 	bl	a638a8 <_ZN3iap10InAppStore19CompleteTransactionEPNS_20StoreTransactionInfoEb>
  545820:	e3a03006 	mov	r3, #6	; 0x6
  545824:	e584300c 	str	r3, [r4, #12]
  545828:	eafffe44 	b	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  54582c:	e28a0020 	add	r0, sl, #32	; 0x20
  545830:	e28d1fdb 	add	r1, sp, #876	; 0x36c
  545834:	ebfb29b4 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  545838:	eafffe28 	b	5450e0 <_ZN14InGameAppStore6UpdateEi+0x10e0>
  54583c:	e1a01007 	mov	r1, r7
  545840:	e5940010 	ldr	r0, [r4, #16]
  545844:	e3a02000 	mov	r2, #0	; 0x0
  545848:	eb147816 	bl	a638a8 <_ZN3iap10InAppStore19CompleteTransactionEPNS_20StoreTransactionInfoEb>
  54584c:	e3a03003 	mov	r3, #3	; 0x3
  545850:	e584300c 	str	r3, [r4, #12]
  545854:	eafffe39 	b	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  545858:	e59a3068 	ldr	r3, [sl, #104]
  54585c:	e1530001 	cmp	r3, r1
  545860:	0a000004 	beq	545878 <_ZN14InGameAppStore6UpdateEi+0x1878>
  545864:	e59a2064 	ldr	r2, [sl, #100]
  545868:	e30233d7 	movw	r3, #9175	; 0x23d7
  54586c:	e5920010 	ldr	r0, [r2, #16]
  545870:	e1500003 	cmp	r0, r3
  545874:	dafffeac 	ble	54532c <_ZN14InGameAppStore6UpdateEi+0x132c>
  545878:	e1a01009 	mov	r1, r9
  54587c:	e28d0fd1 	add	r0, sp, #836	; 0x344
  545880:	e28d2fcf 	add	r2, sp, #828	; 0x33c
  545884:	ebfb3098 	bl	411aec <_ZNSt8_Rb_treeIiSt4pairIKiPN4slim7XmlNodeEESt10_Select1stIS5_ESt4lessIiESaIS5_EE16_M_insert_uniqueERKS5_>
  545888:	e59d3344 	ldr	r3, [sp, #836]
  54588c:	eafffb6c 	b	544644 <_ZN14InGameAppStore6UpdateEi+0x644>
  545890:	e59d0014 	ldr	r0, [sp, #20]
  545894:	eb1c8ff1 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  545898:	eafffe18 	b	545100 <_ZN14InGameAppStore6UpdateEi+0x1100>
  54589c:	e3a03006 	mov	r3, #6	; 0x6
  5458a0:	e1a01007 	mov	r1, r7
  5458a4:	e584300c 	str	r3, [r4, #12]
  5458a8:	e3a02000 	mov	r2, #0	; 0x0
  5458ac:	e5940010 	ldr	r0, [r4, #16]
  5458b0:	eb1477fc 	bl	a638a8 <_ZN3iap10InAppStore19CompleteTransactionEPNS_20StoreTransactionInfoEb>
  5458b4:	eafffe21 	b	545140 <_ZN14InGameAppStore6UpdateEi+0x1140>
  5458b8:	e1a01009 	mov	r1, r9
  5458bc:	e28d0fd3 	add	r0, sp, #844	; 0x34c
  5458c0:	e28d2fcf 	add	r2, sp, #828	; 0x33c
  5458c4:	ebfb3088 	bl	411aec <_ZNSt8_Rb_treeIiSt4pairIKiPN4slim7XmlNodeEESt10_Select1stIS5_ESt4lessIiESaIS5_EE16_M_insert_uniqueERKS5_>
  5458c8:	e59d334c 	ldr	r3, [sp, #844]
  5458cc:	eafffb5c 	b	544644 <_ZN14InGameAppStore6UpdateEi+0x644>
  5458d0:	e1a01009 	mov	r1, r9
  5458d4:	e28d0fd5 	add	r0, sp, #852	; 0x354
  5458d8:	e28d2fcf 	add	r2, sp, #828	; 0x33c
  5458dc:	ebfb3082 	bl	411aec <_ZNSt8_Rb_treeIiSt4pairIKiPN4slim7XmlNodeEESt10_Select1stIS5_ESt4lessIiESaIS5_EE16_M_insert_uniqueERKS5_>
  5458e0:	e59d3354 	ldr	r3, [sp, #852]
  5458e4:	eafffb56 	b	544644 <_ZN14InGameAppStore6UpdateEi+0x644>
  5458e8:	e28d3fcf 	add	r3, sp, #828	; 0x33c
  5458ec:	e1a00009 	mov	r0, r9
  5458f0:	e1a02008 	mov	r2, r8
  5458f4:	ebfb305b 	bl	411a68 <_ZNSt8_Rb_treeIiSt4pairIKiPN4slim7XmlNodeEESt10_Select1stIS5_ESt4lessIiESaIS5_EE10_M_insert_EPKSt18_Rb_tree_node_baseSE_RKS5_>
  5458f8:	e1a03000 	mov	r3, r0
  5458fc:	eafffb50 	b	544644 <_ZN14InGameAppStore6UpdateEi+0x644>
  545900:	007e4e4c 	.word	0x007e4e4c
  545904:	007e4e20 	.word	0x007e4e20
  545908:	007e4df0 	.word	0x007e4df0
  54590c:	007e4dc4 	.word	0x007e4dc4
  545910:	007e4c1c 	.word	0x007e4c1c
  545914:	00858828 	.word	0x00858828
  545918:	0082ed38 	.word	0x0082ed38
