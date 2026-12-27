/* _ZN12GlobalTweaksC1EPN6glitch7IDeviceE
 * GlobalTweaks::GlobalTweaks(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36026
 * Address: 0x003a013c  Size: 0xeb8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlobalTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36026
 * Status: analysis listing
 */

003a013c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE>:
  3a013c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a0140:	e59f5c64 	ldr	r5, [pc, #3172]	; 3a0dac <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc70>
  3a0144:	e24ddf79 	sub	sp, sp, #484	; 0x1e4
  3a0148:	e1a04000 	mov	r4, r0
  3a014c:	e1a0a001 	mov	sl, r1
  3a0150:	e59f8c58 	ldr	r8, [pc, #3160]	; 3a0db0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc74>
  3a0154:	eb15ba16 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a0158:	e59f3c54 	ldr	r3, [pc, #3156]	; 3a0db4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc78>
  3a015c:	e08f5005 	add	r5, pc, r5
  3a0160:	e59f7c50 	ldr	r7, [pc, #3152]	; 3a0db8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc7c>
  3a0164:	e584a054 	str	sl, [r4, #84]
  3a0168:	e3a02007 	mov	r2, #7	; 0x7
  3a016c:	e7953003 	ldr	r3, [r5, r3]
  3a0170:	e08f7007 	add	r7, pc, r7
  3a0174:	e7958008 	ldr	r8, [r5, r8]
  3a0178:	e1a01007 	mov	r1, r7
  3a017c:	e3a06000 	mov	r6, #0	; 0x0
  3a0180:	e2833008 	add	r3, r3, #8	; 0x8
  3a0184:	e288800c 	add	r8, r8, #12	; 0xc
  3a0188:	e5843000 	str	r3, [r4]
  3a018c:	e5846058 	str	r6, [r4, #88]
  3a0190:	e28d3f6f 	add	r3, sp, #444	; 0x1bc
  3a0194:	e584605c 	str	r6, [r4, #92]
  3a0198:	e284c004 	add	ip, r4, #4	; 0x4
  3a019c:	e58d301c 	str	r3, [sp, #28]
  3a01a0:	e2840040 	add	r0, r4, #64	; 0x40
  3a01a4:	e5848060 	str	r8, [r4, #96]
  3a01a8:	e28d3f6b 	add	r3, sp, #428	; 0x1ac
  3a01ac:	e58dc02c 	str	ip, [sp, #44]
  3a01b0:	e28dc0f0 	add	ip, sp, #240	; 0xf0
  3a01b4:	e5848064 	str	r8, [r4, #100]
  3a01b8:	e58d3020 	str	r3, [sp, #32]
  3a01bc:	e28d3034 	add	r3, sp, #52	; 0x34
  3a01c0:	e5848068 	str	r8, [r4, #104]
  3a01c4:	e58dc024 	str	ip, [sp, #36]
  3a01c8:	e584806c 	str	r8, [r4, #108]
  3a01cc:	e58d3018 	str	r3, [sp, #24]
  3a01d0:	e5848070 	str	r8, [r4, #112]
  3a01d4:	eb233eeb 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a01d8:	e1a01007 	mov	r1, r7
  3a01dc:	e1a00004 	mov	r0, r4
  3a01e0:	e59fabd4 	ldr	sl, [pc, #3028]	; 3a0dbc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc80>
  3a01e4:	ebffae8d 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a01e8:	e59f3bd0 	ldr	r3, [pc, #3024]	; 3a0dc0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc84>
  3a01ec:	e08fa00a 	add	sl, pc, sl
  3a01f0:	e59fcbcc 	ldr	ip, [pc, #3020]	; 3a0dc4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc88>
  3a01f4:	e1a0100a 	mov	r1, sl
  3a01f8:	e1a00004 	mov	r0, r4
  3a01fc:	e7952003 	ldr	r2, [r5, r3]
  3a0200:	e08fc00c 	add	ip, pc, ip
  3a0204:	e59f7bbc 	ldr	r7, [pc, #3004]	; 3a0dc8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc8c>
  3a0208:	e58dc004 	str	ip, [sp, #4]
  3a020c:	ebffad47 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a0210:	e59dc004 	ldr	ip, [sp, #4]
  3a0214:	e08f7007 	add	r7, pc, r7
  3a0218:	e1a0100a 	mov	r1, sl
  3a021c:	e1a03007 	mov	r3, r7
  3a0220:	e1a0200c 	mov	r2, ip
  3a0224:	e1a00004 	mov	r0, r4
  3a0228:	ebffae3f 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a022c:	e59f3b98 	ldr	r3, [pc, #2968]	; 3a0dcc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc90>
  3a0230:	e59fab98 	ldr	sl, [pc, #2968]	; 3a0dd0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc94>
  3a0234:	e1a00004 	mov	r0, r4
  3a0238:	e59f9b94 	ldr	r9, [pc, #2964]	; 3a0dd4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc98>
  3a023c:	e08fa00a 	add	sl, pc, sl
  3a0240:	e7952003 	ldr	r2, [r5, r3]
  3a0244:	e59d3024 	ldr	r3, [sp, #36]
  3a0248:	e1a0100a 	mov	r1, sl
  3a024c:	e08f9009 	add	r9, pc, r9
  3a0250:	e59fbb80 	ldr	fp, [pc, #2944]	; 3a0dd8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc9c>
  3a0254:	e2833008 	add	r3, r3, #8	; 0x8
  3a0258:	e58d3010 	str	r3, [sp, #16]
  3a025c:	ebffad33 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a0260:	e59dc004 	ldr	ip, [sp, #4]
  3a0264:	e1a0100a 	mov	r1, sl
  3a0268:	e1a03007 	mov	r3, r7
  3a026c:	e1a0200c 	mov	r2, ip
  3a0270:	e1a00004 	mov	r0, r4
  3a0274:	ebffae2c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a0278:	e59f3b5c 	ldr	r3, [pc, #2908]	; 3a0ddc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xca0>
  3a027c:	e59f2b5c 	ldr	r2, [pc, #2908]	; 3a0de0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xca4>
  3a0280:	e1a01009 	mov	r1, r9
  3a0284:	e1a00004 	mov	r0, r4
  3a0288:	e08fb00b 	add	fp, pc, fp
  3a028c:	e59fab50 	ldr	sl, [pc, #2896]	; 3a0de4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xca8>
  3a0290:	e58d2028 	str	r2, [sp, #40]
  3a0294:	e7952003 	ldr	r2, [r5, r3]
  3a0298:	ebffad57 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a029c:	e59f2b44 	ldr	r2, [pc, #2884]	; 3a0de8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcac>
  3a02a0:	e1a01009 	mov	r1, r9
  3a02a4:	e1a03007 	mov	r3, r7
  3a02a8:	e08f2002 	add	r2, pc, r2
  3a02ac:	e1a00004 	mov	r0, r4
  3a02b0:	ebffae1d 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a02b4:	e59d3028 	ldr	r3, [sp, #40]
  3a02b8:	e59f1b2c 	ldr	r1, [pc, #2860]	; 3a0dec <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcb0>
  3a02bc:	e1a00004 	mov	r0, r4
  3a02c0:	e7959003 	ldr	r9, [r5, r3]
  3a02c4:	e08f1001 	add	r1, pc, r1
  3a02c8:	e59f3b20 	ldr	r3, [pc, #2848]	; 3a0df0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcb4>
  3a02cc:	e1a02009 	mov	r2, r9
  3a02d0:	e58d300c 	str	r3, [sp, #12]
  3a02d4:	ebffad7b 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a02d8:	e59f3b14 	ldr	r3, [pc, #2836]	; 3a0df4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcb8>
  3a02dc:	e1a00004 	mov	r0, r4
  3a02e0:	e59d200c 	ldr	r2, [sp, #12]
  3a02e4:	e59f1b0c 	ldr	r1, [pc, #2828]	; 3a0df8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcbc>
  3a02e8:	e08f2002 	add	r2, pc, r2
  3a02ec:	e58d200c 	str	r2, [sp, #12]
  3a02f0:	e08f1001 	add	r1, pc, r1
  3a02f4:	e7952003 	ldr	r2, [r5, r3]
  3a02f8:	ebffad0c 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a02fc:	e59f3af8 	ldr	r3, [pc, #2808]	; 3a0dfc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcc0>
  3a0300:	e59f1af8 	ldr	r1, [pc, #2808]	; 3a0e00 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcc4>
  3a0304:	e1a00004 	mov	r0, r4
  3a0308:	e58d3014 	str	r3, [sp, #20]
  3a030c:	e08f1001 	add	r1, pc, r1
  3a0310:	e59f3aec 	ldr	r3, [pc, #2796]	; 3a0e04 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcc8>
  3a0314:	e7952003 	ldr	r2, [r5, r3]
  3a0318:	ebffad37 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a031c:	e59f3ae4 	ldr	r3, [pc, #2788]	; 3a0e08 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xccc>
  3a0320:	e59d2014 	ldr	r2, [sp, #20]
  3a0324:	e1a00004 	mov	r0, r4
  3a0328:	e59f1adc 	ldr	r1, [pc, #2780]	; 3a0e0c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcd0>
  3a032c:	e08f2002 	add	r2, pc, r2
  3a0330:	e58d2014 	str	r2, [sp, #20]
  3a0334:	e08f1001 	add	r1, pc, r1
  3a0338:	e7952003 	ldr	r2, [r5, r3]
  3a033c:	ebffad2e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a0340:	e59f3ac8 	ldr	r3, [pc, #2760]	; 3a0e10 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcd4>
  3a0344:	e1a0100b 	mov	r1, fp
  3a0348:	e1a00004 	mov	r0, r4
  3a034c:	e7952003 	ldr	r2, [r5, r3]
  3a0350:	ebffad29 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a0354:	e59dc004 	ldr	ip, [sp, #4]
  3a0358:	e1a0100b 	mov	r1, fp
  3a035c:	e1a03007 	mov	r3, r7
  3a0360:	e1a0200c 	mov	r2, ip
  3a0364:	e1a00004 	mov	r0, r4
  3a0368:	ebffadef 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a036c:	e59f3aa0 	ldr	r3, [pc, #2720]	; 3a0e14 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcd8>
  3a0370:	e1a00004 	mov	r0, r4
  3a0374:	e59d100c 	ldr	r1, [sp, #12]
  3a0378:	e7952003 	ldr	r2, [r5, r3]
  3a037c:	ebffaceb 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a0380:	e59f2a90 	ldr	r2, [pc, #2704]	; 3a0e18 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcdc>
  3a0384:	e1a03007 	mov	r3, r7
  3a0388:	e59d100c 	ldr	r1, [sp, #12]
  3a038c:	e08f2002 	add	r2, pc, r2
  3a0390:	e1a00004 	mov	r0, r4
  3a0394:	ebffade4 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a0398:	e59f3a7c 	ldr	r3, [pc, #2684]	; 3a0e1c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xce0>
  3a039c:	e1a02009 	mov	r2, r9
  3a03a0:	e1a00004 	mov	r0, r4
  3a03a4:	e7953003 	ldr	r3, [r5, r3]
  3a03a8:	e5931000 	ldr	r1, [r3]
  3a03ac:	ebffad45 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a03b0:	e59f3a68 	ldr	r3, [pc, #2664]	; 3a0e20 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xce4>
  3a03b4:	e1a02009 	mov	r2, r9
  3a03b8:	e1a00004 	mov	r0, r4
  3a03bc:	e7953003 	ldr	r3, [r5, r3]
  3a03c0:	e5931000 	ldr	r1, [r3]
  3a03c4:	ebffad3f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a03c8:	e59f3a54 	ldr	r3, [pc, #2644]	; 3a0e24 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xce8>
  3a03cc:	e1a02009 	mov	r2, r9
  3a03d0:	e1a00004 	mov	r0, r4
  3a03d4:	e7953003 	ldr	r3, [r5, r3]
  3a03d8:	e5931000 	ldr	r1, [r3]
  3a03dc:	ebffad39 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a03e0:	e59f3a40 	ldr	r3, [pc, #2624]	; 3a0e28 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcec>
  3a03e4:	e59f1a40 	ldr	r1, [pc, #2624]	; 3a0e2c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcf0>
  3a03e8:	e1a00004 	mov	r0, r4
  3a03ec:	e7952003 	ldr	r2, [r5, r3]
  3a03f0:	e08f1001 	add	r1, pc, r1
  3a03f4:	ebffad66 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a03f8:	e59f3a30 	ldr	r3, [pc, #2608]	; 3a0e30 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcf4>
  3a03fc:	e59f1a30 	ldr	r1, [pc, #2608]	; 3a0e34 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcf8>
  3a0400:	e1a00004 	mov	r0, r4
  3a0404:	e7952003 	ldr	r2, [r5, r3]
  3a0408:	e08f1001 	add	r1, pc, r1
  3a040c:	ebffad60 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0410:	e59f3a20 	ldr	r3, [pc, #2592]	; 3a0e38 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xcfc>
  3a0414:	e1a02009 	mov	r2, r9
  3a0418:	e1a00004 	mov	r0, r4
  3a041c:	e7953003 	ldr	r3, [r5, r3]
  3a0420:	e5931000 	ldr	r1, [r3]
  3a0424:	ebffad27 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a0428:	e59f3a0c 	ldr	r3, [pc, #2572]	; 3a0e3c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd00>
  3a042c:	e59f1a0c 	ldr	r1, [pc, #2572]	; 3a0e40 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd04>
  3a0430:	e1a00004 	mov	r0, r4
  3a0434:	e7952003 	ldr	r2, [r5, r3]
  3a0438:	e08f1001 	add	r1, pc, r1
  3a043c:	ebffad54 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0440:	e59f39fc 	ldr	r3, [pc, #2556]	; 3a0e44 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd08>
  3a0444:	e59f19fc 	ldr	r1, [pc, #2556]	; 3a0e48 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd0c>
  3a0448:	e1a00004 	mov	r0, r4
  3a044c:	e7952003 	ldr	r2, [r5, r3]
  3a0450:	e08f1001 	add	r1, pc, r1
  3a0454:	ebffad4e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0458:	e59f39ec 	ldr	r3, [pc, #2540]	; 3a0e4c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd10>
  3a045c:	e59f19ec 	ldr	r1, [pc, #2540]	; 3a0e50 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd14>
  3a0460:	e1a00004 	mov	r0, r4
  3a0464:	e7952003 	ldr	r2, [r5, r3]
  3a0468:	e08f1001 	add	r1, pc, r1
  3a046c:	ebffad48 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0470:	e59f39dc 	ldr	r3, [pc, #2524]	; 3a0e54 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd18>
  3a0474:	e59f19dc 	ldr	r1, [pc, #2524]	; 3a0e58 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd1c>
  3a0478:	e1a00004 	mov	r0, r4
  3a047c:	e7952003 	ldr	r2, [r5, r3]
  3a0480:	e08f1001 	add	r1, pc, r1
  3a0484:	ebffacdc 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a0488:	e59f39cc 	ldr	r3, [pc, #2508]	; 3a0e5c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd20>
  3a048c:	e59f19cc 	ldr	r1, [pc, #2508]	; 3a0e60 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd24>
  3a0490:	e1a00004 	mov	r0, r4
  3a0494:	e7952003 	ldr	r2, [r5, r3]
  3a0498:	e08f1001 	add	r1, pc, r1
  3a049c:	ebffaca3 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a04a0:	e59f39bc 	ldr	r3, [pc, #2492]	; 3a0e64 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd28>
  3a04a4:	e59f19bc 	ldr	r1, [pc, #2492]	; 3a0e68 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd2c>
  3a04a8:	e1a00004 	mov	r0, r4
  3a04ac:	e7952003 	ldr	r2, [r5, r3]
  3a04b0:	e08f1001 	add	r1, pc, r1
  3a04b4:	ebffad36 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a04b8:	e59f39ac 	ldr	r3, [pc, #2476]	; 3a0e6c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd30>
  3a04bc:	e1a00004 	mov	r0, r4
  3a04c0:	e59d1014 	ldr	r1, [sp, #20]
  3a04c4:	e795b003 	ldr	fp, [r5, r3]
  3a04c8:	ebffac2b 	bl	38b57c <_ZN3glf8debugger9Tweakable20RegisterVariableNameEPKc>
  3a04cc:	e28d2f77 	add	r2, sp, #476	; 0x1dc
  3a04d0:	e59d1014 	ldr	r1, [sp, #20]
  3a04d4:	e59d001c 	ldr	r0, [sp, #28]
  3a04d8:	eb23390f 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3a04dc:	e59d101c 	ldr	r1, [sp, #28]
  3a04e0:	e59d002c 	ldr	r0, [sp, #44]
  3a04e4:	eb015325 	bl	3f5180 <_ZNSt3mapISsN3glf8debugger9Tweakable7MappingESt4lessISsESaISt4pairIKSsS3_EEEixERS7_>
  3a04e8:	e59dc020 	ldr	ip, [sp, #32]
  3a04ec:	e58db1b0 	str	fp, [sp, #432]
  3a04f0:	e3a03009 	mov	r3, #9	; 0x9
  3a04f4:	e58d81b8 	str	r8, [sp, #440]
  3a04f8:	e28c1008 	add	r1, ip, #8	; 0x8
  3a04fc:	e58d31ac 	str	r3, [sp, #428]
  3a0500:	e58d81b4 	str	r8, [sp, #436]
  3a0504:	e59fb964 	ldr	fp, [pc, #2404]	; 3a0e70 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd34>
  3a0508:	e08fb00b 	add	fp, pc, fp
  3a050c:	e1a0800b 	mov	r8, fp
  3a0510:	e1a07000 	mov	r7, r0
  3a0514:	e2800008 	add	r0, r0, #8	; 0x8
  3a0518:	e5873000 	str	r3, [r7]
  3a051c:	e59d31b0 	ldr	r3, [sp, #432]
  3a0520:	e5873004 	str	r3, [r7, #4]
  3a0524:	eb233c54 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3a0528:	e59d2020 	ldr	r2, [sp, #32]
  3a052c:	e287000c 	add	r0, r7, #12	; 0xc
  3a0530:	e282100c 	add	r1, r2, #12	; 0xc
  3a0534:	eb233c50 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  3a0538:	e59d01b8 	ldr	r0, [sp, #440]
  3a053c:	e28d1f76 	add	r1, sp, #472	; 0x1d8
  3a0540:	e240000c 	sub	r0, r0, #12	; 0xc
  3a0544:	eb23368b 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a0548:	e59d01b4 	ldr	r0, [sp, #436]
  3a054c:	e28d1f75 	add	r1, sp, #468	; 0x1d4
  3a0550:	e240000c 	sub	r0, r0, #12	; 0xc
  3a0554:	eb233687 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a0558:	e59d01bc 	ldr	r0, [sp, #444]
  3a055c:	e28d1e1d 	add	r1, sp, #464	; 0x1d0
  3a0560:	e240000c 	sub	r0, r0, #12	; 0xc
  3a0564:	eb233683 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a0568:	e59f1904 	ldr	r1, [pc, #2308]	; 3a0e74 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd38>
  3a056c:	e1a02009 	mov	r2, r9
  3a0570:	e1a00004 	mov	r0, r4
  3a0574:	e08f1001 	add	r1, pc, r1
  3a0578:	e59f98f8 	ldr	r9, [pc, #2296]	; 3a0e78 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd3c>
  3a057c:	ebffacd1 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a0580:	e59d0024 	ldr	r0, [sp, #36]
  3a0584:	eb01e7a4 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a0588:	e59d0018 	ldr	r0, [sp, #24]
  3a058c:	eb01e7a2 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a0590:	e59f38e4 	ldr	r3, [pc, #2276]	; 3a0e7c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd40>
  3a0594:	e08f9009 	add	r9, pc, r9
  3a0598:	e58d4014 	str	r4, [sp, #20]
  3a059c:	e08f3003 	add	r3, pc, r3
  3a05a0:	e58d301c 	str	r3, [sp, #28]
  3a05a4:	e59f38d4 	ldr	r3, [pc, #2260]	; 3a0e80 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd44>
  3a05a8:	e58d900c 	str	r9, [sp, #12]
  3a05ac:	e08f3003 	add	r3, pc, r3
  3a05b0:	e58d3020 	str	r3, [sp, #32]
  3a05b4:	e1a01006 	mov	r1, r6
  3a05b8:	e59d0010 	ldr	r0, [sp, #16]
  3a05bc:	eb231548 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a05c0:	e1a01009 	mov	r1, r9
  3a05c4:	e3a02001 	mov	r2, #1	; 0x1
  3a05c8:	e1a04000 	mov	r4, r0
  3a05cc:	eb231801 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a05d0:	e795700a 	ldr	r7, [r5, sl]
  3a05d4:	e5970000 	ldr	r0, [r7]
  3a05d8:	e3500000 	cmp	r0, #0	; 0x0
  3a05dc:	0a0001e5 	beq	3a0d78 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc3c>
  3a05e0:	e1a01006 	mov	r1, r6
  3a05e4:	eb03a6fd 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  3a05e8:	e2507000 	subs	r7, r0, #0	; 0x0
  3a05ec:	0a0001cc 	beq	3a0d24 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xbe8>
  3a05f0:	ebff3fdb 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3a05f4:	e1a01007 	mov	r1, r7
  3a05f8:	e1a02000 	mov	r2, r0
  3a05fc:	e1a00004 	mov	r0, r4
  3a0600:	eb2317f4 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a0604:	e3a02001 	mov	r2, #1	; 0x1
  3a0608:	e1a00004 	mov	r0, r4
  3a060c:	e1a0100b 	mov	r1, fp
  3a0610:	eb2317f0 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a0614:	e59d3018 	ldr	r3, [sp, #24]
  3a0618:	e1a01006 	mov	r1, r6
  3a061c:	e2830008 	add	r0, r3, #8	; 0x8
  3a0620:	eb23152f 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a0624:	e59d100c 	ldr	r1, [sp, #12]
  3a0628:	e3a02001 	mov	r2, #1	; 0x1
  3a062c:	e1a04000 	mov	r4, r0
  3a0630:	eb2317e8 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a0634:	e795700a 	ldr	r7, [r5, sl]
  3a0638:	e5970000 	ldr	r0, [r7]
  3a063c:	e3500000 	cmp	r0, #0	; 0x0
  3a0640:	0a0001bf 	beq	3a0d44 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xc08>
  3a0644:	e1a01006 	mov	r1, r6
  3a0648:	eb03a6e4 	bl	48a1e0 <_ZNK15FactionsManager14getFactionNameEi>
  3a064c:	e2507000 	subs	r7, r0, #0	; 0x0
  3a0650:	0a0001ab 	beq	3a0d04 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xbc8>
  3a0654:	ebff3fc2 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3a0658:	e1a01007 	mov	r1, r7
  3a065c:	e1a02000 	mov	r2, r0
  3a0660:	e1a00004 	mov	r0, r4
  3a0664:	eb2317db 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a0668:	e1a00004 	mov	r0, r4
  3a066c:	e2866001 	add	r6, r6, #1	; 0x1
  3a0670:	e1a01008 	mov	r1, r8
  3a0674:	e3a02001 	mov	r2, #1	; 0x1
  3a0678:	eb2317d6 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a067c:	e3560007 	cmp	r6, #7	; 0x7
  3a0680:	1affffcb 	bne	3a05b4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0x478>
  3a0684:	e59f87f8 	ldr	r8, [pc, #2040]	; 3a0e84 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd48>
  3a0688:	e59d4014 	ldr	r4, [sp, #20]
  3a068c:	e08f8008 	add	r8, pc, r8
  3a0690:	e59f67f0 	ldr	r6, [pc, #2032]	; 3a0e88 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd4c>
  3a0694:	e2842058 	add	r2, r4, #88	; 0x58
  3a0698:	e1a00004 	mov	r0, r4
  3a069c:	e1a01008 	mov	r1, r8
  3a06a0:	e08f6006 	add	r6, pc, r6
  3a06a4:	ebffac21 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a06a8:	e59dc024 	ldr	ip, [sp, #36]
  3a06ac:	e28d0f71 	add	r0, sp, #452	; 0x1c4
  3a06b0:	e59f77d4 	ldr	r7, [pc, #2004]	; 3a0e8c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd50>
  3a06b4:	e28c100c 	add	r1, ip, #12	; 0xc
  3a06b8:	e59f97d0 	ldr	r9, [pc, #2000]	; 3a0e90 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd54>
  3a06bc:	eb232a95 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a06c0:	e59fc7cc 	ldr	ip, [pc, #1996]	; 3a0e94 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd58>
  3a06c4:	e1a01008 	mov	r1, r8
  3a06c8:	e1a03006 	mov	r3, r6
  3a06cc:	e59d21c4 	ldr	r2, [sp, #452]
  3a06d0:	e1a00004 	mov	r0, r4
  3a06d4:	e58dc010 	str	ip, [sp, #16]
  3a06d8:	ebffad13 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a06dc:	e59f37b4 	ldr	r3, [pc, #1972]	; 3a0e98 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd5c>
  3a06e0:	e08f7007 	add	r7, pc, r7
  3a06e4:	e59d01c4 	ldr	r0, [sp, #452]
  3a06e8:	e28d1f73 	add	r1, sp, #460	; 0x1cc
  3a06ec:	e59d2010 	ldr	r2, [sp, #16]
  3a06f0:	e08f9009 	add	r9, pc, r9
  3a06f4:	e240000c 	sub	r0, r0, #12	; 0xc
  3a06f8:	e58d300c 	str	r3, [sp, #12]
  3a06fc:	e08f2002 	add	r2, pc, r2
  3a0700:	e58d2010 	str	r2, [sp, #16]
  3a0704:	eb23361b 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a0708:	e284205c 	add	r2, r4, #92	; 0x5c
  3a070c:	e1a00004 	mov	r0, r4
  3a0710:	e1a01007 	mov	r1, r7
  3a0714:	ebffac05 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a0718:	e59dc018 	ldr	ip, [sp, #24]
  3a071c:	e59d200c 	ldr	r2, [sp, #12]
  3a0720:	e28d0d07 	add	r0, sp, #448	; 0x1c0
  3a0724:	e28c100c 	add	r1, ip, #12	; 0xc
  3a0728:	e59f876c 	ldr	r8, [pc, #1900]	; 3a0e9c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd60>
  3a072c:	e08f2002 	add	r2, pc, r2
  3a0730:	e58d200c 	str	r2, [sp, #12]
  3a0734:	eb232a77 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a0738:	e1a03006 	mov	r3, r6
  3a073c:	e59d21c0 	ldr	r2, [sp, #448]
  3a0740:	e1a00004 	mov	r0, r4
  3a0744:	e1a01007 	mov	r1, r7
  3a0748:	e59f7750 	ldr	r7, [pc, #1872]	; 3a0ea0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd64>
  3a074c:	ebffacf6 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a0750:	e59d01c0 	ldr	r0, [sp, #448]
  3a0754:	e28d1f72 	add	r1, sp, #456	; 0x1c8
  3a0758:	e08f8008 	add	r8, pc, r8
  3a075c:	e240000c 	sub	r0, r0, #12	; 0xc
  3a0760:	e08f7007 	add	r7, pc, r7
  3a0764:	eb233603 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a0768:	e59d3028 	ldr	r3, [sp, #40]
  3a076c:	e59f1730 	ldr	r1, [pc, #1840]	; 3a0ea4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd68>
  3a0770:	e1a00004 	mov	r0, r4
  3a0774:	e59fb72c 	ldr	fp, [pc, #1836]	; 3a0ea8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd6c>
  3a0778:	e795a003 	ldr	sl, [r5, r3]
  3a077c:	e08f1001 	add	r1, pc, r1
  3a0780:	e08fb00b 	add	fp, pc, fp
  3a0784:	e1a0200a 	mov	r2, sl
  3a0788:	ebffac4e 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a078c:	e59fc718 	ldr	ip, [pc, #1816]	; 3a0eac <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd70>
  3a0790:	e59f1718 	ldr	r1, [pc, #1816]	; 3a0eb0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd74>
  3a0794:	e1a00004 	mov	r0, r4
  3a0798:	e1a0200a 	mov	r2, sl
  3a079c:	e08f1001 	add	r1, pc, r1
  3a07a0:	e58dc014 	str	ip, [sp, #20]
  3a07a4:	ebffac47 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a07a8:	e59f3704 	ldr	r3, [pc, #1796]	; 3a0eb4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd78>
  3a07ac:	e59f1704 	ldr	r1, [pc, #1796]	; 3a0eb8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd7c>
  3a07b0:	e1a00004 	mov	r0, r4
  3a07b4:	e1a0200a 	mov	r2, sl
  3a07b8:	e08f1001 	add	r1, pc, r1
  3a07bc:	e58d301c 	str	r3, [sp, #28]
  3a07c0:	ebffac40 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a07c4:	e59f36f0 	ldr	r3, [pc, #1776]	; 3a0ebc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd80>
  3a07c8:	e59d201c 	ldr	r2, [sp, #28]
  3a07cc:	e1a00004 	mov	r0, r4
  3a07d0:	e59f16e8 	ldr	r1, [pc, #1768]	; 3a0ec0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd84>
  3a07d4:	e59dc014 	ldr	ip, [sp, #20]
  3a07d8:	e08f2002 	add	r2, pc, r2
  3a07dc:	e08f1001 	add	r1, pc, r1
  3a07e0:	e58d201c 	str	r2, [sp, #28]
  3a07e4:	e7952003 	ldr	r2, [r5, r3]
  3a07e8:	e08fc00c 	add	ip, pc, ip
  3a07ec:	e58dc014 	str	ip, [sp, #20]
  3a07f0:	ebffac67 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a07f4:	e59f36c8 	ldr	r3, [pc, #1736]	; 3a0ec4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd88>
  3a07f8:	e1a00004 	mov	r0, r4
  3a07fc:	e59f16c4 	ldr	r1, [pc, #1732]	; 3a0ec8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd8c>
  3a0800:	e795c003 	ldr	ip, [r5, r3]
  3a0804:	e08f1001 	add	r1, pc, r1
  3a0808:	e59f36bc 	ldr	r3, [pc, #1724]	; 3a0ecc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd90>
  3a080c:	e7952003 	ldr	r2, [r5, r3]
  3a0810:	e3a03000 	mov	r3, #0	; 0x0
  3a0814:	e5cc3000 	strb	r3, [ip]
  3a0818:	e58dc004 	str	ip, [sp, #4]
  3a081c:	ebffac5c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0820:	e59f36a8 	ldr	r3, [pc, #1704]	; 3a0ed0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd94>
  3a0824:	e1a00004 	mov	r0, r4
  3a0828:	e59f26a4 	ldr	r2, [pc, #1700]	; 3a0ed4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd98>
  3a082c:	e59f16a4 	ldr	r1, [pc, #1700]	; 3a0ed8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xd9c>
  3a0830:	e7953003 	ldr	r3, [r5, r3]
  3a0834:	e58d2020 	str	r2, [sp, #32]
  3a0838:	e08f1001 	add	r1, pc, r1
  3a083c:	e1a02003 	mov	r2, r3
  3a0840:	e58d3008 	str	r3, [sp, #8]
  3a0844:	ebffac52 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0848:	e59d3008 	ldr	r3, [sp, #8]
  3a084c:	e5d31000 	ldrb	r1, [r3]
  3a0850:	e59d3020 	ldr	r3, [sp, #32]
  3a0854:	e08f3003 	add	r3, pc, r3
  3a0858:	e58d3020 	str	r3, [sp, #32]
  3a085c:	e59f3678 	ldr	r3, [pc, #1656]	; 3a0edc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xda0>
  3a0860:	e7953003 	ldr	r3, [r5, r3]
  3a0864:	e5930000 	ldr	r0, [r3]
  3a0868:	ebff51ce 	bl	374fa8 <_ZN3glf3App20EnableProfilerEventsEb>
  3a086c:	e59dc004 	ldr	ip, [sp, #4]
  3a0870:	e59f1668 	ldr	r1, [pc, #1640]	; 3a0ee0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xda4>
  3a0874:	e1a00004 	mov	r0, r4
  3a0878:	e1a0200c 	mov	r2, ip
  3a087c:	e08f1001 	add	r1, pc, r1
  3a0880:	ebffac43 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0884:	e59f3658 	ldr	r3, [pc, #1624]	; 3a0ee4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xda8>
  3a0888:	e59f1658 	ldr	r1, [pc, #1624]	; 3a0ee8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdac>
  3a088c:	e1a00004 	mov	r0, r4
  3a0890:	e7952003 	ldr	r2, [r5, r3]
  3a0894:	e08f1001 	add	r1, pc, r1
  3a0898:	ebffac70 	bl	38ba60 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRNS_5video6SColorE>
  3a089c:	e59f3648 	ldr	r3, [pc, #1608]	; 3a0eec <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdb0>
  3a08a0:	e59f1648 	ldr	r1, [pc, #1608]	; 3a0ef0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdb4>
  3a08a4:	e1a00004 	mov	r0, r4
  3a08a8:	e7952003 	ldr	r2, [r5, r3]
  3a08ac:	e08f1001 	add	r1, pc, r1
  3a08b0:	ebffac6a 	bl	38ba60 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRNS_5video6SColorE>
  3a08b4:	e59d0018 	ldr	r0, [sp, #24]
  3a08b8:	eb2323e8 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a08bc:	e59d0024 	ldr	r0, [sp, #36]
  3a08c0:	eb2323e6 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a08c4:	e594303c 	ldr	r3, [r4, #60]
  3a08c8:	e59f1624 	ldr	r1, [pc, #1572]	; 3a0ef4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdb8>
  3a08cc:	e1a00004 	mov	r0, r4
  3a08d0:	e593301c 	ldr	r3, [r3, #28]
  3a08d4:	e08f1001 	add	r1, pc, r1
  3a08d8:	e584303c 	str	r3, [r4, #60]
  3a08dc:	ebffaccf 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a08e0:	e59f3610 	ldr	r3, [pc, #1552]	; 3a0ef8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdbc>
  3a08e4:	e59f1610 	ldr	r1, [pc, #1552]	; 3a0efc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdc0>
  3a08e8:	e1a00004 	mov	r0, r4
  3a08ec:	e7952003 	ldr	r2, [r5, r3]
  3a08f0:	e08f1001 	add	r1, pc, r1
  3a08f4:	ebffac26 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a08f8:	e59f3600 	ldr	r3, [pc, #1536]	; 3a0f00 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdc4>
  3a08fc:	e59f1600 	ldr	r1, [pc, #1536]	; 3a0f04 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdc8>
  3a0900:	e1a00004 	mov	r0, r4
  3a0904:	e7952003 	ldr	r2, [r5, r3]
  3a0908:	e08f1001 	add	r1, pc, r1
  3a090c:	ebffac20 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0910:	e59f35f0 	ldr	r3, [pc, #1520]	; 3a0f08 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdcc>
  3a0914:	e59f15f0 	ldr	r1, [pc, #1520]	; 3a0f0c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdd0>
  3a0918:	e1a00004 	mov	r0, r4
  3a091c:	e7952003 	ldr	r2, [r5, r3]
  3a0920:	e08f1001 	add	r1, pc, r1
  3a0924:	ebffac1a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0928:	e594303c 	ldr	r3, [r4, #60]
  3a092c:	e59f15dc 	ldr	r1, [pc, #1500]	; 3a0f10 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdd4>
  3a0930:	e1a00004 	mov	r0, r4
  3a0934:	e593301c 	ldr	r3, [r3, #28]
  3a0938:	e08f1001 	add	r1, pc, r1
  3a093c:	e584303c 	str	r3, [r4, #60]
  3a0940:	ebffacb6 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a0944:	e59f35c8 	ldr	r3, [pc, #1480]	; 3a0f14 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdd8>
  3a0948:	e59f15c8 	ldr	r1, [pc, #1480]	; 3a0f18 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xddc>
  3a094c:	e1a00004 	mov	r0, r4
  3a0950:	e7952003 	ldr	r2, [r5, r3]
  3a0954:	e08f1001 	add	r1, pc, r1
  3a0958:	ebffac0d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a095c:	e59f35b8 	ldr	r3, [pc, #1464]	; 3a0f1c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xde0>
  3a0960:	e59f15b8 	ldr	r1, [pc, #1464]	; 3a0f20 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xde4>
  3a0964:	e1a00004 	mov	r0, r4
  3a0968:	e7952003 	ldr	r2, [r5, r3]
  3a096c:	e08f1001 	add	r1, pc, r1
  3a0970:	ebffac07 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0974:	e59f35a8 	ldr	r3, [pc, #1448]	; 3a0f24 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xde8>
  3a0978:	e1a00004 	mov	r0, r4
  3a097c:	e59d1010 	ldr	r1, [sp, #16]
  3a0980:	e7952003 	ldr	r2, [r5, r3]
  3a0984:	ebffab9c 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a0988:	e59f2598 	ldr	r2, [pc, #1432]	; 3a0f28 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdec>
  3a098c:	e59d1010 	ldr	r1, [sp, #16]
  3a0990:	e1a03006 	mov	r3, r6
  3a0994:	e1a00004 	mov	r0, r4
  3a0998:	e08f2002 	add	r2, pc, r2
  3a099c:	ebffac62 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a09a0:	e59f3584 	ldr	r3, [pc, #1412]	; 3a0f2c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdf0>
  3a09a4:	e1a00004 	mov	r0, r4
  3a09a8:	e59d100c 	ldr	r1, [sp, #12]
  3a09ac:	e7952003 	ldr	r2, [r5, r3]
  3a09b0:	ebffab5e 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a09b4:	e59f2574 	ldr	r2, [pc, #1396]	; 3a0f30 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdf4>
  3a09b8:	e59d100c 	ldr	r1, [sp, #12]
  3a09bc:	e1a03006 	mov	r3, r6
  3a09c0:	e1a00004 	mov	r0, r4
  3a09c4:	e08f2002 	add	r2, pc, r2
  3a09c8:	ebffac57 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a09cc:	e59f3560 	ldr	r3, [pc, #1376]	; 3a0f34 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdf8>
  3a09d0:	e59f1560 	ldr	r1, [pc, #1376]	; 3a0f38 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xdfc>
  3a09d4:	e1a00004 	mov	r0, r4
  3a09d8:	e7952003 	ldr	r2, [r5, r3]
  3a09dc:	e08f1001 	add	r1, pc, r1
  3a09e0:	ebffabeb 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a09e4:	e594303c 	ldr	r3, [r4, #60]
  3a09e8:	e59f154c 	ldr	r1, [pc, #1356]	; 3a0f3c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe00>
  3a09ec:	e1a00004 	mov	r0, r4
  3a09f0:	e593301c 	ldr	r3, [r3, #28]
  3a09f4:	e08f1001 	add	r1, pc, r1
  3a09f8:	e584303c 	str	r3, [r4, #60]
  3a09fc:	ebffac87 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a0a00:	e59f3538 	ldr	r3, [pc, #1336]	; 3a0f40 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe04>
  3a0a04:	e59f1538 	ldr	r1, [pc, #1336]	; 3a0f44 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe08>
  3a0a08:	e1a00004 	mov	r0, r4
  3a0a0c:	e7952003 	ldr	r2, [r5, r3]
  3a0a10:	e08f1001 	add	r1, pc, r1
  3a0a14:	ebffabde 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0a18:	e59f3528 	ldr	r3, [pc, #1320]	; 3a0f48 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe0c>
  3a0a1c:	e59f1528 	ldr	r1, [pc, #1320]	; 3a0f4c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe10>
  3a0a20:	e1a00004 	mov	r0, r4
  3a0a24:	e7952003 	ldr	r2, [r5, r3]
  3a0a28:	e08f1001 	add	r1, pc, r1
  3a0a2c:	ebffaba5 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a0a30:	e59f3518 	ldr	r3, [pc, #1304]	; 3a0f50 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe14>
  3a0a34:	e59f1518 	ldr	r1, [pc, #1304]	; 3a0f54 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe18>
  3a0a38:	e1a00004 	mov	r0, r4
  3a0a3c:	e7952003 	ldr	r2, [r5, r3]
  3a0a40:	e08f1001 	add	r1, pc, r1
  3a0a44:	ebffabd2 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0a48:	e59f3508 	ldr	r3, [pc, #1288]	; 3a0f58 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe1c>
  3a0a4c:	e59f1508 	ldr	r1, [pc, #1288]	; 3a0f5c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe20>
  3a0a50:	e1a00004 	mov	r0, r4
  3a0a54:	e7952003 	ldr	r2, [r5, r3]
  3a0a58:	e08f1001 	add	r1, pc, r1
  3a0a5c:	ebffabcc 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0a60:	e59f34f8 	ldr	r3, [pc, #1272]	; 3a0f60 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe24>
  3a0a64:	e59f14f8 	ldr	r1, [pc, #1272]	; 3a0f64 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe28>
  3a0a68:	e1a00004 	mov	r0, r4
  3a0a6c:	e7952003 	ldr	r2, [r5, r3]
  3a0a70:	e08f1001 	add	r1, pc, r1
  3a0a74:	ebffabc6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0a78:	e59f34e8 	ldr	r3, [pc, #1256]	; 3a0f68 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe2c>
  3a0a7c:	e59f14e8 	ldr	r1, [pc, #1256]	; 3a0f6c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe30>
  3a0a80:	e1a00004 	mov	r0, r4
  3a0a84:	e7952003 	ldr	r2, [r5, r3]
  3a0a88:	e08f1001 	add	r1, pc, r1
  3a0a8c:	ebffabc0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0a90:	e59f34d8 	ldr	r3, [pc, #1240]	; 3a0f70 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe34>
  3a0a94:	e1a00004 	mov	r0, r4
  3a0a98:	e1a01008 	mov	r1, r8
  3a0a9c:	e7952003 	ldr	r2, [r5, r3]
  3a0aa0:	ebffab22 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a0aa4:	e1a03006 	mov	r3, r6
  3a0aa8:	e1a01008 	mov	r1, r8
  3a0aac:	e1a00004 	mov	r0, r4
  3a0ab0:	e1a02007 	mov	r2, r7
  3a0ab4:	ebffac1c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a0ab8:	e59f34b4 	ldr	r3, [pc, #1204]	; 3a0f74 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe38>
  3a0abc:	e59f14b4 	ldr	r1, [pc, #1204]	; 3a0f78 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe3c>
  3a0ac0:	e1a00004 	mov	r0, r4
  3a0ac4:	e7952003 	ldr	r2, [r5, r3]
  3a0ac8:	e08f1001 	add	r1, pc, r1
  3a0acc:	ebffabb0 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0ad0:	e59f14a4 	ldr	r1, [pc, #1188]	; 3a0f7c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe40>
  3a0ad4:	e1a00004 	mov	r0, r4
  3a0ad8:	e2842060 	add	r2, r4, #96	; 0x60
  3a0adc:	e08f1001 	add	r1, pc, r1
  3a0ae0:	ebffab78 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a0ae4:	e59f1494 	ldr	r1, [pc, #1172]	; 3a0f80 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe44>
  3a0ae8:	e1a0200a 	mov	r2, sl
  3a0aec:	e1a00004 	mov	r0, r4
  3a0af0:	e08f1001 	add	r1, pc, r1
  3a0af4:	ebffab73 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a0af8:	e594303c 	ldr	r3, [r4, #60]
  3a0afc:	e59f1480 	ldr	r1, [pc, #1152]	; 3a0f84 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe48>
  3a0b00:	e1a00004 	mov	r0, r4
  3a0b04:	e593301c 	ldr	r3, [r3, #28]
  3a0b08:	e08f1001 	add	r1, pc, r1
  3a0b0c:	e584303c 	str	r3, [r4, #60]
  3a0b10:	ebffac42 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a0b14:	e59f346c 	ldr	r3, [pc, #1132]	; 3a0f88 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe4c>
  3a0b18:	e1a00004 	mov	r0, r4
  3a0b1c:	e59d1014 	ldr	r1, [sp, #20]
  3a0b20:	e7952003 	ldr	r2, [r5, r3]
  3a0b24:	ebffab01 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a0b28:	e59d301c 	ldr	r3, [sp, #28]
  3a0b2c:	e1a02007 	mov	r2, r7
  3a0b30:	e59d1014 	ldr	r1, [sp, #20]
  3a0b34:	e1a00004 	mov	r0, r4
  3a0b38:	ebffabfb 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a0b3c:	e59f1448 	ldr	r1, [pc, #1096]	; 3a0f8c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe50>
  3a0b40:	e1a00004 	mov	r0, r4
  3a0b44:	e08f1001 	add	r1, pc, r1
  3a0b48:	ebffac34 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a0b4c:	e59f343c 	ldr	r3, [pc, #1084]	; 3a0f90 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe54>
  3a0b50:	e1a00004 	mov	r0, r4
  3a0b54:	e1a01009 	mov	r1, r9
  3a0b58:	e7952003 	ldr	r2, [r5, r3]
  3a0b5c:	ebffaaf3 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a0b60:	e59f342c 	ldr	r3, [pc, #1068]	; 3a0f94 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe58>
  3a0b64:	e1a01009 	mov	r1, r9
  3a0b68:	e1a00004 	mov	r0, r4
  3a0b6c:	e1a02007 	mov	r2, r7
  3a0b70:	e08f3003 	add	r3, pc, r3
  3a0b74:	ebffabec 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a0b78:	e59f3418 	ldr	r3, [pc, #1048]	; 3a0f98 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe5c>
  3a0b7c:	e1a00004 	mov	r0, r4
  3a0b80:	e1a0100b 	mov	r1, fp
  3a0b84:	e7952003 	ldr	r2, [r5, r3]
  3a0b88:	ebffaae8 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a0b8c:	e1a00004 	mov	r0, r4
  3a0b90:	e1a0100b 	mov	r1, fp
  3a0b94:	e1a02007 	mov	r2, r7
  3a0b98:	e59d301c 	ldr	r3, [sp, #28]
  3a0b9c:	ebffabe2 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a0ba0:	e59f33f4 	ldr	r3, [pc, #1012]	; 3a0f9c <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe60>
  3a0ba4:	e1a00004 	mov	r0, r4
  3a0ba8:	e59d1020 	ldr	r1, [sp, #32]
  3a0bac:	e7952003 	ldr	r2, [r5, r3]
  3a0bb0:	ebffab11 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a0bb4:	e59f23e4 	ldr	r2, [pc, #996]	; 3a0fa0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe64>
  3a0bb8:	e59f33e4 	ldr	r3, [pc, #996]	; 3a0fa4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe68>
  3a0bbc:	e1a00004 	mov	r0, r4
  3a0bc0:	e59d1020 	ldr	r1, [sp, #32]
  3a0bc4:	e08f2002 	add	r2, pc, r2
  3a0bc8:	e08f3003 	add	r3, pc, r3
  3a0bcc:	ebffabd6 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a0bd0:	e594303c 	ldr	r3, [r4, #60]
  3a0bd4:	e59f13cc 	ldr	r1, [pc, #972]	; 3a0fa8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe6c>
  3a0bd8:	e1a00004 	mov	r0, r4
  3a0bdc:	e593301c 	ldr	r3, [r3, #28]
  3a0be0:	e08f1001 	add	r1, pc, r1
  3a0be4:	e584303c 	str	r3, [r4, #60]
  3a0be8:	e593301c 	ldr	r3, [r3, #28]
  3a0bec:	e584303c 	str	r3, [r4, #60]
  3a0bf0:	ebffac0a 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a0bf4:	e59f33b0 	ldr	r3, [pc, #944]	; 3a0fac <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe70>
  3a0bf8:	e59f13b0 	ldr	r1, [pc, #944]	; 3a0fb0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe74>
  3a0bfc:	e1a00004 	mov	r0, r4
  3a0c00:	e7952003 	ldr	r2, [r5, r3]
  3a0c04:	e08f1001 	add	r1, pc, r1
  3a0c08:	ebffab61 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0c0c:	e59f33a0 	ldr	r3, [pc, #928]	; 3a0fb4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe78>
  3a0c10:	e59f13a0 	ldr	r1, [pc, #928]	; 3a0fb8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe7c>
  3a0c14:	e1a00004 	mov	r0, r4
  3a0c18:	e7952003 	ldr	r2, [r5, r3]
  3a0c1c:	e08f1001 	add	r1, pc, r1
  3a0c20:	ebffab5b 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0c24:	e59f3390 	ldr	r3, [pc, #912]	; 3a0fbc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe80>
  3a0c28:	e59f1390 	ldr	r1, [pc, #912]	; 3a0fc0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe84>
  3a0c2c:	e1a00004 	mov	r0, r4
  3a0c30:	e7952003 	ldr	r2, [r5, r3]
  3a0c34:	e08f1001 	add	r1, pc, r1
  3a0c38:	ebffab55 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0c3c:	e59f3380 	ldr	r3, [pc, #896]	; 3a0fc4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe88>
  3a0c40:	e59f1380 	ldr	r1, [pc, #896]	; 3a0fc8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe8c>
  3a0c44:	e1a00004 	mov	r0, r4
  3a0c48:	e7952003 	ldr	r2, [r5, r3]
  3a0c4c:	e08f1001 	add	r1, pc, r1
  3a0c50:	ebffab4f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0c54:	e594303c 	ldr	r3, [r4, #60]
  3a0c58:	e59f136c 	ldr	r1, [pc, #876]	; 3a0fcc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe90>
  3a0c5c:	e1a00004 	mov	r0, r4
  3a0c60:	e593301c 	ldr	r3, [r3, #28]
  3a0c64:	e08f1001 	add	r1, pc, r1
  3a0c68:	e584303c 	str	r3, [r4, #60]
  3a0c6c:	ebffabeb 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a0c70:	e59f3358 	ldr	r3, [pc, #856]	; 3a0fd0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe94>
  3a0c74:	e59f1358 	ldr	r1, [pc, #856]	; 3a0fd4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe98>
  3a0c78:	e1a00004 	mov	r0, r4
  3a0c7c:	e7952003 	ldr	r2, [r5, r3]
  3a0c80:	e08f1001 	add	r1, pc, r1
  3a0c84:	ebffab42 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0c88:	e59f3348 	ldr	r3, [pc, #840]	; 3a0fd8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xe9c>
  3a0c8c:	e59f1348 	ldr	r1, [pc, #840]	; 3a0fdc <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xea0>
  3a0c90:	e1a00004 	mov	r0, r4
  3a0c94:	e7952003 	ldr	r2, [r5, r3]
  3a0c98:	e08f1001 	add	r1, pc, r1
  3a0c9c:	ebffab3c 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0ca0:	e59f3338 	ldr	r3, [pc, #824]	; 3a0fe0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xea4>
  3a0ca4:	e59f1338 	ldr	r1, [pc, #824]	; 3a0fe4 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xea8>
  3a0ca8:	e1a00004 	mov	r0, r4
  3a0cac:	e7952003 	ldr	r2, [r5, r3]
  3a0cb0:	e08f1001 	add	r1, pc, r1
  3a0cb4:	ebffab36 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0cb8:	e594303c 	ldr	r3, [r4, #60]
  3a0cbc:	e59f1324 	ldr	r1, [pc, #804]	; 3a0fe8 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xeac>
  3a0cc0:	e1a00004 	mov	r0, r4
  3a0cc4:	e593301c 	ldr	r3, [r3, #28]
  3a0cc8:	e08f1001 	add	r1, pc, r1
  3a0ccc:	e584303c 	str	r3, [r4, #60]
  3a0cd0:	ebffabd2 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a0cd4:	e59f3310 	ldr	r3, [pc, #784]	; 3a0fec <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xeb0>
  3a0cd8:	e59f1310 	ldr	r1, [pc, #784]	; 3a0ff0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0xeb4>
  3a0cdc:	e1a00004 	mov	r0, r4
  3a0ce0:	e7952003 	ldr	r2, [r5, r3]
  3a0ce4:	e08f1001 	add	r1, pc, r1
  3a0ce8:	ebffab29 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a0cec:	e594303c 	ldr	r3, [r4, #60]
  3a0cf0:	e1a00004 	mov	r0, r4
  3a0cf4:	e593301c 	ldr	r3, [r3, #28]
  3a0cf8:	e584303c 	str	r3, [r4, #60]
  3a0cfc:	e28ddf79 	add	sp, sp, #484	; 0x1e4
  3a0d00:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a0d04:	e5943000 	ldr	r3, [r4]
  3a0d08:	e513300c 	ldr	r3, [r3, #-12]
  3a0d0c:	e0843003 	add	r3, r4, r3
  3a0d10:	e1a00003 	mov	r0, r3
  3a0d14:	e5931014 	ldr	r1, [r3, #20]
  3a0d18:	e3811001 	orr	r1, r1, #1	; 0x1
  3a0d1c:	eb229e9c 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3a0d20:	eafffe50 	b	3a0668 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0x52c>
  3a0d24:	e5943000 	ldr	r3, [r4]
  3a0d28:	e513300c 	ldr	r3, [r3, #-12]
  3a0d2c:	e0843003 	add	r3, r4, r3
  3a0d30:	e1a00003 	mov	r0, r3
  3a0d34:	e5931014 	ldr	r1, [r3, #20]
  3a0d38:	e3811001 	orr	r1, r1, #1	; 0x1
  3a0d3c:	eb229e94 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3a0d40:	eafffe2f 	b	3a0604 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0x4c8>
  3a0d44:	e3a00001 	mov	r0, #1	; 0x1
  3a0d48:	e59d1020 	ldr	r1, [sp, #32]
  3a0d4c:	e3a02036 	mov	r2, #54	; 0x36
  3a0d50:	e1a03000 	mov	r3, r0
  3a0d54:	ebffad54 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a0d58:	e58d0008 	str	r0, [sp, #8]
  3a0d5c:	eb03a3f1 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  3a0d60:	e59d3008 	ldr	r3, [sp, #8]
  3a0d64:	e1a00003 	mov	r0, r3
  3a0d68:	e5873000 	str	r3, [r7]
  3a0d6c:	eb03a3f0 	bl	489d34 <_ZN15FactionsManager4initEv>
  3a0d70:	e5970000 	ldr	r0, [r7]
  3a0d74:	eafffe32 	b	3a0644 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0x508>
  3a0d78:	e3a00001 	mov	r0, #1	; 0x1
  3a0d7c:	e59d101c 	ldr	r1, [sp, #28]
  3a0d80:	e3a02036 	mov	r2, #54	; 0x36
  3a0d84:	e1a03000 	mov	r3, r0
  3a0d88:	ebffad47 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a0d8c:	e58d0008 	str	r0, [sp, #8]
  3a0d90:	eb03a3e4 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  3a0d94:	e59d3008 	ldr	r3, [sp, #8]
  3a0d98:	e1a00003 	mov	r0, r3
  3a0d9c:	e5873000 	str	r3, [r7]
  3a0da0:	eb03a3e3 	bl	489d34 <_ZN15FactionsManager4initEv>
  3a0da4:	e5970000 	ldr	r0, [r7]
  3a0da8:	eafffe0c 	b	3a05e0 <_ZN12GlobalTweaksC1EPN6glitch7IDeviceE+0x4a4>
  3a0dac:	00ae5348 	.word	0x00ae5348
  3a0db0:	00004b4c 	.word	0x00004b4c
  3a0db4:	0000180c 	.word	0x0000180c
  3a0db8:	0098af1c 	.word	0x0098af1c
  3a0dbc:	0098aea8 	.word	0x0098aea8
  3a0dc0:	0000458c 	.word	0x0000458c
  3a0dc4:	0098aea4 	.word	0x0098aea4
  3a0dc8:	009d42d0 	.word	0x009d42d0
  3a0dcc:	00002588 	.word	0x00002588
  3a0dd0:	0098ae70 	.word	0x0098ae70
  3a0dd4:	0098ae70 	.word	0x0098ae70
  3a0dd8:	0098aeb0 	.word	0x0098aeb0
  3a0ddc:	000015d8 	.word	0x000015d8
  3a0de0:	00003e14 	.word	0x00003e14
  3a0de4:	00002ee4 	.word	0x00002ee4
  3a0de8:	0098ae20 	.word	0x0098ae20
  3a0dec:	0098ae10 	.word	0x0098ae10
  3a0df0:	0098ae60 	.word	0x0098ae60
  3a0df4:	00004884 	.word	0x00004884
  3a0df8:	0098adf4 	.word	0x0098adf4
  3a0dfc:	0098aeb4 	.word	0x0098aeb4
  3a0e00:	0098adf4 	.word	0x0098adf4
  3a0e04:	00003d60 	.word	0x00003d60
  3a0e08:	000012e4 	.word	0x000012e4
  3a0e0c:	0098ade8 	.word	0x0098ade8
  3a0e10:	00003844 	.word	0x00003844
  3a0e14:	00001644 	.word	0x00001644
  3a0e18:	0098add0 	.word	0x0098add0
  3a0e1c:	00002944 	.word	0x00002944
  3a0e20:	0000372c 	.word	0x0000372c
  3a0e24:	00003ff0 	.word	0x00003ff0
  3a0e28:	00003e44 	.word	0x00003e44
  3a0e2c:	0098a440 	.word	0x0098a440
  3a0e30:	0000112c 	.word	0x0000112c
  3a0e34:	0098ad60 	.word	0x0098ad60
  3a0e38:	00000fb4 	.word	0x00000fb4
  3a0e3c:	00002994 	.word	0x00002994
  3a0e40:	0098ad3c 	.word	0x0098ad3c
  3a0e44:	0000149c 	.word	0x0000149c
  3a0e48:	0098ad30 	.word	0x0098ad30
  3a0e4c:	000035cc 	.word	0x000035cc
  3a0e50:	0098ad24 	.word	0x0098ad24
  3a0e54:	00000fc4 	.word	0x00000fc4
  3a0e58:	0098ad28 	.word	0x0098ad28
  3a0e5c:	00001378 	.word	0x00001378
  3a0e60:	0098ad1c 	.word	0x0098ad1c
  3a0e64:	00002260 	.word	0x00002260
  3a0e68:	0098ad1c 	.word	0x0098ad1c
  3a0e6c:	00001870 	.word	0x00001870
  3a0e70:	009b13e8 	.word	0x009b13e8
  3a0e74:	0098ac7c 	.word	0x0098ac7c
  3a0e78:	00a07468 	.word	0x00a07468
  3a0e7c:	0098996c 	.word	0x0098996c
  3a0e80:	0098995c 	.word	0x0098995c
  3a0e84:	0098ab70 	.word	0x0098ab70
  3a0e88:	009d3e44 	.word	0x009d3e44
  3a0e8c:	0098ab28 	.word	0x0098ab28
  3a0e90:	0098ada0 	.word	0x0098ada0
  3a0e94:	0098ac24 	.word	0x0098ac24
  3a0e98:	0098ac20 	.word	0x0098ac20
  3a0e9c:	0098aca8 	.word	0x0098aca8
  3a0ea0:	0098a9fc 	.word	0x0098a9fc
  3a0ea4:	0098aa98 	.word	0x0098aa98
  3a0ea8:	0098ad2c 	.word	0x0098ad2c
  3a0eac:	0098ac78 	.word	0x0098ac78
  3a0eb0:	0098aa88 	.word	0x0098aa88
  3a0eb4:	0098aca4 	.word	0x0098aca4
  3a0eb8:	0098aa7c 	.word	0x0098aa7c
  3a0ebc:	000005fc 	.word	0x000005fc
  3a0ec0:	0098aa68 	.word	0x0098aa68
  3a0ec4:	00000b70 	.word	0x00000b70
  3a0ec8:	0098aa54 	.word	0x0098aa54
  3a0ecc:	00003cc4 	.word	0x00003cc4
  3a0ed0:	000046c8 	.word	0x000046c8
  3a0ed4:	0098ac68 	.word	0x0098ac68
  3a0ed8:	009d5cb8 	.word	0x009d5cb8
  3a0edc:	000047e0 	.word	0x000047e0
  3a0ee0:	0098a9f0 	.word	0x0098a9f0
  3a0ee4:	000028d0 	.word	0x000028d0
  3a0ee8:	0098a9e4 	.word	0x0098a9e4
  3a0eec:	00001204 	.word	0x00001204
  3a0ef0:	0098a9e8 	.word	0x0098a9e8
  3a0ef4:	0098a9dc 	.word	0x0098a9dc
  3a0ef8:	000031c4 	.word	0x000031c4
  3a0efc:	0098a9c4 	.word	0x0098a9c4
  3a0f00:	00004240 	.word	0x00004240
  3a0f04:	0098a9c0 	.word	0x0098a9c0
  3a0f08:	000005c0 	.word	0x000005c0
  3a0f0c:	0098a9c0 	.word	0x0098a9c0
  3a0f10:	009b3494 	.word	0x009b3494
  3a0f14:	00002ffc 	.word	0x00002ffc
  3a0f18:	0098a9a4 	.word	0x0098a9a4
  3a0f1c:	000046f4 	.word	0x000046f4
  3a0f20:	0098a99c 	.word	0x0098a99c
  3a0f24:	00003cdc 	.word	0x00003cdc
  3a0f28:	0098a9a4 	.word	0x0098a9a4
  3a0f2c:	00001e84 	.word	0x00001e84
  3a0f30:	0098a9a4 	.word	0x0098a9a4
  3a0f34:	000048ac 	.word	0x000048ac
  3a0f38:	0098a998 	.word	0x0098a998
  3a0f3c:	0098a998 	.word	0x0098a998
  3a0f40:	0000206c 	.word	0x0000206c
  3a0f44:	0098a984 	.word	0x0098a984
  3a0f48:	00001688 	.word	0x00001688
  3a0f4c:	0098a980 	.word	0x0098a980
  3a0f50:	00001a10 	.word	0x00001a10
  3a0f54:	0098a978 	.word	0x0098a978
  3a0f58:	00003cf0 	.word	0x00003cf0
  3a0f5c:	0098a974 	.word	0x0098a974
  3a0f60:	00004a08 	.word	0x00004a08
  3a0f64:	0098a978 	.word	0x0098a978
  3a0f68:	000006bc 	.word	0x000006bc
  3a0f6c:	009ad460 	.word	0x009ad460
  3a0f70:	000018fc 	.word	0x000018fc
  3a0f74:	00002090 	.word	0x00002090
  3a0f78:	0098a958 	.word	0x0098a958
  3a0f7c:	0098a958 	.word	0x0098a958
  3a0f80:	0098a954 	.word	0x0098a954
  3a0f84:	0098a94c 	.word	0x0098a94c
  3a0f88:	00000f48 	.word	0x00000f48
  3a0f8c:	0098a93c 	.word	0x0098a93c
  3a0f90:	00001e2c 	.word	0x00001e2c
  3a0f94:	009eaae8 	.word	0x009eaae8
  3a0f98:	00000d2c 	.word	0x00000d2c
  3a0f9c:	00004444 	.word	0x00004444
  3a0fa0:	0098a90c 	.word	0x0098a90c
  3a0fa4:	0098a914 	.word	0x0098a914
  3a0fa8:	009b0760 	.word	0x009b0760
  3a0fac:	00004670 	.word	0x00004670
  3a0fb0:	0098a920 	.word	0x0098a920
  3a0fb4:	00003140 	.word	0x00003140
  3a0fb8:	0098a924 	.word	0x0098a924
  3a0fbc:	00003adc 	.word	0x00003adc
  3a0fc0:	0098a928 	.word	0x0098a928
  3a0fc4:	00001dac 	.word	0x00001dac
  3a0fc8:	0098a92c 	.word	0x0098a92c
  3a0fcc:	0098a924 	.word	0x0098a924
  3a0fd0:	00000c60 	.word	0x00000c60
  3a0fd4:	0098a914 	.word	0x0098a914
  3a0fd8:	0000200c 	.word	0x0000200c
  3a0fdc:	0098a914 	.word	0x0098a914
  3a0fe0:	00000a54 	.word	0x00000a54
  3a0fe4:	0098a914 	.word	0x0098a914
  3a0fe8:	0098a914 	.word	0x0098a914
  3a0fec:	00001aa0 	.word	0x00001aa0
  3a0ff0:	0098a900 	.word	0x0098a900
