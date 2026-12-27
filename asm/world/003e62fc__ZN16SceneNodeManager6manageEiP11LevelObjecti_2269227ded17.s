/* _ZN16SceneNodeManager6manageEiP11LevelObjecti
 * SceneNodeManager::manage(int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6941
 * Address: 0x003e62fc  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 6941
 * Status: analysis listing
 */

003e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>:
  3e62fc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e6300:	e1a04000 	mov	r4, r0
  3e6304:	e59f00f8 	ldr	r0, [pc, #248]	; 3e6404 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x108>
  3e6308:	e1a07001 	mov	r7, r1
  3e630c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3e6310:	e1a08002 	mov	r8, r2
  3e6314:	e08f0000 	add	r0, pc, r0
  3e6318:	e1a0a003 	mov	sl, r3
  3e631c:	eb1453c8 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e6320:	e3570000 	cmp	r7, #0	; 0x0
  3e6324:	ba000004 	blt	3e633c <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x40>
  3e6328:	e594201c 	ldr	r2, [r4, #28]
  3e632c:	e5943018 	ldr	r3, [r4, #24]
  3e6330:	e0632002 	rsb	r2, r3, r2
  3e6334:	e1570142 	cmp	r7, r2, asr #2
  3e6338:	3a000006 	bcc	3e6358 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x5c>
  3e633c:	e3a04000 	mov	r4, #0	; 0x0
  3e6340:	e59f00c0 	ldr	r0, [pc, #192]	; 3e6408 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x10c>
  3e6344:	e08f0000 	add	r0, pc, r0
  3e6348:	eb1453c5 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e634c:	e1a00004 	mov	r0, r4
  3e6350:	e28dd00c 	add	sp, sp, #12	; 0xc
  3e6354:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e6358:	e3580000 	cmp	r8, #0	; 0x0
  3e635c:	0afffff6 	beq	3e633c <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x40>
  3e6360:	e35a0000 	cmp	sl, #0	; 0x0
  3e6364:	d3a04001 	movle	r4, #1	; 0x1
  3e6368:	dafffff4 	ble	3e6340 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x44>
  3e636c:	e7935107 	ldr	r5, [r3, r7, lsl #2]
  3e6370:	e285b024 	add	fp, r5, #36	; 0x24
  3e6374:	e1a0000b 	mov	r0, fp
  3e6378:	eb1453b1 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e637c:	e5953018 	ldr	r3, [r5, #24]
  3e6380:	e595601c 	ldr	r6, [r5, #28]
  3e6384:	e0636006 	rsb	r6, r3, r6
  3e6388:	e1a06146 	asr	r6, r6, #2
  3e638c:	e3560000 	cmp	r6, #0	; 0x0
  3e6390:	da000009 	ble	3e63bc <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0xc0>
  3e6394:	e3a04000 	mov	r4, #0	; 0x0
  3e6398:	ea000000 	b	3e63a0 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0xa4>
  3e639c:	e5953018 	ldr	r3, [r5, #24]
  3e63a0:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  3e63a4:	e5903008 	ldr	r3, [r0, #8]
  3e63a8:	e3530000 	cmp	r3, #0	; 0x0
  3e63ac:	0a000006 	beq	3e63cc <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0xd0>
  3e63b0:	e2844001 	add	r4, r4, #1	; 0x1
  3e63b4:	e1540006 	cmp	r4, r6
  3e63b8:	1afffff7 	bne	3e639c <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0xa0>
  3e63bc:	e1a0000b 	mov	r0, fp
  3e63c0:	e3a04001 	mov	r4, #1	; 0x1
  3e63c4:	eb1453a6 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e63c8:	eaffffdc 	b	3e6340 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x44>
  3e63cc:	e1a0100a 	mov	r1, sl
  3e63d0:	ebfffb56 	bl	3e5130 <_ZN4Node14setupUnmanagedEi>
  3e63d4:	e5952018 	ldr	r2, [r5, #24]
  3e63d8:	e598c000 	ldr	ip, [r8]
  3e63dc:	e1a00008 	mov	r0, r8
  3e63e0:	e1a01007 	mov	r1, r7
  3e63e4:	e1a0300a 	mov	r3, sl
  3e63e8:	e7929104 	ldr	r9, [r2, r4, lsl #2]
  3e63ec:	e9994004 	ldmib	r9, {r2, lr}
  3e63f0:	e58de000 	str	lr, [sp]
  3e63f4:	e1a0e00f 	mov	lr, pc
  3e63f8:	e59cf00c 	ldr	pc, [ip, #12]
  3e63fc:	e5890014 	str	r0, [r9, #20]
  3e6400:	eaffffea 	b	3e63b0 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0xb4>
  3e6404:	00ab7ef4 	.word	0x00ab7ef4
  3e6408:	00ab7ec4 	.word	0x00ab7ec4
