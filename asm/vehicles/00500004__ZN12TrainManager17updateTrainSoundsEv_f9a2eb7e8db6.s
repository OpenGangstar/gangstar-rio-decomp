/* _ZN12TrainManager17updateTrainSoundsEv
 * TrainManager::updateTrainSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4988
 * Address: 0x00500004  Size: 0x354
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4988
 * Status: analysis listing
 */

00500004 <_ZN12TrainManager17updateTrainSoundsEv>:
  500004:	e59f3340 	ldr	r3, [pc, #832]	; 50034c <_ZN12TrainManager17updateTrainSoundsEv+0x348>
  500008:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50000c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  500010:	eef09a00 	fconsts	s19, #0
  500014:	ed9f9acb 	flds	s18, [pc, #812]
  500018:	e79f3003 	ldr	r3, [pc, r3]
  50001c:	e24dd064 	sub	sp, sp, #100	; 0x64
  500020:	e1a0a000 	mov	sl, r0
  500024:	e28d004c 	add	r0, sp, #76	; 0x4c
  500028:	e5933000 	ldr	r3, [r3]
  50002c:	e28d5058 	add	r5, sp, #88	; 0x58
  500030:	e28db040 	add	fp, sp, #64	; 0x40
  500034:	e28d8034 	add	r8, sp, #52	; 0x34
  500038:	e1a01003 	mov	r1, r3
  50003c:	e5933000 	ldr	r3, [r3]
  500040:	e1a0e00f 	mov	lr, pc
  500044:	e593f06c 	ldr	pc, [r3, #108]
  500048:	e58d5058 	str	r5, [sp, #88]
  50004c:	e58d505c 	str	r5, [sp, #92]
  500050:	e59a900c 	ldr	r9, [sl, #12]
  500054:	e59a2010 	ldr	r2, [sl, #16]
  500058:	e1520009 	cmp	r2, r9
  50005c:	0a000050 	beq	5001a4 <_ZN12TrainManager17updateTrainSoundsEv+0x1a0>
  500060:	e4997004 	ldr	r7, [r9], #4
  500064:	e5d7317c 	ldrb	r3, [r7, #380]
  500068:	e3530000 	cmp	r3, #0	; 0x0
  50006c:	0afffff9 	beq	500058 <_ZN12TrainManager17updateTrainSoundsEv+0x54>
  500070:	e1a00007 	mov	r0, r7
  500074:	ebffefff 	bl	4fc078 <_ZN9EngineCar8isMovingEv>
  500078:	e3500000 	cmp	r0, #0	; 0x0
  50007c:	0a000045 	beq	500198 <_ZN12TrainManager17updateTrainSoundsEv+0x194>
  500080:	e5973000 	ldr	r3, [r7]
  500084:	e1a0000b 	mov	r0, fp
  500088:	e1a01007 	mov	r1, r7
  50008c:	e1a0e00f 	mov	lr, pc
  500090:	e593f06c 	ldr	pc, [r3, #108]
  500094:	ed9d7a11 	flds	s14, [sp, #68]
  500098:	eddd7a14 	flds	s15, [sp, #80]
  50009c:	ee777a67 	fsubs	s15, s14, s15
  5000a0:	ed9d7a10 	flds	s14, [sp, #64]
  5000a4:	ee678aa7 	fmuls	s17, s15, s15
  5000a8:	eddd7a13 	flds	s15, [sp, #76]
  5000ac:	ee777a67 	fsubs	s15, s14, s15
  5000b0:	ed9d7a12 	flds	s14, [sp, #72]
  5000b4:	ee478aa7 	fmacs	s17, s15, s15
  5000b8:	eddd7a15 	flds	s15, [sp, #84]
  5000bc:	ee777a67 	fsubs	s15, s14, s15
  5000c0:	ee478aa7 	fmacs	s17, s15, s15
  5000c4:	eef48ac9 	fcmpes	s17, s18
  5000c8:	eef1fa10 	fmstat
  5000cc:	5a000009 	bpl	5000f8 <_ZN12TrainManager17updateTrainSoundsEv+0xf4>
  5000d0:	e3a00010 	mov	r0, #16	; 0x10
  5000d4:	ed978a52 	flds	s16, [r7, #328]
  5000d8:	ebfa30a2 	bl	38c368 <_Z11CustomAllocj>
  5000dc:	e1a01005 	mov	r1, r5
  5000e0:	e3700008 	cmn	r0, #8	; 0x8
  5000e4:	1580700c 	strne	r7, [r0, #12]
  5000e8:	1e398ac8 	fsubsne	s16, s19, s16
  5000ec:	1e687a28 	fmulsne	s15, s16, s17
  5000f0:	1dc07a02 	fstsne	s15, [r0, #8]
  5000f4:	eb1cecc9 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  5000f8:	e5976170 	ldr	r6, [r7, #368]
  5000fc:	e5973174 	ldr	r3, [r7, #372]
  500100:	e1a00008 	mov	r0, r8
  500104:	e1530006 	cmp	r3, r6
  500108:	0a000022 	beq	500198 <_ZN12TrainManager17updateTrainSoundsEv+0x194>
  50010c:	e4964004 	ldr	r4, [r6], #4
  500110:	e1a01004 	mov	r1, r4
  500114:	e5943000 	ldr	r3, [r4]
  500118:	e1a0e00f 	mov	lr, pc
  50011c:	e593f06c 	ldr	pc, [r3, #108]
  500120:	ed9d7a0e 	flds	s14, [sp, #56]
  500124:	eddd7a14 	flds	s15, [sp, #80]
  500128:	ee777a67 	fsubs	s15, s14, s15
  50012c:	ed9d7a0d 	flds	s14, [sp, #52]
  500130:	e3a00010 	mov	r0, #16	; 0x10
  500134:	ee678aa7 	fmuls	s17, s15, s15
  500138:	eddd7a13 	flds	s15, [sp, #76]
  50013c:	ee777a67 	fsubs	s15, s14, s15
  500140:	ed9d7a0f 	flds	s14, [sp, #60]
  500144:	ee478aa7 	fmacs	s17, s15, s15
  500148:	eddd7a15 	flds	s15, [sp, #84]
  50014c:	ee777a67 	fsubs	s15, s14, s15
  500150:	ee478aa7 	fmacs	s17, s15, s15
  500154:	eef48ac9 	fcmpes	s17, s18
  500158:	eef1fa10 	fmstat
  50015c:	5affffe6 	bpl	5000fc <_ZN12TrainManager17updateTrainSoundsEv+0xf8>
  500160:	ed978a52 	flds	s16, [r7, #328]
  500164:	ebfa307f 	bl	38c368 <_Z11CustomAllocj>
  500168:	e1a01005 	mov	r1, r5
  50016c:	e1a03000 	mov	r3, r0
  500170:	e3730008 	cmn	r3, #8	; 0x8
  500174:	1583400c 	strne	r4, [r3, #12]
  500178:	1e398ac8 	fsubsne	s16, s19, s16
  50017c:	1e687a28 	fmulsne	s15, s16, s17
  500180:	1dc37a02 	fstsne	s15, [r3, #8]
  500184:	eb1ceca5 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  500188:	e5973174 	ldr	r3, [r7, #372]
  50018c:	e1a00008 	mov	r0, r8
  500190:	e1530006 	cmp	r3, r6
  500194:	1affffdc 	bne	50010c <_ZN12TrainManager17updateTrainSoundsEv+0x108>
  500198:	e59a2010 	ldr	r2, [sl, #16]
  50019c:	e1520009 	cmp	r2, r9
  5001a0:	1affffae 	bne	500060 <_ZN12TrainManager17updateTrainSoundsEv+0x5c>
  5001a4:	e59f31a4 	ldr	r3, [pc, #420]	; 500350 <_ZN12TrainManager17updateTrainSoundsEv+0x34c>
  5001a8:	e79f4003 	ldr	r4, [pc, r3]
  5001ac:	e5948000 	ldr	r8, [r4]
  5001b0:	e3580000 	cmp	r8, #0	; 0x0
  5001b4:	0a000056 	beq	500314 <_ZN12TrainManager17updateTrainSoundsEv+0x310>
  5001b8:	e59a6018 	ldr	r6, [sl, #24]
  5001bc:	e28d9028 	add	r9, sp, #40	; 0x28
  5001c0:	e59a301c 	ldr	r3, [sl, #28]
  5001c4:	e1a0b00d 	mov	fp, sp
  5001c8:	e1530006 	cmp	r3, r6
  5001cc:	0a000039 	beq	5002b8 <_ZN12TrainManager17updateTrainSoundsEv+0x2b4>
  5001d0:	e59d4058 	ldr	r4, [sp, #88]
  5001d4:	e1540005 	cmp	r4, r5
  5001d8:	11a03004 	movne	r3, r4
  5001dc:	1a000006 	bne	5001fc <_ZN12TrainManager17updateTrainSoundsEv+0x1f8>
  5001e0:	ea000045 	b	5002fc <_ZN12TrainManager17updateTrainSoundsEv+0x2f8>
  5001e4:	ed937a02 	flds	s14, [r3, #8]
  5001e8:	edd47a02 	flds	s15, [r4, #8]
  5001ec:	eeb47a67 	fcmps	s14, s15
  5001f0:	eef1fa10 	fmstat
  5001f4:	41a04003 	movmi	r4, r3
  5001f8:	e5933000 	ldr	r3, [r3]
  5001fc:	e1530005 	cmp	r3, r5
  500200:	1afffff7 	bne	5001e4 <_ZN12TrainManager17updateTrainSoundsEv+0x1e0>
  500204:	e594300c 	ldr	r3, [r4, #12]
  500208:	e1a00009 	mov	r0, r9
  50020c:	e1a01003 	mov	r1, r3
  500210:	e5933000 	ldr	r3, [r3]
  500214:	e1a0e00f 	mov	lr, pc
  500218:	e593f06c 	ldr	pc, [r3, #108]
  50021c:	e594300c 	ldr	r3, [r4, #12]
  500220:	e1a00008 	mov	r0, r8
  500224:	e1a01006 	mov	r1, r6
  500228:	e5932148 	ldr	r2, [r3, #328]
  50022c:	eb01087a 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  500230:	e1a00008 	mov	r0, r8
  500234:	e1a01006 	mov	r1, r6
  500238:	eb010868 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  50023c:	e3500000 	cmp	r0, #0	; 0x0
  500240:	1a000028 	bne	5002e8 <_ZN12TrainManager17updateTrainSoundsEv+0x2e4>
  500244:	e1a01006 	mov	r1, r6
  500248:	e1a0000d 	mov	r0, sp
  50024c:	eb1061a8 	bl	9188f4 <_ZN3vox13EmitterHandleC1ERKS0_>
  500250:	eb010920 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  500254:	e2507000 	subs	r7, r0, #0	; 0x0
  500258:	1a00000b 	bne	50028c <_ZN12TrainManager17updateTrainSoundsEv+0x288>
  50025c:	e3a03001 	mov	r3, #1	; 0x1
  500260:	e5c8313c 	strb	r3, [r8, #316]
  500264:	eb10411b 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  500268:	e1a0100d 	mov	r1, sp
  50026c:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  500270:	e3a02001 	mov	r2, #1	; 0x1
  500274:	eb1043e5 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  500278:	e1a00008 	mov	r0, r8
  50027c:	e1a0100d 	mov	r1, sp
  500280:	e1a02009 	mov	r2, r9
  500284:	eb01095d 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  500288:	e5c8713c 	strb	r7, [r8, #316]
  50028c:	e1a0000d 	mov	r0, sp
  500290:	eb106158 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  500294:	e1a00004 	mov	r0, r4
  500298:	e2866028 	add	r6, r6, #40	; 0x28
  50029c:	eb1cec65 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  5002a0:	e1a00004 	mov	r0, r4
  5002a4:	e3a01000 	mov	r1, #0	; 0x0
  5002a8:	ebfa3034 	bl	38c380 <_Z10CustomFreePvi>
  5002ac:	e59a301c 	ldr	r3, [sl, #28]
  5002b0:	e1530006 	cmp	r3, r6
  5002b4:	1affffc5 	bne	5001d0 <_ZN12TrainManager17updateTrainSoundsEv+0x1cc>
  5002b8:	e59d0058 	ldr	r0, [sp, #88]
  5002bc:	e1500005 	cmp	r0, r5
  5002c0:	0a000005 	beq	5002dc <_ZN12TrainManager17updateTrainSoundsEv+0x2d8>
  5002c4:	e5904000 	ldr	r4, [r0]
  5002c8:	e3a01000 	mov	r1, #0	; 0x0
  5002cc:	ebfa302b 	bl	38c380 <_Z10CustomFreePvi>
  5002d0:	e1540005 	cmp	r4, r5
  5002d4:	e1a00004 	mov	r0, r4
  5002d8:	1afffff9 	bne	5002c4 <_ZN12TrainManager17updateTrainSoundsEv+0x2c0>
  5002dc:	e28dd064 	add	sp, sp, #100	; 0x64
  5002e0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5002e4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5002e8:	e1a00008 	mov	r0, r8
  5002ec:	e1a01006 	mov	r1, r6
  5002f0:	e1a02009 	mov	r2, r9
  5002f4:	eb010941 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  5002f8:	eaffffe5 	b	500294 <_ZN12TrainManager17updateTrainSoundsEv+0x290>
  5002fc:	e1a01006 	mov	r1, r6
  500300:	e1a00008 	mov	r0, r8
  500304:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  500308:	e2866028 	add	r6, r6, #40	; 0x28
  50030c:	eb01046c 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  500310:	eaffffe5 	b	5002ac <_ZN12TrainManager17updateTrainSoundsEv+0x2a8>
  500314:	eb1040ef 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  500318:	e59f1034 	ldr	r1, [pc, #52]	; 500354 <_ZN12TrainManager17updateTrainSoundsEv+0x350>
  50031c:	e30021df 	movw	r2, #479	; 0x1df
  500320:	e3a03001 	mov	r3, #1	; 0x1
  500324:	e08f1001 	add	r1, pc, r1
  500328:	e1a06000 	mov	r6, r0
  50032c:	e3a00f56 	mov	r0, #344	; 0x158
  500330:	ebfa2fdd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  500334:	e1a01006 	mov	r1, r6
  500338:	e1a08000 	mov	r8, r0
  50033c:	eb0100b3 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  500340:	e5848000 	str	r8, [r4]
  500344:	eaffff9b 	b	5001b8 <_ZN12TrainManager17updateTrainSoundsEv+0x1b4>
  500348:	4cbebc20 	.word	0x4cbebc20
  50034c:	00988bd4 	.word	0x00988bd4
  500350:	00986dd0 	.word	0x00986dd0
  500354:	00829c14 	.word	0x00829c14
