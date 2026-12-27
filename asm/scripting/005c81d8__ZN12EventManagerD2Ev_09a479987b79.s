/* _ZN12EventManagerD2Ev
 * EventManager::~EventManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6141
 * Address: 0x005c81d8  Size: 0x39c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6141
 * Status: analysis listing
 */

005c81d8 <_ZN12EventManagerD2Ev>:
  5c81d8:	e59f338c 	ldr	r3, [pc, #908]	; 5c856c <_ZN12EventManagerD2Ev+0x394>
  5c81dc:	e59f238c 	ldr	r2, [pc, #908]	; 5c8570 <_ZN12EventManagerD2Ev+0x398>
  5c81e0:	e08f3003 	add	r3, pc, r3
  5c81e4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c81e8:	e7932002 	ldr	r2, [r3, r2]
  5c81ec:	e1a04000 	mov	r4, r0
  5c81f0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5c81f4:	e2822008 	add	r2, r2, #8	; 0x8
  5c81f8:	e5802000 	str	r2, [r0]
  5c81fc:	e5b4301c 	ldr	r3, [r4, #28]!
  5c8200:	e1a09000 	mov	r9, r0
  5c8204:	e1540003 	cmp	r4, r3
  5c8208:	e1a00003 	mov	r0, r3
  5c820c:	e3a01000 	mov	r1, #0	; 0x0
  5c8210:	0a000003 	beq	5c8224 <_ZN12EventManagerD2Ev+0x4c>
  5c8214:	e5935000 	ldr	r5, [r3]
  5c8218:	ebf71058 	bl	38c380 <_Z10CustomFreePvi>
  5c821c:	e1a03005 	mov	r3, r5
  5c8220:	eafffff7 	b	5c8204 <_ZN12EventManagerD2Ev+0x2c>
  5c8224:	e5993024 	ldr	r3, [r9, #36]
  5c8228:	e2895024 	add	r5, r9, #36	; 0x24
  5c822c:	e589401c 	str	r4, [r9, #28]
  5c8230:	e5894020 	str	r4, [r9, #32]
  5c8234:	e1550003 	cmp	r5, r3
  5c8238:	e1a00003 	mov	r0, r3
  5c823c:	e3a01000 	mov	r1, #0	; 0x0
  5c8240:	0a000003 	beq	5c8254 <_ZN12EventManagerD2Ev+0x7c>
  5c8244:	e5936000 	ldr	r6, [r3]
  5c8248:	ebf7104c 	bl	38c380 <_Z10CustomFreePvi>
  5c824c:	e1a03006 	mov	r3, r6
  5c8250:	eafffff7 	b	5c8234 <_ZN12EventManagerD2Ev+0x5c>
  5c8254:	e599301c 	ldr	r3, [r9, #28]
  5c8258:	e1540003 	cmp	r4, r3
  5c825c:	e1a00003 	mov	r0, r3
  5c8260:	e3a01000 	mov	r1, #0	; 0x0
  5c8264:	0a000003 	beq	5c8278 <_ZN12EventManagerD2Ev+0xa0>
  5c8268:	e5935000 	ldr	r5, [r3]
  5c826c:	ebf71043 	bl	38c380 <_Z10CustomFreePvi>
  5c8270:	e1a03005 	mov	r3, r5
  5c8274:	eafffff7 	b	5c8258 <_ZN12EventManagerD2Ev+0x80>
  5c8278:	e599300c 	ldr	r3, [r9, #12]
  5c827c:	e2898004 	add	r8, r9, #4	; 0x4
  5c8280:	e58d9014 	str	r9, [sp, #20]
  5c8284:	e58d3010 	str	r3, [sp, #16]
  5c8288:	e59d3010 	ldr	r3, [sp, #16]
  5c828c:	e3530000 	cmp	r3, #0	; 0x0
  5c8290:	0a0000ad 	beq	5c854c <_ZN12EventManagerD2Ev+0x374>
  5c8294:	e59d3010 	ldr	r3, [sp, #16]
  5c8298:	e593300c 	ldr	r3, [r3, #12]
  5c829c:	e58d300c 	str	r3, [sp, #12]
  5c82a0:	e59d300c 	ldr	r3, [sp, #12]
  5c82a4:	e3530000 	cmp	r3, #0	; 0x0
  5c82a8:	0a00009c 	beq	5c8520 <_ZN12EventManagerD2Ev+0x348>
  5c82ac:	e59d300c 	ldr	r3, [sp, #12]
  5c82b0:	e593300c 	ldr	r3, [r3, #12]
  5c82b4:	e58d3008 	str	r3, [sp, #8]
  5c82b8:	e59d3008 	ldr	r3, [sp, #8]
  5c82bc:	e3530000 	cmp	r3, #0	; 0x0
  5c82c0:	0a000083 	beq	5c84d4 <_ZN12EventManagerD2Ev+0x2fc>
  5c82c4:	e59d3008 	ldr	r3, [sp, #8]
  5c82c8:	e593300c 	ldr	r3, [r3, #12]
  5c82cc:	e58d3004 	str	r3, [sp, #4]
  5c82d0:	e59d3004 	ldr	r3, [sp, #4]
  5c82d4:	e3530000 	cmp	r3, #0	; 0x0
  5c82d8:	0a000072 	beq	5c84a8 <_ZN12EventManagerD2Ev+0x2d0>
  5c82dc:	e59d3004 	ldr	r3, [sp, #4]
  5c82e0:	e593300c 	ldr	r3, [r3, #12]
  5c82e4:	e58d3000 	str	r3, [sp]
  5c82e8:	e59d3000 	ldr	r3, [sp]
  5c82ec:	e3530000 	cmp	r3, #0	; 0x0
  5c82f0:	0a00005d 	beq	5c846c <_ZN12EventManagerD2Ev+0x294>
  5c82f4:	e59d3000 	ldr	r3, [sp]
  5c82f8:	e593900c 	ldr	r9, [r3, #12]
  5c82fc:	e3590000 	cmp	r9, #0	; 0x0
  5c8300:	0a00004a 	beq	5c8430 <_ZN12EventManagerD2Ev+0x258>
  5c8304:	e599b00c 	ldr	fp, [r9, #12]
  5c8308:	e35b0000 	cmp	fp, #0	; 0x0
  5c830c:	0a000038 	beq	5c83f4 <_ZN12EventManagerD2Ev+0x21c>
  5c8310:	e59ba00c 	ldr	sl, [fp, #12]
  5c8314:	e35a0000 	cmp	sl, #0	; 0x0
  5c8318:	0a000025 	beq	5c83b4 <_ZN12EventManagerD2Ev+0x1dc>
  5c831c:	e59a600c 	ldr	r6, [sl, #12]
  5c8320:	e3560000 	cmp	r6, #0	; 0x0
  5c8324:	0a000012 	beq	5c8374 <_ZN12EventManagerD2Ev+0x19c>
  5c8328:	e1a00008 	mov	r0, r8
  5c832c:	e596100c 	ldr	r1, [r6, #12]
  5c8330:	eb000893 	bl	5ca584 <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E>
  5c8334:	e5960014 	ldr	r0, [r6, #20]
  5c8338:	e2865014 	add	r5, r6, #20	; 0x14
  5c833c:	e5967008 	ldr	r7, [r6, #8]
  5c8340:	e1500005 	cmp	r0, r5
  5c8344:	0a000005 	beq	5c8360 <_ZN12EventManagerD2Ev+0x188>
  5c8348:	e5904000 	ldr	r4, [r0]
  5c834c:	e3a01000 	mov	r1, #0	; 0x0
  5c8350:	ebf7100a 	bl	38c380 <_Z10CustomFreePvi>
  5c8354:	e1540005 	cmp	r4, r5
  5c8358:	e1a00004 	mov	r0, r4
  5c835c:	1afffff9 	bne	5c8348 <_ZN12EventManagerD2Ev+0x170>
  5c8360:	e1a00006 	mov	r0, r6
  5c8364:	ebf710be 	bl	38c664 <_ZdlPv>
  5c8368:	e3570000 	cmp	r7, #0	; 0x0
  5c836c:	11a06007 	movne	r6, r7
  5c8370:	1affffec 	bne	5c8328 <_ZN12EventManagerD2Ev+0x150>
  5c8374:	e59a0014 	ldr	r0, [sl, #20]
  5c8378:	e28a5014 	add	r5, sl, #20	; 0x14
  5c837c:	e59a6008 	ldr	r6, [sl, #8]
  5c8380:	e1500005 	cmp	r0, r5
  5c8384:	0a000005 	beq	5c83a0 <_ZN12EventManagerD2Ev+0x1c8>
  5c8388:	e5904000 	ldr	r4, [r0]
  5c838c:	e3a01000 	mov	r1, #0	; 0x0
  5c8390:	ebf70ffa 	bl	38c380 <_Z10CustomFreePvi>
  5c8394:	e1540005 	cmp	r4, r5
  5c8398:	e1a00004 	mov	r0, r4
  5c839c:	1afffff9 	bne	5c8388 <_ZN12EventManagerD2Ev+0x1b0>
  5c83a0:	e1a0000a 	mov	r0, sl
  5c83a4:	ebf710ae 	bl	38c664 <_ZdlPv>
  5c83a8:	e3560000 	cmp	r6, #0	; 0x0
  5c83ac:	11a0a006 	movne	sl, r6
  5c83b0:	1affffd9 	bne	5c831c <_ZN12EventManagerD2Ev+0x144>
  5c83b4:	e59b0014 	ldr	r0, [fp, #20]
  5c83b8:	e28b5014 	add	r5, fp, #20	; 0x14
  5c83bc:	e59b6008 	ldr	r6, [fp, #8]
  5c83c0:	e1500005 	cmp	r0, r5
  5c83c4:	0a000005 	beq	5c83e0 <_ZN12EventManagerD2Ev+0x208>
  5c83c8:	e5904000 	ldr	r4, [r0]
  5c83cc:	e3a01000 	mov	r1, #0	; 0x0
  5c83d0:	ebf70fea 	bl	38c380 <_Z10CustomFreePvi>
  5c83d4:	e1540005 	cmp	r4, r5
  5c83d8:	e1a00004 	mov	r0, r4
  5c83dc:	1afffff9 	bne	5c83c8 <_ZN12EventManagerD2Ev+0x1f0>
  5c83e0:	e1a0000b 	mov	r0, fp
  5c83e4:	ebf7109e 	bl	38c664 <_ZdlPv>
  5c83e8:	e3560000 	cmp	r6, #0	; 0x0
  5c83ec:	11a0b006 	movne	fp, r6
  5c83f0:	1affffc6 	bne	5c8310 <_ZN12EventManagerD2Ev+0x138>
  5c83f4:	e5990014 	ldr	r0, [r9, #20]
  5c83f8:	e2894014 	add	r4, r9, #20	; 0x14
  5c83fc:	e5996008 	ldr	r6, [r9, #8]
  5c8400:	e1500004 	cmp	r0, r4
  5c8404:	0a000005 	beq	5c8420 <_ZN12EventManagerD2Ev+0x248>
  5c8408:	e5905000 	ldr	r5, [r0]
  5c840c:	e3a01000 	mov	r1, #0	; 0x0
  5c8410:	ebf70fda 	bl	38c380 <_Z10CustomFreePvi>
  5c8414:	e1550004 	cmp	r5, r4
  5c8418:	e1a00005 	mov	r0, r5
  5c841c:	1afffff9 	bne	5c8408 <_ZN12EventManagerD2Ev+0x230>
  5c8420:	e1a00009 	mov	r0, r9
  5c8424:	e1a09006 	mov	r9, r6
  5c8428:	ebf7108d 	bl	38c664 <_ZdlPv>
  5c842c:	eaffffb2 	b	5c82fc <_ZN12EventManagerD2Ev+0x124>
  5c8430:	e59d3000 	ldr	r3, [sp]
  5c8434:	e2835014 	add	r5, r3, #20	; 0x14
  5c8438:	e5934008 	ldr	r4, [r3, #8]
  5c843c:	e5936014 	ldr	r6, [r3, #20]
  5c8440:	ea000001 	b	5c844c <_ZN12EventManagerD2Ev+0x274>
  5c8444:	e5966000 	ldr	r6, [r6]
  5c8448:	ebf70fcc 	bl	38c380 <_Z10CustomFreePvi>
  5c844c:	e1550006 	cmp	r5, r6
  5c8450:	e1a00006 	mov	r0, r6
  5c8454:	e3a01000 	mov	r1, #0	; 0x0
  5c8458:	1afffff9 	bne	5c8444 <_ZN12EventManagerD2Ev+0x26c>
  5c845c:	e59d0000 	ldr	r0, [sp]
  5c8460:	e58d4000 	str	r4, [sp]
  5c8464:	ebf7107e 	bl	38c664 <_ZdlPv>
  5c8468:	eaffff9e 	b	5c82e8 <_ZN12EventManagerD2Ev+0x110>
  5c846c:	e59d3004 	ldr	r3, [sp, #4]
  5c8470:	e2835014 	add	r5, r3, #20	; 0x14
  5c8474:	e5934008 	ldr	r4, [r3, #8]
  5c8478:	e5936014 	ldr	r6, [r3, #20]
  5c847c:	e1550006 	cmp	r5, r6
  5c8480:	e1a00006 	mov	r0, r6
  5c8484:	e3a01000 	mov	r1, #0	; 0x0
  5c8488:	0a000002 	beq	5c8498 <_ZN12EventManagerD2Ev+0x2c0>
  5c848c:	e5966000 	ldr	r6, [r6]
  5c8490:	ebf70fba 	bl	38c380 <_Z10CustomFreePvi>
  5c8494:	eafffff8 	b	5c847c <_ZN12EventManagerD2Ev+0x2a4>
  5c8498:	e59d0004 	ldr	r0, [sp, #4]
  5c849c:	e58d4004 	str	r4, [sp, #4]
  5c84a0:	ebf7106f 	bl	38c664 <_ZdlPv>
  5c84a4:	eaffff89 	b	5c82d0 <_ZN12EventManagerD2Ev+0xf8>
  5c84a8:	e59d3008 	ldr	r3, [sp, #8]
  5c84ac:	e2835014 	add	r5, r3, #20	; 0x14
  5c84b0:	e5934008 	ldr	r4, [r3, #8]
  5c84b4:	e5936014 	ldr	r6, [r3, #20]
  5c84b8:	e1550006 	cmp	r5, r6
  5c84bc:	e1a00006 	mov	r0, r6
  5c84c0:	e3a01000 	mov	r1, #0	; 0x0
  5c84c4:	0a00000d 	beq	5c8500 <_ZN12EventManagerD2Ev+0x328>
  5c84c8:	e5966000 	ldr	r6, [r6]
  5c84cc:	ebf70fab 	bl	38c380 <_Z10CustomFreePvi>
  5c84d0:	eafffff8 	b	5c84b8 <_ZN12EventManagerD2Ev+0x2e0>
  5c84d4:	e59d300c 	ldr	r3, [sp, #12]
  5c84d8:	e2835014 	add	r5, r3, #20	; 0x14
  5c84dc:	e5934008 	ldr	r4, [r3, #8]
  5c84e0:	e5936014 	ldr	r6, [r3, #20]
  5c84e4:	e1550006 	cmp	r5, r6
  5c84e8:	e1a00006 	mov	r0, r6
  5c84ec:	e3a01000 	mov	r1, #0	; 0x0
  5c84f0:	0a000006 	beq	5c8510 <_ZN12EventManagerD2Ev+0x338>
  5c84f4:	e5966000 	ldr	r6, [r6]
  5c84f8:	ebf70fa0 	bl	38c380 <_Z10CustomFreePvi>
  5c84fc:	eafffff8 	b	5c84e4 <_ZN12EventManagerD2Ev+0x30c>
  5c8500:	e59d0008 	ldr	r0, [sp, #8]
  5c8504:	e58d4008 	str	r4, [sp, #8]
  5c8508:	ebf71055 	bl	38c664 <_ZdlPv>
  5c850c:	eaffff69 	b	5c82b8 <_ZN12EventManagerD2Ev+0xe0>
  5c8510:	e59d000c 	ldr	r0, [sp, #12]
  5c8514:	e58d400c 	str	r4, [sp, #12]
  5c8518:	ebf71051 	bl	38c664 <_ZdlPv>
  5c851c:	eaffff5f 	b	5c82a0 <_ZN12EventManagerD2Ev+0xc8>
  5c8520:	e59d3010 	ldr	r3, [sp, #16]
  5c8524:	e2835014 	add	r5, r3, #20	; 0x14
  5c8528:	e5934008 	ldr	r4, [r3, #8]
  5c852c:	e5936014 	ldr	r6, [r3, #20]
  5c8530:	e1550006 	cmp	r5, r6
  5c8534:	e1a00006 	mov	r0, r6
  5c8538:	e3a01000 	mov	r1, #0	; 0x0
  5c853c:	0a000006 	beq	5c855c <_ZN12EventManagerD2Ev+0x384>
  5c8540:	e5966000 	ldr	r6, [r6]
  5c8544:	ebf70f8d 	bl	38c380 <_Z10CustomFreePvi>
  5c8548:	eafffff8 	b	5c8530 <_ZN12EventManagerD2Ev+0x358>
  5c854c:	e59d9014 	ldr	r9, [sp, #20]
  5c8550:	e1a00009 	mov	r0, r9
  5c8554:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5c8558:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c855c:	e59d0010 	ldr	r0, [sp, #16]
  5c8560:	e58d4010 	str	r4, [sp, #16]
  5c8564:	ebf7103e 	bl	38c664 <_ZdlPv>
  5c8568:	eaffff46 	b	5c8288 <_ZN12EventManagerD2Ev+0xb0>
  5c856c:	008bd2c4 	.word	0x008bd2c4
  5c8570:	00004904 	.word	0x00004904
