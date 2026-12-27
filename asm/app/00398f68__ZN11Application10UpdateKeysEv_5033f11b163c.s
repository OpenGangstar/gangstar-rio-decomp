/* _ZN11Application10UpdateKeysEv
 * Application::UpdateKeys()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21324
 * Address: 0x00398f68  Size: 0x17e8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 21324
 * Status: analysis listing
 */

00398f68 <_ZN11Application10UpdateKeysEv>:
  398f68:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  398f6c:	ed2d8b02 	vstmdb	sp!, {d8}
  398f70:	e59f4748 	ldr	r4, [pc, #1864]	; 3996c0 <_ZN11Application10UpdateKeysEv+0x758>
  398f74:	e59f7748 	ldr	r7, [pc, #1864]	; 3996c4 <_ZN11Application10UpdateKeysEv+0x75c>
  398f78:	e24ddfa3 	sub	sp, sp, #652	; 0x28c
  398f7c:	e08f4004 	add	r4, pc, r4
  398f80:	e58d0014 	str	r0, [sp, #20]
  398f84:	e7943007 	ldr	r3, [r4, r7]
  398f88:	e5933000 	ldr	r3, [r3]
  398f8c:	e58d3284 	str	r3, [sp, #644]
  398f90:	ebff70f0 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  398f94:	e3a01000 	mov	r1, #0	; 0x0
  398f98:	e1a08000 	mov	r8, r0
  398f9c:	eb15bb52 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  398fa0:	e3a01000 	mov	r1, #0	; 0x0
  398fa4:	e1a0a000 	mov	sl, r0
  398fa8:	e1a00008 	mov	r0, r8
  398fac:	eb15bb53 	bl	907d00 <_ZN3glf12InputManager8GetMouseEj>
  398fb0:	e2809052 	add	r9, r0, #82	; 0x52
  398fb4:	e1a05000 	mov	r5, r0
  398fb8:	ebffdebb 	bl	390aac <_ZN12EventManager11getInstanceEv>
  398fbc:	e1a06000 	mov	r6, r0
  398fc0:	e1a00009 	mov	r0, r9
  398fc4:	eb15b15c 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  398fc8:	e3500000 	cmp	r0, #0	; 0x0
  398fcc:	0a000132 	beq	39949c <_ZN11Application10UpdateKeysEv+0x534>
  398fd0:	e59f36f0 	ldr	r3, [pc, #1776]	; 3996c8 <_ZN11Application10UpdateKeysEv+0x760>
  398fd4:	e1a00006 	mov	r0, r6
  398fd8:	e28d10a4 	add	r1, sp, #164	; 0xa4
  398fdc:	e3a02003 	mov	r2, #3	; 0x3
  398fe0:	e58d20a8 	str	r2, [sp, #168]
  398fe4:	e3a02001 	mov	r2, #1	; 0x1
  398fe8:	e7943003 	ldr	r3, [r4, r3]
  398fec:	e58d20ac 	str	r2, [sp, #172]
  398ff0:	e2833008 	add	r3, r3, #8	; 0x8
  398ff4:	e58d30a4 	str	r3, [sp, #164]
  398ff8:	eb08bfae 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  398ffc:	e59f3794 	ldr	r3, [pc, #1940]	; 399798 <_ZN11Application10UpdateKeysEv+0x830>
  399000:	e7943003 	ldr	r3, [r4, r3]
  399004:	e2833008 	add	r3, r3, #8	; 0x8
  399008:	e58d30a4 	str	r3, [sp, #164]
  39900c:	e59f26b8 	ldr	r2, [pc, #1720]	; 3996cc <_ZN11Application10UpdateKeysEv+0x764>
  399010:	e794b002 	ldr	fp, [r4, r2]
  399014:	e58d2010 	str	r2, [sp, #16]
  399018:	e59b3000 	ldr	r3, [fp]
  39901c:	e3530000 	cmp	r3, #0	; 0x0
  399020:	0285904e 	addeq	r9, r5, #78	; 0x4e
  399024:	0a000028 	beq	3990cc <_ZN11Application10UpdateKeysEv+0x164>
  399028:	e1a00009 	mov	r0, r9
  39902c:	eb15b142 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  399030:	e3500000 	cmp	r0, #0	; 0x0
  399034:	0a0000a3 	beq	3992c8 <_ZN11Application10UpdateKeysEv+0x360>
  399038:	e59b3000 	ldr	r3, [fp]
  39903c:	e1a00003 	mov	r0, r3
  399040:	e5933000 	ldr	r3, [r3]
  399044:	e1a0e00f 	mov	lr, pc
  399048:	e593f184 	ldr	pc, [r3, #388]
  39904c:	e3500000 	cmp	r0, #0	; 0x0
  399050:	1a000189 	bne	39967c <_ZN11Application10UpdateKeysEv+0x714>
  399054:	eeb77a00 	fconsts	s14, #112
  399058:	e59b3000 	ldr	r3, [fp]
  39905c:	e285904e 	add	r9, r5, #78	; 0x4e
  399060:	e2832e52 	add	r2, r3, #1312	; 0x520
  399064:	e2822008 	add	r2, r2, #8	; 0x8
  399068:	edd27a00 	flds	s15, [r2]
  39906c:	ee777ac7 	fsubs	s15, s15, s14
  399070:	eef47a47 	fcmps	s15, s14
  399074:	eef1fa10 	fmstat
  399078:	4ef07a47 	fcpysmi	s15, s14
  39907c:	ee17ca90 	fmrs	ip, s15
  399080:	e583c528 	str	ip, [r3, #1320]
  399084:	eb05a146 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  399088:	e5903008 	ldr	r3, [r0, #8]
  39908c:	e3530000 	cmp	r3, #0	; 0x0
  399090:	1a0000a8 	bne	399338 <_ZN11Application10UpdateKeysEv+0x3d0>
  399094:	e285b04c 	add	fp, r5, #76	; 0x4c
  399098:	e1a0000b 	mov	r0, fp
  39909c:	eb15b12e 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  3990a0:	e3500000 	cmp	r0, #0	; 0x0
  3990a4:	1a00014e 	bne	3995e4 <_ZN11Application10UpdateKeysEv+0x67c>
  3990a8:	e1a0000b 	mov	r0, fp
  3990ac:	eb15b10a 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  3990b0:	e3500000 	cmp	r0, #0	; 0x0
  3990b4:	1a0001e2 	bne	399844 <_ZN11Application10UpdateKeysEv+0x8dc>
  3990b8:	e59fb610 	ldr	fp, [pc, #1552]	; 3996d0 <_ZN11Application10UpdateKeysEv+0x768>
  3990bc:	e08fb00b 	add	fp, pc, fp
  3990c0:	e5db3000 	ldrb	r3, [fp]
  3990c4:	e3530000 	cmp	r3, #0	; 0x0
  3990c8:	1a00020e 	bne	399908 <_ZN11Application10UpdateKeysEv+0x9a0>
  3990cc:	e5953014 	ldr	r3, [r5, #20]
  3990d0:	e3530000 	cmp	r3, #0	; 0x0
  3990d4:	1a00002a 	bne	399184 <_ZN11Application10UpdateKeysEv+0x21c>
  3990d8:	e59f35f4 	ldr	r3, [pc, #1524]	; 3996d4 <_ZN11Application10UpdateKeysEv+0x76c>
  3990dc:	e794b003 	ldr	fp, [r4, r3]
  3990e0:	e5db3000 	ldrb	r3, [fp]
  3990e4:	e3530000 	cmp	r3, #0	; 0x0
  3990e8:	0a000110 	beq	399530 <_ZN11Application10UpdateKeysEv+0x5c8>
  3990ec:	e5952018 	ldr	r2, [r5, #24]
  3990f0:	e1a03002 	mov	r3, r2
  3990f4:	e1d250b6 	ldrh	r5, [r2, #6]
  3990f8:	e1a00009 	mov	r0, r9
  3990fc:	e1d3b0b8 	ldrh	fp, [r3, #8]
  399100:	eb15b10d 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  399104:	e2503000 	subs	r3, r0, #0	; 0x0
  399108:	1a000024 	bne	3991a0 <_ZN11Application10UpdateKeysEv+0x238>
  39910c:	e1a00009 	mov	r0, r9
  399110:	e58d300c 	str	r3, [sp, #12]
  399114:	eb15b108 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  399118:	e59d300c 	ldr	r3, [sp, #12]
  39911c:	e3500000 	cmp	r0, #0	; 0x0
  399120:	0a000035 	beq	3991fc <_ZN11Application10UpdateKeysEv+0x294>
  399124:	e59fe5ac 	ldr	lr, [pc, #1452]	; 3996d8 <_ZN11Application10UpdateKeysEv+0x770>
  399128:	e30fcdd2 	movw	ip, #64978	; 0xfdd2
  39912c:	e30f2dd4 	movw	r2, #64980	; 0xfdd4
  399130:	e34fcfff 	movt	ip, #65535	; 0xffff
  399134:	e34f2fff 	movt	r2, #65535	; 0xffff
  399138:	e28d9fa2 	add	r9, sp, #648	; 0x288
  39913c:	e794e00e 	ldr	lr, [r4, lr]
  399140:	e1a00006 	mov	r0, r6
  399144:	e189b0b2 	strh	fp, [r9, r2]
  399148:	e28d104c 	add	r1, sp, #76	; 0x4c
  39914c:	e18950bc 	strh	r5, [r9, ip]
  399150:	e28ee008 	add	lr, lr, #8	; 0x8
  399154:	e3a02002 	mov	r2, #2	; 0x2
  399158:	e5cd3058 	strb	r3, [sp, #88]
  39915c:	e58d2050 	str	r2, [sp, #80]
  399160:	e3a02001 	mov	r2, #1	; 0x1
  399164:	e58de04c 	str	lr, [sp, #76]
  399168:	e58d2054 	str	r2, [sp, #84]
  39916c:	eb08bf51 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  399170:	e59f3620 	ldr	r3, [pc, #1568]	; 399798 <_ZN11Application10UpdateKeysEv+0x830>
  399174:	e7943003 	ldr	r3, [r4, r3]
  399178:	e2833008 	add	r3, r3, #8	; 0x8
  39917c:	e58d304c 	str	r3, [sp, #76]
  399180:	ea00001d 	b	3991fc <_ZN11Application10UpdateKeysEv+0x294>
  399184:	e5953018 	ldr	r3, [r5, #24]
  399188:	e1d350b6 	ldrh	r5, [r3, #6]
  39918c:	e1a00009 	mov	r0, r9
  399190:	e1d3b0b8 	ldrh	fp, [r3, #8]
  399194:	eb15b0e8 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  399198:	e2503000 	subs	r3, r0, #0	; 0x0
  39919c:	0affffda 	beq	39910c <_ZN11Application10UpdateKeysEv+0x1a4>
  3991a0:	e59f3530 	ldr	r3, [pc, #1328]	; 3996d8 <_ZN11Application10UpdateKeysEv+0x770>
  3991a4:	e30fcde6 	movw	ip, #64998	; 0xfde6
  3991a8:	e30f2de8 	movw	r2, #65000	; 0xfde8
  3991ac:	e34fcfff 	movt	ip, #65535	; 0xffff
  3991b0:	e34f2fff 	movt	r2, #65535	; 0xffff
  3991b4:	e28d9fa2 	add	r9, sp, #648	; 0x288
  3991b8:	e7943003 	ldr	r3, [r4, r3]
  3991bc:	e1a00006 	mov	r0, r6
  3991c0:	e18950bc 	strh	r5, [r9, ip]
  3991c4:	e28d1060 	add	r1, sp, #96	; 0x60
  3991c8:	e189b0b2 	strh	fp, [r9, r2]
  3991cc:	e3a0c001 	mov	ip, #1	; 0x1
  3991d0:	e2833008 	add	r3, r3, #8	; 0x8
  3991d4:	e5cdc06c 	strb	ip, [sp, #108]
  3991d8:	e58d3060 	str	r3, [sp, #96]
  3991dc:	e3a03002 	mov	r3, #2	; 0x2
  3991e0:	e58dc068 	str	ip, [sp, #104]
  3991e4:	e58d3064 	str	r3, [sp, #100]
  3991e8:	eb08bf32 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  3991ec:	e59f35a4 	ldr	r3, [pc, #1444]	; 399798 <_ZN11Application10UpdateKeysEv+0x830>
  3991f0:	e7943003 	ldr	r3, [r4, r3]
  3991f4:	e2833008 	add	r3, r3, #8	; 0x8
  3991f8:	e58d3060 	str	r3, [sp, #96]
  3991fc:	e1a00006 	mov	r0, r6
  399200:	e1a01008 	mov	r1, r8
  399204:	eb08bfa9 	bl	5c90b0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE>
  399208:	ebff704b 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  39920c:	e59f34c8 	ldr	r3, [pc, #1224]	; 3996dc <_ZN11Application10UpdateKeysEv+0x774>
  399210:	e7945003 	ldr	r5, [r4, r3]
  399214:	e5d53000 	ldrb	r3, [r5]
  399218:	e3530000 	cmp	r3, #0	; 0x0
  39921c:	1a00006b 	bne	3993d0 <_ZN11Application10UpdateKeysEv+0x468>
  399220:	e28a00da 	add	r0, sl, #218	; 0xda
  399224:	eb15b0c4 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  399228:	e3500000 	cmp	r0, #0	; 0x0
  39922c:	0a000008 	beq	399254 <_ZN11Application10UpdateKeysEv+0x2ec>
  399230:	e3a00001 	mov	r0, #1	; 0x1
  399234:	e7943007 	ldr	r3, [r4, r7]
  399238:	e59d2284 	ldr	r2, [sp, #644]
  39923c:	e5933000 	ldr	r3, [r3]
  399240:	e1520003 	cmp	r2, r3
  399244:	1a0002ce 	bne	399d84 <_ZN11Application10UpdateKeysEv+0xe1c>
  399248:	e28ddfa3 	add	sp, sp, #652	; 0x28c
  39924c:	ecbd8b02 	vldmia	sp!, {d8}
  399250:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  399254:	e28a00b2 	add	r0, sl, #178	; 0xb2
  399258:	eb15b0b7 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  39925c:	e3500000 	cmp	r0, #0	; 0x0
  399260:	1a0000f9 	bne	39964c <_ZN11Application10UpdateKeysEv+0x6e4>
  399264:	e28a00cc 	add	r0, sl, #204	; 0xcc
  399268:	eb15b0b3 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  39926c:	e3500000 	cmp	r0, #0	; 0x0
  399270:	1a0000c7 	bne	399594 <_ZN11Application10UpdateKeysEv+0x62c>
  399274:	e28a00ca 	add	r0, sl, #202	; 0xca
  399278:	eb15b0af 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  39927c:	e3500000 	cmp	r0, #0	; 0x0
  399280:	1affffea 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399284:	e28a00f2 	add	r0, sl, #242	; 0xf2
  399288:	eb15b0ab 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  39928c:	e3500000 	cmp	r0, #0	; 0x0
  399290:	1a0001a8 	bne	399938 <_ZN11Application10UpdateKeysEv+0x9d0>
  399294:	e28a00f4 	add	r0, sl, #244	; 0xf4
  399298:	eb15b0a7 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  39929c:	e3500000 	cmp	r0, #0	; 0x0
  3992a0:	0a0001cf 	beq	3999e4 <_ZN11Application10UpdateKeysEv+0xa7c>
  3992a4:	ebffdf2e 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  3992a8:	e5905004 	ldr	r5, [r0, #4]
  3992ac:	e2555001 	subs	r5, r5, #1	; 0x1
  3992b0:	4affffde 	bmi	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  3992b4:	ebffdf2a 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  3992b8:	e1a01005 	mov	r1, r5
  3992bc:	eb02e0a0 	bl	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  3992c0:	e3a00001 	mov	r0, #1	; 0x1
  3992c4:	eaffffda 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  3992c8:	e2850050 	add	r0, r5, #80	; 0x50
  3992cc:	eb15b09a 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  3992d0:	e3500000 	cmp	r0, #0	; 0x0
  3992d4:	0a000084 	beq	3994ec <_ZN11Application10UpdateKeysEv+0x584>
  3992d8:	e59b3000 	ldr	r3, [fp]
  3992dc:	e1a00003 	mov	r0, r3
  3992e0:	e5933000 	ldr	r3, [r3]
  3992e4:	e1a0e00f 	mov	lr, pc
  3992e8:	e593f184 	ldr	pc, [r3, #388]
  3992ec:	e3500000 	cmp	r0, #0	; 0x0
  3992f0:	1a000175 	bne	3998cc <_ZN11Application10UpdateKeysEv+0x964>
  3992f4:	eef77a00 	fconsts	s15, #112
  3992f8:	e59b3000 	ldr	r3, [fp]
  3992fc:	ed9f7aed 	flds	s14, [pc, #948]
  399300:	e285904e 	add	r9, r5, #78	; 0x4e
  399304:	e2832e52 	add	r2, r3, #1312	; 0x520
  399308:	e2822008 	add	r2, r2, #8	; 0x8
  39930c:	edd26a00 	flds	s13, [r2]
  399310:	ee767aa7 	fadds	s15, s13, s15
  399314:	eef47a47 	fcmps	s15, s14
  399318:	eef1fa10 	fmstat
  39931c:	cef07a47 	fcpysgt	s15, s14
  399320:	ee17ca90 	fmrs	ip, s15
  399324:	e583c528 	str	ip, [r3, #1320]
  399328:	eb05a09d 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  39932c:	e5903008 	ldr	r3, [r0, #8]
  399330:	e3530000 	cmp	r3, #0	; 0x0
  399334:	0affff56 	beq	399094 <_ZN11Application10UpdateKeysEv+0x12c>
  399338:	eb05a099 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  39933c:	e5903008 	ldr	r3, [r0, #8]
  399340:	e3530005 	cmp	r3, #5	; 0x5
  399344:	0affff52 	beq	399094 <_ZN11Application10UpdateKeysEv+0x12c>
  399348:	eb05a095 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  39934c:	e5903008 	ldr	r3, [r0, #8]
  399350:	e3530001 	cmp	r3, #1	; 0x1
  399354:	1a0000b3 	bne	399628 <_ZN11Application10UpdateKeysEv+0x6c0>
  399358:	e285004c 	add	r0, r5, #76	; 0x4c
  39935c:	eb15b05e 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  399360:	e3500000 	cmp	r0, #0	; 0x0
  399364:	1a000183 	bne	399978 <_ZN11Application10UpdateKeysEv+0xa10>
  399368:	e59f3370 	ldr	r3, [pc, #880]	; 3996e0 <_ZN11Application10UpdateKeysEv+0x778>
  39936c:	e08f3003 	add	r3, pc, r3
  399370:	e5d33000 	ldrb	r3, [r3]
  399374:	e3530000 	cmp	r3, #0	; 0x0
  399378:	0affff53 	beq	3990cc <_ZN11Application10UpdateKeysEv+0x164>
  39937c:	e59d2010 	ldr	r2, [sp, #16]
  399380:	e794b002 	ldr	fp, [r4, r2]
  399384:	e59b3000 	ldr	r3, [fp]
  399388:	e1a00003 	mov	r0, r3
  39938c:	e5933000 	ldr	r3, [r3]
  399390:	e1a0e00f 	mov	lr, pc
  399394:	e593f140 	ldr	pc, [r3, #320]
  399398:	e3500000 	cmp	r0, #0	; 0x0
  39939c:	0a000006 	beq	3993bc <_ZN11Application10UpdateKeysEv+0x454>
  3993a0:	e59b3000 	ldr	r3, [fp]
  3993a4:	e1a00003 	mov	r0, r3
  3993a8:	e5933000 	ldr	r3, [r3]
  3993ac:	e1a0e00f 	mov	lr, pc
  3993b0:	e593f140 	ldr	pc, [r3, #320]
  3993b4:	eddf7ac0 	flds	s15, [pc, #768]
  3993b8:	edc07a22 	fsts	s15, [r0, #136]
  3993bc:	e59f3320 	ldr	r3, [pc, #800]	; 3996e4 <_ZN11Application10UpdateKeysEv+0x77c>
  3993c0:	e3a02000 	mov	r2, #0	; 0x0
  3993c4:	e08f3003 	add	r3, pc, r3
  3993c8:	e5c32000 	strb	r2, [r3]
  3993cc:	eaffff3e 	b	3990cc <_ZN11Application10UpdateKeysEv+0x164>
  3993d0:	ebff6fd9 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3993d4:	e3a03000 	mov	r3, #0	; 0x0
  3993d8:	e5c53000 	strb	r3, [r5]
  3993dc:	ebff6fd6 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3993e0:	e59f3300 	ldr	r3, [pc, #768]	; 3996e8 <_ZN11Application10UpdateKeysEv+0x780>
  3993e4:	e7943003 	ldr	r3, [r4, r3]
  3993e8:	e5d33000 	ldrb	r3, [r3]
  3993ec:	e3530000 	cmp	r3, #0	; 0x0
  3993f0:	1a000063 	bne	399584 <_ZN11Application10UpdateKeysEv+0x61c>
  3993f4:	e5cd3078 	strb	r3, [sp, #120]
  3993f8:	e3a03000 	mov	r3, #0	; 0x0
  3993fc:	e5cd3075 	strb	r3, [sp, #117]
  399400:	e3a08001 	mov	r8, #1	; 0x1
  399404:	e59f3394 	ldr	r3, [pc, #916]	; 3997a0 <_ZN11Application10UpdateKeysEv+0x838>
  399408:	e5cd8074 	strb	r8, [sp, #116]
  39940c:	e7943003 	ldr	r3, [r4, r3]
  399410:	e5d33000 	ldrb	r3, [r3]
  399414:	e3530000 	cmp	r3, #0	; 0x0
  399418:	1a0000e5 	bne	3997b4 <_ZN11Application10UpdateKeysEv+0x84c>
  39941c:	e59f3358 	ldr	r3, [pc, #856]	; 39977c <_ZN11Application10UpdateKeysEv+0x814>
  399420:	e7943003 	ldr	r3, [r4, r3]
  399424:	e5d33000 	ldrb	r3, [r3]
  399428:	e3530000 	cmp	r3, #0	; 0x0
  39942c:	1a00005c 	bne	3995a4 <_ZN11Application10UpdateKeysEv+0x63c>
  399430:	e59f3330 	ldr	r3, [pc, #816]	; 399768 <_ZN11Application10UpdateKeysEv+0x800>
  399434:	e7943003 	ldr	r3, [r4, r3]
  399438:	e5d33000 	ldrb	r3, [r3]
  39943c:	e3530000 	cmp	r3, #0	; 0x0
  399440:	0a0000eb 	beq	3997f4 <_ZN11Application10UpdateKeysEv+0x88c>
  399444:	ebffdd70 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399448:	e5903014 	ldr	r3, [r0, #20]
  39944c:	e3530000 	cmp	r3, #0	; 0x0
  399450:	0a00019c 	beq	399ac8 <_ZN11Application10UpdateKeysEv+0xb60>
  399454:	ebffdd6c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399458:	e28d6f86 	add	r6, sp, #536	; 0x218
  39945c:	e28d5074 	add	r5, sp, #116	; 0x74
  399460:	e5903014 	ldr	r3, [r0, #20]
  399464:	e1a00006 	mov	r0, r6
  399468:	e5931004 	ldr	r1, [r3, #4]
  39946c:	eb1a13e5 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  399470:	e59f1274 	ldr	r1, [pc, #628]	; 3996ec <_ZN11Application10UpdateKeysEv+0x784>
  399474:	e1a03008 	mov	r3, r8
  399478:	e1a00006 	mov	r0, r6
  39947c:	e08f1001 	add	r1, pc, r1
  399480:	e1a02005 	mov	r2, r5
  399484:	eb1805a8 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  399488:	e1a00006 	mov	r0, r6
  39948c:	eb180155 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  399490:	e1a00005 	mov	r0, r5
  399494:	eb19fd0b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  399498:	eaffff60 	b	399220 <_ZN11Application10UpdateKeysEv+0x2b8>
  39949c:	e2850050 	add	r0, r5, #80	; 0x50
  3994a0:	eb15b025 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  3994a4:	e3500000 	cmp	r0, #0	; 0x0
  3994a8:	0afffed7 	beq	39900c <_ZN11Application10UpdateKeysEv+0xa4>
  3994ac:	e59f3214 	ldr	r3, [pc, #532]	; 3996c8 <_ZN11Application10UpdateKeysEv+0x760>
  3994b0:	e1a00006 	mov	r0, r6
  3994b4:	e28d1098 	add	r1, sp, #152	; 0x98
  3994b8:	e3a02003 	mov	r2, #3	; 0x3
  3994bc:	e58d209c 	str	r2, [sp, #156]
  3994c0:	e3e02000 	mvn	r2, #0	; 0x0
  3994c4:	e7943003 	ldr	r3, [r4, r3]
  3994c8:	e58d20a0 	str	r2, [sp, #160]
  3994cc:	e2833008 	add	r3, r3, #8	; 0x8
  3994d0:	e58d3098 	str	r3, [sp, #152]
  3994d4:	eb08be77 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  3994d8:	e59f32b8 	ldr	r3, [pc, #696]	; 399798 <_ZN11Application10UpdateKeysEv+0x830>
  3994dc:	e7943003 	ldr	r3, [r4, r3]
  3994e0:	e2833008 	add	r3, r3, #8	; 0x8
  3994e4:	e58d3098 	str	r3, [sp, #152]
  3994e8:	eafffec7 	b	39900c <_ZN11Application10UpdateKeysEv+0xa4>
  3994ec:	e285904e 	add	r9, r5, #78	; 0x4e
  3994f0:	e1a00009 	mov	r0, r9
  3994f4:	eb15b010 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  3994f8:	e3500000 	cmp	r0, #0	; 0x0
  3994fc:	0afffee0 	beq	399084 <_ZN11Application10UpdateKeysEv+0x11c>
  399500:	e59b3000 	ldr	r3, [fp]
  399504:	e1a00003 	mov	r0, r3
  399508:	e5933000 	ldr	r3, [r3]
  39950c:	e1a0e00f 	mov	lr, pc
  399510:	e593f184 	ldr	pc, [r3, #388]
  399514:	e3500000 	cmp	r0, #0	; 0x0
  399518:	1a000110 	bne	399960 <_ZN11Application10UpdateKeysEv+0x9f8>
  39951c:	eef77a00 	fconsts	s15, #112
  399520:	e59b3000 	ldr	r3, [fp]
  399524:	ee17ea90 	fmrs	lr, s15
  399528:	e583e528 	str	lr, [r3, #1320]
  39952c:	eafffed4 	b	399084 <_ZN11Application10UpdateKeysEv+0x11c>
  399530:	e59f01b8 	ldr	r0, [pc, #440]	; 3996f0 <_ZN11Application10UpdateKeysEv+0x788>
  399534:	e3a020e6 	mov	r2, #230	; 0xe6
  399538:	e59f11b4 	ldr	r1, [pc, #436]	; 3996f4 <_ZN11Application10UpdateKeysEv+0x78c>
  39953c:	e59f31b4 	ldr	r3, [pc, #436]	; 3996f8 <_ZN11Application10UpdateKeysEv+0x790>
  399540:	e08f0000 	add	r0, pc, r0
  399544:	e59fc1b0 	ldr	ip, [pc, #432]	; 3996fc <_ZN11Application10UpdateKeysEv+0x794>
  399548:	e08f1001 	add	r1, pc, r1
  39954c:	e08f3003 	add	r3, pc, r3
  399550:	e08fc00c 	add	ip, pc, ip
  399554:	e58dc000 	str	ip, [sp]
  399558:	eb15ae6a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  39955c:	e3a03001 	mov	r3, #1	; 0x1
  399560:	e5cb3000 	strb	r3, [fp]
  399564:	e5953014 	ldr	r3, [r5, #20]
  399568:	e5952018 	ldr	r2, [r5, #24]
  39956c:	e3530000 	cmp	r3, #0	; 0x0
  399570:	e1a03002 	mov	r3, r2
  399574:	e1d250b6 	ldrh	r5, [r2, #6]
  399578:	1affff03 	bne	39918c <_ZN11Application10UpdateKeysEv+0x224>
  39957c:	e1a03002 	mov	r3, r2
  399580:	eafffedc 	b	3990f8 <_ZN11Application10UpdateKeysEv+0x190>
  399584:	e59f3174 	ldr	r3, [pc, #372]	; 399700 <_ZN11Application10UpdateKeysEv+0x798>
  399588:	e7943003 	ldr	r3, [r4, r3]
  39958c:	e5d33000 	ldrb	r3, [r3]
  399590:	eaffff97 	b	3993f4 <_ZN11Application10UpdateKeysEv+0x48c>
  399594:	eb013093 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  399598:	eb013614 	bl	3e6df0 <_ZNK16SceneNodeManager6reportEv>
  39959c:	e3a00001 	mov	r0, #1	; 0x1
  3995a0:	eaffff23 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  3995a4:	ebffdd18 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3995a8:	e28d6f8f 	add	r6, sp, #572	; 0x23c
  3995ac:	e28d5074 	add	r5, sp, #116	; 0x74
  3995b0:	e5903010 	ldr	r3, [r0, #16]
  3995b4:	e1a00006 	mov	r0, r6
  3995b8:	e5931004 	ldr	r1, [r3, #4]
  3995bc:	eb1a1391 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  3995c0:	e59f113c 	ldr	r1, [pc, #316]	; 399704 <_ZN11Application10UpdateKeysEv+0x79c>
  3995c4:	e1a03008 	mov	r3, r8
  3995c8:	e1a00006 	mov	r0, r6
  3995cc:	e08f1001 	add	r1, pc, r1
  3995d0:	e1a02005 	mov	r2, r5
  3995d4:	eb180554 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  3995d8:	e1a00006 	mov	r0, r6
  3995dc:	eb180101 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  3995e0:	eaffffaa 	b	399490 <_ZN11Application10UpdateKeysEv+0x528>
  3995e4:	e59d2010 	ldr	r2, [sp, #16]
  3995e8:	e28db08c 	add	fp, sp, #140	; 0x8c
  3995ec:	e7943002 	ldr	r3, [r4, r2]
  3995f0:	e5932000 	ldr	r2, [r3]
  3995f4:	e58d2008 	str	r2, [sp, #8]
  3995f8:	eb059fe9 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3995fc:	e590301c 	ldr	r3, [r0, #28]
  399600:	e1a0000b 	mov	r0, fp
  399604:	e1a01003 	mov	r1, r3
  399608:	e5933000 	ldr	r3, [r3]
  39960c:	e1a0e00f 	mov	lr, pc
  399610:	e593f024 	ldr	pc, [r3, #36]
  399614:	e59d2008 	ldr	r2, [sp, #8]
  399618:	e1a0100b 	mov	r1, fp
  39961c:	e1a00002 	mov	r0, r2
  399620:	eb075c69 	bl	5707cc <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE>
  399624:	eafffea8 	b	3990cc <_ZN11Application10UpdateKeysEv+0x164>
  399628:	eb059fdd 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  39962c:	e5903008 	ldr	r3, [r0, #8]
  399630:	e3530002 	cmp	r3, #2	; 0x2
  399634:	0affff47 	beq	399358 <_ZN11Application10UpdateKeysEv+0x3f0>
  399638:	eb059fd9 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  39963c:	e5903008 	ldr	r3, [r0, #8]
  399640:	e3530007 	cmp	r3, #7	; 0x7
  399644:	1afffea0 	bne	3990cc <_ZN11Application10UpdateKeysEv+0x164>
  399648:	eaffff42 	b	399358 <_ZN11Application10UpdateKeysEv+0x3f0>
  39964c:	e59f2154 	ldr	r2, [pc, #340]	; 3997a8 <_ZN11Application10UpdateKeysEv+0x840>
  399650:	e3073abc 	movw	r3, #31420	; 0x7abc
  399654:	e3403001 	movt	r3, #1	; 0x1
  399658:	e7942002 	ldr	r2, [r4, r2]
  39965c:	e5922000 	ldr	r2, [r2]
  399660:	e7923003 	ldr	r3, [r2, r3]
  399664:	e1a00003 	mov	r0, r3
  399668:	e5933000 	ldr	r3, [r3]
  39966c:	e1a0e00f 	mov	lr, pc
  399670:	e593f02c 	ldr	pc, [r3, #44]
  399674:	e3a00001 	mov	r0, #1	; 0x1
  399678:	eafffeed 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39967c:	eb059fc8 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  399680:	eeb78a00 	fconsts	s16, #112
  399684:	eb05a21f 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  399688:	eddf7a0a 	flds	s15, [pc, #40]
  39968c:	e285904e 	add	r9, r5, #78	; 0x4e
  399690:	ee070a10 	fmsr	s14, r0
  399694:	ee378a08 	fadds	s16, s14, s16
  399698:	eeb48a67 	fcmps	s16, s15
  39969c:	eef1fa10 	fmstat
  3996a0:	ceb08a67 	fcpysgt	s16, s15
  3996a4:	eb059fbe 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3996a8:	e3a02000 	mov	r2, #0	; 0x0
  3996ac:	ee181a10 	fmrs	r1, s16
  3996b0:	eb05a220 	bl	501f38 <_ZN13CameraManager4zoomEff>
  3996b4:	eafffe72 	b	399084 <_ZN11Application10UpdateKeysEv+0x11c>
  3996b8:	42480000 	.word	0x42480000
  3996bc:	00000000 	.word	0x00000000
  3996c0:	00aec528 	.word	0x00aec528
  3996c4:	00004038 	.word	0x00004038
  3996c8:	000014ec 	.word	0x000014ec
  3996cc:	00003748 	.word	0x00003748
  3996d0:	00c855d0 	.word	0x00c855d0
  3996d4:	000041e0 	.word	0x000041e0
  3996d8:	00000afc 	.word	0x00000afc
  3996dc:	00003790 	.word	0x00003790
  3996e0:	00c85320 	.word	0x00c85320
  3996e4:	00c852c8 	.word	0x00c852c8
  3996e8:	000009c0 	.word	0x000009c0
  3996ec:	00991230 	.word	0x00991230
  3996f0:	00991120 	.word	0x00991120
  3996f4:	00991128 	.word	0x00991128
  3996f8:	0099cea8 	.word	0x0099cea8
  3996fc:	00991150 	.word	0x00991150
  399700:	00003c28 	.word	0x00003c28
  399704:	009910e0 	.word	0x009910e0
  399708:	00990ed0 	.word	0x00990ed0
  39970c:	00990e80 	.word	0x00990e80
  399710:	00c84dcc 	.word	0x00c84dcc
  399714:	00c84cc0 	.word	0x00c84cc0
  399718:	00990bac 	.word	0x00990bac
  39971c:	00000a70 	.word	0x00000a70
  399720:	00990984 	.word	0x00990984
  399724:	00001128 	.word	0x00001128
  399728:	00004200 	.word	0x00004200
  39972c:	000005c4 	.word	0x000005c4
  399730:	00990828 	.word	0x00990828
  399734:	00990820 	.word	0x00990820
  399738:	00990774 	.word	0x00990774
  39973c:	00990720 	.word	0x00990720
  399740:	00990728 	.word	0x00990728
  399744:	009904d0 	.word	0x009904d0
  399748:	000040f4 	.word	0x000040f4
  39974c:	00000838 	.word	0x00000838
  399750:	00002ec0 	.word	0x00002ec0
  399754:	0099041c 	.word	0x0099041c
  399758:	009903e0 	.word	0x009903e0
  39975c:	009903bc 	.word	0x009903bc
  399760:	00990368 	.word	0x00990368
  399764:	0099032c 	.word	0x0099032c
  399768:	00003e4c 	.word	0x00003e4c
  39976c:	000006b4 	.word	0x000006b4
  399770:	00001460 	.word	0x00001460
  399774:	0000405c 	.word	0x0000405c
  399778:	00003ee8 	.word	0x00003ee8
  39977c:	0000469c 	.word	0x0000469c
  399780:	000025fc 	.word	0x000025fc
  399784:	00000bcc 	.word	0x00000bcc
  399788:	00003ba8 	.word	0x00003ba8
  39978c:	00990154 	.word	0x00990154
  399790:	0099014c 	.word	0x0099014c
  399794:	00001fc8 	.word	0x00001fc8
  399798:	00000b74 	.word	0x00000b74
  39979c:	009900c4 	.word	0x009900c4
  3997a0:	00003ec8 	.word	0x00003ec8
  3997a4:	00990024 	.word	0x00990024
  3997a8:	000047e0 	.word	0x000047e0
  3997ac:	0000227c 	.word	0x0000227c
  3997b0:	000019dc 	.word	0x000019dc
  3997b4:	ebffdc94 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3997b8:	e28d6e26 	add	r6, sp, #608	; 0x260
  3997bc:	e28d5074 	add	r5, sp, #116	; 0x74
  3997c0:	e5903018 	ldr	r3, [r0, #24]
  3997c4:	e1a00006 	mov	r0, r6
  3997c8:	e5931004 	ldr	r1, [r3, #4]
  3997cc:	eb1a130d 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  3997d0:	e51f10d0 	ldr	r1, [pc, #-208]	; 399708 <_ZN11Application10UpdateKeysEv+0x7a0>
  3997d4:	e1a03008 	mov	r3, r8
  3997d8:	e1a00006 	mov	r0, r6
  3997dc:	e08f1001 	add	r1, pc, r1
  3997e0:	e1a02005 	mov	r2, r5
  3997e4:	eb1804d0 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  3997e8:	e1a00006 	mov	r0, r6
  3997ec:	eb18007d 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  3997f0:	eaffff26 	b	399490 <_ZN11Application10UpdateKeysEv+0x528>
  3997f4:	ebffdc84 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3997f8:	e5903004 	ldr	r3, [r0, #4]
  3997fc:	e3530000 	cmp	r3, #0	; 0x0
  399800:	0a000075 	beq	3999dc <_ZN11Application10UpdateKeysEv+0xa74>
  399804:	ebffdc80 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399808:	e28d6f6b 	add	r6, sp, #428	; 0x1ac
  39980c:	e28d5074 	add	r5, sp, #116	; 0x74
  399810:	e5903004 	ldr	r3, [r0, #4]
  399814:	e1a00006 	mov	r0, r6
  399818:	e5931004 	ldr	r1, [r3, #4]
  39981c:	eb1a12f9 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  399820:	e51f111c 	ldr	r1, [pc, #-284]	; 39970c <_ZN11Application10UpdateKeysEv+0x7a4>
  399824:	e1a03008 	mov	r3, r8
  399828:	e1a00006 	mov	r0, r6
  39982c:	e08f1001 	add	r1, pc, r1
  399830:	e1a02005 	mov	r2, r5
  399834:	eb1804bc 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  399838:	e1a00006 	mov	r0, r6
  39983c:	eb180069 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  399840:	eaffff12 	b	399490 <_ZN11Application10UpdateKeysEv+0x528>
  399844:	e285004a 	add	r0, r5, #74	; 0x4a
  399848:	eb15af23 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  39984c:	e3500000 	cmp	r0, #0	; 0x0
  399850:	0afffe18 	beq	3990b8 <_ZN11Application10UpdateKeysEv+0x150>
  399854:	e59d3010 	ldr	r3, [sp, #16]
  399858:	e28db080 	add	fp, sp, #128	; 0x80
  39985c:	e7942003 	ldr	r2, [r4, r3]
  399860:	e592c000 	ldr	ip, [r2]
  399864:	e58d2008 	str	r2, [sp, #8]
  399868:	e58dc00c 	str	ip, [sp, #12]
  39986c:	eb059f4c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  399870:	e590301c 	ldr	r3, [r0, #28]
  399874:	e1a0000b 	mov	r0, fp
  399878:	e1a01003 	mov	r1, r3
  39987c:	e5933000 	ldr	r3, [r3]
  399880:	e1a0e00f 	mov	lr, pc
  399884:	e593f024 	ldr	pc, [r3, #36]
  399888:	e59dc00c 	ldr	ip, [sp, #12]
  39988c:	e1a0100b 	mov	r1, fp
  399890:	e1a0000c 	mov	r0, ip
  399894:	eb075bcc 	bl	5707cc <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE>
  399898:	e59d2008 	ldr	r2, [sp, #8]
  39989c:	e3a01000 	mov	r1, #0	; 0x0
  3998a0:	e5923000 	ldr	r3, [r2]
  3998a4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  3998a8:	e1a00003 	mov	r0, r3
  3998ac:	e5933000 	ldr	r3, [r3]
  3998b0:	e1a0e00f 	mov	lr, pc
  3998b4:	e593f18c 	ldr	pc, [r3, #396]
  3998b8:	e51f31b0 	ldr	r3, [pc, #-432]	; 399710 <_ZN11Application10UpdateKeysEv+0x7a8>
  3998bc:	e3a02001 	mov	r2, #1	; 0x1
  3998c0:	e08f3003 	add	r3, pc, r3
  3998c4:	e5c32000 	strb	r2, [r3]
  3998c8:	eafffdff 	b	3990cc <_ZN11Application10UpdateKeysEv+0x164>
  3998cc:	eb059f34 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3998d0:	eeb78a00 	fconsts	s16, #112
  3998d4:	eb05a18b 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  3998d8:	e285904e 	add	r9, r5, #78	; 0x4e
  3998dc:	eef17a08 	fconsts	s15, #24
  3998e0:	ee070a10 	fmsr	s14, r0
  3998e4:	ee378a48 	fsubs	s16, s14, s16
  3998e8:	eeb48a67 	fcmps	s16, s15
  3998ec:	eef1fa10 	fmstat
  3998f0:	4eb08a67 	fcpysmi	s16, s15
  3998f4:	eb059f2a 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3998f8:	e3a02000 	mov	r2, #0	; 0x0
  3998fc:	ee181a10 	fmrs	r1, s16
  399900:	eb05a18c 	bl	501f38 <_ZN13CameraManager4zoomEff>
  399904:	eafffdde 	b	399084 <_ZN11Application10UpdateKeysEv+0x11c>
  399908:	e59dc010 	ldr	ip, [sp, #16]
  39990c:	e3a01000 	mov	r1, #0	; 0x0
  399910:	e1a02001 	mov	r2, r1
  399914:	e794300c 	ldr	r3, [r4, ip]
  399918:	e5933000 	ldr	r3, [r3]
  39991c:	e1a00003 	mov	r0, r3
  399920:	e5933000 	ldr	r3, [r3]
  399924:	e1a0e00f 	mov	lr, pc
  399928:	e593f18c 	ldr	pc, [r3, #396]
  39992c:	e3a03000 	mov	r3, #0	; 0x0
  399930:	e5cb3000 	strb	r3, [fp]
  399934:	eafffde4 	b	3990cc <_ZN11Application10UpdateKeysEv+0x164>
  399938:	ebffdd89 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  39993c:	e5905004 	ldr	r5, [r0, #4]
  399940:	e2855001 	add	r5, r5, #1	; 0x1
  399944:	e3550005 	cmp	r5, #5	; 0x5
  399948:	cafffe38 	bgt	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39994c:	ebffdd84 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  399950:	e1a01005 	mov	r1, r5
  399954:	eb02de61 	bl	4512e0 <_ZN18WantedLevelManager14setWantedLevelEi>
  399958:	e3a00001 	mov	r0, #1	; 0x1
  39995c:	eafffe34 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  399960:	eb059f0f 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  399964:	e3001000 	movw	r1, #0	; 0x0
  399968:	e3441248 	movt	r1, #16968	; 0x4248
  39996c:	e3a02000 	mov	r2, #0	; 0x0
  399970:	eb05a170 	bl	501f38 <_ZN13CameraManager4zoomEff>
  399974:	eafffdc2 	b	399084 <_ZN11Application10UpdateKeysEv+0x11c>
  399978:	e285004a 	add	r0, r5, #74	; 0x4a
  39997c:	eb15aed6 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  399980:	e3500000 	cmp	r0, #0	; 0x0
  399984:	0afffe77 	beq	399368 <_ZN11Application10UpdateKeysEv+0x400>
  399988:	e59de010 	ldr	lr, [sp, #16]
  39998c:	e794b00e 	ldr	fp, [r4, lr]
  399990:	e59b3000 	ldr	r3, [fp]
  399994:	e1a00003 	mov	r0, r3
  399998:	e5933000 	ldr	r3, [r3]
  39999c:	e1a0e00f 	mov	lr, pc
  3999a0:	e593f140 	ldr	pc, [r3, #320]
  3999a4:	e3500000 	cmp	r0, #0	; 0x0
  3999a8:	0afffdc7 	beq	3990cc <_ZN11Application10UpdateKeysEv+0x164>
  3999ac:	e59b3000 	ldr	r3, [fp]
  3999b0:	e1a00003 	mov	r0, r3
  3999b4:	e5933000 	ldr	r3, [r3]
  3999b8:	e1a0e00f 	mov	lr, pc
  3999bc:	e593f140 	ldr	pc, [r3, #320]
  3999c0:	eef77a00 	fconsts	s15, #112
  3999c4:	e51f32b8 	ldr	r3, [pc, #-696]	; 399714 <_ZN11Application10UpdateKeysEv+0x7ac>
  3999c8:	e3a02001 	mov	r2, #1	; 0x1
  3999cc:	e08f3003 	add	r3, pc, r3
  3999d0:	edc07a22 	fsts	s15, [r0, #136]
  3999d4:	e5c32000 	strb	r2, [r3]
  3999d8:	eafffdbb 	b	3990cc <_ZN11Application10UpdateKeysEv+0x164>
  3999dc:	e28d5074 	add	r5, sp, #116	; 0x74
  3999e0:	eafffeaa 	b	399490 <_ZN11Application10UpdateKeysEv+0x528>
  3999e4:	e28a00f0 	add	r0, sl, #240	; 0xf0
  3999e8:	eb15aed3 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  3999ec:	e3500000 	cmp	r0, #0	; 0x0
  3999f0:	0a000048 	beq	399b18 <_ZN11Application10UpdateKeysEv+0xbb0>
  3999f4:	ebffdc89 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3999f8:	eb06f823 	bl	557a8c <_ZNK13ScriptManager27getFirstAvailableCheckpointEv>
  3999fc:	e1a08000 	mov	r8, r0
  399a00:	ebffdc86 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399a04:	eb06f844 	bl	557b1c <_ZNK13ScriptManager17getVehicleToStealEv>
  399a08:	e59dc010 	ldr	ip, [sp, #16]
  399a0c:	e794300c 	ldr	r3, [r4, ip]
  399a10:	e5935000 	ldr	r5, [r3]
  399a14:	e2553000 	subs	r3, r5, #0	; 0x0
  399a18:	13a03001 	movne	r3, #1	; 0x1
  399a1c:	e3580000 	cmp	r8, #0	; 0x0
  399a20:	03a06000 	moveq	r6, #0	; 0x0
  399a24:	12036001 	andne	r6, r3, #1	; 0x1
  399a28:	e3560000 	cmp	r6, #0	; 0x0
  399a2c:	1a00009e 	bne	399cac <_ZN11Application10UpdateKeysEv+0xd44>
  399a30:	e3500000 	cmp	r0, #0	; 0x0
  399a34:	03a02000 	moveq	r2, #0	; 0x0
  399a38:	12032001 	andne	r2, r3, #1	; 0x1
  399a3c:	e3520000 	cmp	r2, #0	; 0x0
  399a40:	1a0000be 	bne	399d40 <_ZN11Application10UpdateKeysEv+0xdd8>
  399a44:	e3530000 	cmp	r3, #0	; 0x0
  399a48:	0a00008f 	beq	399c8c <_ZN11Application10UpdateKeysEv+0xd24>
  399a4c:	e5953000 	ldr	r3, [r5]
  399a50:	e1a00005 	mov	r0, r5
  399a54:	e1a0e00f 	mov	lr, pc
  399a58:	e593f140 	ldr	pc, [r3, #320]
  399a5c:	e3500000 	cmp	r0, #0	; 0x0
  399a60:	0a000089 	beq	399c8c <_ZN11Application10UpdateKeysEv+0xd24>
  399a64:	eb031d0c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  399a68:	e5903008 	ldr	r3, [r0, #8]
  399a6c:	e3530000 	cmp	r3, #0	; 0x0
  399a70:	0a000085 	beq	399c8c <_ZN11Application10UpdateKeysEv+0xd24>
  399a74:	eb031d08 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  399a78:	e5900008 	ldr	r0, [r0, #8]
  399a7c:	eb039bbb 	bl	480970 <_ZNK4Race13getCheckpointEv>
  399a80:	e3500000 	cmp	r0, #0	; 0x0
  399a84:	0a000080 	beq	399c8c <_ZN11Application10UpdateKeysEv+0xd24>
  399a88:	e5953000 	ldr	r3, [r5]
  399a8c:	e1a00005 	mov	r0, r5
  399a90:	e1a0e00f 	mov	lr, pc
  399a94:	e593f140 	ldr	pc, [r3, #320]
  399a98:	e5903000 	ldr	r3, [r0]
  399a9c:	e1a06000 	mov	r6, r0
  399aa0:	e5935088 	ldr	r5, [r3, #136]
  399aa4:	eb031cfc 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  399aa8:	e5900008 	ldr	r0, [r0, #8]
  399aac:	eb039baf 	bl	480970 <_ZNK4Race13getCheckpointEv>
  399ab0:	e1a01000 	mov	r1, r0
  399ab4:	e1a00006 	mov	r0, r6
  399ab8:	e12fff35 	blx	r5
  399abc:	eb0079a7 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  399ac0:	e3a00001 	mov	r0, #1	; 0x1
  399ac4:	eafffdda 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  399ac8:	ebffdbcf 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399acc:	e590301c 	ldr	r3, [r0, #28]
  399ad0:	e3530000 	cmp	r3, #0	; 0x0
  399ad4:	0a000085 	beq	399cf0 <_ZN11Application10UpdateKeysEv+0xd88>
  399ad8:	ebffdbcb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399adc:	e28d6f7d 	add	r6, sp, #500	; 0x1f4
  399ae0:	e28d5074 	add	r5, sp, #116	; 0x74
  399ae4:	e590301c 	ldr	r3, [r0, #28]
  399ae8:	e1a00006 	mov	r0, r6
  399aec:	e5931004 	ldr	r1, [r3, #4]
  399af0:	eb1a1244 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  399af4:	e51f13e4 	ldr	r1, [pc, #-996]	; 399718 <_ZN11Application10UpdateKeysEv+0x7b0>
  399af8:	e1a03008 	mov	r3, r8
  399afc:	e1a00006 	mov	r0, r6
  399b00:	e08f1001 	add	r1, pc, r1
  399b04:	e1a02005 	mov	r2, r5
  399b08:	eb180407 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  399b0c:	e1a00006 	mov	r0, r6
  399b10:	eb17ffb4 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  399b14:	eafffe5d 	b	399490 <_ZN11Application10UpdateKeysEv+0x528>
  399b18:	e28a50ea 	add	r5, sl, #234	; 0xea
  399b1c:	e1a00005 	mov	r0, r5
  399b20:	eb15ae85 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  399b24:	e3500000 	cmp	r0, #0	; 0x0
  399b28:	1afffdc0 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399b2c:	e28a00ec 	add	r0, sl, #236	; 0xec
  399b30:	eb15ae81 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  399b34:	e3500000 	cmp	r0, #0	; 0x0
  399b38:	1a00008c 	bne	399d70 <_ZN11Application10UpdateKeysEv+0xe08>
  399b3c:	e28a00bc 	add	r0, sl, #188	; 0xbc
  399b40:	eb15ae7d 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  399b44:	e3500000 	cmp	r0, #0	; 0x0
  399b48:	1afffdb8 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399b4c:	e1a00005 	mov	r0, r5
  399b50:	eb15ae79 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  399b54:	e3500000 	cmp	r0, #0	; 0x0
  399b58:	1afffdb4 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399b5c:	e28a60b6 	add	r6, sl, #182	; 0xb6
  399b60:	e1a00006 	mov	r0, r6
  399b64:	eb15ae7c 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  399b68:	e3500000 	cmp	r0, #0	; 0x0
  399b6c:	0a000090 	beq	399db4 <_ZN11Application10UpdateKeysEv+0xe4c>
  399b70:	e51f345c 	ldr	r3, [pc, #-1116]	; 39971c <_ZN11Application10UpdateKeysEv+0x7b4>
  399b74:	e7943003 	ldr	r3, [r4, r3]
  399b78:	e5d33000 	ldrb	r3, [r3]
  399b7c:	e3530000 	cmp	r3, #0	; 0x0
  399b80:	1afffdaa 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399b84:	e28a80f6 	add	r8, sl, #246	; 0xf6
  399b88:	e1a00008 	mov	r0, r8
  399b8c:	eb15ae72 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  399b90:	e3500000 	cmp	r0, #0	; 0x0
  399b94:	0a000004 	beq	399bac <_ZN11Application10UpdateKeysEv+0xc44>
  399b98:	e51f347c 	ldr	r3, [pc, #-1148]	; 399724 <_ZN11Application10UpdateKeysEv+0x7bc>
  399b9c:	e7943003 	ldr	r3, [r4, r3]
  399ba0:	e5d33000 	ldrb	r3, [r3]
  399ba4:	e3530000 	cmp	r3, #0	; 0x0
  399ba8:	0a000008 	beq	399bd0 <_ZN11Application10UpdateKeysEv+0xc68>
  399bac:	e28a008a 	add	r0, sl, #138	; 0x8a
  399bb0:	eb15ae69 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  399bb4:	e3500000 	cmp	r0, #0	; 0x0
  399bb8:	0a000008 	beq	399be0 <_ZN11Application10UpdateKeysEv+0xc78>
  399bbc:	e51f34a0 	ldr	r3, [pc, #-1184]	; 399724 <_ZN11Application10UpdateKeysEv+0x7bc>
  399bc0:	e7943003 	ldr	r3, [r4, r3]
  399bc4:	e5d33000 	ldrb	r3, [r3]
  399bc8:	e3530000 	cmp	r3, #0	; 0x0
  399bcc:	0a000003 	beq	399be0 <_ZN11Application10UpdateKeysEv+0xc78>
  399bd0:	e51f3458 	ldr	r3, [pc, #-1112]	; 399780 <_ZN11Application10UpdateKeysEv+0x818>
  399bd4:	e3a02056 	mov	r2, #86	; 0x56
  399bd8:	e7943003 	ldr	r3, [r4, r3]
  399bdc:	e5832000 	str	r2, [r3]
  399be0:	e51f54c0 	ldr	r5, [pc, #-1216]	; 399728 <_ZN11Application10UpdateKeysEv+0x7c0>
  399be4:	e7943005 	ldr	r3, [r4, r5]
  399be8:	e5d33000 	ldrb	r3, [r3]
  399bec:	e3530000 	cmp	r3, #0	; 0x0
  399bf0:	0a0001eb 	beq	39a3a4 <_ZN11Application10UpdateKeysEv+0x143c>
  399bf4:	e51f345c 	ldr	r3, [pc, #-1116]	; 3997a0 <_ZN11Application10UpdateKeysEv+0x838>
  399bf8:	e7943003 	ldr	r3, [r4, r3]
  399bfc:	e5d38000 	ldrb	r8, [r3]
  399c00:	e3580000 	cmp	r8, #0	; 0x0
  399c04:	0a00017d 	beq	39a200 <_ZN11Application10UpdateKeysEv+0x1298>
  399c08:	e51f34a8 	ldr	r3, [pc, #-1192]	; 399768 <_ZN11Application10UpdateKeysEv+0x800>
  399c0c:	e7943003 	ldr	r3, [r4, r3]
  399c10:	e5d38000 	ldrb	r8, [r3]
  399c14:	e3580000 	cmp	r8, #0	; 0x0
  399c18:	0a000169 	beq	39a1c4 <_ZN11Application10UpdateKeysEv+0x125c>
  399c1c:	e51f34b8 	ldr	r3, [pc, #-1208]	; 39976c <_ZN11Application10UpdateKeysEv+0x804>
  399c20:	e7943003 	ldr	r3, [r4, r3]
  399c24:	e5d33000 	ldrb	r3, [r3]
  399c28:	e3530000 	cmp	r3, #0	; 0x0
  399c2c:	1a000144 	bne	39a144 <_ZN11Application10UpdateKeysEv+0x11dc>
  399c30:	e51f34c8 	ldr	r3, [pc, #-1224]	; 399770 <_ZN11Application10UpdateKeysEv+0x808>
  399c34:	e7943003 	ldr	r3, [r4, r3]
  399c38:	e5d33000 	ldrb	r3, [r3]
  399c3c:	e3530000 	cmp	r3, #0	; 0x0
  399c40:	1a00013b 	bne	39a134 <_ZN11Application10UpdateKeysEv+0x11cc>
  399c44:	e51f34d8 	ldr	r3, [pc, #-1240]	; 399774 <_ZN11Application10UpdateKeysEv+0x80c>
  399c48:	e7943003 	ldr	r3, [r4, r3]
  399c4c:	e5d33000 	ldrb	r3, [r3]
  399c50:	e3530000 	cmp	r3, #0	; 0x0
  399c54:	1a000004 	bne	399c6c <_ZN11Application10UpdateKeysEv+0xd04>
  399c58:	e51f34e8 	ldr	r3, [pc, #-1256]	; 399778 <_ZN11Application10UpdateKeysEv+0x810>
  399c5c:	e7943003 	ldr	r3, [r4, r3]
  399c60:	e5d33000 	ldrb	r3, [r3]
  399c64:	e3530000 	cmp	r3, #0	; 0x0
  399c68:	0a000210 	beq	39a4b0 <_ZN11Application10UpdateKeysEv+0x1548>
  399c6c:	ebffdb66 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399c70:	e5900030 	ldr	r0, [r0, #48]
  399c74:	eb08aae5 	bl	5c4810 <_ZN14CashShopLayout24NativeBackKeyinBoostShopEv>
  399c78:	e7943005 	ldr	r3, [r4, r5]
  399c7c:	e3a02000 	mov	r2, #0	; 0x0
  399c80:	e3a00001 	mov	r0, #1	; 0x1
  399c84:	e5c32000 	strb	r2, [r3]
  399c88:	eafffd69 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  399c8c:	ebffdbe3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399c90:	eb070540 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  399c94:	e3500000 	cmp	r0, #0	; 0x0
  399c98:	0a00003a 	beq	399d88 <_ZN11Application10UpdateKeysEv+0xe20>
  399c9c:	ebffdbdf 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399ca0:	eb06ed01 	bl	5550ac <_ZN13ScriptManager12skipCutsceneEv>
  399ca4:	e3a00001 	mov	r0, #1	; 0x1
  399ca8:	eafffd61 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  399cac:	e5953000 	ldr	r3, [r5]
  399cb0:	e1a00005 	mov	r0, r5
  399cb4:	e1a0e00f 	mov	lr, pc
  399cb8:	e593f140 	ldr	pc, [r3, #320]
  399cbc:	e2506000 	subs	r6, r0, #0	; 0x0
  399cc0:	0a000035 	beq	399d9c <_ZN11Application10UpdateKeysEv+0xe34>
  399cc4:	e5953000 	ldr	r3, [r5]
  399cc8:	e1a00005 	mov	r0, r5
  399ccc:	e1a0e00f 	mov	lr, pc
  399cd0:	e593f140 	ldr	pc, [r3, #320]
  399cd4:	e1a01008 	mov	r1, r8
  399cd8:	e5903000 	ldr	r3, [r0]
  399cdc:	e1a0e00f 	mov	lr, pc
  399ce0:	e593f088 	ldr	pc, [r3, #136]
  399ce4:	eb00791d 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  399ce8:	e3a00001 	mov	r0, #1	; 0x1
  399cec:	eafffd50 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  399cf0:	ebffdb45 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399cf4:	e5903028 	ldr	r3, [r0, #40]
  399cf8:	e3530000 	cmp	r3, #0	; 0x0
  399cfc:	0affff36 	beq	3999dc <_ZN11Application10UpdateKeysEv+0xa74>
  399d00:	ebffdb41 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399d04:	e28d6e1d 	add	r6, sp, #464	; 0x1d0
  399d08:	e28d5074 	add	r5, sp, #116	; 0x74
  399d0c:	e5903028 	ldr	r3, [r0, #40]
  399d10:	e1a00006 	mov	r0, r6
  399d14:	e5931004 	ldr	r1, [r3, #4]
  399d18:	eb1a11ba 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  399d1c:	e51f1604 	ldr	r1, [pc, #-1540]	; 399720 <_ZN11Application10UpdateKeysEv+0x7b8>
  399d20:	e1a03008 	mov	r3, r8
  399d24:	e1a00006 	mov	r0, r6
  399d28:	e08f1001 	add	r1, pc, r1
  399d2c:	e1a02005 	mov	r2, r5
  399d30:	eb18037d 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  399d34:	e1a00006 	mov	r0, r6
  399d38:	eb17ff2a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  399d3c:	eafffdd3 	b	399490 <_ZN11Application10UpdateKeysEv+0x528>
  399d40:	e1a01000 	mov	r1, r0
  399d44:	e3a02001 	mov	r2, #1	; 0x1
  399d48:	e5953000 	ldr	r3, [r5]
  399d4c:	e1a00005 	mov	r0, r5
  399d50:	e1a0e00f 	mov	lr, pc
  399d54:	e593f1dc 	ldr	pc, [r3, #476]
  399d58:	e1a00005 	mov	r0, r5
  399d5c:	e1a01006 	mov	r1, r6
  399d60:	eb076f3a 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  399d64:	eb0078fd 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  399d68:	e3a00001 	mov	r0, #1	; 0x1
  399d6c:	eafffd30 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  399d70:	ebffdbaa 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399d74:	e3e01000 	mvn	r1, #0	; 0x0
  399d78:	eb06f51e 	bl	5571f8 <_ZN13ScriptManager20rewindRunningScriptsEi>
  399d7c:	e3a00001 	mov	r0, #1	; 0x1
  399d80:	eafffd2b 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  399d84:	ebff5b28 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  399d88:	ebffdba4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399d8c:	eb06f2de 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  399d90:	e3500000 	cmp	r0, #0	; 0x0
  399d94:	0afffd25 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399d98:	eaffffbf 	b	399c9c <_ZN11Application10UpdateKeysEv+0xd34>
  399d9c:	e1a01008 	mov	r1, r8
  399da0:	e5953000 	ldr	r3, [r5]
  399da4:	e1a00005 	mov	r0, r5
  399da8:	e1a0e00f 	mov	lr, pc
  399dac:	e593f088 	ldr	pc, [r3, #136]
  399db0:	eaffffe8 	b	399d58 <_ZN11Application10UpdateKeysEv+0xdf0>
  399db4:	e28a008a 	add	r0, sl, #138	; 0x8a
  399db8:	eb15ade7 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  399dbc:	e3500000 	cmp	r0, #0	; 0x0
  399dc0:	0a000004 	beq	399dd8 <_ZN11Application10UpdateKeysEv+0xe70>
  399dc4:	e51f36a8 	ldr	r3, [pc, #-1704]	; 399724 <_ZN11Application10UpdateKeysEv+0x7bc>
  399dc8:	e7943003 	ldr	r3, [r4, r3]
  399dcc:	e5d33000 	ldrb	r3, [r3]
  399dd0:	e3530000 	cmp	r3, #0	; 0x0
  399dd4:	1affff65 	bne	399b70 <_ZN11Application10UpdateKeysEv+0xc08>
  399dd8:	e28a00f6 	add	r0, sl, #246	; 0xf6
  399ddc:	eb15adde 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  399de0:	e3500000 	cmp	r0, #0	; 0x0
  399de4:	0a000004 	beq	399dfc <_ZN11Application10UpdateKeysEv+0xe94>
  399de8:	e51f36cc 	ldr	r3, [pc, #-1740]	; 399724 <_ZN11Application10UpdateKeysEv+0x7bc>
  399dec:	e7943003 	ldr	r3, [r4, r3]
  399df0:	e5d33000 	ldrb	r3, [r3]
  399df4:	e3530000 	cmp	r3, #0	; 0x0
  399df8:	0affff5c 	beq	399b70 <_ZN11Application10UpdateKeysEv+0xc08>
  399dfc:	e1a00005 	mov	r0, r5
  399e00:	eb15add5 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  399e04:	e3500000 	cmp	r0, #0	; 0x0
  399e08:	0a0000aa 	beq	39a0b8 <_ZN11Application10UpdateKeysEv+0x1150>
  399e0c:	e51f3698 	ldr	r3, [pc, #-1688]	; 39977c <_ZN11Application10UpdateKeysEv+0x814>
  399e10:	e7943003 	ldr	r3, [r4, r3]
  399e14:	e5d33000 	ldrb	r3, [r3]
  399e18:	e3530000 	cmp	r3, #0	; 0x0
  399e1c:	1afffd03 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399e20:	e51f36a4 	ldr	r3, [pc, #-1700]	; 399784 <_ZN11Application10UpdateKeysEv+0x81c>
  399e24:	e7943003 	ldr	r3, [r4, r3]
  399e28:	e5d33000 	ldrb	r3, [r3]
  399e2c:	e3530000 	cmp	r3, #0	; 0x0
  399e30:	1afffcfe 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399e34:	e51f3714 	ldr	r3, [pc, #-1812]	; 399728 <_ZN11Application10UpdateKeysEv+0x7c0>
  399e38:	e7943003 	ldr	r3, [r4, r3]
  399e3c:	e5d33000 	ldrb	r3, [r3]
  399e40:	e3530000 	cmp	r3, #0	; 0x0
  399e44:	1afffcf9 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399e48:	e51f36c8 	ldr	r3, [pc, #-1736]	; 399788 <_ZN11Application10UpdateKeysEv+0x820>
  399e4c:	e7943003 	ldr	r3, [r4, r3]
  399e50:	e5d33000 	ldrb	r3, [r3]
  399e54:	e3530000 	cmp	r3, #0	; 0x0
  399e58:	1afffcf4 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399e5c:	ebffdaea 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399e60:	e5903004 	ldr	r3, [r0, #4]
  399e64:	e3530000 	cmp	r3, #0	; 0x0
  399e68:	0a000048 	beq	399f90 <_ZN11Application10UpdateKeysEv+0x1028>
  399e6c:	eb007dd2 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  399e70:	e3500000 	cmp	r0, #0	; 0x0
  399e74:	0a000045 	beq	399f90 <_ZN11Application10UpdateKeysEv+0x1028>
  399e78:	e51f36e0 	ldr	r3, [pc, #-1760]	; 3997a0 <_ZN11Application10UpdateKeysEv+0x838>
  399e7c:	e7943003 	ldr	r3, [r4, r3]
  399e80:	e5d33000 	ldrb	r3, [r3]
  399e84:	e3530000 	cmp	r3, #0	; 0x0
  399e88:	1a000040 	bne	399f90 <_ZN11Application10UpdateKeysEv+0x1028>
  399e8c:	e59d2010 	ldr	r2, [sp, #16]
  399e90:	e7943002 	ldr	r3, [r4, r2]
  399e94:	e5933000 	ldr	r3, [r3]
  399e98:	e1a00003 	mov	r0, r3
  399e9c:	e5933000 	ldr	r3, [r3]
  399ea0:	e1a0e00f 	mov	lr, pc
  399ea4:	e593f184 	ldr	pc, [r3, #388]
  399ea8:	e3500000 	cmp	r0, #0	; 0x0
  399eac:	151f3788 	ldrne	r3, [pc, #-1928]	; 39972c <_ZN11Application10UpdateKeysEv+0x7c4>
  399eb0:	13a02001 	movne	r2, #1	; 0x1
  399eb4:	17943003 	ldrne	r3, [r4, r3]
  399eb8:	15c32000 	strbne	r2, [r3]
  399ebc:	ebffdb57 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399ec0:	e51f1798 	ldr	r1, [pc, #-1944]	; 399730 <_ZN11Application10UpdateKeysEv+0x7c8>
  399ec4:	e3a02000 	mov	r2, #0	; 0x0
  399ec8:	e08f1001 	add	r1, pc, r1
  399ecc:	eb06f218 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  399ed0:	e1a05000 	mov	r5, r0
  399ed4:	ebffdb51 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399ed8:	e51f17ac 	ldr	r1, [pc, #-1964]	; 399734 <_ZN11Application10UpdateKeysEv+0x7cc>
  399edc:	e3a02000 	mov	r2, #0	; 0x0
  399ee0:	e08f1001 	add	r1, pc, r1
  399ee4:	eb06f212 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  399ee8:	e595301c 	ldr	r3, [r5, #28]
  399eec:	e3530002 	cmp	r3, #2	; 0x2
  399ef0:	0afffcce 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399ef4:	e590301c 	ldr	r3, [r0, #28]
  399ef8:	e3530002 	cmp	r3, #2	; 0x2
  399efc:	0afffccb 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399f00:	e59d9010 	ldr	r9, [sp, #16]
  399f04:	e7943009 	ldr	r3, [r4, r9]
  399f08:	e5933000 	ldr	r3, [r3]
  399f0c:	e1a00003 	mov	r0, r3
  399f10:	e5933000 	ldr	r3, [r3]
  399f14:	e1a0e00f 	mov	lr, pc
  399f18:	e593f184 	ldr	pc, [r3, #388]
  399f1c:	e2505000 	subs	r5, r0, #0	; 0x0
  399f20:	1a000012 	bne	399f70 <_ZN11Application10UpdateKeysEv+0x1008>
  399f24:	ebffdae0 	bl	390aac <_ZN12EventManager11getInstanceEv>
  399f28:	e51f379c 	ldr	r3, [pc, #-1948]	; 399794 <_ZN11Application10UpdateKeysEv+0x82c>
  399f2c:	e28d101c 	add	r1, sp, #28	; 0x1c
  399f30:	e3a0200d 	mov	r2, #13	; 0xd
  399f34:	e58d5030 	str	r5, [sp, #48]
  399f38:	e7943003 	ldr	r3, [r4, r3]
  399f3c:	e58d2020 	str	r2, [sp, #32]
  399f40:	e3a02002 	mov	r2, #2	; 0x2
  399f44:	e2833008 	add	r3, r3, #8	; 0x8
  399f48:	e58d2024 	str	r2, [sp, #36]
  399f4c:	e58d301c 	str	r3, [sp, #28]
  399f50:	e3e02000 	mvn	r2, #0	; 0x0
  399f54:	e58d5028 	str	r5, [sp, #40]
  399f58:	e58d202c 	str	r2, [sp, #44]
  399f5c:	eb08bbd5 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  399f60:	e51f37d0 	ldr	r3, [pc, #-2000]	; 399798 <_ZN11Application10UpdateKeysEv+0x830>
  399f64:	e7943003 	ldr	r3, [r4, r3]
  399f68:	e2833008 	add	r3, r3, #8	; 0x8
  399f6c:	e58d301c 	str	r3, [sp, #28]
  399f70:	ebffdb2a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399f74:	e51f1844 	ldr	r1, [pc, #-2116]	; 399738 <_ZN11Application10UpdateKeysEv+0x7d0>
  399f78:	e3a02000 	mov	r2, #0	; 0x0
  399f7c:	e08f1001 	add	r1, pc, r1
  399f80:	eb06f1eb 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  399f84:	ebffdb1e 	bl	390c04 <_ZN6Script6runNowEv>
  399f88:	e3a00001 	mov	r0, #1	; 0x1
  399f8c:	eafffca8 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  399f90:	ebffda9d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  399f94:	e5903004 	ldr	r3, [r0, #4]
  399f98:	e3530000 	cmp	r3, #0	; 0x0
  399f9c:	0afffca3 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399fa0:	eb007d85 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  399fa4:	e2506000 	subs	r6, r0, #0	; 0x0
  399fa8:	1afffca0 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399fac:	e51f3814 	ldr	r3, [pc, #-2068]	; 3997a0 <_ZN11Application10UpdateKeysEv+0x838>
  399fb0:	e7943003 	ldr	r3, [r4, r3]
  399fb4:	e5d33000 	ldrb	r3, [r3]
  399fb8:	e3530000 	cmp	r3, #0	; 0x0
  399fbc:	0afffc9b 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  399fc0:	ebffdb16 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399fc4:	e51f1890 	ldr	r1, [pc, #-2192]	; 39973c <_ZN11Application10UpdateKeysEv+0x7d4>
  399fc8:	e1a02006 	mov	r2, r6
  399fcc:	e51f5894 	ldr	r5, [pc, #-2196]	; 399740 <_ZN11Application10UpdateKeysEv+0x7d8>
  399fd0:	e08f1001 	add	r1, pc, r1
  399fd4:	eb06f1d6 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  399fd8:	e08f5005 	add	r5, pc, r5
  399fdc:	e1a08000 	mov	r8, r0
  399fe0:	ebffdb0e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  399fe4:	e1a01005 	mov	r1, r5
  399fe8:	e1a02006 	mov	r2, r6
  399fec:	eb06f1d0 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  399ff0:	e59dc010 	ldr	ip, [sp, #16]
  399ff4:	e794300c 	ldr	r3, [r4, ip]
  399ff8:	e5933000 	ldr	r3, [r3]
  399ffc:	e1a09000 	mov	r9, r0
  39a000:	e1a00003 	mov	r0, r3
  39a004:	e5933000 	ldr	r3, [r3]
  39a008:	e1a0e00f 	mov	lr, pc
  39a00c:	e593f184 	ldr	pc, [r3, #388]
  39a010:	e250a000 	subs	sl, r0, #0	; 0x0
  39a014:	0a000017 	beq	39a078 <_ZN11Application10UpdateKeysEv+0x1110>
  39a018:	e598301c 	ldr	r3, [r8, #28]
  39a01c:	e3530002 	cmp	r3, #2	; 0x2
  39a020:	0a000007 	beq	39a044 <_ZN11Application10UpdateKeysEv+0x10dc>
  39a024:	e599301c 	ldr	r3, [r9, #28]
  39a028:	e3530002 	cmp	r3, #2	; 0x2
  39a02c:	0a000004 	beq	39a044 <_ZN11Application10UpdateKeysEv+0x10dc>
  39a030:	ebffdafa 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39a034:	e1a01005 	mov	r1, r5
  39a038:	e1a02006 	mov	r2, r6
  39a03c:	eb06f1bc 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  39a040:	ebffdaef 	bl	390c04 <_ZN6Script6runNowEv>
  39a044:	e59d0014 	ldr	r0, [sp, #20]
  39a048:	e3a01001 	mov	r1, #1	; 0x1
  39a04c:	ebfffbc1 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  39a050:	e51f28b0 	ldr	r2, [pc, #-2224]	; 3997a8 <_ZN11Application10UpdateKeysEv+0x840>
  39a054:	e3073af4 	movw	r3, #31476	; 0x7af4
  39a058:	e3a01001 	mov	r1, #1	; 0x1
  39a05c:	e3403001 	movt	r3, #1	; 0x1
  39a060:	e7942002 	ldr	r2, [r4, r2]
  39a064:	e5922000 	ldr	r2, [r2]
  39a068:	e7920003 	ldr	r0, [r2, r3]
  39a06c:	eb02906b 	bl	43e220 <_ZN15CControlManager12enterSnipingEb>
  39a070:	e3a00001 	mov	r0, #1	; 0x1
  39a074:	eafffc6e 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a078:	e598301c 	ldr	r3, [r8, #28]
  39a07c:	e3530002 	cmp	r3, #2	; 0x2
  39a080:	0a000007 	beq	39a0a4 <_ZN11Application10UpdateKeysEv+0x113c>
  39a084:	e599301c 	ldr	r3, [r9, #28]
  39a088:	e3530002 	cmp	r3, #2	; 0x2
  39a08c:	0a000004 	beq	39a0a4 <_ZN11Application10UpdateKeysEv+0x113c>
  39a090:	ebffdae2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39a094:	e1a01005 	mov	r1, r5
  39a098:	e1a0200a 	mov	r2, sl
  39a09c:	eb06f1a4 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  39a0a0:	ebffdad7 	bl	390c04 <_ZN6Script6runNowEv>
  39a0a4:	e59d0014 	ldr	r0, [sp, #20]
  39a0a8:	e3a01001 	mov	r1, #1	; 0x1
  39a0ac:	ebfffba9 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  39a0b0:	e3a00001 	mov	r0, #1	; 0x1
  39a0b4:	eafffc5e 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a0b8:	e28a006a 	add	r0, sl, #106	; 0x6a
  39a0bc:	eb15ad26 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  39a0c0:	e3500000 	cmp	r0, #0	; 0x0
  39a0c4:	1affff50 	bne	399e0c <_ZN11Application10UpdateKeysEv+0xea4>
  39a0c8:	e28a0062 	add	r0, sl, #98	; 0x62
  39a0cc:	eb15ad02 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  39a0d0:	e3500000 	cmp	r0, #0	; 0x0
  39a0d4:	0a00001e 	beq	39a154 <_ZN11Application10UpdateKeysEv+0x11ec>
  39a0d8:	e51f3940 	ldr	r3, [pc, #-2368]	; 3997a0 <_ZN11Application10UpdateKeysEv+0x838>
  39a0dc:	e7943003 	ldr	r3, [r4, r3]
  39a0e0:	e5d33000 	ldrb	r3, [r3]
  39a0e4:	e3530000 	cmp	r3, #0	; 0x0
  39a0e8:	0afffc50 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a0ec:	ebffda46 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a0f0:	e5903030 	ldr	r3, [r0, #48]
  39a0f4:	e3530000 	cmp	r3, #0	; 0x0
  39a0f8:	1afffc4c 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a0fc:	e51f399c 	ldr	r3, [pc, #-2460]	; 399768 <_ZN11Application10UpdateKeysEv+0x800>
  39a100:	e7943003 	ldr	r3, [r4, r3]
  39a104:	e5d33000 	ldrb	r3, [r3]
  39a108:	e3530000 	cmp	r3, #0	; 0x0
  39a10c:	1afffc47 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a110:	ebffdb71 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39a114:	eb016fb5 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  39a118:	e3a01efa 	mov	r1, #4000	; 0xfa0
  39a11c:	e1a05000 	mov	r5, r0
  39a120:	eb00a1ee 	bl	3c28e0 <_ZN12GSInGameMenu4zoomEi>
  39a124:	e1a00005 	mov	r0, r5
  39a128:	eb00a353 	bl	3c2e7c <_ZN12GSInGameMenu12_replacementEv>
  39a12c:	e3a00001 	mov	r0, #1	; 0x1
  39a130:	eafffc3f 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a134:	ebffda34 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a138:	e5900028 	ldr	r0, [r0, #40]
  39a13c:	eb089e1a 	bl	5c19ac <_ZN19CarRentalShopLayout22NativeBackKeyinCarShopEv>
  39a140:	eafffecc 	b	399c78 <_ZN11Application10UpdateKeysEv+0xd10>
  39a144:	ebffda30 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a148:	e5900014 	ldr	r0, [r0, #20]
  39a14c:	eb089c6b 	bl	5c1300 <_ZN16CustomShopLayout24NativeBackKeyInClothshopEv>
  39a150:	eafffec8 	b	399c78 <_ZN11Application10UpdateKeysEv+0xd10>
  39a154:	e28a008c 	add	r0, sl, #140	; 0x8c
  39a158:	eb15acdf 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  39a15c:	e3500000 	cmp	r0, #0	; 0x0
  39a160:	0afffc33 	beq	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a164:	e51f39cc 	ldr	r3, [pc, #-2508]	; 3997a0 <_ZN11Application10UpdateKeysEv+0x838>
  39a168:	e7943003 	ldr	r3, [r4, r3]
  39a16c:	e5d33000 	ldrb	r3, [r3]
  39a170:	e3530000 	cmp	r3, #0	; 0x0
  39a174:	0afffc2d 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a178:	ebffda23 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a17c:	e5903030 	ldr	r3, [r0, #48]
  39a180:	e3530000 	cmp	r3, #0	; 0x0
  39a184:	1afffc29 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a188:	e51f3a28 	ldr	r3, [pc, #-2600]	; 399768 <_ZN11Application10UpdateKeysEv+0x800>
  39a18c:	e7943003 	ldr	r3, [r4, r3]
  39a190:	e5d33000 	ldrb	r3, [r3]
  39a194:	e3530000 	cmp	r3, #0	; 0x0
  39a198:	1afffc24 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a19c:	ebffdb4e 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39a1a0:	eb016f92 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  39a1a4:	e30f1060 	movw	r1, #61536	; 0xf060
  39a1a8:	e34f1fff 	movt	r1, #65535	; 0xffff
  39a1ac:	e1a05000 	mov	r5, r0
  39a1b0:	eb00a1ca 	bl	3c28e0 <_ZN12GSInGameMenu4zoomEi>
  39a1b4:	e1a00005 	mov	r0, r5
  39a1b8:	eb00a32f 	bl	3c2e7c <_ZN12GSInGameMenu12_replacementEv>
  39a1bc:	e3a00001 	mov	r0, #1	; 0x1
  39a1c0:	eafffc1b 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a1c4:	ebffda10 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a1c8:	e28d6f62 	add	r6, sp, #392	; 0x188
  39a1cc:	e5903018 	ldr	r3, [r0, #24]
  39a1d0:	e1a00006 	mov	r0, r6
  39a1d4:	e5931004 	ldr	r1, [r3, #4]
  39a1d8:	eb1a108a 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  39a1dc:	e51f1aa0 	ldr	r1, [pc, #-2720]	; 399744 <_ZN11Application10UpdateKeysEv+0x7dc>
  39a1e0:	e1a02008 	mov	r2, r8
  39a1e4:	e1a00006 	mov	r0, r6
  39a1e8:	e08f1001 	add	r1, pc, r1
  39a1ec:	e1a03008 	mov	r3, r8
  39a1f0:	eb18024d 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  39a1f4:	e1a00006 	mov	r0, r6
  39a1f8:	eb17fdfa 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  39a1fc:	eafffe9d 	b	399c78 <_ZN11Application10UpdateKeysEv+0xd10>
  39a200:	e51f3ac0 	ldr	r3, [pc, #-2752]	; 399748 <_ZN11Application10UpdateKeysEv+0x7e0>
  39a204:	e7943003 	ldr	r3, [r4, r3]
  39a208:	e5d33000 	ldrb	r3, [r3]
  39a20c:	e3530000 	cmp	r3, #0	; 0x0
  39a210:	1a000045 	bne	39a32c <_ZN11Application10UpdateKeysEv+0x13c4>
  39a214:	e51f3aac 	ldr	r3, [pc, #-2732]	; 399770 <_ZN11Application10UpdateKeysEv+0x808>
  39a218:	e7943003 	ldr	r3, [r4, r3]
  39a21c:	e5d33000 	ldrb	r3, [r3]
  39a220:	e3530000 	cmp	r3, #0	; 0x0
  39a224:	0a000004 	beq	39a23c <_ZN11Application10UpdateKeysEv+0x12d4>
  39a228:	e51f3ae4 	ldr	r3, [pc, #-2788]	; 39974c <_ZN11Application10UpdateKeysEv+0x7e4>
  39a22c:	e7943003 	ldr	r3, [r4, r3]
  39a230:	e5d38000 	ldrb	r8, [r3]
  39a234:	e3580000 	cmp	r8, #0	; 0x0
  39a238:	0a00004a 	beq	39a368 <_ZN11Application10UpdateKeysEv+0x1400>
  39a23c:	e51f3ad8 	ldr	r3, [pc, #-2776]	; 39976c <_ZN11Application10UpdateKeysEv+0x804>
  39a240:	e7943003 	ldr	r3, [r4, r3]
  39a244:	e5d38000 	ldrb	r8, [r3]
  39a248:	e3580000 	cmp	r8, #0	; 0x0
  39a24c:	1a000018 	bne	39a2b4 <_ZN11Application10UpdateKeysEv+0x134c>
  39a250:	e51f3adc 	ldr	r3, [pc, #-2780]	; 39977c <_ZN11Application10UpdateKeysEv+0x814>
  39a254:	e7943003 	ldr	r3, [r4, r3]
  39a258:	e5d33000 	ldrb	r3, [r3]
  39a25c:	e3530000 	cmp	r3, #0	; 0x0
  39a260:	0a000004 	beq	39a278 <_ZN11Application10UpdateKeysEv+0x1310>
  39a264:	e51f3b1c 	ldr	r3, [pc, #-2844]	; 399750 <_ZN11Application10UpdateKeysEv+0x7e8>
  39a268:	e7943003 	ldr	r3, [r4, r3]
  39a26c:	e5933000 	ldr	r3, [r3]
  39a270:	e3530001 	cmp	r3, #1	; 0x1
  39a274:	0a00001d 	beq	39a2f0 <_ZN11Application10UpdateKeysEv+0x1388>
  39a278:	ebffd9e3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a27c:	e28d60d4 	add	r6, sp, #212	; 0xd4
  39a280:	e5903004 	ldr	r3, [r0, #4]
  39a284:	e1a00006 	mov	r0, r6
  39a288:	e5931004 	ldr	r1, [r3, #4]
  39a28c:	eb1a105d 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  39a290:	e51f1b44 	ldr	r1, [pc, #-2884]	; 399754 <_ZN11Application10UpdateKeysEv+0x7ec>
  39a294:	e3a02000 	mov	r2, #0	; 0x0
  39a298:	e1a00006 	mov	r0, r6
  39a29c:	e08f1001 	add	r1, pc, r1
  39a2a0:	e1a03002 	mov	r3, r2
  39a2a4:	eb180220 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  39a2a8:	e1a00006 	mov	r0, r6
  39a2ac:	eb17fdcd 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  39a2b0:	eafffe70 	b	399c78 <_ZN11Application10UpdateKeysEv+0xd10>
  39a2b4:	ebffd9d4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a2b8:	e28d6f47 	add	r6, sp, #284	; 0x11c
  39a2bc:	e5903014 	ldr	r3, [r0, #20]
  39a2c0:	e1a00006 	mov	r0, r6
  39a2c4:	e5931004 	ldr	r1, [r3, #4]
  39a2c8:	eb1a104e 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  39a2cc:	e51f1b7c 	ldr	r1, [pc, #-2940]	; 399758 <_ZN11Application10UpdateKeysEv+0x7f0>
  39a2d0:	e3a02000 	mov	r2, #0	; 0x0
  39a2d4:	e1a00006 	mov	r0, r6
  39a2d8:	e08f1001 	add	r1, pc, r1
  39a2dc:	e1a03002 	mov	r3, r2
  39a2e0:	eb180211 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  39a2e4:	e1a00006 	mov	r0, r6
  39a2e8:	eb17fdbe 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  39a2ec:	eafffe61 	b	399c78 <_ZN11Application10UpdateKeysEv+0xd10>
  39a2f0:	ebffd9c5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a2f4:	e28d60f8 	add	r6, sp, #248	; 0xf8
  39a2f8:	e5903010 	ldr	r3, [r0, #16]
  39a2fc:	e1a00006 	mov	r0, r6
  39a300:	e5931004 	ldr	r1, [r3, #4]
  39a304:	eb1a103f 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  39a308:	e51f1bb4 	ldr	r1, [pc, #-2996]	; 39975c <_ZN11Application10UpdateKeysEv+0x7f4>
  39a30c:	e1a02008 	mov	r2, r8
  39a310:	e1a00006 	mov	r0, r6
  39a314:	e08f1001 	add	r1, pc, r1
  39a318:	e1a03008 	mov	r3, r8
  39a31c:	eb180202 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  39a320:	e1a00006 	mov	r0, r6
  39a324:	eb17fdaf 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  39a328:	eafffe52 	b	399c78 <_ZN11Application10UpdateKeysEv+0xd10>
  39a32c:	ebffd9b6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a330:	e28d6f59 	add	r6, sp, #356	; 0x164
  39a334:	e590301c 	ldr	r3, [r0, #28]
  39a338:	e1a00006 	mov	r0, r6
  39a33c:	e5931004 	ldr	r1, [r3, #4]
  39a340:	eb1a1030 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  39a344:	e51f1bec 	ldr	r1, [pc, #-3052]	; 399760 <_ZN11Application10UpdateKeysEv+0x7f8>
  39a348:	e1a02008 	mov	r2, r8
  39a34c:	e1a00006 	mov	r0, r6
  39a350:	e08f1001 	add	r1, pc, r1
  39a354:	e1a03008 	mov	r3, r8
  39a358:	eb1801f3 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  39a35c:	e1a00006 	mov	r0, r6
  39a360:	eb17fda0 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  39a364:	eafffe43 	b	399c78 <_ZN11Application10UpdateKeysEv+0xd10>
  39a368:	ebffd9a7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a36c:	e28d6d05 	add	r6, sp, #320	; 0x140
  39a370:	e5903028 	ldr	r3, [r0, #40]
  39a374:	e1a00006 	mov	r0, r6
  39a378:	e5931004 	ldr	r1, [r3, #4]
  39a37c:	eb1a1021 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  39a380:	e51f1c24 	ldr	r1, [pc, #-3108]	; 399764 <_ZN11Application10UpdateKeysEv+0x7fc>
  39a384:	e1a02008 	mov	r2, r8
  39a388:	e1a00006 	mov	r0, r6
  39a38c:	e08f1001 	add	r1, pc, r1
  39a390:	e1a03008 	mov	r3, r8
  39a394:	eb1801e4 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  39a398:	e1a00006 	mov	r0, r6
  39a39c:	eb17fd91 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  39a3a0:	eafffe34 	b	399c78 <_ZN11Application10UpdateKeysEv+0xd10>
  39a3a4:	e51f3c44 	ldr	r3, [pc, #-3140]	; 399768 <_ZN11Application10UpdateKeysEv+0x800>
  39a3a8:	e7943003 	ldr	r3, [r4, r3]
  39a3ac:	e5d33000 	ldrb	r3, [r3]
  39a3b0:	e3530000 	cmp	r3, #0	; 0x0
  39a3b4:	0a000022 	beq	39a444 <_ZN11Application10UpdateKeysEv+0x14dc>
  39a3b8:	e51f3c54 	ldr	r3, [pc, #-3156]	; 39976c <_ZN11Application10UpdateKeysEv+0x804>
  39a3bc:	e7943003 	ldr	r3, [r4, r3]
  39a3c0:	e5d33000 	ldrb	r3, [r3]
  39a3c4:	e3530000 	cmp	r3, #0	; 0x0
  39a3c8:	1a000018 	bne	39a430 <_ZN11Application10UpdateKeysEv+0x14c8>
  39a3cc:	e51f3c64 	ldr	r3, [pc, #-3172]	; 399770 <_ZN11Application10UpdateKeysEv+0x808>
  39a3d0:	e7943003 	ldr	r3, [r4, r3]
  39a3d4:	e5d33000 	ldrb	r3, [r3]
  39a3d8:	e3530000 	cmp	r3, #0	; 0x0
  39a3dc:	1a00000e 	bne	39a41c <_ZN11Application10UpdateKeysEv+0x14b4>
  39a3e0:	e51f3c74 	ldr	r3, [pc, #-3188]	; 399774 <_ZN11Application10UpdateKeysEv+0x80c>
  39a3e4:	e7943003 	ldr	r3, [r4, r3]
  39a3e8:	e5d33000 	ldrb	r3, [r3]
  39a3ec:	e3530000 	cmp	r3, #0	; 0x0
  39a3f0:	1a000004 	bne	39a408 <_ZN11Application10UpdateKeysEv+0x14a0>
  39a3f4:	e51f3c84 	ldr	r3, [pc, #-3204]	; 399778 <_ZN11Application10UpdateKeysEv+0x810>
  39a3f8:	e7943003 	ldr	r3, [r4, r3]
  39a3fc:	e5d33000 	ldrb	r3, [r3]
  39a400:	e3530000 	cmp	r3, #0	; 0x0
  39a404:	0a00002d 	beq	39a4c0 <_ZN11Application10UpdateKeysEv+0x1558>
  39a408:	ebffd97f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a40c:	e5900030 	ldr	r0, [r0, #48]
  39a410:	eb08a8fe 	bl	5c4810 <_ZN14CashShopLayout24NativeBackKeyinBoostShopEv>
  39a414:	e3a00001 	mov	r0, #1	; 0x1
  39a418:	eafffb85 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a41c:	ebffd97a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a420:	e5900028 	ldr	r0, [r0, #40]
  39a424:	eb089d60 	bl	5c19ac <_ZN19CarRentalShopLayout22NativeBackKeyinCarShopEv>
  39a428:	e3a00001 	mov	r0, #1	; 0x1
  39a42c:	eafffb80 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a430:	ebffd975 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a434:	e5900014 	ldr	r0, [r0, #20]
  39a438:	eb089bb0 	bl	5c1300 <_ZN16CustomShopLayout24NativeBackKeyInClothshopEv>
  39a43c:	e3a00001 	mov	r0, #1	; 0x1
  39a440:	eafffb7b 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a444:	ebffd970 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a448:	e5903004 	ldr	r3, [r0, #4]
  39a44c:	e3530000 	cmp	r3, #0	; 0x0
  39a450:	0a000026 	beq	39a4f0 <_ZN11Application10UpdateKeysEv+0x1588>
  39a454:	e51f3ce0 	ldr	r3, [pc, #-3296]	; 39977c <_ZN11Application10UpdateKeysEv+0x814>
  39a458:	e7943003 	ldr	r3, [r4, r3]
  39a45c:	e5d33000 	ldrb	r3, [r3]
  39a460:	e3530000 	cmp	r3, #0	; 0x0
  39a464:	0a000021 	beq	39a4f0 <_ZN11Application10UpdateKeysEv+0x1588>
  39a468:	e51f3cc0 	ldr	r3, [pc, #-3264]	; 3997b0 <_ZN11Application10UpdateKeysEv+0x848>
  39a46c:	e7943003 	ldr	r3, [r4, r3]
  39a470:	e5d35000 	ldrb	r5, [r3]
  39a474:	e3550000 	cmp	r5, #0	; 0x0
  39a478:	1a00001c 	bne	39a4f0 <_ZN11Application10UpdateKeysEv+0x1588>
  39a47c:	ebffd962 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a480:	e5d030f8 	ldrb	r3, [r0, #248]
  39a484:	e3530000 	cmp	r3, #0	; 0x0
  39a488:	1a000011 	bne	39a4d4 <_ZN11Application10UpdateKeysEv+0x156c>
  39a48c:	ebffd95e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a490:	e5900010 	ldr	r0, [r0, #16]
  39a494:	eb08982f 	bl	5c0558 <_ZN14MainMenuLayout16popConfirmScreenEv>
  39a498:	e51f3d20 	ldr	r3, [pc, #-3360]	; 399780 <_ZN11Application10UpdateKeysEv+0x818>
  39a49c:	e3a02027 	mov	r2, #39	; 0x27
  39a4a0:	e3a00001 	mov	r0, #1	; 0x1
  39a4a4:	e7943003 	ldr	r3, [r4, r3]
  39a4a8:	e5832000 	str	r2, [r3]
  39a4ac:	eafffb60 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a4b0:	ebffd955 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a4b4:	e590001c 	ldr	r0, [r0, #28]
  39a4b8:	eb089277 	bl	5bee9c <_ZN16WeaponShopLayout19NativeBackKeyInshopEv>
  39a4bc:	eafffded 	b	399c78 <_ZN11Application10UpdateKeysEv+0xd10>
  39a4c0:	ebffd951 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a4c4:	e590001c 	ldr	r0, [r0, #28]
  39a4c8:	eb089273 	bl	5bee9c <_ZN16WeaponShopLayout19NativeBackKeyInshopEv>
  39a4cc:	e3a00001 	mov	r0, #1	; 0x1
  39a4d0:	eafffb57 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a4d4:	ebffd94c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a4d8:	e5c050f8 	strb	r5, [r0, #248]
  39a4dc:	ebffd94a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a4e0:	e5900010 	ldr	r0, [r0, #16]
  39a4e4:	eb08981b 	bl	5c0558 <_ZN14MainMenuLayout16popConfirmScreenEv>
  39a4e8:	e3a00001 	mov	r0, #1	; 0x1
  39a4ec:	eafffb50 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a4f0:	ebffd945 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a4f4:	e5903004 	ldr	r3, [r0, #4]
  39a4f8:	e3530000 	cmp	r3, #0	; 0x0
  39a4fc:	0a00004f 	beq	39a640 <_ZN11Application10UpdateKeysEv+0x16d8>
  39a500:	eb007c2d 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  39a504:	e3500000 	cmp	r0, #0	; 0x0
  39a508:	0a00004c 	beq	39a640 <_ZN11Application10UpdateKeysEv+0x16d8>
  39a50c:	e51f3d74 	ldr	r3, [pc, #-3444]	; 3997a0 <_ZN11Application10UpdateKeysEv+0x838>
  39a510:	e7943003 	ldr	r3, [r4, r3]
  39a514:	e5d33000 	ldrb	r3, [r3]
  39a518:	e3530000 	cmp	r3, #0	; 0x0
  39a51c:	1a000047 	bne	39a640 <_ZN11Application10UpdateKeysEv+0x16d8>
  39a520:	e51f3d78 	ldr	r3, [pc, #-3448]	; 3997b0 <_ZN11Application10UpdateKeysEv+0x848>
  39a524:	e7943003 	ldr	r3, [r4, r3]
  39a528:	e5d35000 	ldrb	r5, [r3]
  39a52c:	e3550000 	cmp	r5, #0	; 0x0
  39a530:	1a000042 	bne	39a640 <_ZN11Application10UpdateKeysEv+0x16d8>
  39a534:	e59de010 	ldr	lr, [sp, #16]
  39a538:	e794300e 	ldr	r3, [r4, lr]
  39a53c:	e5933000 	ldr	r3, [r3]
  39a540:	e1a00003 	mov	r0, r3
  39a544:	e5933000 	ldr	r3, [r3]
  39a548:	e1a0e00f 	mov	lr, pc
  39a54c:	e593f184 	ldr	pc, [r3, #388]
  39a550:	e3500000 	cmp	r0, #0	; 0x0
  39a554:	1a000055 	bne	39a6b0 <_ZN11Application10UpdateKeysEv+0x1748>
  39a558:	e1a00006 	mov	r0, r6
  39a55c:	eb15abfe 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  39a560:	e3500000 	cmp	r0, #0	; 0x0
  39a564:	0afffb31 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a568:	e51f3dec 	ldr	r3, [pc, #-3564]	; 399784 <_ZN11Application10UpdateKeysEv+0x81c>
  39a56c:	e7943003 	ldr	r3, [r4, r3]
  39a570:	e5d33000 	ldrb	r3, [r3]
  39a574:	e3530000 	cmp	r3, #0	; 0x0
  39a578:	1afffb2c 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a57c:	e51f3dfc 	ldr	r3, [pc, #-3580]	; 399788 <_ZN11Application10UpdateKeysEv+0x820>
  39a580:	e7943003 	ldr	r3, [r4, r3]
  39a584:	e5d35000 	ldrb	r5, [r3]
  39a588:	e3550000 	cmp	r5, #0	; 0x0
  39a58c:	1afffb27 	bne	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a590:	ebffd9a2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39a594:	e51f1e10 	ldr	r1, [pc, #-3600]	; 39978c <_ZN11Application10UpdateKeysEv+0x824>
  39a598:	e1a02005 	mov	r2, r5
  39a59c:	e08f1001 	add	r1, pc, r1
  39a5a0:	eb06f063 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  39a5a4:	e1a06000 	mov	r6, r0
  39a5a8:	ebffd99c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39a5ac:	e51f1e24 	ldr	r1, [pc, #-3620]	; 399790 <_ZN11Application10UpdateKeysEv+0x828>
  39a5b0:	e1a02005 	mov	r2, r5
  39a5b4:	e08f1001 	add	r1, pc, r1
  39a5b8:	eb06f05d 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  39a5bc:	e596301c 	ldr	r3, [r6, #28]
  39a5c0:	e3530002 	cmp	r3, #2	; 0x2
  39a5c4:	0afffb19 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a5c8:	e590301c 	ldr	r3, [r0, #28]
  39a5cc:	e3530002 	cmp	r3, #2	; 0x2
  39a5d0:	0afffb16 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a5d4:	ebffd934 	bl	390aac <_ZN12EventManager11getInstanceEv>
  39a5d8:	e51f3e4c 	ldr	r3, [pc, #-3660]	; 399794 <_ZN11Application10UpdateKeysEv+0x82c>
  39a5dc:	e28d1034 	add	r1, sp, #52	; 0x34
  39a5e0:	e3a0200d 	mov	r2, #13	; 0xd
  39a5e4:	e58d5040 	str	r5, [sp, #64]
  39a5e8:	e7943003 	ldr	r3, [r4, r3]
  39a5ec:	e58d2038 	str	r2, [sp, #56]
  39a5f0:	e3a02002 	mov	r2, #2	; 0x2
  39a5f4:	e2833008 	add	r3, r3, #8	; 0x8
  39a5f8:	e58d203c 	str	r2, [sp, #60]
  39a5fc:	e58d3034 	str	r3, [sp, #52]
  39a600:	e3e02000 	mvn	r2, #0	; 0x0
  39a604:	e58d5048 	str	r5, [sp, #72]
  39a608:	e58d2044 	str	r2, [sp, #68]
  39a60c:	eb08ba29 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  39a610:	e51f3e80 	ldr	r3, [pc, #-3712]	; 399798 <_ZN11Application10UpdateKeysEv+0x830>
  39a614:	e7943003 	ldr	r3, [r4, r3]
  39a618:	e2833008 	add	r3, r3, #8	; 0x8
  39a61c:	e58d3034 	str	r3, [sp, #52]
  39a620:	ebffd97e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39a624:	e51f1e90 	ldr	r1, [pc, #-3728]	; 39979c <_ZN11Application10UpdateKeysEv+0x834>
  39a628:	e1a02005 	mov	r2, r5
  39a62c:	e08f1001 	add	r1, pc, r1
  39a630:	eb06f03f 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  39a634:	ebffd972 	bl	390c04 <_ZN6Script6runNowEv>
  39a638:	e3a00001 	mov	r0, #1	; 0x1
  39a63c:	eafffafc 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a640:	ebffd8f1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a644:	e5903018 	ldr	r3, [r0, #24]
  39a648:	e3530000 	cmp	r3, #0	; 0x0
  39a64c:	0a000022 	beq	39a6dc <_ZN11Application10UpdateKeysEv+0x1774>
  39a650:	eb007bd9 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  39a654:	e2506000 	subs	r6, r0, #0	; 0x0
  39a658:	1a00001f 	bne	39a6dc <_ZN11Application10UpdateKeysEv+0x1774>
  39a65c:	e51f3ec4 	ldr	r3, [pc, #-3780]	; 3997a0 <_ZN11Application10UpdateKeysEv+0x838>
  39a660:	e7943003 	ldr	r3, [r4, r3]
  39a664:	e5d33000 	ldrb	r3, [r3]
  39a668:	e3530000 	cmp	r3, #0	; 0x0
  39a66c:	0a00001a 	beq	39a6dc <_ZN11Application10UpdateKeysEv+0x1774>
  39a670:	ebffd8e5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39a674:	e28d50b0 	add	r5, sp, #176	; 0xb0
  39a678:	e5903018 	ldr	r3, [r0, #24]
  39a67c:	e1a00005 	mov	r0, r5
  39a680:	e5931004 	ldr	r1, [r3, #4]
  39a684:	eb1a0f5f 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  39a688:	e51f1eec 	ldr	r1, [pc, #-3820]	; 3997a4 <_ZN11Application10UpdateKeysEv+0x83c>
  39a68c:	e1a02006 	mov	r2, r6
  39a690:	e1a03006 	mov	r3, r6
  39a694:	e08f1001 	add	r1, pc, r1
  39a698:	e1a00005 	mov	r0, r5
  39a69c:	eb180122 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  39a6a0:	e1a00005 	mov	r0, r5
  39a6a4:	eb17fccf 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  39a6a8:	e3a00001 	mov	r0, #1	; 0x1
  39a6ac:	eafffae0 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a6b0:	e51f0f10 	ldr	r0, [pc, #-3856]	; 3997a8 <_ZN11Application10UpdateKeysEv+0x840>
  39a6b4:	e3073af4 	movw	r3, #31476	; 0x7af4
  39a6b8:	e3403001 	movt	r3, #1	; 0x1
  39a6bc:	e1a02005 	mov	r2, r5
  39a6c0:	e3a01001 	mov	r1, #1	; 0x1
  39a6c4:	e7940000 	ldr	r0, [r4, r0]
  39a6c8:	e5900000 	ldr	r0, [r0]
  39a6cc:	e7900003 	ldr	r0, [r0, r3]
  39a6d0:	eb028f03 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  39a6d4:	e3a00001 	mov	r0, #1	; 0x1
  39a6d8:	eafffad5 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a6dc:	e51f3f38 	ldr	r3, [pc, #-3896]	; 3997ac <_ZN11Application10UpdateKeysEv+0x844>
  39a6e0:	e7943003 	ldr	r3, [r4, r3]
  39a6e4:	e5d33000 	ldrb	r3, [r3]
  39a6e8:	e3530000 	cmp	r3, #0	; 0x0
  39a6ec:	1a000006 	bne	39a70c <_ZN11Application10UpdateKeysEv+0x17a4>
  39a6f0:	ebffd94a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39a6f4:	eb06f084 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  39a6f8:	e3500000 	cmp	r0, #0	; 0x0
  39a6fc:	0a00000d 	beq	39a738 <_ZN11Application10UpdateKeysEv+0x17d0>
  39a700:	ebff5e8c 	bl	372138 <_ZN3glf20AndroidNoBackWarningEv>
  39a704:	e3a00001 	mov	r0, #1	; 0x1
  39a708:	eafffac9 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a70c:	e1a00008 	mov	r0, r8
  39a710:	eb15ab91 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  39a714:	e3500000 	cmp	r0, #0	; 0x0
  39a718:	1afffff4 	bne	39a6f0 <_ZN11Application10UpdateKeysEv+0x1788>
  39a71c:	e28a008a 	add	r0, sl, #138	; 0x8a
  39a720:	eb15ab8d 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  39a724:	e3500000 	cmp	r0, #0	; 0x0
  39a728:	1afffff0 	bne	39a6f0 <_ZN11Application10UpdateKeysEv+0x1788>
  39a72c:	eb06b13d 	bl	546c28 <_ZN7Android16minimizeActivityEv>
  39a730:	e3a00001 	mov	r0, #1	; 0x1
  39a734:	eafffabe 	b	399234 <_ZN11Application10UpdateKeysEv+0x2cc>
  39a738:	e51f3f90 	ldr	r3, [pc, #-3984]	; 3997b0 <_ZN11Application10UpdateKeysEv+0x848>
  39a73c:	e7943003 	ldr	r3, [r4, r3]
  39a740:	e5d33000 	ldrb	r3, [r3]
  39a744:	e3530000 	cmp	r3, #0	; 0x0
  39a748:	0afffab8 	beq	399230 <_ZN11Application10UpdateKeysEv+0x2c8>
  39a74c:	eaffffeb 	b	39a700 <_ZN11Application10UpdateKeysEv+0x1798>
