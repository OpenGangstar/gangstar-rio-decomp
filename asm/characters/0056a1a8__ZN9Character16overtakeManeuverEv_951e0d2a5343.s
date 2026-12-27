/* _ZN9Character16overtakeManeuverEv
 * Character::overtakeManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30538
 * Address: 0x0056a1a8  Size: 0x280
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30538
 * Status: analysis listing
 */

0056a1a8 <_ZN9Character16overtakeManeuverEv>:
  56a1a8:	e92d4030 	push	{r4, r5, lr}
  56a1ac:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  56a1b0:	e5903960 	ldr	r3, [r0, #2400]
  56a1b4:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  56a1b8:	e1a04000 	mov	r4, r0
  56a1bc:	e1a00003 	mov	r0, r3
  56a1c0:	e5933000 	ldr	r3, [r3]
  56a1c4:	e1a0e00f 	mov	lr, pc
  56a1c8:	e593f140 	ldr	pc, [r3, #320]
  56a1cc:	e3500000 	cmp	r0, #0	; 0x0
  56a1d0:	0a000002 	beq	56a1e0 <_ZN9Character16overtakeManeuverEv+0x38>
  56a1d4:	e594376c 	ldr	r3, [r4, #1900]
  56a1d8:	e1500003 	cmp	r0, r3
  56a1dc:	0a000069 	beq	56a388 <_ZN9Character16overtakeManeuverEv+0x1e0>
  56a1e0:	eddf7a8b 	flds	s15, [pc, #556]
  56a1e4:	e28d0060 	add	r0, sp, #96	; 0x60
  56a1e8:	edcd7a1d 	fsts	s15, [sp, #116]
  56a1ec:	edcd7a1b 	fsts	s15, [sp, #108]
  56a1f0:	edcd7a1c 	fsts	s15, [sp, #112]
  56a1f4:	e1a01004 	mov	r1, r4
  56a1f8:	e5943000 	ldr	r3, [r4]
  56a1fc:	e1a0e00f 	mov	lr, pc
  56a200:	e593f06c 	ldr	pc, [r3, #108]
  56a204:	e5943960 	ldr	r3, [r4, #2400]
  56a208:	e28d0054 	add	r0, sp, #84	; 0x54
  56a20c:	e1a01003 	mov	r1, r3
  56a210:	e5933000 	ldr	r3, [r3]
  56a214:	e1a0e00f 	mov	lr, pc
  56a218:	e593f06c 	ldr	pc, [r3, #108]
  56a21c:	ed9d7a19 	flds	s14, [sp, #100]
  56a220:	eddd7a16 	flds	s15, [sp, #88]
  56a224:	ee777a67 	fsubs	s15, s14, s15
  56a228:	eddd6a18 	flds	s13, [sp, #96]
  56a22c:	ed9d7a15 	flds	s14, [sp, #84]
  56a230:	ee677aa7 	fmuls	s15, s15, s15
  56a234:	ee367ac7 	fsubs	s14, s13, s14
  56a238:	eddd6a1a 	flds	s13, [sp, #104]
  56a23c:	ee477a07 	fmacs	s15, s14, s14
  56a240:	ed9d7a17 	flds	s14, [sp, #92]
  56a244:	ee367ac7 	fsubs	s14, s13, s14
  56a248:	ee477a07 	fmacs	s15, s14, s14
  56a24c:	ed9f7a71 	flds	s14, [pc, #452]
  56a250:	eef47ac7 	fcmpes	s15, s14
  56a254:	eef1fa10 	fmstat
  56a258:	ca00004e 	bgt	56a398 <_ZN9Character16overtakeManeuverEv+0x1f0>
  56a25c:	e5943960 	ldr	r3, [r4, #2400]
  56a260:	e28d503c 	add	r5, sp, #60	; 0x3c
  56a264:	e1a00005 	mov	r0, r5
  56a268:	e1a01003 	mov	r1, r3
  56a26c:	e5933000 	ldr	r3, [r3]
  56a270:	e1a0e00f 	mov	lr, pc
  56a274:	e593f074 	ldr	pc, [r3, #116]
  56a278:	e1a00004 	mov	r0, r4
  56a27c:	eb00a4f1 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  56a280:	e3500002 	cmp	r0, #2	; 0x2
  56a284:	0a000058 	beq	56a3ec <_ZN9Character16overtakeManeuverEv+0x244>
  56a288:	e5943960 	ldr	r3, [r4, #2400]
  56a28c:	e28d0024 	add	r0, sp, #36	; 0x24
  56a290:	e1a01003 	mov	r1, r3
  56a294:	e5933000 	ldr	r3, [r3]
  56a298:	e1a0e00f 	mov	lr, pc
  56a29c:	e593f06c 	ldr	pc, [r3, #108]
  56a2a0:	eddf7a5d 	flds	s15, [pc, #372]
  56a2a4:	ed9d7a0f 	flds	s14, [sp, #60]
  56a2a8:	eddd8a09 	flds	s17, [sp, #36]
  56a2ac:	ed9d9a0a 	flds	s18, [sp, #40]
  56a2b0:	ee478a27 	fmacs	s17, s14, s15
  56a2b4:	ed9d8a0b 	flds	s16, [sp, #44]
  56a2b8:	ed9d7a11 	flds	s14, [sp, #68]
  56a2bc:	e5943960 	ldr	r3, [r4, #2400]
  56a2c0:	e28d0018 	add	r0, sp, #24	; 0x18
  56a2c4:	e1a01003 	mov	r1, r3
  56a2c8:	e5933000 	ldr	r3, [r3]
  56a2cc:	ee078a27 	fmacs	s16, s14, s15
  56a2d0:	ed9d7a10 	flds	s14, [sp, #64]
  56a2d4:	ee079a27 	fmacs	s18, s14, s15
  56a2d8:	e1a0e00f 	mov	lr, pc
  56a2dc:	e593f078 	ldr	pc, [r3, #120]
  56a2e0:	eddf7a4e 	flds	s15, [pc, #312]
  56a2e4:	ed9d7a08 	flds	s14, [sp, #32]
  56a2e8:	e5943000 	ldr	r3, [r4]
  56a2ec:	e28d000c 	add	r0, sp, #12	; 0xc
  56a2f0:	e1a01004 	mov	r1, r4
  56a2f4:	ee078a27 	fmacs	s16, s14, s15
  56a2f8:	ed9d7a06 	flds	s14, [sp, #24]
  56a2fc:	ee478a27 	fmacs	s17, s14, s15
  56a300:	ed9d7a07 	flds	s14, [sp, #28]
  56a304:	ed8d8a1d 	fsts	s16, [sp, #116]
  56a308:	ee079a27 	fmacs	s18, s14, s15
  56a30c:	edcd8a1b 	fsts	s17, [sp, #108]
  56a310:	ed8d9a1c 	fsts	s18, [sp, #112]
  56a314:	e1a0e00f 	mov	lr, pc
  56a318:	e593f06c 	ldr	pc, [r3, #108]
  56a31c:	ed9d7a04 	flds	s14, [sp, #16]
  56a320:	eddd7a1c 	flds	s15, [sp, #112]
  56a324:	ee777a67 	fsubs	s15, s14, s15
  56a328:	eddd6a03 	flds	s13, [sp, #12]
  56a32c:	ed9d7a1b 	flds	s14, [sp, #108]
  56a330:	ee677aa7 	fmuls	s15, s15, s15
  56a334:	ee367ac7 	fsubs	s14, s13, s14
  56a338:	eddd6a05 	flds	s13, [sp, #20]
  56a33c:	ee477a07 	fmacs	s15, s14, s14
  56a340:	ed9d7a1d 	flds	s14, [sp, #116]
  56a344:	ee367ac7 	fsubs	s14, s13, s14
  56a348:	ee477a07 	fmacs	s15, s14, s14
  56a34c:	ed9f7a34 	flds	s14, [pc, #208]
  56a350:	eef47ac7 	fcmpes	s15, s14
  56a354:	eef1fa10 	fmstat
  56a358:	9a00000a 	bls	56a388 <_ZN9Character16overtakeManeuverEv+0x1e0>
  56a35c:	e1a00004 	mov	r0, r4
  56a360:	e28d106c 	add	r1, sp, #108	; 0x6c
  56a364:	e3a02064 	mov	r2, #100	; 0x64
  56a368:	e3a03001 	mov	r3, #1	; 0x1
  56a36c:	e3a0c000 	mov	ip, #0	; 0x0
  56a370:	e58dc004 	str	ip, [sp, #4]
  56a374:	e58dc000 	str	ip, [sp]
  56a378:	eb001bdd 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  56a37c:	e28dd07c 	add	sp, sp, #124	; 0x7c
  56a380:	ecbd8b04 	vldmia	sp!, {d8-d9}
  56a384:	e8bd8030 	pop	{r4, r5, pc}
  56a388:	e1a00004 	mov	r0, r4
  56a38c:	e3a01003 	mov	r1, #3	; 0x3
  56a390:	eb00a4ae 	bl	593650 <_ZN9Character18setDrivingManeuverENS_19eChaseDrivingActionE>
  56a394:	eafffff8 	b	56a37c <_ZN9Character16overtakeManeuverEv+0x1d4>
  56a398:	e5943960 	ldr	r3, [r4, #2400]
  56a39c:	e28d0048 	add	r0, sp, #72	; 0x48
  56a3a0:	e1a01003 	mov	r1, r3
  56a3a4:	e5933000 	ldr	r3, [r3]
  56a3a8:	e1a0e00f 	mov	lr, pc
  56a3ac:	e593f06c 	ldr	pc, [r3, #108]
  56a3b0:	e1a00004 	mov	r0, r4
  56a3b4:	e28d106c 	add	r1, sp, #108	; 0x6c
  56a3b8:	e3a02064 	mov	r2, #100	; 0x64
  56a3bc:	e3a03001 	mov	r3, #1	; 0x1
  56a3c0:	eddd7a12 	flds	s15, [sp, #72]
  56a3c4:	e3a0c000 	mov	ip, #0	; 0x0
  56a3c8:	edcd7a1b 	fsts	s15, [sp, #108]
  56a3cc:	e58dc004 	str	ip, [sp, #4]
  56a3d0:	eddd7a13 	flds	s15, [sp, #76]
  56a3d4:	e58dc000 	str	ip, [sp]
  56a3d8:	edcd7a1c 	fsts	s15, [sp, #112]
  56a3dc:	eddd7a14 	flds	s15, [sp, #80]
  56a3e0:	edcd7a1d 	fsts	s15, [sp, #116]
  56a3e4:	eb001bc2 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  56a3e8:	eaffffe3 	b	56a37c <_ZN9Character16overtakeManeuverEv+0x1d4>
  56a3ec:	e1a01005 	mov	r1, r5
  56a3f0:	e28d0030 	add	r0, sp, #48	; 0x30
  56a3f4:	ebfea658 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  56a3f8:	eddd7a0c 	flds	s15, [sp, #48]
  56a3fc:	edcd7a0f 	fsts	s15, [sp, #60]
  56a400:	eddd7a0d 	flds	s15, [sp, #52]
  56a404:	edcd7a10 	fsts	s15, [sp, #64]
  56a408:	eddd7a0e 	flds	s15, [sp, #56]
  56a40c:	edcd7a11 	fsts	s15, [sp, #68]
  56a410:	eaffff9c 	b	56a288 <_ZN9Character16overtakeManeuverEv+0xe0>
  56a414:	00000000 	.word	0x00000000
  56a418:	4a742400 	.word	0x4a742400
  56a41c:	43fa0000 	.word	0x43fa0000
  56a420:	43960000 	.word	0x43960000
  56a424:	48742400 	.word	0x48742400
