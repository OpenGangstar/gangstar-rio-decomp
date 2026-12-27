/* _ZN8SpawnMgrC2Ev
 * SpawnMgr::SpawnMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2191
 * Address: 0x004bc240  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2191
 * Status: analysis listing
 */

004bc240 <_ZN8SpawnMgrC2Ev>:
  4bc240:	e92d0ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp}
  4bc244:	e1a02000 	mov	r2, r0
  4bc248:	e24dd008 	sub	sp, sp, #8	; 0x8
  4bc24c:	e2804060 	add	r4, r0, #96	; 0x60
  4bc250:	e280900c 	add	r9, r0, #12	; 0xc
  4bc254:	e280a018 	add	sl, r0, #24	; 0x18
  4bc258:	e2808024 	add	r8, r0, #36	; 0x24
  4bc25c:	e2807030 	add	r7, r0, #48	; 0x30
  4bc260:	e280603c 	add	r6, r0, #60	; 0x3c
  4bc264:	e2805054 	add	r5, r0, #84	; 0x54
  4bc268:	e280b06c 	add	fp, r0, #108	; 0x6c
  4bc26c:	e3a01000 	mov	r1, #0	; 0x0
  4bc270:	e2803078 	add	r3, r0, #120	; 0x78
  4bc274:	e58d3004 	str	r3, [sp, #4]
  4bc278:	e2803084 	add	r3, r0, #132	; 0x84
  4bc27c:	e58d3000 	str	r3, [sp]
  4bc280:	e5821000 	str	r1, [r2]
  4bc284:	e1a0c001 	mov	ip, r1
  4bc288:	e5821004 	str	r1, [r2, #4]
  4bc28c:	e28000a0 	add	r0, r0, #160	; 0xa0
  4bc290:	e5821008 	str	r1, [r2, #8]
  4bc294:	e1a03001 	mov	r3, r1
  4bc298:	e582100c 	str	r1, [r2, #12]
  4bc29c:	e5891008 	str	r1, [r9, #8]
  4bc2a0:	e5891004 	str	r1, [r9, #4]
  4bc2a4:	e5821018 	str	r1, [r2, #24]
  4bc2a8:	e58a1008 	str	r1, [sl, #8]
  4bc2ac:	e58a1004 	str	r1, [sl, #4]
  4bc2b0:	e5821024 	str	r1, [r2, #36]
  4bc2b4:	e5881008 	str	r1, [r8, #8]
  4bc2b8:	e5881004 	str	r1, [r8, #4]
  4bc2bc:	e5821030 	str	r1, [r2, #48]
  4bc2c0:	e5871008 	str	r1, [r7, #8]
  4bc2c4:	e5871004 	str	r1, [r7, #4]
  4bc2c8:	e582103c 	str	r1, [r2, #60]
  4bc2cc:	e5861008 	str	r1, [r6, #8]
  4bc2d0:	e5861004 	str	r1, [r6, #4]
  4bc2d4:	e5821048 	str	r1, [r2, #72]
  4bc2d8:	e582104c 	str	r1, [r2, #76]
  4bc2dc:	e5821050 	str	r1, [r2, #80]
  4bc2e0:	e5821054 	str	r1, [r2, #84]
  4bc2e4:	e5851008 	str	r1, [r5, #8]
  4bc2e8:	e5851004 	str	r1, [r5, #4]
  4bc2ec:	e5821060 	str	r1, [r2, #96]
  4bc2f0:	e5841008 	str	r1, [r4, #8]
  4bc2f4:	e5841004 	str	r1, [r4, #4]
  4bc2f8:	e582106c 	str	r1, [r2, #108]
  4bc2fc:	e58b1008 	str	r1, [fp, #8]
  4bc300:	e58b1004 	str	r1, [fp, #4]
  4bc304:	e5821078 	str	r1, [r2, #120]
  4bc308:	e59d4004 	ldr	r4, [sp, #4]
  4bc30c:	e5841008 	str	r1, [r4, #8]
  4bc310:	e5841004 	str	r1, [r4, #4]
  4bc314:	e5821084 	str	r1, [r2, #132]
  4bc318:	e59d4000 	ldr	r4, [sp]
  4bc31c:	e5841008 	str	r1, [r4, #8]
  4bc320:	e5841004 	str	r1, [r4, #4]
  4bc324:	e3a04001 	mov	r4, #1	; 0x1
  4bc328:	e5821090 	str	r1, [r2, #144]
  4bc32c:	e5c2409c 	strb	r4, [r2, #156]
  4bc330:	e5821098 	str	r1, [r2, #152]
  4bc334:	e5c2109d 	strb	r1, [r2, #157]
  4bc338:	e28cc038 	add	ip, ip, #56	; 0x38
  4bc33c:	e5803008 	str	r3, [r0, #8]
  4bc340:	e35c0a0e 	cmp	ip, #57344	; 0xe000
  4bc344:	e580300c 	str	r3, [r0, #12]
  4bc348:	e5803010 	str	r3, [r0, #16]
  4bc34c:	e5803014 	str	r3, [r0, #20]
  4bc350:	e5803018 	str	r3, [r0, #24]
  4bc354:	e580301c 	str	r3, [r0, #28]
  4bc358:	e2800038 	add	r0, r0, #56	; 0x38
  4bc35c:	1afffff5 	bne	4bc338 <_ZN8SpawnMgrC2Ev+0xf8>
  4bc360:	e30e10a0 	movw	r1, #57504	; 0xe0a0
  4bc364:	e30ec10c 	movw	ip, #57612	; 0xe10c
  4bc368:	e1a00002 	mov	r0, r2
  4bc36c:	e7823001 	str	r3, [r2, r1]
  4bc370:	e30e10a4 	movw	r1, #57508	; 0xe0a4
  4bc374:	e7823001 	str	r3, [r2, r1]
  4bc378:	e30e1121 	movw	r1, #57633	; 0xe121
  4bc37c:	e7c23001 	strb	r3, [r2, r1]
  4bc380:	e3e01000 	mvn	r1, #0	; 0x0
  4bc384:	e782100c 	str	r1, [r2, ip]
  4bc388:	e30ec0a8 	movw	ip, #57512	; 0xe0a8
  4bc38c:	e782300c 	str	r3, [r2, ip]
  4bc390:	e30ec0ac 	movw	ip, #57516	; 0xe0ac
  4bc394:	e782300c 	str	r3, [r2, ip]
  4bc398:	e30ec0b0 	movw	ip, #57520	; 0xe0b0
  4bc39c:	e782300c 	str	r3, [r2, ip]
  4bc3a0:	e30ec0b4 	movw	ip, #57524	; 0xe0b4
  4bc3a4:	e782300c 	str	r3, [r2, ip]
  4bc3a8:	e30ec0b8 	movw	ip, #57528	; 0xe0b8
  4bc3ac:	e782300c 	str	r3, [r2, ip]
  4bc3b0:	e30ec0bc 	movw	ip, #57532	; 0xe0bc
  4bc3b4:	e782300c 	str	r3, [r2, ip]
  4bc3b8:	e30ec0c0 	movw	ip, #57536	; 0xe0c0
  4bc3bc:	e782300c 	str	r3, [r2, ip]
  4bc3c0:	e30ec0c4 	movw	ip, #57540	; 0xe0c4
  4bc3c4:	e782300c 	str	r3, [r2, ip]
  4bc3c8:	e30ec0c8 	movw	ip, #57544	; 0xe0c8
  4bc3cc:	e782300c 	str	r3, [r2, ip]
  4bc3d0:	e30ec0cc 	movw	ip, #57548	; 0xe0cc
  4bc3d4:	e782300c 	str	r3, [r2, ip]
  4bc3d8:	e30ec0d0 	movw	ip, #57552	; 0xe0d0
  4bc3dc:	e782300c 	str	r3, [r2, ip]
  4bc3e0:	e30ec0d4 	movw	ip, #57556	; 0xe0d4
  4bc3e4:	e782300c 	str	r3, [r2, ip]
  4bc3e8:	e30ec0d8 	movw	ip, #57560	; 0xe0d8
  4bc3ec:	e782300c 	str	r3, [r2, ip]
  4bc3f0:	e30ec0dc 	movw	ip, #57564	; 0xe0dc
  4bc3f4:	e782300c 	str	r3, [r2, ip]
  4bc3f8:	e30ec0e0 	movw	ip, #57568	; 0xe0e0
  4bc3fc:	e782300c 	str	r3, [r2, ip]
  4bc400:	e30ec0e4 	movw	ip, #57572	; 0xe0e4
  4bc404:	e782300c 	str	r3, [r2, ip]
  4bc408:	e30ec0e8 	movw	ip, #57576	; 0xe0e8
  4bc40c:	e782300c 	str	r3, [r2, ip]
  4bc410:	e30ec0ec 	movw	ip, #57580	; 0xe0ec
  4bc414:	e782300c 	str	r3, [r2, ip]
  4bc418:	e30ec0f0 	movw	ip, #57584	; 0xe0f0
  4bc41c:	e782300c 	str	r3, [r2, ip]
  4bc420:	e30ec0f4 	movw	ip, #57588	; 0xe0f4
  4bc424:	e782300c 	str	r3, [r2, ip]
  4bc428:	e30ec0f8 	movw	ip, #57592	; 0xe0f8
  4bc42c:	e782300c 	str	r3, [r2, ip]
  4bc430:	e30ec0fc 	movw	ip, #57596	; 0xe0fc
  4bc434:	e782300c 	str	r3, [r2, ip]
  4bc438:	e3a0cce1 	mov	ip, #57600	; 0xe100
  4bc43c:	e7c2300c 	strb	r3, [r2, ip]
  4bc440:	e30ec104 	movw	ip, #57604	; 0xe104
  4bc444:	e782100c 	str	r1, [r2, ip]
  4bc448:	e30e1108 	movw	r1, #57608	; 0xe108
  4bc44c:	e7823001 	str	r3, [r2, r1]
  4bc450:	e30e111c 	movw	r1, #57628	; 0xe11c
  4bc454:	e7823001 	str	r3, [r2, r1]
  4bc458:	e30e1120 	movw	r1, #57632	; 0xe120
  4bc45c:	e7c23001 	strb	r3, [r2, r1]
  4bc460:	e28dd008 	add	sp, sp, #8	; 0x8
  4bc464:	e8bd0ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp}
  4bc468:	e12fff1e 	bx	lr
