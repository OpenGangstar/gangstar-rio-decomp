/* _ZN7Vehicle13dropSceneNodeEv
 * Vehicle::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26168
 * Address: 0x0061c1dc  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26168
 * Status: analysis listing
 */

0061c1dc <_ZN7Vehicle13dropSceneNodeEv>:
  61c1dc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  61c1e0:	e59030e0 	ldr	r3, [r0, #224]
  61c1e4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  61c1e8:	e1a04000 	mov	r4, r0
  61c1ec:	e3530000 	cmp	r3, #0	; 0x0
  61c1f0:	e5905024 	ldr	r5, [r0, #36]
  61c1f4:	0a000020 	beq	61c27c <_ZN7Vehicle13dropSceneNodeEv+0xa0>
  61c1f8:	e1a00003 	mov	r0, r3
  61c1fc:	e3a01000 	mov	r1, #0	; 0x0
  61c200:	e5933000 	ldr	r3, [r3]
  61c204:	e1a0e00f 	mov	lr, pc
  61c208:	e593f054 	ldr	pc, [r3, #84]
  61c20c:	e59430e0 	ldr	r3, [r4, #224]
  61c210:	e5952000 	ldr	r2, [r5]
  61c214:	e3530000 	cmp	r3, #0	; 0x0
  61c218:	e5926070 	ldr	r6, [r2, #112]
  61c21c:	e58d3004 	str	r3, [sp, #4]
  61c220:	0a000005 	beq	61c23c <_ZN7Vehicle13dropSceneNodeEv+0x60>
  61c224:	e5932000 	ldr	r2, [r3]
  61c228:	e3a01001 	mov	r1, #1	; 0x1
  61c22c:	e512000c 	ldr	r0, [r2, #-12]
  61c230:	e2800004 	add	r0, r0, #4	; 0x4
  61c234:	e0830000 	add	r0, r3, r0
  61c238:	ebf5aa80 	bl	386c40 <__aeabi_uwrite8+0x610>
  61c23c:	e1a00005 	mov	r0, r5
  61c240:	e28d1004 	add	r1, sp, #4	; 0x4
  61c244:	e12fff36 	blx	r6
  61c248:	e59d5004 	ldr	r5, [sp, #4]
  61c24c:	e3550000 	cmp	r5, #0	; 0x0
  61c250:	0a000007 	beq	61c274 <_ZN7Vehicle13dropSceneNodeEv+0x98>
  61c254:	e5953000 	ldr	r3, [r5]
  61c258:	e3a01001 	mov	r1, #1	; 0x1
  61c25c:	e513700c 	ldr	r7, [r3, #-12]
  61c260:	e0856007 	add	r6, r5, r7
  61c264:	e2860004 	add	r0, r6, #4	; 0x4
  61c268:	ebf5aa82 	bl	386c78 <__aeabi_uwrite8+0x648>
  61c26c:	e3500000 	cmp	r0, #0	; 0x0
  61c270:	0a000045 	beq	61c38c <_ZN7Vehicle13dropSceneNodeEv+0x1b0>
  61c274:	e3a03000 	mov	r3, #0	; 0x0
  61c278:	e58430e0 	str	r3, [r4, #224]
  61c27c:	e1a00004 	mov	r0, r4
  61c280:	ebf6c15a 	bl	3cc7f0 <_ZN11LevelObject13dropSceneNodeEv>
  61c284:	e5943130 	ldr	r3, [r4, #304]
  61c288:	e3530000 	cmp	r3, #0	; 0x0
  61c28c:	0a000003 	beq	61c2a0 <_ZN7Vehicle13dropSceneNodeEv+0xc4>
  61c290:	e1a00003 	mov	r0, r3
  61c294:	e5933000 	ldr	r3, [r3]
  61c298:	e1a0e00f 	mov	lr, pc
  61c29c:	e593f07c 	ldr	pc, [r3, #124]
  61c2a0:	e59412e0 	ldr	r1, [r4, #736]
  61c2a4:	e3a03000 	mov	r3, #0	; 0x0
  61c2a8:	e58435cc 	str	r3, [r4, #1484]
  61c2ac:	e1510003 	cmp	r1, r3
  61c2b0:	e5843150 	str	r3, [r4, #336]
  61c2b4:	e5843154 	str	r3, [r4, #340]
  61c2b8:	e5843560 	str	r3, [r4, #1376]
  61c2bc:	e5843564 	str	r3, [r4, #1380]
  61c2c0:	e5843568 	str	r3, [r4, #1384]
  61c2c4:	0a00000c 	beq	61c2fc <_ZN7Vehicle13dropSceneNodeEv+0x120>
  61c2c8:	e59422dc 	ldr	r2, [r4, #732]
  61c2cc:	e1520003 	cmp	r2, r3
  61c2d0:	da000009 	ble	61c2fc <_ZN7Vehicle13dropSceneNodeEv+0x120>
  61c2d4:	e1a02003 	mov	r2, r3
  61c2d8:	e1a00003 	mov	r0, r3
  61c2dc:	ea000000 	b	61c2e4 <_ZN7Vehicle13dropSceneNodeEv+0x108>
  61c2e0:	e59412e0 	ldr	r1, [r4, #736]
  61c2e4:	e7810003 	str	r0, [r1, r3]
  61c2e8:	e2822001 	add	r2, r2, #1	; 0x1
  61c2ec:	e59412dc 	ldr	r1, [r4, #732]
  61c2f0:	e2833050 	add	r3, r3, #80	; 0x50
  61c2f4:	e1510002 	cmp	r1, r2
  61c2f8:	cafffff8 	bgt	61c2e0 <_ZN7Vehicle13dropSceneNodeEv+0x104>
  61c2fc:	e3a05000 	mov	r5, #0	; 0x0
  61c300:	e58450dc 	str	r5, [r4, #220]
  61c304:	e58451ec 	str	r5, [r4, #492]
  61c308:	ebf72536 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61c30c:	e5942120 	ldr	r2, [r4, #288]
  61c310:	e1520005 	cmp	r2, r5
  61c314:	e1a06000 	mov	r6, r0
  61c318:	0a000004 	beq	61c330 <_ZN7Vehicle13dropSceneNodeEv+0x154>
  61c31c:	e59f308c 	ldr	r3, [pc, #140]	; 61c3b0 <_ZN7Vehicle13dropSceneNodeEv+0x1d4>
  61c320:	e79f3003 	ldr	r3, [pc, r3]
  61c324:	e5931000 	ldr	r1, [r3]
  61c328:	ebf72961 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  61c32c:	e5845120 	str	r5, [r4, #288]
  61c330:	e5942128 	ldr	r2, [r4, #296]
  61c334:	e3520000 	cmp	r2, #0	; 0x0
  61c338:	0a000006 	beq	61c358 <_ZN7Vehicle13dropSceneNodeEv+0x17c>
  61c33c:	e59f3070 	ldr	r3, [pc, #112]	; 61c3b4 <_ZN7Vehicle13dropSceneNodeEv+0x1d8>
  61c340:	e1a00006 	mov	r0, r6
  61c344:	e79f3003 	ldr	r3, [pc, r3]
  61c348:	e5931000 	ldr	r1, [r3]
  61c34c:	ebf72958 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  61c350:	e3a03000 	mov	r3, #0	; 0x0
  61c354:	e5843128 	str	r3, [r4, #296]
  61c358:	e2840f7d 	add	r0, r4, #500	; 0x1f4
  61c35c:	e3a01000 	mov	r1, #0	; 0x0
  61c360:	ebfff533 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61c364:	e2840f89 	add	r0, r4, #548	; 0x224
  61c368:	e3a01000 	mov	r1, #0	; 0x0
  61c36c:	ebfff530 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61c370:	e2840f95 	add	r0, r4, #596	; 0x254
  61c374:	e3a01000 	mov	r1, #0	; 0x0
  61c378:	ebfff52d 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61c37c:	e3a03001 	mov	r3, #1	; 0x1
  61c380:	e5c436c8 	strb	r3, [r4, #1736]
  61c384:	e28dd00c 	add	sp, sp, #12	; 0xc
  61c388:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  61c38c:	e1a00006 	mov	r0, r6
  61c390:	e7953007 	ldr	r3, [r5, r7]
  61c394:	e1a0e00f 	mov	lr, pc
  61c398:	e593f008 	ldr	pc, [r3, #8]
  61c39c:	e7953007 	ldr	r3, [r5, r7]
  61c3a0:	e1a00006 	mov	r0, r6
  61c3a4:	e1a0e00f 	mov	lr, pc
  61c3a8:	e593f004 	ldr	pc, [r3, #4]
  61c3ac:	eaffffb0 	b	61c274 <_ZN7Vehicle13dropSceneNodeEv+0x98>
  61c3b0:	0086b964 	.word	0x0086b964
  61c3b4:	008697cc 	.word	0x008697cc
