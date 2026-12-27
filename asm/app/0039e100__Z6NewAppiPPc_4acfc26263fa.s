/* _Z6NewAppiPPc
 * NewApp(int, char**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34220
 * Address: 0x0039e100  Size: 0x6fc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:NewApp
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34220
 * Status: analysis listing
 */

0039e100 <_Z6NewAppiPPc>:
  39e100:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  39e104:	e3500001 	cmp	r0, #1	; 0x1
  39e108:	e59f7644 	ldr	r7, [pc, #1604]	; 39e754 <_Z6NewAppiPPc+0x654>
  39e10c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  39e110:	e1a06000 	mov	r6, r0
  39e114:	d3a0a000 	movle	sl, #0	; 0x0
  39e118:	e08f7007 	add	r7, pc, r7
  39e11c:	da00003d 	ble	39e218 <_Z6NewAppiPPc+0x118>
  39e120:	e59f3630 	ldr	r3, [pc, #1584]	; 39e758 <_Z6NewAppiPPc+0x658>
  39e124:	e1a04001 	mov	r4, r1
  39e128:	e3a0a000 	mov	sl, #0	; 0x0
  39e12c:	e3a05002 	mov	r5, #2	; 0x2
  39e130:	e08f3003 	add	r3, pc, r3
  39e134:	e58d3004 	str	r3, [sp, #4]
  39e138:	e59f361c 	ldr	r3, [pc, #1564]	; 39e75c <_Z6NewAppiPPc+0x65c>
  39e13c:	e1a0900a 	mov	r9, sl
  39e140:	e2844004 	add	r4, r4, #4	; 0x4
  39e144:	e08f3003 	add	r3, pc, r3
  39e148:	e58d3008 	str	r3, [sp, #8]
  39e14c:	e59f360c 	ldr	r3, [pc, #1548]	; 39e760 <_Z6NewAppiPPc+0x660>
  39e150:	e08f3003 	add	r3, pc, r3
  39e154:	e58d300c 	str	r3, [sp, #12]
  39e158:	e59f3604 	ldr	r3, [pc, #1540]	; 39e764 <_Z6NewAppiPPc+0x664>
  39e15c:	e08f3003 	add	r3, pc, r3
  39e160:	e58d3014 	str	r3, [sp, #20]
  39e164:	e59f35fc 	ldr	r3, [pc, #1532]	; 39e768 <_Z6NewAppiPPc+0x668>
  39e168:	e5918004 	ldr	r8, [r1, #4]
  39e16c:	e58d3010 	str	r3, [sp, #16]
  39e170:	e1d830d0 	ldrsb	r3, [r8]
  39e174:	e353002d 	cmp	r3, #45	; 0x2d
  39e178:	0a000007 	beq	39e19c <_Z6NewAppiPPc+0x9c>
  39e17c:	e1560005 	cmp	r6, r5
  39e180:	da000012 	ble	39e1d0 <_Z6NewAppiPPc+0xd0>
  39e184:	e5948004 	ldr	r8, [r4, #4]
  39e188:	e2855001 	add	r5, r5, #1	; 0x1
  39e18c:	e1d830d0 	ldrsb	r3, [r8]
  39e190:	e2844004 	add	r4, r4, #4	; 0x4
  39e194:	e353002d 	cmp	r3, #45	; 0x2d
  39e198:	1afffff7 	bne	39e17c <_Z6NewAppiPPc+0x7c>
  39e19c:	e2888001 	add	r8, r8, #1	; 0x1
  39e1a0:	e59d1004 	ldr	r1, [sp, #4]
  39e1a4:	e1a00008 	mov	r0, r8
  39e1a8:	eb159786 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e1ac:	e3500000 	cmp	r0, #0	; 0x0
  39e1b0:	1a00001d 	bne	39e22c <_Z6NewAppiPPc+0x12c>
  39e1b4:	e59f25b0 	ldr	r2, [pc, #1456]	; 39e76c <_Z6NewAppiPPc+0x66c>
  39e1b8:	e1560005 	cmp	r6, r5
  39e1bc:	e3a03001 	mov	r3, #1	; 0x1
  39e1c0:	e1a09003 	mov	r9, r3
  39e1c4:	e7972002 	ldr	r2, [r7, r2]
  39e1c8:	e5c23000 	strb	r3, [r2]
  39e1cc:	caffffec 	bgt	39e184 <_Z6NewAppiPPc+0x84>
  39e1d0:	e3590000 	cmp	r9, #0	; 0x0
  39e1d4:	0a00000f 	beq	39e218 <_Z6NewAppiPPc+0x118>
  39e1d8:	e35a0000 	cmp	sl, #0	; 0x0
  39e1dc:	059f3584 	ldreq	r3, [pc, #1412]	; 39e768 <_Z6NewAppiPPc+0x668>
  39e1e0:	07973003 	ldreq	r3, [r7, r3]
  39e1e4:	05c3a000 	strbeq	sl, [r3]
  39e1e8:	e59f1580 	ldr	r1, [pc, #1408]	; 39e770 <_Z6NewAppiPPc+0x670>
  39e1ec:	e3070d64 	movw	r0, #32100	; 0x7d64
  39e1f0:	e3012574 	movw	r2, #5492	; 0x1574
  39e1f4:	e3a03001 	mov	r3, #1	; 0x1
  39e1f8:	e08f1001 	add	r1, pc, r1
  39e1fc:	e3400001 	movt	r0, #1	; 0x1
  39e200:	ebffb829 	bl	38c2ac <_Z11CustomAllocjPKcii>
  39e204:	e1a04000 	mov	r4, r0
  39e208:	ebffcefa 	bl	391df8 <_ZN11ApplicationC1Ev>
  39e20c:	e1a00004 	mov	r0, r4
  39e210:	e28dd01c 	add	sp, sp, #28	; 0x1c
  39e214:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  39e218:	e59f354c 	ldr	r3, [pc, #1356]	; 39e76c <_Z6NewAppiPPc+0x66c>
  39e21c:	e3a02000 	mov	r2, #0	; 0x0
  39e220:	e7973003 	ldr	r3, [r7, r3]
  39e224:	e5c32000 	strb	r2, [r3]
  39e228:	eaffffea 	b	39e1d8 <_Z6NewAppiPPc+0xd8>
  39e22c:	e1a00008 	mov	r0, r8
  39e230:	e59d1008 	ldr	r1, [sp, #8]
  39e234:	eb159763 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e238:	e3500000 	cmp	r0, #0	; 0x0
  39e23c:	1a000005 	bne	39e258 <_Z6NewAppiPPc+0x158>
  39e240:	e59d3010 	ldr	r3, [sp, #16]
  39e244:	e7972003 	ldr	r2, [r7, r3]
  39e248:	e3a03001 	mov	r3, #1	; 0x1
  39e24c:	e1a0a003 	mov	sl, r3
  39e250:	e5c23000 	strb	r3, [r2]
  39e254:	eaffffc8 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e258:	e1a00008 	mov	r0, r8
  39e25c:	e59d100c 	ldr	r1, [sp, #12]
  39e260:	eb159758 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e264:	e3500000 	cmp	r0, #0	; 0x0
  39e268:	0afffff4 	beq	39e240 <_Z6NewAppiPPc+0x140>
  39e26c:	e1a00008 	mov	r0, r8
  39e270:	e59d1014 	ldr	r1, [sp, #20]
  39e274:	eb159753 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e278:	e3500000 	cmp	r0, #0	; 0x0
  39e27c:	1a000004 	bne	39e294 <_Z6NewAppiPPc+0x194>
  39e280:	e59f34ec 	ldr	r3, [pc, #1260]	; 39e774 <_Z6NewAppiPPc+0x674>
  39e284:	e3a02001 	mov	r2, #1	; 0x1
  39e288:	e7973003 	ldr	r3, [r7, r3]
  39e28c:	e5c32000 	strb	r2, [r3]
  39e290:	eaffffb9 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e294:	e59f14dc 	ldr	r1, [pc, #1244]	; 39e778 <_Z6NewAppiPPc+0x678>
  39e298:	e1a00008 	mov	r0, r8
  39e29c:	e08f1001 	add	r1, pc, r1
  39e2a0:	eb159748 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e2a4:	e3500000 	cmp	r0, #0	; 0x0
  39e2a8:	1a000004 	bne	39e2c0 <_Z6NewAppiPPc+0x1c0>
  39e2ac:	e59f34c8 	ldr	r3, [pc, #1224]	; 39e77c <_Z6NewAppiPPc+0x67c>
  39e2b0:	e3a02001 	mov	r2, #1	; 0x1
  39e2b4:	e7973003 	ldr	r3, [r7, r3]
  39e2b8:	e5c32000 	strb	r2, [r3]
  39e2bc:	eaffffae 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e2c0:	e59f14b8 	ldr	r1, [pc, #1208]	; 39e780 <_Z6NewAppiPPc+0x680>
  39e2c4:	e1a00008 	mov	r0, r8
  39e2c8:	e08f1001 	add	r1, pc, r1
  39e2cc:	eb15973d 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e2d0:	e3500000 	cmp	r0, #0	; 0x0
  39e2d4:	1a000004 	bne	39e2ec <_Z6NewAppiPPc+0x1ec>
  39e2d8:	e59f34a4 	ldr	r3, [pc, #1188]	; 39e784 <_Z6NewAppiPPc+0x684>
  39e2dc:	e3a02001 	mov	r2, #1	; 0x1
  39e2e0:	e7973003 	ldr	r3, [r7, r3]
  39e2e4:	e5c32000 	strb	r2, [r3]
  39e2e8:	eaffffa3 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e2ec:	e59f1494 	ldr	r1, [pc, #1172]	; 39e788 <_Z6NewAppiPPc+0x688>
  39e2f0:	e1a00008 	mov	r0, r8
  39e2f4:	e08f1001 	add	r1, pc, r1
  39e2f8:	eb159732 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e2fc:	e3500000 	cmp	r0, #0	; 0x0
  39e300:	1a000004 	bne	39e318 <_Z6NewAppiPPc+0x218>
  39e304:	e59f3480 	ldr	r3, [pc, #1152]	; 39e78c <_Z6NewAppiPPc+0x68c>
  39e308:	e3a02001 	mov	r2, #1	; 0x1
  39e30c:	e7973003 	ldr	r3, [r7, r3]
  39e310:	e5c32000 	strb	r2, [r3]
  39e314:	eaffff98 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e318:	e59f1470 	ldr	r1, [pc, #1136]	; 39e790 <_Z6NewAppiPPc+0x690>
  39e31c:	e1a00008 	mov	r0, r8
  39e320:	e08f1001 	add	r1, pc, r1
  39e324:	eb159727 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e328:	e3500000 	cmp	r0, #0	; 0x0
  39e32c:	059f3460 	ldreq	r3, [pc, #1120]	; 39e794 <_Z6NewAppiPPc+0x694>
  39e330:	07973003 	ldreq	r3, [r7, r3]
  39e334:	05c30000 	strbeq	r0, [r3]
  39e338:	0affff8f 	beq	39e17c <_Z6NewAppiPPc+0x7c>
  39e33c:	e59f1454 	ldr	r1, [pc, #1108]	; 39e798 <_Z6NewAppiPPc+0x698>
  39e340:	e1a00008 	mov	r0, r8
  39e344:	e08f1001 	add	r1, pc, r1
  39e348:	eb15971e 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e34c:	e3500000 	cmp	r0, #0	; 0x0
  39e350:	1a000005 	bne	39e36c <_Z6NewAppiPPc+0x26c>
  39e354:	e59f3440 	ldr	r3, [pc, #1088]	; 39e79c <_Z6NewAppiPPc+0x69c>
  39e358:	e59f1440 	ldr	r1, [pc, #1088]	; 39e7a0 <_Z6NewAppiPPc+0x6a0>
  39e35c:	e7970003 	ldr	r0, [r7, r3]
  39e360:	e08f1001 	add	r1, pc, r1
  39e364:	eb015f43 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  39e368:	eaffff83 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e36c:	e59fb430 	ldr	fp, [pc, #1072]	; 39e7a4 <_Z6NewAppiPPc+0x6a4>
  39e370:	e1a00008 	mov	r0, r8
  39e374:	e08fb00b 	add	fp, pc, fp
  39e378:	e1a0100b 	mov	r1, fp
  39e37c:	eb159711 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e380:	e3500000 	cmp	r0, #0	; 0x0
  39e384:	1a000004 	bne	39e39c <_Z6NewAppiPPc+0x29c>
  39e388:	e59f340c 	ldr	r3, [pc, #1036]	; 39e79c <_Z6NewAppiPPc+0x69c>
  39e38c:	e1a0100b 	mov	r1, fp
  39e390:	e7970003 	ldr	r0, [r7, r3]
  39e394:	eb015f37 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  39e398:	eaffff77 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e39c:	e59f1404 	ldr	r1, [pc, #1028]	; 39e7a8 <_Z6NewAppiPPc+0x6a8>
  39e3a0:	e1a00008 	mov	r0, r8
  39e3a4:	e08f1001 	add	r1, pc, r1
  39e3a8:	eb159706 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e3ac:	e3500000 	cmp	r0, #0	; 0x0
  39e3b0:	1a000005 	bne	39e3cc <_Z6NewAppiPPc+0x2cc>
  39e3b4:	e59f33e0 	ldr	r3, [pc, #992]	; 39e79c <_Z6NewAppiPPc+0x69c>
  39e3b8:	e59f13ec 	ldr	r1, [pc, #1004]	; 39e7ac <_Z6NewAppiPPc+0x6ac>
  39e3bc:	e7970003 	ldr	r0, [r7, r3]
  39e3c0:	e08f1001 	add	r1, pc, r1
  39e3c4:	eb015f2b 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  39e3c8:	eaffff6b 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e3cc:	e59f13dc 	ldr	r1, [pc, #988]	; 39e7b0 <_Z6NewAppiPPc+0x6b0>
  39e3d0:	e1a00008 	mov	r0, r8
  39e3d4:	e08f1001 	add	r1, pc, r1
  39e3d8:	eb1596fa 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e3dc:	e3500000 	cmp	r0, #0	; 0x0
  39e3e0:	0afffff3 	beq	39e3b4 <_Z6NewAppiPPc+0x2b4>
  39e3e4:	e59fb3c8 	ldr	fp, [pc, #968]	; 39e7b4 <_Z6NewAppiPPc+0x6b4>
  39e3e8:	e1a00008 	mov	r0, r8
  39e3ec:	e08fb00b 	add	fp, pc, fp
  39e3f0:	e1a0100b 	mov	r1, fp
  39e3f4:	eb1596f3 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e3f8:	e3500000 	cmp	r0, #0	; 0x0
  39e3fc:	1a000014 	bne	39e454 <_Z6NewAppiPPc+0x354>
  39e400:	e59f3394 	ldr	r3, [pc, #916]	; 39e79c <_Z6NewAppiPPc+0x69c>
  39e404:	e1a0100b 	mov	r1, fp
  39e408:	e7970003 	ldr	r0, [r7, r3]
  39e40c:	eb015f19 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  39e410:	e59f23a0 	ldr	r2, [pc, #928]	; 39e7b8 <_Z6NewAppiPPc+0x6b8>
  39e414:	e3053678 	movw	r3, #22136	; 0x5678
  39e418:	e3413234 	movt	r3, #4660	; 0x1234
  39e41c:	e7972002 	ldr	r2, [r7, r2]
  39e420:	e5921000 	ldr	r1, [r2]
  39e424:	e1510003 	cmp	r1, r3
  39e428:	03a03b02 	moveq	r3, #2048	; 0x800
  39e42c:	05823000 	streq	r3, [r2]
  39e430:	e59f2384 	ldr	r2, [pc, #900]	; 39e7bc <_Z6NewAppiPPc+0x6bc>
  39e434:	e3053678 	movw	r3, #22136	; 0x5678
  39e438:	e3413234 	movt	r3, #4660	; 0x1234
  39e43c:	e7972002 	ldr	r2, [r7, r2]
  39e440:	e5921000 	ldr	r1, [r2]
  39e444:	e1510003 	cmp	r1, r3
  39e448:	03a03c06 	moveq	r3, #1536	; 0x600
  39e44c:	05823000 	streq	r3, [r2]
  39e450:	eaffff49 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e454:	e59fb364 	ldr	fp, [pc, #868]	; 39e7c0 <_Z6NewAppiPPc+0x6c0>
  39e458:	e1a00008 	mov	r0, r8
  39e45c:	e08fb00b 	add	fp, pc, fp
  39e460:	e1a0100b 	mov	r1, fp
  39e464:	eb1596d7 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e468:	e3500000 	cmp	r0, #0	; 0x0
  39e46c:	1a000014 	bne	39e4c4 <_Z6NewAppiPPc+0x3c4>
  39e470:	e59f3324 	ldr	r3, [pc, #804]	; 39e79c <_Z6NewAppiPPc+0x69c>
  39e474:	e1a0100b 	mov	r1, fp
  39e478:	e7970003 	ldr	r0, [r7, r3]
  39e47c:	eb015efd 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  39e480:	e59f2330 	ldr	r2, [pc, #816]	; 39e7b8 <_Z6NewAppiPPc+0x6b8>
  39e484:	e3053678 	movw	r3, #22136	; 0x5678
  39e488:	e3413234 	movt	r3, #4660	; 0x1234
  39e48c:	e7972002 	ldr	r2, [r7, r2]
  39e490:	e5921000 	ldr	r1, [r2]
  39e494:	e1510003 	cmp	r1, r3
  39e498:	03a03b01 	moveq	r3, #1024	; 0x400
  39e49c:	05823000 	streq	r3, [r2]
  39e4a0:	e59f2314 	ldr	r2, [pc, #788]	; 39e7bc <_Z6NewAppiPPc+0x6bc>
  39e4a4:	e3053678 	movw	r3, #22136	; 0x5678
  39e4a8:	e3413234 	movt	r3, #4660	; 0x1234
  39e4ac:	e7972002 	ldr	r2, [r7, r2]
  39e4b0:	e5921000 	ldr	r1, [r2]
  39e4b4:	e1510003 	cmp	r1, r3
  39e4b8:	03a03c03 	moveq	r3, #768	; 0x300
  39e4bc:	05823000 	streq	r3, [r2]
  39e4c0:	eaffff2d 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e4c4:	e59fb2f8 	ldr	fp, [pc, #760]	; 39e7c4 <_Z6NewAppiPPc+0x6c4>
  39e4c8:	e1a00008 	mov	r0, r8
  39e4cc:	e08fb00b 	add	fp, pc, fp
  39e4d0:	e1a0100b 	mov	r1, fp
  39e4d4:	eb1596bb 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e4d8:	e3500000 	cmp	r0, #0	; 0x0
  39e4dc:	1a000014 	bne	39e534 <_Z6NewAppiPPc+0x434>
  39e4e0:	e59f32b4 	ldr	r3, [pc, #692]	; 39e79c <_Z6NewAppiPPc+0x69c>
  39e4e4:	e1a0100b 	mov	r1, fp
  39e4e8:	e7970003 	ldr	r0, [r7, r3]
  39e4ec:	eb015ee1 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  39e4f0:	e59f22c0 	ldr	r2, [pc, #704]	; 39e7b8 <_Z6NewAppiPPc+0x6b8>
  39e4f4:	e3053678 	movw	r3, #22136	; 0x5678
  39e4f8:	e3413234 	movt	r3, #4660	; 0x1234
  39e4fc:	e7972002 	ldr	r2, [r7, r2]
  39e500:	e5921000 	ldr	r1, [r2]
  39e504:	e1510003 	cmp	r1, r3
  39e508:	03003356 	movweq	r3, #854	; 0x356
  39e50c:	05823000 	streq	r3, [r2]
  39e510:	e59f22a4 	ldr	r2, [pc, #676]	; 39e7bc <_Z6NewAppiPPc+0x6bc>
  39e514:	e3053678 	movw	r3, #22136	; 0x5678
  39e518:	e3413234 	movt	r3, #4660	; 0x1234
  39e51c:	e7972002 	ldr	r2, [r7, r2]
  39e520:	e5921000 	ldr	r1, [r2]
  39e524:	e1510003 	cmp	r1, r3
  39e528:	03a03e1e 	moveq	r3, #480	; 0x1e0
  39e52c:	05823000 	streq	r3, [r2]
  39e530:	eaffff11 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e534:	e59fb28c 	ldr	fp, [pc, #652]	; 39e7c8 <_Z6NewAppiPPc+0x6c8>
  39e538:	e1a00008 	mov	r0, r8
  39e53c:	e08fb00b 	add	fp, pc, fp
  39e540:	e1a0100b 	mov	r1, fp
  39e544:	eb15969f 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e548:	e3500000 	cmp	r0, #0	; 0x0
  39e54c:	1a00000c 	bne	39e584 <_Z6NewAppiPPc+0x484>
  39e550:	e59f3244 	ldr	r3, [pc, #580]	; 39e79c <_Z6NewAppiPPc+0x69c>
  39e554:	e1a0100b 	mov	r1, fp
  39e558:	e7970003 	ldr	r0, [r7, r3]
  39e55c:	eb015ec5 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  39e560:	e59f2250 	ldr	r2, [pc, #592]	; 39e7b8 <_Z6NewAppiPPc+0x6b8>
  39e564:	e3053678 	movw	r3, #22136	; 0x5678
  39e568:	e3413234 	movt	r3, #4660	; 0x1234
  39e56c:	e7972002 	ldr	r2, [r7, r2]
  39e570:	e5921000 	ldr	r1, [r2]
  39e574:	e1510003 	cmp	r1, r3
  39e578:	03a03e32 	moveq	r3, #800	; 0x320
  39e57c:	05823000 	streq	r3, [r2]
  39e580:	eaffffe2 	b	39e510 <_Z6NewAppiPPc+0x410>
  39e584:	e59f1240 	ldr	r1, [pc, #576]	; 39e7cc <_Z6NewAppiPPc+0x6cc>
  39e588:	e1a00008 	mov	r0, r8
  39e58c:	e08f1001 	add	r1, pc, r1
  39e590:	eb15968c 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e594:	e3500000 	cmp	r0, #0	; 0x0
  39e598:	1a00000c 	bne	39e5d0 <_Z6NewAppiPPc+0x4d0>
  39e59c:	e1560005 	cmp	r6, r5
  39e5a0:	daffff0a 	ble	39e1d0 <_Z6NewAppiPPc+0xd0>
  39e5a4:	e5948004 	ldr	r8, [r4, #4]
  39e5a8:	e1d830d0 	ldrsb	r3, [r8]
  39e5ac:	e353002d 	cmp	r3, #45	; 0x2d
  39e5b0:	0afffef4 	beq	39e188 <_Z6NewAppiPPc+0x88>
  39e5b4:	e59f3214 	ldr	r3, [pc, #532]	; 39e7d0 <_Z6NewAppiPPc+0x6d0>
  39e5b8:	e1a01008 	mov	r1, r8
  39e5bc:	e2855001 	add	r5, r5, #1	; 0x1
  39e5c0:	e7970003 	ldr	r0, [r7, r3]
  39e5c4:	eb015eab 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  39e5c8:	e5948004 	ldr	r8, [r4, #4]
  39e5cc:	eafffeee 	b	39e18c <_Z6NewAppiPPc+0x8c>
  39e5d0:	e59f11fc 	ldr	r1, [pc, #508]	; 39e7d4 <_Z6NewAppiPPc+0x6d4>
  39e5d4:	e1a00008 	mov	r0, r8
  39e5d8:	e08f1001 	add	r1, pc, r1
  39e5dc:	eb159679 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e5e0:	e3500000 	cmp	r0, #0	; 0x0
  39e5e4:	1a00000b 	bne	39e618 <_Z6NewAppiPPc+0x518>
  39e5e8:	e1560005 	cmp	r6, r5
  39e5ec:	dafffef7 	ble	39e1d0 <_Z6NewAppiPPc+0xd0>
  39e5f0:	e5948004 	ldr	r8, [r4, #4]
  39e5f4:	e1d830d0 	ldrsb	r3, [r8]
  39e5f8:	e353002d 	cmp	r3, #45	; 0x2d
  39e5fc:	0afffee1 	beq	39e188 <_Z6NewAppiPPc+0x88>
  39e600:	e59f31d0 	ldr	r3, [pc, #464]	; 39e7d8 <_Z6NewAppiPPc+0x6d8>
  39e604:	e2855001 	add	r5, r5, #1	; 0x1
  39e608:	e7973003 	ldr	r3, [r7, r3]
  39e60c:	e5838000 	str	r8, [r3]
  39e610:	e5948004 	ldr	r8, [r4, #4]
  39e614:	eafffedc 	b	39e18c <_Z6NewAppiPPc+0x8c>
  39e618:	e59f11bc 	ldr	r1, [pc, #444]	; 39e7dc <_Z6NewAppiPPc+0x6dc>
  39e61c:	e1a00008 	mov	r0, r8
  39e620:	e08f1001 	add	r1, pc, r1
  39e624:	eb159667 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e628:	e3500000 	cmp	r0, #0	; 0x0
  39e62c:	1a00000b 	bne	39e660 <_Z6NewAppiPPc+0x560>
  39e630:	e1560005 	cmp	r6, r5
  39e634:	dafffee5 	ble	39e1d0 <_Z6NewAppiPPc+0xd0>
  39e638:	e5948004 	ldr	r8, [r4, #4]
  39e63c:	e1d830d0 	ldrsb	r3, [r8]
  39e640:	e353002d 	cmp	r3, #45	; 0x2d
  39e644:	0afffecf 	beq	39e188 <_Z6NewAppiPPc+0x88>
  39e648:	e59f3190 	ldr	r3, [pc, #400]	; 39e7e0 <_Z6NewAppiPPc+0x6e0>
  39e64c:	e2855001 	add	r5, r5, #1	; 0x1
  39e650:	e7973003 	ldr	r3, [r7, r3]
  39e654:	e5838000 	str	r8, [r3]
  39e658:	e5948004 	ldr	r8, [r4, #4]
  39e65c:	eafffeca 	b	39e18c <_Z6NewAppiPPc+0x8c>
  39e660:	e59f117c 	ldr	r1, [pc, #380]	; 39e7e4 <_Z6NewAppiPPc+0x6e4>
  39e664:	e1a00008 	mov	r0, r8
  39e668:	e08f1001 	add	r1, pc, r1
  39e66c:	eb159655 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e670:	e3500000 	cmp	r0, #0	; 0x0
  39e674:	1a00000d 	bne	39e6b0 <_Z6NewAppiPPc+0x5b0>
  39e678:	e1560005 	cmp	r6, r5
  39e67c:	dafffed3 	ble	39e1d0 <_Z6NewAppiPPc+0xd0>
  39e680:	e5948004 	ldr	r8, [r4, #4]
  39e684:	e1d830d0 	ldrsb	r3, [r8]
  39e688:	e353002d 	cmp	r3, #45	; 0x2d
  39e68c:	0afffebd 	beq	39e188 <_Z6NewAppiPPc+0x88>
  39e690:	e1a00008 	mov	r0, r8
  39e694:	e2855001 	add	r5, r5, #1	; 0x1
  39e698:	ebff483e 	bl	370798 <_ZN3glf11GlobalsBaseD1Ev-0xdb0>
  39e69c:	e59f3114 	ldr	r3, [pc, #276]	; 39e7b8 <_Z6NewAppiPPc+0x6b8>
  39e6a0:	e7973003 	ldr	r3, [r7, r3]
  39e6a4:	e5830000 	str	r0, [r3]
  39e6a8:	e5948004 	ldr	r8, [r4, #4]
  39e6ac:	eafffeb6 	b	39e18c <_Z6NewAppiPPc+0x8c>
  39e6b0:	e59f1130 	ldr	r1, [pc, #304]	; 39e7e8 <_Z6NewAppiPPc+0x6e8>
  39e6b4:	e1a00008 	mov	r0, r8
  39e6b8:	e08f1001 	add	r1, pc, r1
  39e6bc:	eb159641 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e6c0:	e3500000 	cmp	r0, #0	; 0x0
  39e6c4:	1a00000d 	bne	39e700 <_Z6NewAppiPPc+0x600>
  39e6c8:	e1560005 	cmp	r6, r5
  39e6cc:	dafffebf 	ble	39e1d0 <_Z6NewAppiPPc+0xd0>
  39e6d0:	e5948004 	ldr	r8, [r4, #4]
  39e6d4:	e1d830d0 	ldrsb	r3, [r8]
  39e6d8:	e353002d 	cmp	r3, #45	; 0x2d
  39e6dc:	0afffea9 	beq	39e188 <_Z6NewAppiPPc+0x88>
  39e6e0:	e1a00008 	mov	r0, r8
  39e6e4:	e2855001 	add	r5, r5, #1	; 0x1
  39e6e8:	ebff482a 	bl	370798 <_ZN3glf11GlobalsBaseD1Ev-0xdb0>
  39e6ec:	e59f30c8 	ldr	r3, [pc, #200]	; 39e7bc <_Z6NewAppiPPc+0x6bc>
  39e6f0:	e7973003 	ldr	r3, [r7, r3]
  39e6f4:	e5830000 	str	r0, [r3]
  39e6f8:	e5948004 	ldr	r8, [r4, #4]
  39e6fc:	eafffea2 	b	39e18c <_Z6NewAppiPPc+0x8c>
  39e700:	e59f10e4 	ldr	r1, [pc, #228]	; 39e7ec <_Z6NewAppiPPc+0x6ec>
  39e704:	e1a00008 	mov	r0, r8
  39e708:	e08f1001 	add	r1, pc, r1
  39e70c:	eb15962d 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e710:	e3500000 	cmp	r0, #0	; 0x0
  39e714:	1a000004 	bne	39e72c <_Z6NewAppiPPc+0x62c>
  39e718:	e59f30d0 	ldr	r3, [pc, #208]	; 39e7f0 <_Z6NewAppiPPc+0x6f0>
  39e71c:	e3a02001 	mov	r2, #1	; 0x1
  39e720:	e7973003 	ldr	r3, [r7, r3]
  39e724:	e5c32000 	strb	r2, [r3]
  39e728:	eafffe93 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e72c:	e59f10c0 	ldr	r1, [pc, #192]	; 39e7f4 <_Z6NewAppiPPc+0x6f4>
  39e730:	e1a00008 	mov	r0, r8
  39e734:	e08f1001 	add	r1, pc, r1
  39e738:	eb159622 	bl	903fc8 <_ZN3glf7StricmpEPKcS1_>
  39e73c:	e3500000 	cmp	r0, #0	; 0x0
  39e740:	059f30b0 	ldreq	r3, [pc, #176]	; 39e7f8 <_Z6NewAppiPPc+0x6f8>
  39e744:	03a02001 	moveq	r2, #1	; 0x1
  39e748:	07973003 	ldreq	r3, [r7, r3]
  39e74c:	05c32000 	strbeq	r2, [r3]
  39e750:	eafffe89 	b	39e17c <_Z6NewAppiPPc+0x7c>
  39e754:	00ae738c 	.word	0x00ae738c
  39e758:	0098c700 	.word	0x0098c700
  39e75c:	0098c6f8 	.word	0x0098c6f8
  39e760:	0098c6f8 	.word	0x0098c6f8
  39e764:	0098c794 	.word	0x0098c794
  39e768:	00004104 	.word	0x00004104
  39e76c:	00003e44 	.word	0x00003e44
  39e770:	0098c1ec 	.word	0x0098c1ec
  39e774:	0000205c 	.word	0x0000205c
  39e778:	0098c5b8 	.word	0x0098c5b8
  39e77c:	00000ff0 	.word	0x00000ff0
  39e780:	0098c594 	.word	0x0098c594
  39e784:	00002fa0 	.word	0x00002fa0
  39e788:	0098c570 	.word	0x0098c570
  39e78c:	00001c80 	.word	0x00001c80
  39e790:	0098c54c 	.word	0x0098c54c
  39e794:	00001c18 	.word	0x00001c18
  39e798:	0098c538 	.word	0x0098c538
  39e79c:	00003b18 	.word	0x00003b18
  39e7a0:	0098c51c 	.word	0x0098c51c
  39e7a4:	0098be40 	.word	0x0098be40
  39e7a8:	0098c4e4 	.word	0x0098c4e4
  39e7ac:	0098c4c8 	.word	0x0098c4c8
  39e7b0:	0098bd98 	.word	0x0098bd98
  39e7b4:	0098c4a4 	.word	0x0098c4a4
  39e7b8:	00000628 	.word	0x00000628
  39e7bc:	00001898 	.word	0x00001898
  39e7c0:	0098c43c 	.word	0x0098c43c
  39e7c4:	0098c3d4 	.word	0x0098c3d4
  39e7c8:	0098c36c 	.word	0x0098c36c
  39e7cc:	0098c324 	.word	0x0098c324
  39e7d0:	00000f0c 	.word	0x00000f0c
  39e7d4:	0098c2e0 	.word	0x0098c2e0
  39e7d8:	00000efc 	.word	0x00000efc
  39e7dc:	0098c2a8 	.word	0x0098c2a8
  39e7e0:	000030d4 	.word	0x000030d4
  39e7e4:	0098c268 	.word	0x0098c268
  39e7e8:	0098d7bc 	.word	0x0098d7bc
  39e7ec:	0098c1d0 	.word	0x0098c1d0
  39e7f0:	000039c4 	.word	0x000039c4
  39e7f4:	0098c1b0 	.word	0x0098c1b0
  39e7f8:	000039a0 	.word	0x000039a0
