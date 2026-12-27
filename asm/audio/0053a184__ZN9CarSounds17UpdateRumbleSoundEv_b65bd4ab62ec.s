/* _ZN9CarSounds17UpdateRumbleSoundEv
 * CarSounds::UpdateRumbleSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10466
 * Address: 0x0053a184  Size: 0x2dc
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10466
 * Status: analysis listing
 */

0053a184 <_ZN9CarSounds17UpdateRumbleSoundEv>:
  53a184:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  53a188:	ed2d8b02 	vstmdb	sp!, {d8}
  53a18c:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  53a190:	e1a04000 	mov	r4, r0
  53a194:	eb0f594f 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  53a198:	e2845e75 	add	r5, r4, #1872	; 0x750
  53a19c:	e59f72b4 	ldr	r7, [pc, #692]	; 53a458 <_ZN9CarSounds17UpdateRumbleSoundEv+0x2d4>
  53a1a0:	e1a01005 	mov	r1, r5
  53a1a4:	e5949784 	ldr	r9, [r4, #1924]
  53a1a8:	e594a050 	ldr	sl, [r4, #80]
  53a1ac:	e08f7007 	add	r7, pc, r7
  53a1b0:	e594b788 	ldr	fp, [r4, #1928]
  53a1b4:	e1a06000 	mov	r6, r0
  53a1b8:	eb0f5c86 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  53a1bc:	e2508000 	subs	r8, r0, #0	; 0x0
  53a1c0:	0a000063 	beq	53a354 <_ZN9CarSounds17UpdateRumbleSoundEv+0x1d0>
  53a1c4:	e5943048 	ldr	r3, [r4, #72]
  53a1c8:	e06a9009 	rsb	r9, sl, r9
  53a1cc:	e1590003 	cmp	r9, r3
  53a1d0:	ca00006d 	bgt	53a38c <_ZN9CarSounds17UpdateRumbleSoundEv+0x208>
  53a1d4:	e08ba00a 	add	sl, fp, sl
  53a1d8:	e15a0003 	cmp	sl, r3
  53a1dc:	ba00006a 	blt	53a38c <_ZN9CarSounds17UpdateRumbleSoundEv+0x208>
  53a1e0:	e2843e79 	add	r3, r4, #1936	; 0x790
  53a1e4:	edd47a1c 	flds	s15, [r4, #112]
  53a1e8:	edd36a00 	flds	s13, [r3]
  53a1ec:	ee767aa7 	fadds	s15, s13, s15
  53a1f0:	ed947a17 	flds	s14, [r4, #92]
  53a1f4:	eeb47ae7 	fcmpes	s14, s15
  53a1f8:	eef1fa10 	fmstat
  53a1fc:	5a000062 	bpl	53a38c <_ZN9CarSounds17UpdateRumbleSoundEv+0x208>
  53a200:	e1a00006 	mov	r0, r6
  53a204:	e1a01005 	mov	r1, r5
  53a208:	eb0f5c64 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53a20c:	e250e000 	subs	lr, r0, #0	; 0x0
  53a210:	1a000018 	bne	53a278 <_ZN9CarSounds17UpdateRumbleSoundEv+0xf4>
  53a214:	e5d4c014 	ldrb	ip, [r4, #20]
  53a218:	e35c0000 	cmp	ip, #0	; 0x0
  53a21c:	0a000072 	beq	53a3ec <_ZN9CarSounds17UpdateRumbleSoundEv+0x268>
  53a220:	e28d7008 	add	r7, sp, #8	; 0x8
  53a224:	e2842e72 	add	r2, r4, #1824	; 0x720
  53a228:	e594303c 	ldr	r3, [r4, #60]
  53a22c:	e1a00007 	mov	r0, r7
  53a230:	e2822008 	add	r2, r2, #8	; 0x8
  53a234:	e1a01006 	mov	r1, r6
  53a238:	e58de000 	str	lr, [sp]
  53a23c:	eb0f5b6a 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  53a240:	e1a01007 	mov	r1, r7
  53a244:	e1a00005 	mov	r0, r5
  53a248:	eb0f79cd 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  53a24c:	e1a00007 	mov	r0, r7
  53a250:	eb0f7968 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53a254:	e1a00006 	mov	r0, r6
  53a258:	e1a01005 	mov	r1, r5
  53a25c:	eb0f5c4f 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53a260:	e3500000 	cmp	r0, #0	; 0x0
  53a264:	0a000037 	beq	53a348 <_ZN9CarSounds17UpdateRumbleSoundEv+0x1c4>
  53a268:	e1a00006 	mov	r0, r6
  53a26c:	e1a01005 	mov	r1, r5
  53a270:	e2842018 	add	r2, r4, #24	; 0x18
  53a274:	eb0f5cad 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  53a278:	e2843d1e 	add	r3, r4, #1920	; 0x780
  53a27c:	edd47a17 	flds	s15, [r4, #92]
  53a280:	e283300c 	add	r3, r3, #12	; 0xc
  53a284:	edd36a00 	flds	s13, [r3]
  53a288:	eef47ae6 	fcmpes	s15, s13
  53a28c:	e2843e77 	add	r3, r4, #1904	; 0x770
  53a290:	e2833008 	add	r3, r3, #8	; 0x8
  53a294:	ed946a03 	flds	s12, [r4, #12]
  53a298:	ed937a00 	flds	s14, [r3]
  53a29c:	eef1fa10 	fmstat
  53a2a0:	ee267a07 	fmuls	s14, s12, s14
  53a2a4:	9a000005 	bls	53a2c0 <_ZN9CarSounds17UpdateRumbleSoundEv+0x13c>
  53a2a8:	e2843e79 	add	r3, r4, #1936	; 0x790
  53a2ac:	ed936a00 	flds	s12, [r3]
  53a2b0:	eef47ac6 	fcmpes	s15, s12
  53a2b4:	eef1fa10 	fmstat
  53a2b8:	4a000054 	bmi	53a410 <_ZN9CarSounds17UpdateRumbleSoundEv+0x28c>
  53a2bc:	ed9f7a64 	flds	s14, [pc, #400]
  53a2c0:	e5942780 	ldr	r2, [r4, #1920]
  53a2c4:	e5943048 	ldr	r3, [r4, #72]
  53a2c8:	e1530002 	cmp	r3, r2
  53a2cc:	ae172a10 	fmrsge	r2, s14
  53a2d0:	aa000003 	bge	53a2e4 <_ZN9CarSounds17UpdateRumbleSoundEv+0x160>
  53a2d4:	e5941784 	ldr	r1, [r4, #1924]
  53a2d8:	e1530001 	cmp	r3, r1
  53a2dc:	d3a02000 	movle	r2, #0	; 0x0
  53a2e0:	ca000054 	bgt	53a438 <_ZN9CarSounds17UpdateRumbleSoundEv+0x2b4>
  53a2e4:	e5d43725 	ldrb	r3, [r4, #1829]
  53a2e8:	e1a00006 	mov	r0, r6
  53a2ec:	e1a01005 	mov	r1, r5
  53a2f0:	e3530000 	cmp	r3, #0	; 0x0
  53a2f4:	1d947a12 	fldsne	s14, [r4, #72]
  53a2f8:	1594377c 	ldrne	r3, [r4, #1916]
  53a2fc:	1eb87ac7 	fsitosne	s14, s14
  53a300:	1e073a90 	fmsrne	s15, r3
  53a304:	e3a03000 	mov	r3, #0	; 0x0
  53a308:	1ef87ae7 	fsitosne	s15, s15
  53a30c:	1e878a27 	fdivsne	s16, s14, s15
  53a310:	0eb78a00 	fconstseq	s16, #112
  53a314:	eb0f5b7f 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  53a318:	e1a00006 	mov	r0, r6
  53a31c:	e1a01005 	mov	r1, r5
  53a320:	e5943010 	ldr	r3, [r4, #16]
  53a324:	ee182a10 	fmrs	r2, s16
  53a328:	eb0f5b91 	bl	911174 <_ZN3vox9VoxEngine8SetPitchERNS_13EmitterHandleEff>
  53a32c:	e3580000 	cmp	r8, #0	; 0x0
  53a330:	1a000004 	bne	53a348 <_ZN9CarSounds17UpdateRumbleSoundEv+0x1c4>
  53a334:	e1a00006 	mov	r0, r6
  53a338:	e1a01005 	mov	r1, r5
  53a33c:	e3a02001 	mov	r2, #1	; 0x1
  53a340:	e3a03000 	mov	r3, #0	; 0x0
  53a344:	eb0f5bb1 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  53a348:	e28dd05c 	add	sp, sp, #92	; 0x5c
  53a34c:	ecbd8b02 	vldmia	sp!, {d8}
  53a350:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  53a354:	e5943048 	ldr	r3, [r4, #72]
  53a358:	e5942784 	ldr	r2, [r4, #1924]
  53a35c:	e1530002 	cmp	r3, r2
  53a360:	bafffff8 	blt	53a348 <_ZN9CarSounds17UpdateRumbleSoundEv+0x1c4>
  53a364:	e5942788 	ldr	r2, [r4, #1928]
  53a368:	e1530002 	cmp	r3, r2
  53a36c:	cafffff5 	bgt	53a348 <_ZN9CarSounds17UpdateRumbleSoundEv+0x1c4>
  53a370:	e2843e79 	add	r3, r4, #1936	; 0x790
  53a374:	ed947a17 	flds	s14, [r4, #92]
  53a378:	edd37a00 	flds	s15, [r3]
  53a37c:	eeb47ae7 	fcmpes	s14, s15
  53a380:	eef1fa10 	fmstat
  53a384:	4affff9d 	bmi	53a200 <_ZN9CarSounds17UpdateRumbleSoundEv+0x7c>
  53a388:	eaffffee 	b	53a348 <_ZN9CarSounds17UpdateRumbleSoundEv+0x1c4>
  53a38c:	e1a00006 	mov	r0, r6
  53a390:	e1a01005 	mov	r1, r5
  53a394:	e3a02000 	mov	r2, #0	; 0x0
  53a398:	e28d4058 	add	r4, sp, #88	; 0x58
  53a39c:	eb0f5ba2 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  53a3a0:	e59f20b4 	ldr	r2, [pc, #180]	; 53a45c <_ZN9CarSounds17UpdateRumbleSoundEv+0x2d8>
  53a3a4:	e1a00005 	mov	r0, r5
  53a3a8:	e3a03000 	mov	r3, #0	; 0x0
  53a3ac:	e3e06000 	mvn	r6, #0	; 0x0
  53a3b0:	e58d3050 	str	r3, [sp, #80]
  53a3b4:	e7972002 	ldr	r2, [r7, r2]
  53a3b8:	e3e07000 	mvn	r7, #0	; 0x0
  53a3bc:	e58d3040 	str	r3, [sp, #64]
  53a3c0:	e2822008 	add	r2, r2, #8	; 0x8
  53a3c4:	e5242028 	str	r2, [r4, #-40]!
  53a3c8:	e1a01004 	mov	r1, r4
  53a3cc:	e1cd63f8 	strd	r6, [sp, #56]
  53a3d0:	e58d3044 	str	r3, [sp, #68]
  53a3d4:	e58d3048 	str	r3, [sp, #72]
  53a3d8:	e58d304c 	str	r3, [sp, #76]
  53a3dc:	eb0f7968 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  53a3e0:	e1a00004 	mov	r0, r4
  53a3e4:	eb0f7903 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53a3e8:	eaffffd6 	b	53a348 <_ZN9CarSounds17UpdateRumbleSoundEv+0x1c4>
  53a3ec:	e28d7008 	add	r7, sp, #8	; 0x8
  53a3f0:	e2842e72 	add	r2, r4, #1824	; 0x720
  53a3f4:	e594303c 	ldr	r3, [r4, #60]
  53a3f8:	e1a00007 	mov	r0, r7
  53a3fc:	e2822008 	add	r2, r2, #8	; 0x8
  53a400:	e1a01006 	mov	r1, r6
  53a404:	e58dc000 	str	ip, [sp]
  53a408:	eb0f5ae0 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  53a40c:	eaffff8b 	b	53a240 <_ZN9CarSounds17UpdateRumbleSoundEv+0xbc>
  53a410:	ee173a90 	fmrs	r3, s15
  53a414:	ee161a90 	fmrs	r1, s13
  53a418:	ee162a10 	fmrs	r2, s12
  53a41c:	e1a00004 	mov	r0, r4
  53a420:	ed8d7a00 	fsts	s14, [sp]
  53a424:	eddf7a0a 	flds	s15, [pc, #40]
  53a428:	edcd7a01 	fsts	s15, [sp, #4]
  53a42c:	ebfffa79 	bl	538e18 <_ZN9CarSounds18InterpolateLinearfEfffff>
  53a430:	ee070a10 	fmsr	s14, r0
  53a434:	eaffffa1 	b	53a2c0 <_ZN9CarSounds17UpdateRumbleSoundEv+0x13c>
  53a438:	e1a00004 	mov	r0, r4
  53a43c:	eddf7a04 	flds	s15, [pc, #16]
  53a440:	ed8d7a01 	fsts	s14, [sp, #4]
  53a444:	edcd7a00 	fsts	s15, [sp]
  53a448:	ebfffa65 	bl	538de4 <_ZN9CarSounds17InterpolateLinearEiiiff>
  53a44c:	e1a02000 	mov	r2, r0
  53a450:	eaffffa3 	b	53a2e4 <_ZN9CarSounds17UpdateRumbleSoundEv+0x160>
  53a454:	00000000 	.word	0x00000000
  53a458:	0094b2f8 	.word	0x0094b2f8
  53a45c:	00002e28 	.word	0x00002e28
