/* _ZN7Vehicle18_adjustEnginePitchEj
 * Vehicle::_adjustEnginePitch(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29236
 * Address: 0x006202c8  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 29236
 * Status: analysis listing
 */

006202c8 <_ZN7Vehicle18_adjustEnginePitchEj>:
  6202c8:	e59024e8 	ldr	r2, [r0, #1256]
  6202cc:	ee071a90 	fmsr	s15, r1
  6202d0:	e2801e5a 	add	r1, r0, #1440	; 0x5a0
  6202d4:	e59f31c4 	ldr	r3, [pc, #452]	; 6204a0 <_ZN7Vehicle18_adjustEnginePitchEj+0x1d8>
  6202d8:	e2811008 	add	r1, r1, #8	; 0x8
  6202dc:	edd15a00 	flds	s11, [r1]
  6202e0:	e1a01282 	lsl	r1, r2, #5
  6202e4:	e08f3003 	add	r3, pc, r3
  6202e8:	eeb86a67 	fuitos	s12, s15
  6202ec:	e0411102 	sub	r1, r1, r2, lsl #2
  6202f0:	e0832001 	add	r2, r3, r1
  6202f4:	e7933001 	ldr	r3, [r3, r1]
  6202f8:	e592100c 	ldr	r1, [r2, #12]
  6202fc:	ed917a00 	flds	s14, [r1]
  620300:	e3530001 	cmp	r3, #1	; 0x1
  620304:	e5923008 	ldr	r3, [r2, #8]
  620308:	edd37a00 	flds	s15, [r3]
  62030c:	ee375a67 	fsubs	s10, s14, s15
  620310:	9a000045 	bls	62042c <_ZN7Vehicle18_adjustEnginePitchEj+0x164>
  620314:	e5903530 	ldr	r3, [r0, #1328]
  620318:	eec67a25 	fdivs	s15, s12, s11
  62031c:	e3730001 	cmn	r3, #1	; 0x1
  620320:	13530001 	cmpne	r3, #1	; 0x1
  620324:	0a000034 	beq	6203fc <_ZN7Vehicle18_adjustEnginePitchEj+0x134>
  620328:	e2431001 	sub	r1, r3, #1	; 0x1
  62032c:	e592c010 	ldr	ip, [r2, #16]
  620330:	e2433002 	sub	r3, r3, #2	; 0x2
  620334:	eef76a00 	fconsts	s13, #112
  620338:	e08c3103 	add	r3, ip, r3, lsl #2
  62033c:	e08cc101 	add	ip, ip, r1, lsl #2
  620340:	ed937a00 	flds	s14, [r3]
  620344:	ed9c5a00 	flds	s10, [ip]
  620348:	ee777ac7 	fsubs	s15, s15, s14
  62034c:	ee355a47 	fsubs	s10, s10, s14
  620350:	eec77a85 	fdivs	s15, s15, s10
  620354:	ee173a90 	fmrs	r3, s15
  620358:	e58034ec 	str	r3, [r0, #1260]
  62035c:	e592c00c 	ldr	ip, [r2, #12]
  620360:	e5923008 	ldr	r3, [r2, #8]
  620364:	e08cc101 	add	ip, ip, r1, lsl #2
  620368:	ed9c5a00 	flds	s10, [ip]
  62036c:	e0833101 	add	r3, r3, r1, lsl #2
  620370:	ed937a00 	flds	s14, [r3]
  620374:	ee355a47 	fsubs	s10, s10, s14
  620378:	ee077a85 	fmacs	s14, s15, s10
  62037c:	eeb75a00 	fconsts	s10, #112
  620380:	eef47ac5 	fcmpes	s15, s10
  620384:	eef1fa10 	fmstat
  620388:	cef07a45 	fcpysgt	s15, s10
  62038c:	ca000003 	bgt	6203a0 <_ZN7Vehicle18_adjustEnginePitchEj+0xd8>
  620390:	eef57a40 	fcmpzs	s15
  620394:	ed9f5a3f 	flds	s10, [pc, #252]
  620398:	eef1fa10 	fmstat
  62039c:	4ef07a45 	fcpysmi	s15, s10
  6203a0:	ee274a25 	fmuls	s8, s14, s11
  6203a4:	ee171a90 	fmrs	r1, s15
  6203a8:	eddf7a3b 	flds	s15, [pc, #236]
  6203ac:	e58014ec 	str	r1, [r0, #1260]
  6203b0:	eeb65b08 	fconstd	d5, #104
  6203b4:	eeb74ac4 	fcvtds	d4, s8
  6203b8:	ee267a27 	fmuls	s14, s12, s15
  6203bc:	ee244b05 	fmuld	d4, d4, d5
  6203c0:	ed9f5b32 	vldr	d5, [pc, #200]	; 620490 <_ZN7Vehicle18_adjustEnginePitchEj+0x1c8>
  6203c4:	eeb77ac7 	fcvtds	d7, s14
  6203c8:	ee047b05 	fmacd	d7, d4, d5
  6203cc:	eeb77bc7 	fcvtsd	s14, d7
  6203d0:	eeb57ac0 	fcmpezs	s14
  6203d4:	ee173a10 	fmrs	r3, s14
  6203d8:	e58035a4 	str	r3, [r0, #1444]
  6203dc:	eef1fa10 	fmstat
  6203e0:	4ddf7a2c 	fldsmi	s15, [pc, #176]
  6203e4:	4e171a90 	fmrsmi	r1, s15
  6203e8:	eef77a00 	fconsts	s15, #112
  6203ec:	458015a4 	strmi	r1, [r0, #1444]
  6203f0:	ee777ae6 	fsubs	s15, s15, s13
  6203f4:	ee170a90 	fmrs	r0, s15
  6203f8:	e12fff1e 	bx	lr
  6203fc:	e5921010 	ldr	r1, [r2, #16]
  620400:	ed917a00 	flds	s14, [r1]
  620404:	eec76a87 	fdivs	s13, s15, s14
  620408:	e3730001 	cmn	r3, #1	; 0x1
  62040c:	ee161a90 	fmrs	r1, s13
  620410:	e58014ec 	str	r1, [r0, #1260]
  620414:	e5923008 	ldr	r3, [r2, #8]
  620418:	ed937a00 	flds	s14, [r3]
  62041c:	ee057a26 	fmacs	s14, s10, s13
  620420:	0a000011 	beq	62046c <_ZN7Vehicle18_adjustEnginePitchEj+0x1a4>
  620424:	eef07a66 	fcpys	s15, s13
  620428:	eaffffd3 	b	62037c <_ZN7Vehicle18_adjustEnginePitchEj+0xb4>
  62042c:	edd07a52 	flds	s15, [r0, #328]
  620430:	ee677aa7 	fmuls	s15, s15, s15
  620434:	ed904a51 	flds	s8, [r0, #324]
  620438:	edd04a53 	flds	s9, [r0, #332]
  62043c:	ed907a3d 	flds	s14, [r0, #244]
  620440:	eddf6a14 	flds	s13, [pc, #80]
  620444:	ee447a04 	fmacs	s15, s8, s8
  620448:	ee447aa4 	fmacs	s15, s9, s9
  62044c:	ee277a07 	fmuls	s14, s14, s14
  620450:	eec77a87 	fdivs	s15, s15, s14
  620454:	ee173a90 	fmrs	r3, s15
  620458:	e58034ec 	str	r3, [r0, #1260]
  62045c:	e5923008 	ldr	r3, [r2, #8]
  620460:	ed937a00 	flds	s14, [r3]
  620464:	ee057a27 	fmacs	s14, s10, s15
  620468:	eaffffc3 	b	62037c <_ZN7Vehicle18_adjustEnginePitchEj+0xb4>
  62046c:	e5923010 	ldr	r3, [r2, #16]
  620470:	ed935a00 	flds	s10, [r3]
  620474:	eeb45ae7 	fcmpes	s10, s15
  620478:	eef1fa10 	fmstat
  62047c:	5affffe8 	bpl	620424 <_ZN7Vehicle18_adjustEnginePitchEj+0x15c>
  620480:	e592300c 	ldr	r3, [r2, #12]
  620484:	eef07a66 	fcpys	s15, s13
  620488:	ed937a00 	flds	s14, [r3]
  62048c:	eaffffba 	b	62037c <_ZN7Vehicle18_adjustEnginePitchEj+0xb4>
  620490:	a0000000 	.word	0xa0000000
  620494:	3fe99999 	.word	0x3fe99999
  620498:	00000000 	.word	0x00000000
  62049c:	3e4ccccd 	.word	0x3e4ccccd
  6204a0:	00a10c14 	.word	0x00a10c14
