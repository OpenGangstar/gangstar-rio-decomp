/* _ZN9Character5driveEv
 * Character::drive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 456
 * Address: 0x00576028  Size: 0x2b0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 456
 * Status: analysis listing
 */

00576028 <_ZN9Character5driveEv>:
  576028:	e30038b8 	movw	r3, #2232	; 0x8b8
  57602c:	e3a01000 	mov	r1, #0	; 0x0
  576030:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  576034:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  576038:	e18060d3 	ldrd	r6, [r0, r3]
  57603c:	e1a04000 	mov	r4, r0
  576040:	e3a00080 	mov	r0, #128	; 0x80
  576044:	e0062000 	and	r2, r6, r0
  576048:	e24dd030 	sub	sp, sp, #48	; 0x30
  57604c:	e3520080 	cmp	r2, #128	; 0x80
  576050:	e0073001 	and	r3, r7, r1
  576054:	0a000086 	beq	576274 <_ZN9Character5driveEv+0x24c>
  576058:	e5943884 	ldr	r3, [r4, #2180]
  57605c:	e28d0024 	add	r0, sp, #36	; 0x24
  576060:	e1a01003 	mov	r1, r3
  576064:	e5933000 	ldr	r3, [r3]
  576068:	e1a0e00f 	mov	lr, pc
  57606c:	e593f06c 	ldr	pc, [r3, #108]
  576070:	e2843e85 	add	r3, r4, #2128	; 0x850
  576074:	eddd7a0a 	flds	s15, [sp, #40]
  576078:	e2842e86 	add	r2, r4, #2144	; 0x860
  57607c:	e283300c 	add	r3, r3, #12	; 0xc
  576080:	ed929a00 	flds	s18, [r2]
  576084:	edd39a00 	flds	s19, [r3]
  576088:	ee399a67 	fsubs	s18, s18, s15
  57608c:	eddd7a09 	flds	s15, [sp, #36]
  576090:	e5943884 	ldr	r3, [r4, #2180]
  576094:	e28d0018 	add	r0, sp, #24	; 0x18
  576098:	e2842e86 	add	r2, r4, #2144	; 0x860
  57609c:	e1a01003 	mov	r1, r3
  5760a0:	e2822004 	add	r2, r2, #4	; 0x4
  5760a4:	e5933000 	ldr	r3, [r3]
  5760a8:	ed92aa00 	flds	s20, [r2]
  5760ac:	ee799ae7 	fsubs	s19, s19, s15
  5760b0:	eddd7a0b 	flds	s15, [sp, #44]
  5760b4:	ee3aaa67 	fsubs	s20, s20, s15
  5760b8:	e1a0e00f 	mov	lr, pc
  5760bc:	e593f078 	ldr	pc, [r3, #120]
  5760c0:	ed9f7a80 	flds	s14, [pc, #512]
  5760c4:	eddf7a80 	flds	s15, [pc, #512]
  5760c8:	eeb06a69 	fcpys	s12, s19
  5760cc:	ee298a09 	fmuls	s16, s18, s18
  5760d0:	ee096a07 	fmacs	s12, s18, s14
  5760d4:	eef06a49 	fcpys	s13, s18
  5760d8:	ee596a87 	fmscs	s13, s19, s14
  5760dc:	ee098aa9 	fmacs	s16, s19, s19
  5760e0:	ee366a27 	fadds	s12, s12, s15
  5760e4:	eeb07a66 	fcpys	s14, s13
  5760e8:	eddd6a07 	flds	s13, [sp, #28]
  5760ec:	ee668a26 	fmuls	s17, s12, s13
  5760f0:	eddd6a06 	flds	s13, [sp, #24]
  5760f4:	ee0a8a0a 	fmacs	s16, s20, s20
  5760f8:	ee777a27 	fadds	s15, s14, s15
  5760fc:	ee478aa6 	fmacs	s17, s15, s13
  576100:	ed9f7b6e 	vldr	d7, [pc, #440]	; 5762c0 <_ZN9Character5driveEv+0x298>
  576104:	eeb76ac8 	fcvtds	d6, s16
  576108:	eeb46bc7 	fcmped	d6, d7
  57610c:	eddd7a08 	flds	s15, [sp, #32]
  576110:	eef1fa10 	fmstat
  576114:	ee4a8a27 	fmacs	s17, s20, s15
  576118:	5a00001f 	bpl	57619c <_ZN9Character5driveEv+0x174>
  57611c:	eddf7a6a 	flds	s15, [pc, #424]
  576120:	ed9f7a6a 	flds	s14, [pc, #424]
  576124:	eec77a87 	fdivs	s15, s15, s14
  576128:	eef58ac0 	fcmpezs	s17
  57612c:	ee172a90 	fmrs	r2, s15
  576130:	e5943000 	ldr	r3, [r4]
  576134:	e1a00004 	mov	r0, r4
  576138:	eef1fa10 	fmstat
  57613c:	43a01000 	movmi	r1, #0	; 0x0
  576140:	53a01001 	movpl	r1, #1	; 0x1
  576144:	e1a0e00f 	mov	lr, pc
  576148:	e593f110 	ldr	pc, [r3, #272]
  57614c:	e1a00004 	mov	r0, r4
  576150:	eb00753c 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  576154:	e3500007 	cmp	r0, #7	; 0x7
  576158:	0a00000c 	beq	576190 <_ZN9Character5driveEv+0x168>
  57615c:	e30028b8 	movw	r2, #2232	; 0x8b8
  576160:	e3a06004 	mov	r6, #4	; 0x4
  576164:	e5943000 	ldr	r3, [r4]
  576168:	e3a07000 	mov	r7, #0	; 0x0
  57616c:	e18480d2 	ldrd	r8, [r4, r2]
  576170:	e0080006 	and	r0, r8, r6
  576174:	e0091007 	and	r1, r9, r7
  576178:	e3500004 	cmp	r0, #4	; 0x4
  57617c:	e5933108 	ldr	r3, [r3, #264]
  576180:	0a000037 	beq	576264 <_ZN9Character5driveEv+0x23c>
  576184:	e3a0143f 	mov	r1, #1056964608	; 0x3f000000
  576188:	e1a00004 	mov	r0, r4
  57618c:	e12fff33 	blx	r3
  576190:	e28dd030 	add	sp, sp, #48	; 0x30
  576194:	ecbd8b06 	vldmia	sp!, {d8-d10}
  576198:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  57619c:	eef1aac8 	fsqrts	s21, s16
  5761a0:	e5943884 	ldr	r3, [r4, #2180]
  5761a4:	e28d000c 	add	r0, sp, #12	; 0xc
  5761a8:	e1a01003 	mov	r1, r3
  5761ac:	e5933000 	ldr	r3, [r3]
  5761b0:	e1a0e00f 	mov	lr, pc
  5761b4:	e593f078 	ldr	pc, [r3, #120]
  5761b8:	eddd7a04 	flds	s15, [sp, #16]
  5761bc:	ee299a27 	fmuls	s18, s18, s15
  5761c0:	eddd7a03 	flds	s15, [sp, #12]
  5761c4:	ee099aa7 	fmacs	s18, s19, s15
  5761c8:	eddd7a05 	flds	s15, [sp, #20]
  5761cc:	eef4aa6a 	fcmps	s21, s21
  5761d0:	ee0a9a27 	fmacs	s18, s20, s15
  5761d4:	eef1fa10 	fmstat
  5761d8:	1a000034 	bne	5762b0 <_ZN9Character5driveEv+0x288>
  5761dc:	e5943884 	ldr	r3, [r4, #2180]
  5761e0:	e1a0000d 	mov	r0, sp
  5761e4:	e1a01003 	mov	r1, r3
  5761e8:	e5933000 	ldr	r3, [r3]
  5761ec:	e1a0e00f 	mov	lr, pc
  5761f0:	e593f078 	ldr	pc, [r3, #120]
  5761f4:	eddd7a01 	flds	s15, [sp, #4]
  5761f8:	ee677aa7 	fmuls	s15, s15, s15
  5761fc:	eddd6a00 	flds	s13, [sp]
  576200:	ed9d7a02 	flds	s14, [sp, #8]
  576204:	ee467aa6 	fmacs	s15, s13, s13
  576208:	ee477a07 	fmacs	s15, s14, s14
  57620c:	eef17ae7 	fsqrts	s15, s15
  576210:	ee6a7aa7 	fmuls	s15, s21, s15
  576214:	eec97a27 	fdivs	s15, s18, s15
  576218:	eeb77a00 	fconsts	s14, #112
  57621c:	eef47ac7 	fcmpes	s15, s14
  576220:	eef1fa10 	fmstat
  576224:	caffffbc 	bgt	57611c <_ZN9Character5driveEv+0xf4>
  576228:	eebf7a00 	fconsts	s14, #240
  57622c:	eef47ac7 	fcmpes	s15, s14
  576230:	eef1fa10 	fmstat
  576234:	4a000008 	bmi	57625c <_ZN9Character5driveEv+0x234>
  576238:	eeb76ae7 	fcvtds	d6, s15
  57623c:	ec510b16 	vmov	r0, r1, d6
  576240:	ebf7eb43 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  576244:	ed9f7a21 	flds	s14, [pc, #132]
  576248:	ec410b16 	vmov	d6, r0, r1
  57624c:	eef77bc6 	fcvtsd	s15, d6
  576250:	eef47ac7 	fcmpes	s15, s14
  576254:	eef1fa10 	fmstat
  576258:	daffffb0 	ble	576120 <_ZN9Character5driveEv+0xf8>
  57625c:	eef77a00 	fconsts	s15, #112
  576260:	eaffffb0 	b	576128 <_ZN9Character5driveEv+0x100>
  576264:	e3510000 	cmp	r1, #0	; 0x0
  576268:	03a015fe 	moveq	r1, #1065353216	; 0x3f800000
  57626c:	0affffc5 	beq	576188 <_ZN9Character5driveEv+0x160>
  576270:	eaffffc3 	b	576184 <_ZN9Character5driveEv+0x15c>
  576274:	e3530000 	cmp	r3, #0	; 0x0
  576278:	1affff76 	bne	576058 <_ZN9Character5driveEv+0x30>
  57627c:	e59f3050 	ldr	r3, [pc, #80]	; 5762d4 <_ZN9Character5driveEv+0x2ac>
  576280:	e79f3003 	ldr	r3, [pc, r3]
  576284:	e5933000 	ldr	r3, [r3]
  576288:	e1a00003 	mov	r0, r3
  57628c:	e5933000 	ldr	r3, [r3]
  576290:	e1a0e00f 	mov	lr, pc
  576294:	e593f140 	ldr	pc, [r3, #320]
  576298:	e3500000 	cmp	r0, #0	; 0x0
  57629c:	15943884 	ldrne	r3, [r4, #2180]
  5762a0:	15932518 	ldrne	r2, [r3, #1304]
  5762a4:	13822201 	orrne	r2, r2, #268435456	; 0x10000000
  5762a8:	15832518 	strne	r2, [r3, #1304]
  5762ac:	eaffff69 	b	576058 <_ZN9Character5driveEv+0x30>
  5762b0:	ee180a10 	fmrs	r0, s16
  5762b4:	ebf7e95b 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5762b8:	ee0a0a90 	fmsr	s21, r0
  5762bc:	eaffffc6 	b	5761dc <_ZN9Character5driveEv+0x1b4>
  5762c0:	9999999a 	.word	0x9999999a
  5762c4:	3fb99999 	.word	0x3fb99999
  5762c8:	248d3132 	.word	0x248d3132
  5762cc:	00000000 	.word	0x00000000
  5762d0:	3fc90fdb 	.word	0x3fc90fdb
  5762d4:	0091296c 	.word	0x0091296c
