/* _ZN13GhettoBlaster6UpdateEi
 * GhettoBlaster::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19731
 * Address: 0x004f813c  Size: 0x2c8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19731
 * Status: analysis listing
 */

004f813c <_ZN13GhettoBlaster6UpdateEi>:
  4f813c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4f8140:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4f8144:	e24dd064 	sub	sp, sp, #100	; 0x64
  4f8148:	e1a04000 	mov	r4, r0
  4f814c:	ebfff9b0 	bl	4f6814 <_ZN10GameObject6UpdateEi>
  4f8150:	e59f329c 	ldr	r3, [pc, #668]	; 4f83f4 <_ZN13GhettoBlaster6UpdateEi+0x2b8>
  4f8154:	e79f6003 	ldr	r6, [pc, r3]
  4f8158:	e5965000 	ldr	r5, [r6]
  4f815c:	e3550000 	cmp	r5, #0	; 0x0
  4f8160:	0a000094 	beq	4f83b8 <_ZN13GhettoBlaster6UpdateEi+0x27c>
  4f8164:	e5d430ec 	ldrb	r3, [r4, #236]
  4f8168:	e3530000 	cmp	r3, #0	; 0x0
  4f816c:	1a000038 	bne	4f8254 <_ZN13GhettoBlaster6UpdateEi+0x118>
  4f8170:	eb00250b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4f8174:	eb0027d7 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  4f8178:	e5943000 	ldr	r3, [r4]
  4f817c:	e1a01004 	mov	r1, r4
  4f8180:	e1a02000 	mov	r2, r0
  4f8184:	e28d0054 	add	r0, sp, #84	; 0x54
  4f8188:	ed929a02 	flds	s18, [r2, #8]
  4f818c:	edd28a00 	flds	s17, [r2]
  4f8190:	ed928a01 	flds	s16, [r2, #4]
  4f8194:	e1a0e00f 	mov	lr, pc
  4f8198:	e593f06c 	ldr	pc, [r3, #108]
  4f819c:	eddd7a16 	flds	s15, [sp, #88]
  4f81a0:	ee378ac8 	fsubs	s16, s15, s16
  4f81a4:	ed9d7a15 	flds	s14, [sp, #84]
  4f81a8:	ee687a08 	fmuls	s15, s16, s16
  4f81ac:	ee778a68 	fsubs	s17, s14, s17
  4f81b0:	ed9d7a17 	flds	s14, [sp, #92]
  4f81b4:	ee487aa8 	fmacs	s15, s17, s17
  4f81b8:	ee379a49 	fsubs	s18, s14, s18
  4f81bc:	ed9f7a8a 	flds	s14, [pc, #552]
  4f81c0:	ee497a09 	fmacs	s15, s18, s18
  4f81c4:	eef47ac7 	fcmpes	s15, s14
  4f81c8:	eef1fa10 	fmstat
  4f81cc:	5a000020 	bpl	4f8254 <_ZN13GhettoBlaster6UpdateEi+0x118>
  4f81d0:	e2846f56 	add	r6, r4, #344	; 0x158
  4f81d4:	e1a00005 	mov	r0, r5
  4f81d8:	e1a01006 	mov	r1, r6
  4f81dc:	eb01287f 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4f81e0:	e3500000 	cmp	r0, #0	; 0x0
  4f81e4:	0a000049 	beq	4f8310 <_ZN13GhettoBlaster6UpdateEi+0x1d4>
  4f81e8:	e28d703c 	add	r7, sp, #60	; 0x3c
  4f81ec:	e1a01004 	mov	r1, r4
  4f81f0:	e1a00007 	mov	r0, r7
  4f81f4:	e5943000 	ldr	r3, [r4]
  4f81f8:	e1a0e00f 	mov	lr, pc
  4f81fc:	e593f06c 	ldr	pc, [r3, #108]
  4f8200:	e1a00005 	mov	r0, r5
  4f8204:	e1a01006 	mov	r1, r6
  4f8208:	e1a02007 	mov	r2, r7
  4f820c:	eb01297b 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4f8210:	e59f31e0 	ldr	r3, [pc, #480]	; 4f83f8 <_ZN13GhettoBlaster6UpdateEi+0x2bc>
  4f8214:	e30028b8 	movw	r2, #2232	; 0x8b8
  4f8218:	e3a0ac01 	mov	sl, #256	; 0x100
  4f821c:	e3a0b000 	mov	fp, #0	; 0x0
  4f8220:	e79f3003 	ldr	r3, [pc, r3]
  4f8224:	e5933000 	ldr	r3, [r3]
  4f8228:	e18380d2 	ldrd	r8, [r3, r2]
  4f822c:	e008000a 	and	r0, r8, sl
  4f8230:	e009100b 	and	r1, r9, fp
  4f8234:	e3500c01 	cmp	r0, #256	; 0x100
  4f8238:	0a00000d 	beq	4f8274 <_ZN13GhettoBlaster6UpdateEi+0x138>
  4f823c:	e5d43188 	ldrb	r3, [r4, #392]
  4f8240:	e3530000 	cmp	r3, #0	; 0x0
  4f8244:	1a000054 	bne	4f839c <_ZN13GhettoBlaster6UpdateEi+0x260>
  4f8248:	e28dd064 	add	sp, sp, #100	; 0x64
  4f824c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4f8250:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4f8254:	e1a00005 	mov	r0, r5
  4f8258:	e2841f56 	add	r1, r4, #344	; 0x158
  4f825c:	eb01285f 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4f8260:	e3500000 	cmp	r0, #0	; 0x0
  4f8264:	0afffff7 	beq	4f8248 <_ZN13GhettoBlaster6UpdateEi+0x10c>
  4f8268:	e1a00004 	mov	r0, r4
  4f826c:	eb0000c3 	bl	4f8580 <_ZN13GhettoBlaster14_cleanupSoundsEv>
  4f8270:	eafffff4 	b	4f8248 <_ZN13GhettoBlaster6UpdateEi+0x10c>
  4f8274:	e3510000 	cmp	r1, #0	; 0x0
  4f8278:	1affffef 	bne	4f823c <_ZN13GhettoBlaster6UpdateEi+0x100>
  4f827c:	e3a0a502 	mov	sl, #8388608	; 0x800000
  4f8280:	e3a0b000 	mov	fp, #0	; 0x0
  4f8284:	e008000a 	and	r0, r8, sl
  4f8288:	e009100b 	and	r1, r9, fp
  4f828c:	e3500502 	cmp	r0, #8388608	; 0x800000
  4f8290:	1affffe9 	bne	4f823c <_ZN13GhettoBlaster6UpdateEi+0x100>
  4f8294:	e3510000 	cmp	r1, #0	; 0x0
  4f8298:	1affffe7 	bne	4f823c <_ZN13GhettoBlaster6UpdateEi+0x100>
  4f829c:	e1a00003 	mov	r0, r3
  4f82a0:	e5933000 	ldr	r3, [r3]
  4f82a4:	e1a0e00f 	mov	lr, pc
  4f82a8:	e593f140 	ldr	pc, [r3, #320]
  4f82ac:	e59f3148 	ldr	r3, [pc, #328]	; 4f83fc <_ZN13GhettoBlaster6UpdateEi+0x2c0>
  4f82b0:	e79f3003 	ldr	r3, [pc, r3]
  4f82b4:	e5933010 	ldr	r3, [r3, #16]
  4f82b8:	e5902050 	ldr	r2, [r0, #80]
  4f82bc:	e1a01302 	lsl	r1, r2, #6
  4f82c0:	e0411182 	sub	r1, r1, r2, lsl #3
  4f82c4:	e0833001 	add	r3, r3, r1
  4f82c8:	e5933010 	ldr	r3, [r3, #16]
  4f82cc:	e3530005 	cmp	r3, #5	; 0x5
  4f82d0:	0affffdc 	beq	4f8248 <_ZN13GhettoBlaster6UpdateEi+0x10c>
  4f82d4:	e3520005 	cmp	r2, #5	; 0x5
  4f82d8:	0affffda 	beq	4f8248 <_ZN13GhettoBlaster6UpdateEi+0x10c>
  4f82dc:	e5d43188 	ldrb	r3, [r4, #392]
  4f82e0:	e3530000 	cmp	r3, #0	; 0x0
  4f82e4:	1affffd7 	bne	4f8248 <_ZN13GhettoBlaster6UpdateEi+0x10c>
  4f82e8:	e1a00005 	mov	r0, r5
  4f82ec:	eb012881 	bl	5424f8 <_ZNK12SoundManager12getSfxVolumeEv>
  4f82f0:	e1a01006 	mov	r1, r6
  4f82f4:	e5942184 	ldr	r2, [r4, #388]
  4f82f8:	e5840180 	str	r0, [r4, #384]
  4f82fc:	e1a00005 	mov	r0, r5
  4f8300:	eb012845 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4f8304:	e3a03001 	mov	r3, #1	; 0x1
  4f8308:	e5c43188 	strb	r3, [r4, #392]
  4f830c:	eaffffcd 	b	4f8248 <_ZN13GhettoBlaster6UpdateEi+0x10c>
  4f8310:	e1a00005 	mov	r0, r5
  4f8314:	e1a01006 	mov	r1, r6
  4f8318:	eb012d7d 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  4f831c:	e3500000 	cmp	r0, #0	; 0x0
  4f8320:	1affffb0 	bne	4f81e8 <_ZN13GhettoBlaster6UpdateEi+0xac>
  4f8324:	e2840f42 	add	r0, r4, #264	; 0x108
  4f8328:	e28d8048 	add	r8, sp, #72	; 0x48
  4f832c:	eb011bd9 	bl	53f298 <_ZN22RadioStationController14getNextTrackIdEv>
  4f8330:	e5d43189 	ldrb	r3, [r4, #393]
  4f8334:	e28d7010 	add	r7, sp, #16	; 0x10
  4f8338:	e1a01004 	mov	r1, r4
  4f833c:	e3530000 	cmp	r3, #0	; 0x0
  4f8340:	e5943000 	ldr	r3, [r4]
  4f8344:	e1a0a000 	mov	sl, r0
  4f8348:	1594a18c 	ldrne	sl, [r4, #396]
  4f834c:	e1a00008 	mov	r0, r8
  4f8350:	e1a0e00f 	mov	lr, pc
  4f8354:	e593f06c 	ldr	pc, [r3, #108]
  4f8358:	e1a0200a 	mov	r2, sl
  4f835c:	e1a03008 	mov	r3, r8
  4f8360:	e1a00007 	mov	r0, r7
  4f8364:	e1a01005 	mov	r1, r5
  4f8368:	eddf7a20 	flds	s15, [pc, #128]
  4f836c:	e3a0c000 	mov	ip, #0	; 0x0
  4f8370:	edcd7a02 	fsts	s15, [sp, #8]
  4f8374:	e58dc000 	str	ip, [sp]
  4f8378:	e3a0c001 	mov	ip, #1	; 0x1
  4f837c:	e58dc004 	str	ip, [sp, #4]
  4f8380:	eb0093b8 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f8384:	e1a00006 	mov	r0, r6
  4f8388:	e1a01007 	mov	r1, r7
  4f838c:	eb10817c 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4f8390:	e1a00007 	mov	r0, r7
  4f8394:	eb108117 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f8398:	eaffff9c 	b	4f8210 <_ZN13GhettoBlaster6UpdateEi+0xd4>
  4f839c:	e1a00005 	mov	r0, r5
  4f83a0:	e1a01006 	mov	r1, r6
  4f83a4:	e5942180 	ldr	r2, [r4, #384]
  4f83a8:	eb01281b 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4f83ac:	e3a03000 	mov	r3, #0	; 0x0
  4f83b0:	e5c43188 	strb	r3, [r4, #392]
  4f83b4:	eaffffa3 	b	4f8248 <_ZN13GhettoBlaster6UpdateEi+0x10c>
  4f83b8:	eb1060c6 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4f83bc:	e59f103c 	ldr	r1, [pc, #60]	; 4f8400 <_ZN13GhettoBlaster6UpdateEi+0x2c4>
  4f83c0:	e30021df 	movw	r2, #479	; 0x1df
  4f83c4:	e3a03001 	mov	r3, #1	; 0x1
  4f83c8:	e08f1001 	add	r1, pc, r1
  4f83cc:	e1a07000 	mov	r7, r0
  4f83d0:	e3a00f56 	mov	r0, #344	; 0x158
  4f83d4:	ebfa4fb4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f83d8:	e1a01007 	mov	r1, r7
  4f83dc:	e1a05000 	mov	r5, r0
  4f83e0:	eb01208a 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4f83e4:	e5865000 	str	r5, [r6]
  4f83e8:	eaffff5d 	b	4f8164 <_ZN13GhettoBlaster6UpdateEi+0x28>
  4f83ec:	4bbebc20 	.word	0x4bbebc20
  4f83f0:	00000000 	.word	0x00000000
  4f83f4:	0098ee24 	.word	0x0098ee24
  4f83f8:	009909cc 	.word	0x009909cc
  4f83fc:	009907f4 	.word	0x009907f4
  4f8400:	00831b70 	.word	0x00831b70
